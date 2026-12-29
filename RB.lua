-- // ZHX ROBURBIA v2.53
-- Satu UI untuk semua fitur. Tiap fitur dipisah per part supaya mudah
-- dirawat dan bisa naik versi sendiri tanpa menyentuh fitur lain.
--
-- Struktur file:
--   [0]  Bootstrap  : service, config bersama, helper umum
--   [1]  DELIVERY v6.1  (roburbia_mod_delivery)
--   [2]  MARKET   v5.6  (roburbia_mod_market)
--   [3]  MISC     : FPS Boost (+terrain) + Anti Lag + Anti-AFK + Cam Lock
--   [3b] PLAYER   v1.1  (roburbia_mod_recover) + Allow Cash Food
--   [3c] SKILLS   v1    (roburbia_mod_skills)
--   [4]  UI       : arod, tab Delivery / Market / Player / Skills / Misc / Config
--
-- Catatan teknis (dari script asli, bukan tebakan):
--   Delivery : JobShift / Note / Tasks + WorkGuide.Snapshot()
--   Market   : MarketJob.State.Spills atribut Clean (bitmask) + Kind
--   Player   : SimFainted / BodyFrozen / Need_* + LifeSystem.Remotes
--   Skills   : SkillLevel_* / SkillXP_* + <Sistem>.Remotes.Request
--   Remote tiap sistem berbeda; jangan ditukar.
--
-- Urutan prioritas saat jalan bersamaan:
--   job (delivery/market) berhenti -> Take Care of Myself selesai
--   (semua need di target) -> job lanjut lagi. Auto Skill Up ikut
--   berhenti selama self care bekerja, lalu lanjut sendiri.

-- ============================================================
-- [0] BOOTSTRAP
-- ============================================================
local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local LP = Players.LocalPlayer

local HUB_TITLE = "ZHX ROBURBIA v2.53"

local function logLine(tag, msg)
    print("[" .. tostring(tag) .. "] " .. tostring(msg))
end

local function safe(fn, label)
    local ok, err = pcall(fn)
    if not ok then
        logLine("ZHX", "ERROR " .. tostring(label) .. ": " .. tostring(err))
    end
end

-- ------------------------------------------------------------
-- MOVEMENT KHUSUS FITUR PLAYER v1.2 (dan job baru)
-- Selalu tween pelan + noclip, TIDAK mengikuti menu Misc
-- (instant / tween / speed). Tujuannya supaya teleport tidak
-- ke-rollback server saat karakter jauh dari rumah.
-- ------------------------------------------------------------
local Move = {}
do
    local DEFAULT_SPEED = 55      -- stud/detik (pelan tapi tidak lama)

    local function char()
        local c = LP.Character
        if not c then return nil end
        local rp = c:FindFirstChild("HumanoidRootPart")
        local hum = c:FindFirstChildOfClass("Humanoid")
        if not rp or not hum or hum.Health <= 0 then return nil end
        return c, rp, hum
    end

    -- Noclip: semua part karakter tidak menabrak selama bergerak.
    local function setNoclip(c, on)
        for _, p in ipairs(c:GetDescendants()) do
            if p:IsA("BasePart") then
                if on then
                    if p:GetAttribute("ZHX_Collide") == nil then
                        p:SetAttribute("ZHX_Collide", p.CanCollide)
                    end
                    p.CanCollide = false
                else
                    local v = p:GetAttribute("ZHX_Collide")
                    if v ~= nil then
                        p.CanCollide = v
                        p:SetAttribute("ZHX_Collide", nil)
                    end
                end
            end
        end
    end

    -- Gerak pelan ke titik. Return true kalau posisi akhir dekat tujuan.
    function Move.slowTo(dest, speed, timeout)
        local c, rp, hum = char()
        if not rp then return false end
        pcall(function() if hum.Sit then hum.Sit = false end end)
        pcall(function() hum.PlatformStand = false end)
        pcall(function() rp.Anchored = false end)

        setNoclip(c, true)
        local wasAnchored = false
        local spd = math.max(20, tonumber(speed) or DEFAULT_SPEED)
        local dist = (dest - rp.Position).Magnitude
        local dur = math.clamp(dist / spd, 0.25, 30)
        local limit = os.clock() + (timeout or (dur + 6))

        local ok = pcall(function()
            local tw = TweenService:Create(rp,
                TweenInfo.new(dur, Enum.EasingStyle.Linear),
                { CFrame = CFrame.new(dest) })
            tw:Play()
            while tw.PlaybackState == Enum.PlaybackState.Playing do
                if os.clock() > limit then tw:Cancel(); break end
                task.wait(0.05)
            end
        end)
        pcall(function() rp.AssemblyLinearVelocity = Vector3.zero end)
        setNoclip(c, false)
        pcall(function() rp.Anchored = wasAnchored end)
        if not ok then return false end
        return (dest - rp.Position).Magnitude <= 12
    end

    function Move.char()
        local c, rp, hum = char()
        return c, rp, hum
    end
end

local function findRemote(name, prefer)
    local fb
    for _, o in ipairs(RS:GetDescendants()) do
        if o:IsA("RemoteEvent") or o:IsA("RemoteFunction") then
            if o.Name == name then
                if not fb then fb = o end
                if prefer and string.find(o:GetFullName(), prefer, 1, true) then
                    return o
                end
            end
        end
    end
    return fb
end

local JobEvent = findRemote("JobEvent", "EconomySystem")
local JobRequest = findRemote("JobRequest", "EconomySystem")
local EconomyRemote = findRemote("Remote", "EconomySystem")
-- Event ekonomi: sumber info "koin bertambah dari mana"
-- payload contoh: {Type="Balance", Balance=133645, Delta=44, Reason="JobEarnings"}
local EconomyEvent = nil
do
    local es = RS:FindFirstChild("EconomySystem")
    local rem = es and es:FindFirstChild("Remotes")
    EconomyEvent = rem and rem:FindFirstChild("EconomyEvent") or nil
    if not EconomyEvent then
        EconomyEvent = findRemote("EconomyEvent", "EconomySystem")
    end
end

-- ------------------------------------------------------------
-- CONFIG BERSAMA
-- Nilai yang dipakai kedua fitur (mode gerak, kecepatan tween)
-- disimpan di sini supaya tidak ada duplikasi kontrol di UI.
-- ------------------------------------------------------------
local shared = {
    mode = "instant",      -- "instant" | "tween"
    speed = 200,           -- tween speed (stud/detik)
    boosted = false,       -- FPS boost sudah dijalankan (visual sudah diubah)
    boostOn = false,       -- toggle FPS Boost aktif (scan loop ikut jalan)
    removeTerrain = false, -- tidak dipakai lagi: terrain ikut di dalam FPS Boost
    camLock = false,       -- kamera dikunci di langit menghadap bawah
    antiAfk = false,       -- anti-AFK aktif
}

-- ============================================================
-- [1] PART: AUTO DELIVERY v6.2
-- Sumber logika: roburbia_mod_delivery.obf.luau (deobfuscated)
--   - Rute resmi: require(ReplicatedStorage.EconomySystem.WorkGuide)
--     -> Snapshot() = { Target, Points, Label }
--   - Mode rute dari JobShiftNote: "depot" -> reload, "parcel" -> antar
--   - Titik dianggap sampai kalau JobShiftTasks bertambah ATAU
--     JobShiftEarnings bertambah (bukan cuma jarak)
--   - Y titik: kalau Target.Y > 20 pakai itu, kalau tidak refY - 3.0
-- ============================================================
local Delivery = {}
do
    local D = {
        enabled = false,
        claiming = false,
        claimDelay = 2.5,      -- jeda setelah claim shift (detik)
        retryOn = true,        -- boleh retry saat belum terbaca sampai
        postDelay = 0,         -- jeda setelah 'Delivered' sebelum titik baru
        retryInterval = 0,
        baseY = 2.5,
        stuckOn = true,
        stuckTimeout = 60,
        reloadNudge = 1.0,
    }

    local guide = {
        target = nil,
        label = "",
        gen = 0,
        done = false,
        isReload = false,
        isDepot = false,
        lastSeen = tick(),
        lastProgress = tick(),
        inShift = false,
        lastStart = 0,
        tasks0 = nil,     -- baseline JobShiftTasks saat titik diambil
        earn0 = nil,      -- baseline JobShiftEarnings saat titik diambil
        note0 = "",       -- baseline JobShiftNote (untuk titik depot)
        attempted = false, -- sudah dicoba sekali (untuk mode retry OFF)
        atPoint = false,  -- sudah masuk radius 3 stud titik
    }
    local ending = false
    local ignoreShiftEndedUntil = 0
    local retryCount = 0
    local holdUntil = 0
    local queue = {}
    local depotPos = nil
    local workGuide = nil
    local BOB_Y = { 0, 0.6, 1.2, 1.8, 1.2, 0.4 }

    local function status(s)
        Delivery.status = s
        logLine("DELIVERY", s)
    end
    Delivery.status = "Siap"

    -- WorkGuide dimuat sekali; kalau tidak ada, delivery tidak bisa jalan.
    local function getGuide()
        if workGuide then return workGuide end
        pcall(function()
            local es = RS:FindFirstChild("EconomySystem")
            if not es then return end
            local wg = es:FindFirstChild("WorkGuide")
            if not wg then return end
            workGuide = require(wg)
        end)
        return workGuide
    end

    local function invokeJob(cmd, arg, hasArg)
        if not JobRequest then return end
        pcall(function()
            if hasArg then
                if JobRequest:IsA("RemoteFunction") then
                    JobRequest:InvokeServer(cmd, arg)
                else
                    JobRequest:FireServer(cmd, arg)
                end
            else
                if JobRequest:IsA("RemoteFunction") then
                    JobRequest:InvokeServer(cmd)
                else
                    JobRequest:FireServer(cmd)
                end
            end
        end)
    end

    -- Sinyal "sampai" yang dipakai script asli: bukan cuma jarak,
    -- tapi atribut shift yang berubah (tasks / earnings).
    local function shiftTasks()
        local ok, v = pcall(function()
            return tonumber(LP:GetAttribute("JobShiftTasks")) or 0
        end)
        return ok and v or 0
    end

    local function shiftEarnings()
        local ok, v = pcall(function()
            return tonumber(LP:GetAttribute("JobShiftEarnings")) or 0
        end)
        return ok and v or 0
    end

    -- JobShiftNote dipakai modul asli untuk mode "reload" (depot):
    -- catatan berubah + mengandung "parcel" == titik depot selesai.
    local function shiftNote()
        local ok, v = pcall(function()
            return tostring(LP:GetAttribute("JobShiftNote") or "")
        end)
        return ok and v or ""
    end

    -- WorkGuide.Snapshot() = rute resmi (Target + Points + Label).
    -- Dipakai untuk: (a) tahu target berubah, (b) verifikasi titik.
    local function snapshot()
        local wg = getGuide()
        if not wg or type(wg.Snapshot) ~= "function" then return nil end
        local ok, snap = pcall(wg.Snapshot)
        if ok and type(snap) == "table" then return snap end
        return nil
    end

    local function popNext()
        while #queue > 0 do
            local e = table.remove(queue, 1)
            -- "reload" = kembali ke depot ambil paket. Modul asli TIDAK
            -- pernah melewati ini; justru ini salah satu target tugas.
            guide.gen = guide.gen + 1
            guide.target = e.target
            guide.label = e.label
            guide.isReload = e.isReload
            guide.isDepot = e.isDepot or e.isReload
            guide.done = false
            guide.attempted = false
            guide.atPoint = false
            retryCount = 0
            -- baseline untuk mendeteksi "sampai" (cara script asli)
            guide.tasks0 = shiftTasks()
            guide.earn0 = shiftEarnings()
            guide.note0 = shiftNote()
            status("> " .. e.label .. (guide.isDepot and " (depot)" or ""))
            return true
        end
        guide.target = nil
        guide.label = ""
        guide.isReload = false
        guide.isDepot = false
        guide.done = false
        return false
    end

    -- Y titik tujuan: aturan dari modul asli (KCMuVDVu)
    local function targetY(pt, refY)
        if pt and pt.Y > 20 then return pt.Y end
        return (refY or 0) - 3.0
    end

    -- gerak: teleport / tween (pengganti jalan kaki di script asli)
    local function travel(destPos)
        local char = LP.Character
        if not char then return false end
        local rp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not rp or not hum or hum.Health <= 0 then return false end
        pcall(function() if hum.Sit then hum.Sit = false end end)

        local saved = {}
        for _, p in ipairs(char:GetDescendants()) do
            if p:IsA("BasePart") then
                saved[p] = p.CanCollide
                p.CanCollide = false
            end
        end
        local wasAnchored = rp.Anchored
        rp.Anchored = true

        local ok = pcall(function()
            if shared.mode == "instant" then
                rp.CFrame = CFrame.new(destPos)
            else
                local dist = (destPos - rp.Position).Magnitude
                local spd = math.max(30, shared.speed)
                local dur = math.clamp(dist / spd, 0.2, 12)
                local tw = TweenService:Create(rp,
                    TweenInfo.new(dur, Enum.EasingStyle.Linear),
                    { CFrame = CFrame.new(destPos) })
                tw:Play()
                tw.Completed:Wait()
            end
        end)

        task.wait()
        pcall(function() rp.AssemblyLinearVelocity = Vector3.zero end)
        rp.Anchored = wasAnchored
        for p, v in pairs(saved) do
            if p and p.Parent then p.CanCollide = v end
        end
        return ok
    end

    local function retryOffset(i)
        local idx = (i % #BOB_Y) + 1
        return Vector3.new(
            (math.random() * 2 - 1) * 0.5,
            BOB_Y[idx],
            (math.random() * 2 - 1) * 0.5)
    end

    function Delivery.start()
        if not JobRequest then
            status("JobRequest tidak ada")
            return
        end
        if tick() - guide.lastStart < 4 then return end
        guide.lastStart = tick()
        status("Mulai shift Delivery...")
        D.claiming = true
        invokeJob("TeleportToWork", "Delivery", true)
        task.wait(1.2)
        invokeJob("ClockIn", "Delivery", true)
        guide.lastSeen = tick()
        guide.lastProgress = tick()
        guide.inShift = true
        queue = {}
        guide.target = nil
        guide.done = false
        guide.isReload = false
        guide.isDepot = false
        depotPos = nil
        retryCount = 0
        holdUntil = 0
        ignoreShiftEndedUntil = tick() + 4

        status("Claim shift... " .. tostring(D.claimDelay) .. "s")
        task.wait(D.claimDelay)
        D.claiming = false
    end

    function Delivery.stop()
        if ending then return end
        ending = true
        status("ClockOut...")
        invokeJob("ClockOut", nil, true)
        task.wait(0.5)
        guide.inShift = false
        guide.target = nil
        guide.done = false
        guide.isReload = false
        guide.isDepot = false
        depotPos = nil
        retryCount = 0
        D.claiming = false
        ending = false
    end

    -- Dipanggil dari JobEvent
    function Delivery.onEvent(data)
        if type(data) ~= "table" then return end
        local t = data.Type

        if t == "Guide" and data.Target then
            local lbl = data.Label or ""
            local low = string.lower(lbl)
            local tgt = data.Target
            local isReload = string.find(low, "reload", 1, true) ~= nil
            local isDepot = false
            if not isReload then
                if depotPos and (tgt - depotPos).Magnitude <= 12 then
                    isDepot = true
                elseif string.find(low, "parcel co", 1, true) then
                    isDepot = true
                end
            end
            queue[#queue + 1] = {
                target = tgt, label = lbl,
                isReload = isReload, isDepot = isDepot,
            }
            guide.lastSeen = tick()
            guide.lastProgress = tick()
            if guide.target == nil and tick() >= holdUntil then
                popNext()
            end

        elseif t == "DeliveryRoute" then
            if data.Depot then depotPos = data.Depot end
            guide.lastProgress = tick()

        elseif t == "Delivered" then
            guide.done = true
            guide.lastProgress = tick()
            holdUntil = tick() + D.postDelay
            status("OK Terkirim (" .. tostring(data.Grade) .. ")")

        elseif t == "ShiftStarted" then
            guide.inShift = true
            guide.lastProgress = tick()
            if not D.claiming then status("Shift aktif") end

        elseif t == "ShiftEnded" then
            if tick() < ignoreShiftEndedUntil then return end
            guide.inShift = false
            guide.target = nil
            guide.done = false
            local s = data.Summary or {}
            status("Shift berakhir - " .. tostring(s.JobName or "Delivery"))
        end
    end

    -- Satu putaran kerja. Dipanggil dari loop utama hub.
    function Delivery.step()
        if not D.enabled or D.claiming then return false end
        if tick() < holdUntil then return false end

        if guide.done or guide.target == nil then
            popNext()
        end
        if not guide.target or guide.done then return false end

        -- Retry OFF: satu kali jalan saja, lalu tunggu sinyal server
        -- (Delivered / atribut shift). Jangan teleport ulang terus-menerus.
        if guide.attempted and not D.retryOn then
            return false
        end

        local g = guide.gen
        local tgt = guide.target
        local char = LP.Character
        local rp = char and char:FindFirstChild("HumanoidRootPart")
        local refY = rp and rp.Position.Y or 0

        local off
        if guide.isDepot then
            off = Vector3.new(
                (math.random() * 2 - 1) * D.reloadNudge,
                BOB_Y[(retryCount % #BOB_Y) + 1],
                (math.random() * 2 - 1) * D.reloadNudge)
        else
            off = retryOffset(retryCount)
        end

        local pos = Vector3.new(tgt.X, targetY(tgt, refY) + D.baseY, tgt.Z) + off
        if retryCount == 0 then
            pos = Vector3.new(tgt.X, targetY(tgt, refY) + D.baseY, tgt.Z)
        end

        travel(pos)
        guide.attempted = true

        -- Aturan jarak dari modul asli: <= 3 stud (datar) = sudah di titik.
        -- Ini juga yang menolong titik depot yang sering meleset sedikit.
        local pp = char and char:FindFirstChild("HumanoidRootPart")
        local flatD = math.huge
        if pp then
            flatD = Vector2.new(pp.Position.X - tgt.X, pp.Position.Z - tgt.Z).Magnitude
        end
        if flatD <= 3 then
            guide.atPoint = true
        end

        -- "Sampai" menurut server: tasks/earnings berubah, ATAU rute
        -- resmi (WorkGuide.Snapshot) mengganti target.
        local arrived = false
        if guide.tasks0 and shiftTasks() > guide.tasks0 then arrived = true end
        if guide.earn0 and shiftEarnings() > guide.earn0 then arrived = true end
        -- titik depot: catatan shift berubah dan menyebut parcel
        if not arrived then
            local note = shiftNote()
            if note ~= guide.note0
               and string.find(string.lower(note), "parcel", 1, true) then
                arrived = true
            end
        end
        if not arrived then
            local snap = snapshot()
            if snap and typeof(snap.Target) == "Vector3"
               and (snap.Target - tgt).Magnitude > 3 then
                arrived = true
            end
        end
        if arrived then
            guide.done = true
            guide.lastProgress = tick()
        end

        -- Retry: kalau belum terdeteksi sampai, ulangi lagi setelah jeda.
        -- retryOn OFF -> sekali coba, lalu tunggu sinyal Delivered dari server.
        -- Termasuk titik depot: semuanya ikut retry (tidak ada pengecualian).
        if guide.done or guide.gen ~= g or not D.enabled then
            retryCount = 0
            return true
        end

        if guide.atPoint then
            -- sudah di titik tapi server belum menganggap sampai:
            -- tunggu sebentar sebelum geser lagi.
            task.wait(0.12)
        end

        if D.retryOn then
            local w = math.max(0.01, D.retryInterval)
            local t0 = tick()
            while D.enabled and guide.gen == g and not guide.done
                  and (tick() - t0) < w do
                task.wait(0.02)
            end
            retryCount = retryCount + 1
        end
        return true
    end

    function Delivery.isRunning()
        return guide.inShift and D.enabled
    end

    function Delivery.lastProgress()
        return guide.lastProgress
    end

    function Delivery.cfg() return D end
end

-- ============================================================
-- [3] MISC: FPS BOOST v2
--   Tahap (berurutan, tiap tahap satu jenis beban):
--     1) efek & cahaya : particle, beam, trail, decal, lampu,
--                        Sky / Atmosphere / Clouds, efek post-processing
--     2) material      : semua part jadi Plastic, tekstur dibuang,
--                        SurfaceAppearance dihapus, MeshPart tanpa tekstur
--     3) dekorasi      : part tanpa tabrakan disembunyikan
--     4) terrain       : dekorasi terrain & langit dibersihkan
--     5) aksesori karakter
--   Setelah itu SCAN LOOP ringan jalan terus selama toggle ON, supaya
--   objek yang baru muncul / muncul lagi setelah re-render ikut kena.
--   Tidak pernah menolak: dinyalakan ulang kapan saja selalu jalan.
--   Part yang bisa ditabrak (lantai/jalan/dinding) TIDAK disembunyikan
--   agar karakter tetap jalan dan raycast market/delivery tidak rusak.
-- ============================================================
local Boost = {}
-- AntiLag dideklarasikan setelah Boost, tapi Boost.stop() perlu memanggilnya.
-- Forward declaration supaya referensinya valid (bukan nil).
local AntiLag
do
    local BOOST_CHUNK = 200
    local SCAN_EVERY = 1.5         -- detik antar scan
    local SCAN_BUDGET = 2500       -- maks objek baru diproses per scan
    local running = false
    local loopThread = nil
    local known = setmetatable({}, { __mode = "k" })   -- sudah diproses

    local function inCharacter(o)
        for _, plr in ipairs(Players:GetPlayers()) do
            local c = plr.Character
            if c and o:IsDescendantOf(c) then return true end
        end
        return false
    end

    local EFFECT_CLASSES = {
        ParticleEmitter = true, Smoke = true, Fire = true, Sparkles = true,
        Beam = true, Trail = true, PointLight = true, SpotLight = true,
        SurfaceLight = true, Decal = true, Texture = true,
        Sky = true, Atmosphere = true, Clouds = true,
        BlurEffect = true, BloomEffect = true, SunRaysEffect = true,
        DepthOfFieldEffect = true, ColorCorrectionEffect = true,
        Highlight = true, SelectionBox = true, SelectionSphere = true,
    }

    local function killFx(o)
        local cls = o.ClassName
        if not EFFECT_CLASSES[cls] then return end
        if cls == "Decal" or cls == "Texture" then
            pcall(function() o.Transparency = 1 end)
        elseif cls == "SelectionBox" or cls == "SelectionSphere" then
            pcall(function() o.Visible = false end)
        elseif cls == "Sky" then
            pcall(function()
                o.SkyboxBk = "rbxasset://textures/sky/sky512_bk.tex"
                o.SkyboxDn = "rbxasset://textures/sky/sky512_dn.tex"
                o.SkyboxFt = "rbxasset://textures/sky/sky512_ft.tex"
                o.SkyboxLf = "rbxasset://textures/sky/sky512_lf.tex"
                o.SkyboxRt = "rbxasset://textures/sky/sky512_rt.tex"
                o.SkyboxUp = "rbxasset://textures/sky/sky512_up.tex"
                o.StarCount = 0
                o.SunAngularSize = 0
                o.MoonAngularSize = 0
                o.CelestialBodiesShown = false
            end)
        elseif cls == "Atmosphere" then
            pcall(function() o.Density = 0; o.Haze = 0 end)
        elseif cls == "Clouds" then
            pcall(function() o.Enabled = false; o.Cover = 0; o.Density = 0 end)
        else
            pcall(function() o.Enabled = false end)
        end
    end

    local function flatten(o, keepLook)
        if o:IsA("BasePart") then
            pcall(function()
                o.Material = Enum.Material.Plastic
                o.Reflectance = 0
                o.CastShadow = false
            end)
            if o:IsA("MeshPart") and not keepLook then
                pcall(function() o.TextureID = "" end)
            end
            pcall(function()
                local sa = o:FindFirstChildOfClass("SurfaceAppearance")
                if sa then sa:Destroy() end
            end)
        elseif o.ClassName == "SpecialMesh" then
            pcall(function() o.TextureId = "" end)
        end
    end

    -- Nama model/objek yang dipakai job & skill. Objek ini TIDAK boleh
    -- dihilangkan/di-transparankan, karena dipakai raycast/interaksi.
    local KEEP_WORDS = {
        "easel", "fridge", "refrigerator", "stove", "range", "oven", "counter",
        "sink", "toilet", "shower", "bed", "sofa", "chair", "stool", "seat",
        "computer", "bookcase", "bookshelf", "piano", "guitar", "drum", "violin",
        "easel", "gym", "yogamat", "pans", "slots", "orders", "beds", "wraps",
        "till", "florist", "diner", "market", "spill", "cart", "mop", "bucket",
        "fish", "fishing", "water", "pier", "bakery", "clerk", "register",
        "parcel", "depot", "door", "stairs", "ladder", "floor", "wall",
    }

    local function isKept(o)
        local name = string.lower(tostring(o.Name))
        for _, w in ipairs(KEEP_WORDS) do
            if string.find(name, w, 1, true) then return true end
        end
        -- part di dalam model penting juga ikut disimpan
        local p = o.Parent
        local depth = 0
        while p and depth < 4 do
            local pn = string.lower(tostring(p.Name))
            for _, w in ipairs(KEEP_WORDS) do
                if string.find(pn, w, 1, true) then return true end
            end
            p = p.Parent
            depth = depth + 1
        end
        return false
    end

    -- Sembunyikan HANYA secara visual (invisible), tidak dihapus dan
    -- tidak mematikan CanCollide, supaya job/skill tetap bisa memakai
    -- objeknya.
    local function vanish(o)
        if not o:IsA("BasePart") then return end
        if inCharacter(o) then return end
        if o.CanCollide then return end          -- pijakan tetap terlihat
        if isKept(o) then return end             -- objek penting tetap terlihat
        pcall(function()
            if o.Transparency < 1 then o.Transparency = 1 end
            o.CastShadow = false
        end)
    end

    -- satu objek: tahap efek + material (sekali saja)
    local function boostOne(o)
        if known[o] then return false end
        known[o] = true
        local keep = o:IsA("BasePart") and isKept(o) or false
        killFx(o)
        flatten(o, keep)
        vanish(o)
        return true
    end

    local function boostLighting()
        local L = game:GetService("Lighting")
        pcall(function()
            L.GlobalShadows = false
            L.ShadowSoftness = 0
            L.Brightness = 1
            L.EnvironmentDiffuseScale = 0
            L.EnvironmentSpecularScale = 0
            L.Ambient = Color3.fromRGB(120, 120, 120)
            L.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
            L.FogEnd = 100000
        end)
    end

    -- Terrain: dekorasi & efek air dimatikan (bukan Part).
    -- Voxel TIDAK dihapus permanen: fitur fishing butuh air, dan ClearRegion
    -- tidak bisa dikembalikan. Jadi cukup dekorasi/ombak yang dimatikan.
    local function stripTerrain()
        local ok, terr = pcall(function()
            return workspace:FindFirstChildOfClass("Terrain")
        end)
        if not ok or not terr then return end
        pcall(function()
            terr.Decoration = false
            terr.WaterWaveSize = 0
            terr.WaterWaveSpeed = 0
            terr.WaterReflectance = 0
        end)
    end

    local function stripAccessories()
        for _, plr in ipairs(Players:GetPlayers()) do
            local char = plr.Character
            if char then
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then pcall(function() hum:RemoveAccessories() end) end
                for _, c in ipairs(char:GetChildren()) do
                    if c:IsA("Accessory") or c:IsA("Hat") then
                        pcall(function() c:Destroy() end)
                    end
                end
            end
        end
    end

    -- Satu kali saja: boost dijalankan saat toggle ON, lalu selesai.
    -- Tidak ada scan loop / listener yang berjalan terus - itu yang
    -- membuat game freeze dan job (delivery/market) ikut berhenti.
    local function startLoop() end
    local function stopLoop() end

    function Boost.run(onStatus)
        local function say(s) if onStatus then pcall(onStatus, s) end end
        shared.boostOn = true
        startLoop()

        if running then
            say("BOOST: sudah aktif, scan loop tetap jalan")
            return
        end
        -- permintaan: JANGAN menolak saat dipanggil ulang. Kalau sudah
        -- pernah di-boost, tetap jalankan tahap penuh (objek baru ikut).
        running = true

        say("BOOST 1/5: efek & cahaya")
        known = setmetatable({}, { __mode = "k" })
        boostLighting()
        local all = {}
        pcall(function() all = workspace:GetDescendants() end)
        pcall(function()
            local L = game:GetService("Lighting")
            for _, d in ipairs(L:GetDescendants()) do all[#all + 1] = d end
        end)
        local total = #all
        task.wait()

        for i = 1, total do
            boostOne(all[i])
            if i % BOOST_CHUNK == 0 then
                say(string.format("BOOST 1/5 %d / %d", i, total))
                task.wait()
            end
        end

        say("BOOST 2/5: menyamakan material")
        for i = 1, total do
            flatten(all[i])
            if i % BOOST_CHUNK == 0 then
                say(string.format("BOOST 2/5 %d / %d", i, total))
                task.wait()
            end
        end

        say("BOOST 3/5: terrain & langit")
        pcall(stripTerrain)

        say("BOOST 4/5: aksesori karakter")
        pcall(stripAccessories)

        shared.boosted = true
        running = false
        say("BOOST 5/5: selesai - scan loop aktif")
    end

    function Boost.stop()
        shared.boostOn = false
        stopLoop()
        -- Anti Lag (kalau masih ON) ambil alih blok tekstur/mesh sendiri
        if shared.antiLag and AntiLag and AntiLag.onBoostStopped then
            pcall(AntiLag.onBoostStopped)
        end
    end
end

-- ============================================================
-- ANTI-AFK
-- Sumber: roburbia_mod_core.obf.luau (deobfuscated)
--   Idled -> pulse VirtualUser (klik kanan di kamera) + keepalive
--   berkala, supaya Roblox tidak menendang karena idle 20 menit.
-- ============================================================
local AntiAFK = {}
do
    local enabled = false
    local conn = nil
    local lastPulse = 0
    local gen = 0

    local function pulse()
        if not enabled then return end
        local now = os.clock()
        if now - lastPulse < 1.5 then return end
        lastPulse = now
        pcall(function()
            local vu = game:GetService("VirtualUser")
            local cam = workspace.CurrentCamera
            local cf = (cam and cam.CFrame) or CFrame.new()
            vu:CaptureController()
            vu:ClickButton2(Vector2.new())
            task.spawn(function()
                pcall(function()
                    vu:Button2Down(Vector2.new(0, 0), cf)
                    task.wait(0.05)
                    vu:Button2Up(Vector2.new(0, 0), cf)
                end)
            end)
        end)
    end

    function AntiAFK.setOn(on)
        enabled = on and true or false
        shared.antiAfk = enabled
        if conn then pcall(function() conn:Disconnect() end); conn = nil end
        if not enabled then return end
        conn = LP.Idled:Connect(function() pulse() end)
        pulse()
        gen = gen + 1
        local myGen = gen
        task.spawn(function()
            while enabled and myGen == gen do
                task.wait(60)
                if enabled and myGen == gen then pulse() end
            end
        end)
    end

end

-- ============================================================
-- CAM LOCK: kamera dikunci di satu titik (langit, menghadap bawah)
-- seperti freecam, tapi tidak ikut gerakan avatar.
-- ============================================================
local CamLock = {}
do
    local active = false
    local saved = nil          -- { camType, cf, subject, target }

    -- titik kunci ditentukan SEKALI saat cam lock dinyalakan,
    -- lalu tidak pernah berubah walau avatar berjalan/teleport.
    local lockedCF = nil

    local function apply()
        local cam = workspace.CurrentCamera
        if not cam or not lockedCF then return end
        pcall(function()
            cam.CameraType = Enum.CameraType.Scriptable
            cam.CFrame = lockedCF
        end)
    end

    local function saveCam()
        if saved then return end
        local cam = workspace.CurrentCamera
        if not cam then return end
        local ok, st = pcall(function()
            return { camType = cam.CameraType, cf = cam.CFrame,
                     subject = cam.CameraSubject }
        end)
        if ok then saved = st end
    end

    -- Tinggi kamera di atas titik tengah map.
    -- Tujuannya: kamera tetap (tidak ikut avatar), jadi area yang di-stream
    -- tetap area yang sama walau avatar berpindah jauh (delivery/paint dll).
    -- Kalau terlalu dekat, area di sekitar avatar keluar dari jangkauan
    -- kamera -> unrender -> render ulang saat avatar balik = berat.
    local CAM_HEIGHT = 2400

    -- Titik tengah map dihitung SEKALI lalu di-cache.
    -- Diambil dari bounding box model level atas Workspace (World,
    -- GramaEstacoes, dst). Model level atas jumlahnya sedikit, jadi murah.
    -- Kalau gagal, pakai posisi karakter sebagai titik tengah.
    local mapCenter = nil

    local function computeMapCenter()
        if mapCenter then return mapCenter end

        local minX, minY, minZ = math.huge, math.huge, math.huge
        local maxX, maxY, maxZ = -math.huge, -math.huge, -math.huge
        local found = false

        local ok, kids = pcall(function() return workspace:GetChildren() end)
        if ok and kids then
            for _, c in ipairs(kids) do
                if c:IsA("Model") then
                    local ok2, cf, size = pcall(function() return c:GetBoundingBox() end)
                    if ok2 and cf and size and size.Magnitude > 0 then
                        local half = size / 2
                        local p = cf.Position
                        minX = math.min(minX, p.X - half.X)
                        maxX = math.max(maxX, p.X + half.X)
                        minY = math.min(minY, p.Y - half.Y)
                        maxY = math.max(maxY, p.Y + half.Y)
                        minZ = math.min(minZ, p.Z - half.Z)
                        maxZ = math.max(maxZ, p.Z + half.Z)
                        found = true
                    end
                end
            end
        end

        if found and minX < math.huge then
            mapCenter = Vector3.new((minX + maxX) / 2, (minY + maxY) / 2,
                                    (minZ + maxZ) / 2)
        else
            local ch = LP.Character
            local root = ch and ch:FindFirstChild("HumanoidRootPart")
            mapCenter = root and root.Position or Vector3.new(0, 0, 0)
        end
        return mapCenter
    end

    local function makeLockedCF()
        local c = computeMapCenter()
        -- Jauh di atas titik tengah map, menghadap lurus ke bawah.
        local pos = Vector3.new(c.X, c.Y + CAM_HEIGHT, c.Z)
        local target = Vector3.new(c.X, c.Y, c.Z)
        return CFrame.lookAt(pos, target)
    end

    local conn = nil
    function CamLock.setOn(on)
        if on == active then return end
        active = on
        shared.camLock = on
        if on then
            saveCam()
            lockedCF = makeLockedCF()
            apply()
            -- kunci tiap frame: kamera tetap di titik walau avatar bergerak
            if not conn then
                conn = RunService.RenderStepped:Connect(function()
                    if active then apply() end
                end)
            end
        else
            if conn then
                pcall(function() conn:Disconnect() end)
                conn = nil
            end
            if saved then
                local cam = workspace.CurrentCamera
                if cam then
                    pcall(function()
                        cam.CameraType = saved.camType
                        cam.CFrame = saved.cf
                        cam.CameraSubject = saved.subject
                    end)
                end
                saved = nil
            end
            lockedCF = nil
        end
    end

    function CamLock.isOn() return active end
end
-- ============================================================
-- [3g] ANTI LAG
--   Berdasarkan hasil scan lapangan (laporlag.txt):
--     TEX  4357 unik / 94.960 instance   <-- beban terbesar
--     MESH 11.584 unik / 37.823 instance
--     SOUND 144 unik / 1.040 instance
--     ANIM  28 unik / 240 instance
--   Yang membunuh FPS adalah TEKSTUR + MESH (WallPaint saja
--   ~43.000 instance, SurfaceAppearance ribuan), bukan animasi.
--   Karena itu tekstur/mesh diblok dulu; animasi opsional.
--
--   Cara kerja:
--     - SWEEP awal bertahap (tidak freeze) saat toggle dinyalakan
--     - DescendantAdded: objek baru LANGSUNG diproses, jadi saat
--       teleport delivery / pindah area, asset baru ikut diblok
--     - LOOP PENJAGA tiap beberapa detik sebagai jaring pengaman
--     - OFF: semua nilai asli dikembalikan
--
--   Yang TIDAK disentuh: CanCollide, atribut job, remote, Humanoid,
--   Animator:LoadAnimation, objek job penting (KEEP_WORDS), dan
--   part yang bisa ditabrak (lantai/jalan/dinding).
-- ============================================================
AntiLag = {}
do
    local AL = {
        on = false,
        tex = true,
        mesh = true,
        sound = true,
        anim = false,       -- default OFF (lihat catatan di UI)
    }

    -- tabel simpanan pakai weak-key: objek yang di-stream keluar tidak
    -- menahan memori saat Anti Lag menyala lama.
    local saved = {
        decal = setmetatable({}, { __mode = "k" }),
        surface = setmetatable({}, { __mode = "k" }),
        meshPart = setmetatable({}, { __mode = "k" }),
        specialMesh = setmetatable({}, { __mode = "k" }),
        sound = setmetatable({}, { __mode = "k" }),
    }
    local connAdded = nil
    local guardThread = nil
    local handled = setmetatable({}, { __mode = "k" })
    -- daftar objek yang sudah diblok, untuk re-apply berkala (cursor).
    -- weak value: objek yang di-stream keluar tidak menahan memori.
    local touched = setmetatable({}, { __mode = "v" })
    local tcount = 0
    local cursor = 0
    local stats = { tex = 0, mesh = 0, sound = 0, anim = 0 }

    local function log(s)
        if AntiLag.onStatus then pcall(AntiLag.onStatus, s) end
    end

    local function inCharacter(o)
        local ch = LP.Character
        if not ch then return false end
        local ok, res = pcall(function() return o:IsDescendantOf(ch) end)
        return ok and res
    end

    -- Nama objek yang dipakai job & skill: jangan dihilangkan.
    local KEEP_WORDS = {
        "easel", "fridge", "refrigerator", "stove", "range", "oven", "counter",
        "sink", "toilet", "shower", "bed", "sofa", "chair", "stool", "seat",
        "computer", "bookcase", "bookshelf", "piano", "guitar", "drum", "violin",
        "gym", "yogamat", "pans", "slots", "orders", "beds", "wraps",
        "till", "florist", "diner", "market", "spill", "cart", "mop", "bucket",
        "fish", "fishing", "water", "pier", "bakery", "clerk", "register",
        "parcel", "depot", "door", "stairs", "ladder", "floor", "wall",
    }

    local function isKept(o)
        local function hit(inst)
            if not inst then return false end
            local n = inst.Name
            if n == nil then return false end
            n = string.lower(tostring(n))
            for _, w in ipairs(KEEP_WORDS) do
                if string.find(n, w, 1, true) then return true end
            end
            return false
        end
        if hit(o) then return true end
        local p, depth = o.Parent, 0
        while p and depth < 3 do
            if hit(p) then return true end
            p, depth = p.Parent, depth + 1
        end
        return false
    end

    -- ---------- TEXTURE ----------
    local function killTexture(o)
        local cls = o.ClassName
        if cls == "Decal" or cls == "Texture" then
            if handled[o] then return end
            handled[o] = true
            local ok, tr = pcall(function() return o.Transparency end)
            saved.decal[o] = ok and tr or 0
            pcall(function() o.Transparency = 1 end)
            stats.tex = stats.tex + 1
        elseif cls == "SurfaceAppearance" then
            -- tidak punya Transparency: kosongkan map-nya (simpan asli)
            if handled[o] then return end
            handled[o] = true
            local rec = {}
            for _, p in ipairs({ "ColorMap", "NormalMap", "RoughnessMap",
                                 "MetalnessMap", "EmissiveMaskContent" }) do
                local ok, v = pcall(function() return o[p] end)
                if ok then rec[p] = v end
            end
            saved.surface[o] = rec
            pcall(function()
                o.ColorMap = ""
                o.NormalMap = ""
                o.RoughnessMap = ""
                o.MetalnessMap = ""
            end)
            stats.tex = stats.tex + 1
        end
    end

    -- ---------- MESH ----------
    local function killMesh(o)
        if o:IsA("MeshPart") then
            if inCharacter(o) then return end
            if handled[o] then return end
            if o.CanCollide then return end       -- lantai/jalan tetap terlihat
            if isKept(o) then return end          -- objek job tetap terlihat
            handled[o] = true
            local rec = {}
            local ok1, tr = pcall(function() return o.Transparency end)
            rec.tr = ok1 and tr or 0
            local ok2, tx = pcall(function() return o.TextureID end)
            rec.tex = ok2 and tx or ""
            local ok3, sh = pcall(function() return o.CastShadow end)
            rec.shadow = ok3 and sh or true
            saved.meshPart[o] = rec
            pcall(function()
                o.TextureID = ""
                o.Transparency = 1
                o.CastShadow = false
            end)
            -- buang SurfaceAppearance anaknya juga (map berat)
            local sa = o:FindFirstChildOfClass("SurfaceAppearance")
            if sa then pcall(killTexture, sa) end
            stats.mesh = stats.mesh + 1
        elseif o.ClassName == "SpecialMesh" then
            if isKept(o) then return end
            if handled[o] then return end
            local parent = o.Parent
            if parent and parent:IsA("BasePart") and parent.CanCollide then return end
            handled[o] = true
            local ok, sc = pcall(function() return o.Scale end)
            saved.specialMesh[o] = (ok and sc) or Vector3.new(1, 1, 1)
            pcall(function() o.Scale = Vector3.new(0.001, 0.001, 0.001) end)
            stats.mesh = stats.mesh + 1
        end
    end

    -- ---------- SOUND ----------
    -- Dimasukkan ke SoundGroup volume 0 (lihat muteOne). SoundId TIDAK
    -- dihapus: game sering mengisi ulang SoundId pada instance yang sama,
    -- jadi menghapusnya tidak berpengaruh dan justru merusak restore.
    local muteOne   -- forward declaration (didefinisikan di bagian AUDIO)

    local function killSound(o)
        if not o:IsA("Sound") then return end
        if handled[o] then return end
        handled[o] = true
        local okV, vol = pcall(function() return o.Volume end)
        saved.sound[o] = { vol = (okV and vol) or 1 }
        muteOne(o)
        stats.sound = stats.sound + 1
    end

    -- ---------- ANIM ----------
    -- Dua lapis:
    --   1) script "Animate" karakter dimatikan (idle/walk/run berhenti)
    --   2) SEMUA Animator (karakter, NPC, objek game) dipasangi
    --      AnimationPlayed -> track langsung di-Stop(0). Ini menangkap
    --      animasi custom game: ambil shift, lempar paket, dll.
    -- LoadAnimation tidak disentuh: job/skills tetap bisa minta animasi,
    -- hasilnya cuma tidak bergerak.
    local savedAnimScripts = {}
    local animWatch = setmetatable({}, { __mode = "k" })   -- Animator -> koneksi
    local animConnPlr = nil

    local function stopTracks(anim)
        local ok, tracks = pcall(function() return anim:GetPlayingAnimationTracks() end)
        if not ok or not tracks then return end
        for _, tr in ipairs(tracks) do
            pcall(function() tr:Stop(0) end)
            stats.anim = stats.anim + 1
        end
    end

    local function trackAll(anim)
        pcall(stopTracks, anim)
        if animWatch[anim] then return end
        local ok, c = pcall(function()
            return anim.AnimationPlayed:Connect(function(track)
                if AL.on and AL.anim then pcall(function() track:Stop(0) end) end
            end)
        end)
        if ok then animWatch[anim] = c end
    end

    local function unwatchAll()
        for _, c in pairs(animWatch) do pcall(function() c:Disconnect() end) end
        animWatch = setmetatable({}, { __mode = "k" })
    end

    -- sapu Animator di satu instance + seluruh turunannya
    local function sweepAnimators(root)
        if not root then return end
        if root:IsA("Animator") then trackAll(root) end
        local ok, list = pcall(function() return root:GetDescendants() end)
        if not ok or not list then return end
        for _, d in ipairs(list) do
            if d:IsA("Animator") then trackAll(d) end
        end
    end

    local function animOn()
        for _, plr in ipairs(Players:GetPlayers()) do
            local ch = plr.Character
            if ch then
                for _, sc in ipairs(ch:GetChildren()) do
                    if sc:IsA("BaseScript") and sc.Name == "Animate" and sc.Enabled then
                        savedAnimScripts[sc] = true
                        pcall(function() sc.Enabled = false end)
                    end
                end
                sweepAnimators(ch)
            end
        end
        -- Animator di workspace (NPC / objek game) TIDAK disapu di sini:
        -- workspace:GetDescendants() = 90.000+ objek. Animator baru di
        -- workspace otomatis tertangkap lewat antrian DescendantAdded.
        if not animConnPlr then
            animConnPlr = Players.PlayerAdded:Connect(function(plr)
                plr.CharacterAdded:Connect(function(ch)
                    if not (AL.on and AL.anim) then return end
                    task.wait(0.4)
                    if not (AL.on and AL.anim) then return end
                    for _, sc in ipairs(ch:GetChildren()) do
                        if sc:IsA("BaseScript") and sc.Name == "Animate" then
                            savedAnimScripts[sc] = true
                            pcall(function() sc.Enabled = false end)
                        end
                    end
                    sweepAnimators(ch)
                end)
            end)
        end
    end

    local function animOff()
        for sc in pairs(savedAnimScripts) do
            pcall(function() if sc and sc.Parent then sc.Enabled = true end end)
        end
        savedAnimScripts = {}
        unwatchAll()
        if animConnPlr then
            pcall(function() animConnPlr:Disconnect() end)
            animConnPlr = nil
        end
    end

    -- ---------- AUDIO ----------
    -- SoundId="" saja TIDAK cukup: game mengisi ulang SoundId pada instance
    -- sound yang dipakai ulang, jadi suara tombol/koin/kirim paket kembali.
    -- Solusi tahan: semua Sound dimasukkan ke SoundGroup yang volume-nya 0.
    -- Hasilnya tidak ada audio sama sekali, tanpa menyentuh SoundId, dan
    -- objek yang dipakai ulang tetap diam.
    local muteGroup = nil
    local savedGroups = setmetatable({}, { __mode = "k" })

    local function ensureMuteGroup()
        if muteGroup and muteGroup.Parent then return muteGroup end
        local ss = game:GetService("SoundService")
        local g = ss:FindFirstChild("ZHX_Mute")
        if not g then
            g = Instance.new("SoundGroup")
            g.Name = "ZHX_Mute"
            pcall(function() g.Volume = 0 end)
            g.Parent = ss
        end
        pcall(function() g.Volume = 0 end)
        muteGroup = g
        return g
    end

    muteOne = function(o)
        if not o:IsA("Sound") then return end
        local g = ensureMuteGroup()
        if not g then return end
        if savedGroups[o] == nil then
            local ok, cur = pcall(function() return o.SoundGroup end)
            savedGroups[o] = ok and cur or false
        end
        pcall(function()
            if o.SoundGroup ~= g then o.SoundGroup = g end
            if o.Playing then o.Playing = false end
            if o.Volume > 0 then o.Volume = 0 end
        end)
    end

    local function unmuteAll()
        for o, prev in pairs(savedGroups) do
            pcall(function()
                if o and o.Parent then
                    o.SoundGroup = (prev ~= false and prev) or nil
                end
            end)
        end
        savedGroups = setmetatable({}, { __mode = "k" })
        if muteGroup then
            pcall(function() muteGroup:Destroy() end)
            muteGroup = nil
        end
        -- juga kembalikan volume sound yang tadi dipaksa 0
        for o, rec in pairs(saved.sound) do
            pcall(function()
                if o and o.Parent then o.Volume = rec.vol end
            end)
        end
    end

    -- watchdog audio: TANPA GetDescendants. Hanya menyentuh Sound yang
    -- sudah tercatat di savedGroups (weak key, jadi tidak menahan memori).
    local audioThread = nil
    local function startAudioWatch()
        if audioThread then return end
        audioThread = task.spawn(function()
            while AL.on and AL.sound do
                task.wait(0.8)
                if not (AL.on and AL.sound) then break end
                pcall(function()
                    for o in pairs(savedGroups) do
                        if o and o.Parent and o.Playing then muteOne(o) end
                    end
                end)
            end
            audioThread = nil
        end)
    end


    -- skipVisual: dipakai HANYA saat sapuan awal ketika FPS Boost sudah
    -- menyapu seluruh map. Tanpa ini, anti lag mengulang 94.000 objek yang
    -- sudah dibersihkan Boost - itu yang membuat dua fitur ini saling
    -- menambah beban saat dinyalakan bersama.
    -- Objek BARU tetap diproses penuh: Boost cuma sekali jalan, jadi
    -- objek yang muncul belakangan justru Anti Lag yang menanganinya.
    local function process(o, skipVisual)
        local was = handled[o]
        if AL.tex and not skipVisual then killTexture(o) end
        if AL.mesh and not skipVisual then killMesh(o) end
        if AL.sound then killSound(o) end
        if AL.anim and o:IsA("Animator") then trackAll(o) end
        if not was and handled[o] then
            tcount = tcount + 1
            touched[tcount] = o
        end
    end

    -- ---------- SWEEP bertahap ----------
    local function sweep(list, onStatus, tag, skipVisual)
        local total = #list
        for i = 1, total do
            pcall(process, list[i], skipVisual)
            if i % 400 == 0 then
                if onStatus then
                    pcall(onStatus, string.format("Anti Lag %s: %d / %d", tag or "",
                        i, total))
                end
                task.wait()
            end
        end
    end

    local function allTargets()
        local out = {}
        local ok, ws = pcall(function() return workspace:GetDescendants() end)
        if ok and ws then
            for i = 1, #ws do out[#out + 1] = ws[i] end
        end
        pcall(function()
            local ss = game:GetService("SoundService"):GetDescendants()
            for i = 1, #ss do out[#out + 1] = ss[i] end
        end)
        pcall(function()
            local pg = LP.PlayerGui:GetDescendants()
            for i = 1, #pg do out[#pg + 1] = pg[i] end
        end)
        pcall(function()
            local L = game:GetService("Lighting"):GetDescendants()
            for i = 1, #L do out[#L + 1] = L[i] end
        end)
        return out
    end

    -- ---------- LOOP PENJAGA ----------
    -- Tidak memakai workspace:GetDescendants() berulang: pola itu yang
    -- dulu membekukan game. Cukup re-apply properti ke objek yang sudah
    -- tercatat (rotating cursor), plus DescendantAdded untuk objek baru.
    local function reapply(o)
        local cls = o.ClassName
        if cls == "Decal" or cls == "Texture" then
            pcall(function() if o.Transparency < 1 then o.Transparency = 1 end end)
        elseif cls == "SurfaceAppearance" then
            pcall(function()
                if o.ColorMap ~= "" then o.ColorMap = "" end
                if o.NormalMap ~= "" then o.NormalMap = "" end
                if o.RoughnessMap ~= "" then o.RoughnessMap = "" end
                if o.MetalnessMap ~= "" then o.MetalnessMap = "" end
            end)
        elseif cls == "MeshPart" then
            pcall(function()
                if o.TextureID ~= "" then o.TextureID = "" end
                if o.Transparency < 1 then o.Transparency = 1 end
            end)
        elseif cls == "SpecialMesh" then
            pcall(function()
                local s = o.Scale
                if s.X > 0.01 then o.Scale = Vector3.new(0.001, 0.001, 0.001) end
            end)
        elseif o:IsA("Sound") then
            -- jangan sentuh SoundId: cukup pastikan tetap di mute group
            pcall(muteOne, o)
        elseif cls == "Animator" and AL.anim then
            trackAll(o)
        end
    end

    -- ---------- ANTRIAN objek baru ----------
    -- Satu antrian + satu worker. Tidak membuat thread per objek: saat
    -- delivery teleport, ribuan objek muncul sekaligus dan task.defer per
    -- objek justru menambah beban.
    local queue = {}
    local qhead, qtail = 1, 0
    local worker = nil

    local function enqueue(o)
        qtail = qtail + 1
        queue[qtail] = o
    end

    local function drain()
        while AL.on do
            if qhead > qtail then
                task.wait(0.15)
            else
                local stop = qhead + 200
                if stop > qtail then stop = qtail end
                for i = qhead, stop do
                    local o = queue[i]
                    if o then pcall(process, o) end
                    queue[i] = nil
                end
                qhead = stop + 1
                if qhead > qtail then qhead, qtail = 1, 0 end
                task.wait()
            end
        end
        queue, qhead, qtail = {}, 1, 0
        worker = nil
    end

    local function startWatch(onStatus)
        if not connAdded then
            -- handler hanya masuk antrian: tanpa pcall/process di dalam event
            connAdded = game.DescendantAdded:Connect(function(o)
                if AL.on then enqueue(o) end
            end)
        end
        if not worker then worker = task.spawn(drain) end
        if guardThread then return end
        -- Laju dijaga SENGAJA rendah: ~150 properti per detik. Kalau dibuat
        -- agresif (ribuan per detik), fitur ini jadi lebih berat daripada
        -- tidak dipakai. Objek yang benar-benar baru sudah ditangani
        -- DescendantAdded; loop ini hanya jaring pengaman.
        guardThread = task.spawn(function()
            local lastReport = 0
            while AL.on do
                task.wait(0.8)
                if not AL.on then break end
                local n = tcount
                if n > 0 then
                    local stop = cursor + 120
                    if stop > n then stop = n end
                    for i = cursor + 1, stop do
                        local o = touched[i]
                        if o and o.Parent then pcall(reapply, o) end
                    end
                    cursor = (stop >= n) and 0 or stop
                end
                local t = os.clock()
                if onStatus and (t - lastReport) >= 3 then
                    lastReport = t
                    pcall(onStatus, string.format(
                        "Anti Lag ON · tex %d · mesh %d · sound %d",
                        stats.tex, stats.mesh, stats.sound))
                end
            end
            guardThread = nil
        end)
    end

    local function stopWatch()
        if connAdded then
            pcall(function() connAdded:Disconnect() end)
            connAdded = nil
        end
    end

    -- ---------- RESTORE ----------
    -- keepVisual = true saat FPS Boost masih ON: visual JANGAN dikembalikan,
    -- karena kalau dikembalikan berarti FPS Boost ikut dibatalkan.
    local function restoreAll(keepVisual)
        if not keepVisual then
            for o, tr in pairs(saved.decal) do
                pcall(function()
                    if o and o.Parent then o.Transparency = tr end
                end)
            end

            for o, rec in pairs(saved.surface) do
                pcall(function()
                    if o and o.Parent then
                        for p, v in pairs(rec) do
                            pcall(function() o[p] = v end)
                        end
                    end
                end)
            end

            for o, rec in pairs(saved.meshPart) do
                pcall(function()
                    if o and o.Parent then
                        o.TextureID = rec.tex
                        o.Transparency = rec.tr
                        o.CastShadow = rec.shadow
                    end
                end)
            end

            for o, sc in pairs(saved.specialMesh) do
                pcall(function()
                    if o and o.Parent then o.Scale = sc end
                end)
            end
        end
        saved.decal = setmetatable({}, { __mode = "k" })
        saved.surface = setmetatable({}, { __mode = "k" })
        saved.meshPart = setmetatable({}, { __mode = "k" })
        saved.specialMesh = setmetatable({}, { __mode = "k" })

        -- audio selalu dikembalikan: FPS Boost tidak menyentuh sound
        pcall(unmuteAll)
        saved.sound = setmetatable({}, { __mode = "k" })

        handled = setmetatable({}, { __mode = "k" })
        touched = setmetatable({}, { __mode = "v" })
        tcount, cursor = 0, 0
        stats.tex, stats.mesh, stats.sound, stats.anim = 0, 0, 0, 0
    end

    -- ---------- PUBLIC ----------
    function AntiLag.setOn(on, onStatus)
        on = on and true or false
        if on == AL.on then return end
        AL.on = on
        shared.antiLag = on
        if on then
            log("Anti Lag ON: memblok asset...")
            if AL.anim then pcall(animOn) end
            if AL.sound then pcall(startAudioWatch) end
            task.spawn(function()
                -- Boost sudah menyapu visual seluruh map: lewati tekstur/mesh
                -- di sapuan awal supaya tidak mengerjakan 94.000 objek dua kali.
                local skipVisual = shared.boostOn == true
                sweep(allTargets(), onStatus, "scan", skipVisual)
                startWatch(onStatus)
                if onStatus then
                    pcall(onStatus, string.format(
                        "Anti Lag ON · tex %d · mesh %d · sound %d%s",
                        stats.tex, stats.mesh, stats.sound,
                        skipVisual and " (visual: FPS Boost)" or ""))
                end
            end)
        else
            stopWatch()
            pcall(animOff)
            local keepVisual = shared.boostOn == true
            restoreAll(keepVisual)
            log(keepVisual and "Anti Lag OFF (visual tetap: FPS Boost ON)"
                or "Anti Lag OFF: visual dikembalikan")
            if onStatus then pcall(onStatus, "Anti Lag OFF") end
        end
    end

    function AntiLag.cfg() return AL end
    function AntiLag.stats() return stats end
    function AntiLag.isOn() return AL.on end

    -- Dipanggil FPS Boost saat dimatikan: kalau Anti Lag masih ON, dia
    -- sekarang harus mengambil alih blok tekstur/mesh sendiri.
    function AntiLag.onBoostStopped()
        if not AL.on then return end
        task.spawn(function()
            sweep(allTargets(), nil, "ambil alih", false)
        end)
    end

    function AntiLag.setAnim(on)
        on = on and true or false
        if on == AL.anim then return end
        AL.anim = on
        if not AL.on then return end
        if on then
            task.spawn(function() pcall(animOn) end)
        else
            pcall(animOff)
        end
    end
end




-- ============================================================
-- [2] PART: AUTO MARKET v5.7
-- Sumber logika: roburbia_mod_market.obf.luau (deobfuscated)
--   - Spill: ReplicatedStorage.MarketJob.State.Spills
--     atribut X, Z, Count, Clean (bitmask), Kind, Urgent
--   - mask scrub = komplemen dari Clean (tidak ditebak)
--   - Squirt hanya bila MarketConfig.Kinds[kind].Sticky
--   - Remote: ReplicatedStorage.MarketJob.Remote
--   - Y selalu raycast ke lantai (tidak pernah ke langit)
-- ============================================================
local Market = {}
do
    local M = {
        enabled = false,
        claimDelay = 2.5,      -- jeda setelah claim shift (detik)
        delayPerSpot = 0,
        settle = 0.12,
        squirtWait = 0.3,
        baseY = 3.0,
        flyWait = false,
        flyHeight = 120,
        autoCart = true,
        stickyKinds = {
            ["Tomato sauce"] = true,
            ["Cleanup call"] = true,
        },
    }
    local state = {
        shifted = false,
        claiming = false,
        taskDone = 0,
        skip = {},
        spillCleaned = 0,
        cartDocked = 0,
        sky = false,
        parkBack = nil,
    }
    local FLOOR_Y = 349.2
    local mcfg = nil

    local function status(s)
        Market.status = s
        logLine("MARKET", s)
    end
    Market.status = "Siap"

    local function myPos()
        local r = LP.Character and LP.Character:FindFirstChild("HumanoidRootPart")
        if not r then return Vector3.new(0, 0, 0) end
        return r.Position
    end

    -- raycast lantai: Y tidak pernah ditebak
    local rcParams = RaycastParams.new()
    pcall(function() rcParams.FilterType = Enum.RaycastFilterType.Exclude end)
    pcall(function()
        if rcParams.FilterType ~= Enum.RaycastFilterType.Exclude then
            rcParams.FilterType = Enum.RaycastFilterType.Blacklist
        end
    end)
    rcParams.IgnoreWater = true

    local function groundAt(x, z, fromY)
        local ch = LP.Character
        pcall(function()
            rcParams.FilterDescendantsInstances = ch and { ch } or {}
        end)
        local top = (type(fromY) == "number") and fromY or 0
        local ok, res = pcall(function()
            return workspace:Raycast(Vector3.new(x, top, z), Vector3.new(0, -120, 0), rcParams)
        end)
        if ok and res then return res.Position.Y end
        return nil
    end

    local function snapY(dest, refY)
        local startAt = dest.Y
        if type(refY) == "number" then startAt = math.min(dest.Y, refY) end
        local gy = groundAt(dest.X, dest.Z, startAt + 6)
        if gy then return Vector3.new(dest.X, gy + M.baseY, dest.Z) end
        if type(refY) == "number" then return Vector3.new(dest.X, refY, dest.Z) end
        return dest
    end

    local function goTo(dest)
        local char = LP.Character
        if not char then return false end
        local rp = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not rp or not hum or hum.Health <= 0 then return false end
        pcall(function() if hum.Sit then hum.Sit = false end end)

        dest = snapY(dest, rp.Position.Y)
        if shared.mode == "tween" then
            local d = (dest - rp.Position).Magnitude
            local t = math.clamp(d / math.max(20, shared.speed), 0.05, 2.5)
            local tw = TweenService:Create(rp, TweenInfo.new(t, Enum.EasingStyle.Linear),
                { CFrame = CFrame.new(dest) })
            pcall(function() tw:Play() end)
            pcall(function() tw.Completed:Wait() end)
            return true
        end
        pcall(function() rp.CFrame = CFrame.new(dest) end)
        return true
    end

    local function waitLanded(maxT)
        local char = LP.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local t0 = tick()
        while tick() - t0 < (maxT or 0.6) do
            if hum and hum.FloorMaterial ~= Enum.Material.Air then break end
            task.wait(0.02)
        end
        task.wait(M.settle)
    end

    -- Fly Wait
    local function anchorChar(on)
        local ch = LP.Character
        local rp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not rp then return end
        pcall(function() rp.Anchored = on end)
        local hum = ch:FindFirstChildOfClass("Humanoid")
        if hum then pcall(function() hum.PlatformStand = on end) end
    end

    local function parkInSky()
        local ch = LP.Character
        local rp = ch and ch:FindFirstChild("HumanoidRootPart")
        if not rp or state.sky then return false end
        state.parkBack = rp.Position
        local dest = Vector3.new(rp.Position.X, FLOOR_Y + M.flyHeight, rp.Position.Z)
        if shared.mode == "tween" then
            local tw = TweenService:Create(rp, TweenInfo.new(0.6, Enum.EasingStyle.Linear),
                { CFrame = CFrame.new(dest) })
            pcall(function() tw:Play() end)
            pcall(function() tw.Completed:Wait() end)
        else
            pcall(function() rp.CFrame = CFrame.new(dest) end)
        end
        anchorChar(true)
        state.sky = true
        return true
    end

    local function leaveSky()
        if not state.sky then return end
        local ch = LP.Character
        local rp = ch and ch:FindFirstChild("HumanoidRootPart")
        if rp and state.parkBack then
            pcall(function() rp.CFrame = CFrame.new(snapY(state.parkBack, nil)) end)
        end
        anchorChar(false)
        state.sky = false
        state.parkBack = nil
    end

    safe(function()
        LP.CharacterAdded:Connect(function() state.sky = false end)
    end, "market respawn")

    local MarketRemote = findRemote("Remote", "MarketJob")
    local ActiveRemote = findRemote("Active", "EconomySystem")

    local function serverNow()
        local ok, t = pcall(function() return workspace:GetServerTimeNow() end)
        if ok and type(t) == "number" then return t end
        return os.clock()
    end

    local function fActive()
        if ActiveRemote then pcall(function() ActiveRemote:FireServer() end) end
    end
    local function fSquirt(pos)
        if MarketRemote then
            pcall(function() MarketRemote:FireServer("Squirt", serverNow(), pos) end)
        end
    end
    local function fToolMop(bucketCF)
        if MarketRemote then
            pcall(function() MarketRemote:FireServer("Tool", "Mop", serverNow(), bucketCF) end)
        end
    end
    local function fToolCarry()
        if MarketRemote then
            pcall(function() MarketRemote:FireServer("Tool", "Carry", serverNow(), nil) end)
        end
    end
    local function fScrub(id, mask)
        if MarketRemote then
            pcall(function() MarketRemote:FireServer("Scrub", id, mask) end)
        end
    end
    local function fGrab(model)
        if MarketRemote then
            pcall(function() MarketRemote:FireServer("Grab", model) end)
        end
    end
    local function fDock()
        if MarketRemote then pcall(function() MarketRemote:FireServer("Dock") end) end
    end
    local function fRelease()
        if MarketRemote then pcall(function() MarketRemote:FireServer("Release") end) end
    end

    local function marketConfig()
        if mcfg ~= nil then return mcfg or nil end
        local ok, mod = pcall(function()
            local mj = RS:FindFirstChild("MarketJob")
            if not mj then return nil end
            local mc = mj:FindFirstChild("MarketConfig")
            if not mc then return nil end
            local okR, m = pcall(require, mc)
            if okR and type(m) == "table" then return m end
            return nil
        end)
        if ok and type(mod) == "table" then mcfg = mod; return mod end
        mcfg = false
        return nil
    end

    local function toWorld(x, z)
        local m = marketConfig()
        if m and type(m.World) == "function" then
            local y = (type(m.FloorY) == "number") and m.FloorY or 0
            local ok, v = pcall(m.World, x, z, y)
            if ok and typeof(v) == "Vector3" then
                return Vector3.new(v.X, FLOOR_Y, v.Z)
            end
        end
        return Vector3.new(x, FLOOR_Y, z)
    end

    local function toLocal(vec)
        local m = marketConfig()
        if m and type(m.Local) == "function" then
            local ok, v = pcall(m.Local, vec)
            if ok and typeof(v) == "Vector3" then return v end
        end
        return vec
    end

    local function attrNum(inst, name, def)
        local ok, v = pcall(function() return inst:GetAttribute(name) end)
        if ok and type(v) == "number" then return v end
        return def
    end

    local function spillFolder()
        local ok, f = pcall(function()
            local mj = RS:FindFirstChild("MarketJob")
            local st = mj and mj:FindFirstChild("State")
            return st and st:FindFirstChild("Spills")
        end)
        if ok then return f end
        return nil
    end

    local function visualSpillPos(idNum)
        if not idNum then return nil end
        local props = workspace:FindFirstChild("MarketJobProps")
        local folder = props and props:FindFirstChild("Spills")
        if not folder then return nil end
        local want = "spill_" .. tostring(idNum)
        for _, m in ipairs(folder:GetChildren()) do
            if string.lower(m.Name) == want then
                local pud = m:FindFirstChild("Puddle")
                if pud and pud:IsA("BasePart") then return pud.Position end
                local ok, piv = pcall(function() return m:GetPivot().Position end)
                if ok then return piv end
            end
        end
        return nil
    end

    local function listSpills()
        local folder = spillFolder()
        if not folder then return {} end
        local me = myPos()
        local meLoc = toLocal(me)
        local out = {}
        for _, m in ipairs(folder:GetChildren()) do
            local x = attrNum(m, "X", nil)
            local z = attrNum(m, "Z", nil)
            if x and z then
                local count = math.clamp(math.floor(attrNum(m, "Count", 6)), 1, 20)
                local clean = math.floor(attrNum(m, "Clean", 0))
                local fullMask = math.floor(2 ^ count) - 1
                local untilT = state.skip[m]
                if clean < fullMask and (not untilT or tick() > untilT) then
                    if untilT then state.skip[m] = nil end
                    local p = toWorld(x, z)
                    local idNum = tonumber(m.Name)
                    if not idNum then
                        local okN, num = pcall(function()
                            return string.match(m.Name, "(%d+)")
                        end)
                        if okN and num then idNum = tonumber(num) end
                    end
                    local mcNow = marketConfig()
                    local mcOk = mcNow and type(mcNow.World) == "function"
                    if not mcOk then
                        local vp = visualSpillPos(idNum)
                        if vp then p = vp end
                    end
                    local kind = "Water"
                    pcall(function()
                        local k = m:GetAttribute("Kind")
                        if k then kind = tostring(k) end
                    end)
                    local urgent = false
                    pcall(function() urgent = m:GetAttribute("Urgent") ~= nil end)
                    local dLocal = Vector2.new(meLoc.X - x, meLoc.Z - z).Magnitude
                    local dWorld = Vector2.new(me.X - p.X, me.Z - p.Z).Magnitude
                    local dUse = dWorld
                    if mcOk and dLocal > 0 and dLocal < 200 then dUse = dLocal end
                    out[#out + 1] = {
                        model = m, pos = p, d = dUse, id = idNum,
                        count = count, clean = clean, fullMask = fullMask,
                        kind = kind, urgent = urgent,
                    }
                end
            end
        end
        table.sort(out, function(a, b)
            if a.urgent ~= b.urgent then return a.urgent end
            return a.d < b.d
        end)
        return out
    end

    local function marketRoot()
        local w = workspace:FindFirstChild("World")
        local dt = w and w:FindFirstChild("Downtown")
        local a = dt and dt:FindFirstChild("BlockA")
        return a and a:FindFirstChild("MainStreetMarket")
    end

    local function cartDockPos()
        local mk = marketRoot()
        local lot = mk and mk:FindFirstChild("ParkingLot")
        local corral = lot and lot:FindFirstChild("CartCorral")
        local dock = corral and corral:FindFirstChild("CartDock")
        if dock and dock:IsA("BasePart") then return dock.Position end
        if corral then
            local ok, piv = pcall(function() return corral:GetPivot().Position end)
            if ok then return piv end
        end
        return nil
    end

    local function cartPool()
        local mk = marketRoot()
        if not mk then return {} end
        local pool = {}
        local lot = mk:FindFirstChild("ParkingLot")
        if lot then
            for _, c in ipairs(lot:GetChildren()) do
                local ok, st = pcall(function() return c:GetAttribute("CartState") end)
                if ok and st ~= nil then pool[#pool + 1] = c end
            end
        end
        if #pool == 0 then
            for _, c in ipairs(mk:GetDescendants()) do
                local ok, st = pcall(function() return c:GetAttribute("CartState") end)
                if ok and st ~= nil then pool[#pool + 1] = c end
            end
        end
        return pool
    end

    local function strayCarts()
        local me = myPos()
        local out = {}
        for _, o in ipairs(cartPool()) do
            if o and o.Parent then
                local okS, st = pcall(function() return o:GetAttribute("CartState") end)
                local okP, pusher = pcall(function() return o:GetAttribute("CartPusher") end)
                if okS and st == "Stray" and not pusher then
                    local ok, piv = pcall(function() return o:GetPivot().Position end)
                    if ok then
                        local untilT = state.skip[o]
                        if not untilT or tick() > untilT then
                            if untilT then state.skip[o] = nil end
                            out[#out + 1] = {
                                model = o, pos = piv,
                                d = Vector2.new(me.X - piv.X, me.Z - piv.Z).Magnitude,
                            }
                        end
                    end
                end
            end
        end
        table.sort(out, function(a, b) return a.d < b.d end)
        return out
    end

    local function findHeldCart()
        for _, o in ipairs(cartPool()) do
            if o and o.Parent then
                local okS, st = pcall(function() return o:GetAttribute("CartState") end)
                local okP, pusher = pcall(function() return o:GetAttribute("CartPusher") end)
                if okS and st == "Train" and okP and pusher == LP.UserId then
                    return o
                end
            end
        end
        return nil
    end

    local function toolState()
        local ch = LP.Character
        if not ch then return nil, nil end
        local ok, t = pcall(function() return ch:GetAttribute("MarketTool") end)
        local okB, b = pcall(function() return ch:GetAttribute("MarketBucket") end)
        return (ok and t) or nil, (okB and b) or nil
    end

    local function ensureMop()
        local ch = LP.Character
        if not ch then return false end
        local t, bucket = toolState()
        if t == "Mop" then return true end
        local okAt, at = pcall(function() return ch:GetAttribute("MarketToolAt") end)
        if okAt and type(at) == "number" then
            local w = 0.82 - (serverNow() - at)
            if w > 0 and w < 2 then task.wait(w) end
        end
        local root = ch:FindFirstChild("HumanoidRootPart")
        local cf = bucket
        if typeof(cf) ~= "CFrame" then
            local base = root and root.Position or Vector3.new(0, 0, 0)
            cf = CFrame.new(base + Vector3.new(1, -2.5, 0))
            pcall(function() ch:SetAttribute("MarketBucket", cf) end)
        end
        local now = serverNow()
        pcall(function() ch:SetAttribute("MarketToolAt", now) end)
        pcall(function() ch:SetAttribute("MarketTool", "Mop") end)
        fToolMop(cf)
        task.wait(0.18)
        return select(1, toolState()) == "Mop"
    end

    local function ensureCarry()
        local ch = LP.Character
        if not ch then return false end
        for attempt = 1, 2 do
            local t, bucket = toolState()
            if t == "Carry" and bucket == nil then return true end
            local okAt, at = pcall(function() return ch:GetAttribute("MarketToolAt") end)
            if okAt and type(at) == "number" then
                local w = 0.85 - (serverNow() - at)
                if w > 0 and w < 2 then task.wait(w) end
            end
            if attempt == 2 and typeof(bucket) == "CFrame" then
                local bp = bucket.Position
                local me = myPos()
                if Vector2.new(me.X - bp.X, me.Z - bp.Z).Magnitude > 3.5 then
                    goTo(bp)
                    waitLanded(0.4)
                end
            end
            local now = serverNow()
            pcall(function() ch:SetAttribute("MarketBucket", nil) end)
            pcall(function() ch:SetAttribute("MarketToolAt", now) end)
            pcall(function() ch:SetAttribute("MarketTool", "Carry") end)
            fToolCarry()
            task.wait(0.38)
            if select(1, toolState()) == "Carry" then return true end
            task.wait(0.85)
        end
        return select(1, toolState()) == "Carry"
    end

    local function maskFromClean(clean, count)
        local mask = 0
        for bit = 1, count do
            if math.floor(clean / (2 ^ (bit - 1))) % 2 == 0 then
                mask = mask + (2 ^ (bit - 1))
            end
        end
        return mask
    end

    local function isSticky(kind)
        local m = marketConfig()
        if m and type(m.Kinds) == "table" then
            local k = m.Kinds[kind]
            if type(k) == "table" and k.Sticky ~= nil then
                return k.Sticky == true
            end
        end
        return M.stickyKinds[kind] == true
    end

    local function doSpill(sp)
        if not sp.id then return false end
        goTo(sp.pos)
        waitLanded()

        if not ensureMop() then
            status("gagal pasang mop")
            return false
        end
        if isSticky(sp.kind) then
            fSquirt(sp.pos)
            task.wait(M.squirtWait)
        end

        local earnBefore = 0
        pcall(function() earnBefore = tonumber(LP:GetAttribute("JobShiftEarnings")) or 0 end)

        local pass = 1
        while pass <= 5 and M.enabled do
            if not sp.model.Parent then break end
            local cleanNow = math.floor(attrNum(sp.model, "Clean", 0))
            if cleanNow >= sp.fullMask then break end
            local mask = maskFromClean(cleanNow, sp.count)
            if mask <= 0 then break end
            fScrub(sp.id, mask)
            status("pel " .. tostring(sp.id) .. " mask " .. tostring(mask) ..
                " (" .. pass .. ")")
            task.wait(0.45)
            pass = pass + 1
        end

        local cleanEnd = sp.fullMask
        if sp.model.Parent then
            cleanEnd = math.floor(attrNum(sp.model, "Clean", 0))
        end
        local earnAfter = 0
        pcall(function() earnAfter = tonumber(LP:GetAttribute("JobShiftEarnings")) or 0 end)

        ensureCarry()

        if cleanEnd >= sp.fullMask or earnAfter > earnBefore then
            state.spillCleaned = state.spillCleaned + 1
            status("OK pel " .. tostring(sp.id) .. " " .. cleanEnd .. "/" .. sp.fullMask)
            return true
        end
        status("pel " .. tostring(sp.id) .. " gagal")
        return false
    end

    local function dockHeldCart()
        if not findHeldCart() then return true end
        local dock = cartDockPos()
        if not dock then
            status("cart: dock tidak ada")
            fRelease()
            return false
        end
        local earnBefore = 0
        pcall(function() earnBefore = tonumber(LP:GetAttribute("JobShiftEarnings")) or 0 end)

        goTo(dock)
        waitLanded()
        fDock()
        task.wait(0.6)

        local earnAfter = 0
        pcall(function() earnAfter = tonumber(LP:GetAttribute("JobShiftEarnings")) or 0 end)
        if (not findHeldCart()) or earnAfter > earnBefore then
            state.cartDocked = state.cartDocked + 1
            status("cart OK")
            return true
        end
        fRelease()
        task.wait(0.35)
        status("cart gagal(dock)")
        return false
    end

    local function doCart(cart)
        if not MarketRemote then return false end
        if not ensureCarry() then
            status("cart: gagal siapkan Carry")
            return false
        end
        goTo(cart.pos)
        waitLanded()
        pcall(function()
            cart.model:SetAttribute("CartPusher", LP.UserId)
            cart.model:SetAttribute("CartIndex", 1)
            cart.model:SetAttribute("CartState", "Train")
        end)
        local ch = LP.Character
        if ch then pcall(function() ch:SetAttribute("MarketTool", "Cart") end) end
        fGrab(cart.model)
        task.wait(0.45)
        if not findHeldCart() then
            status("cart: Grab ditolak")
            return false
        end
        return dockHeldCart()
    end

    local function hudWater()
        local pgui = LP:FindFirstChild("PlayerGui")
        if not pgui then return nil end
        local hud = pgui:FindFirstChild("MarketJobHUD")
        local dock = hud and hud:FindFirstChild("Dock")
        if not dock then return nil end
        for _, o in ipairs(dock:GetDescendants()) do
            if o:IsA("TextLabel") then
                local pct = string.match(tostring(o.Text or ""), "^(%d+)%%$")
                if pct then return tonumber(pct) end
            end
        end
        return nil
    end
    Market.waterPct = hudWater

    local function cycleOnce()
        if not M.enabled or not state.shifted then return false end
        if state.claiming then return false end

        if findHeldCart() then
            dockHeldCart()
            task.wait(0.1)
            return true
        end

        local spills = listSpills()
        local bestSpill = spills[1]
        local bestDist = bestSpill and bestSpill.d or math.huge
        local urgent = bestSpill and bestSpill.urgent or false

        local cart = nil
        if M.autoCart then
            local carts = strayCarts()
            cart = carts[1]
            if cart then
                if not bestSpill then
                    -- pakai cart
                elseif cart.d + 10 < bestDist then
                    -- pakai cart
                elseif urgent then
                    cart = nil
                else
                    cart = nil
                end
            end
        end

        if cart then
            leaveSky()
            local okC = doCart(cart)
            if not okC and cart.model.Parent then
                state.skip[cart.model] = tick() + 3
            end
            if M.delayPerSpot > 0 then task.wait(M.delayPerSpot) end
            return true
        end

        if bestSpill then
            leaveSky()
            local done = doSpill(bestSpill)
            if not done and bestSpill.model.Parent then
                state.skip[bestSpill.model] = tick() + 4
            end
            if M.delayPerSpot > 0 then task.wait(M.delayPerSpot) end
            return true
        end

        if M.flyWait then
            if not state.sky then
                parkInSky()
                status("menunggu di langit")
            end
        else
            leaveSky()
            status("menunggu spill")
        end
        task.wait(0.4)
        return false
    end

    local function invokeJob(cmd, arg, hasArg)
        if not JobRequest then return end
        pcall(function()
            if hasArg then
                if JobRequest:IsA("RemoteFunction") then
                    JobRequest:InvokeServer(cmd, arg)
                else
                    JobRequest:FireServer(cmd, arg)
                end
            else
                if JobRequest:IsA("RemoteFunction") then
                    JobRequest:InvokeServer(cmd)
                else
                    JobRequest:FireServer(cmd)
                end
            end
        end)
    end

    function Market.start()
        if not JobRequest then
            status("JobRequest tidak ada")
            return
        end
        status("Mulai shift Market...")
        state.claiming = true
        invokeJob("TeleportToWork", "Market", true)
        task.wait(0.7)
        invokeJob("ClockIn", "Market", true)
        task.wait(0.4)
        fActive()

        status("Claim shift... " .. tostring(M.claimDelay) .. "s")
        task.wait(M.claimDelay)
        state.claiming = false
        state.shifted = true
        state.taskDone = 0
    end

    function Market.stop()
        status("ClockOut...")
        leaveSky()
        state.claiming = false
        invokeJob("ClockOut", nil, true)
        state.shifted = false
    end

    function Market.onEvent(data)
        if type(data) ~= "table" then return end
        local t = data.Type
        if t == "ShiftStarted" then
            state.shifted = true
            if not state.claiming then status("Shift aktif") end
        elseif t == "ShiftEnded" then
            state.shifted = false
            leaveSky()
            status("Shift berakhir")
        elseif t == "Task" then
            state.taskDone = state.taskDone + 1
        elseif t == "Notice" then
            status("BONUS: " .. tostring(data.Text or ""))
        end
    end

    function Market.step()
        return cycleOnce()
    end

    function Market.cfg() return M end
    function Market.leaveSky() leaveSky() end
end

-- ============================================================
-- [3b] PLAYER v1.2
-- Sumber logika: roburbia_mod_recover.obf.luau (deobfuscated)
--   Auto Recover    : bangun kalau pingsan (SimFainted) / thaw kalau beku
--   Anti-Faint      : tidur dulu kalau Need_Energy rendah
--   Take Care of Me : need dirawat SATU PER SATU sampai target need level,
--                     baru lanjut need berikutnya. Sesi dianggap selesai
--                     kalau semua need yang di-toggle sudah di target.
--   Allow Cash Food : Hunger boleh dibelikan di bakery (default OFF)
--
-- Menghormati fitur job: selama Player bekerja, Auto Delivery / Auto Market
-- dihentikan sementara, lalu dilanjutkan setelah sesi self care selesai.
-- ============================================================
local Player = {}
do
    local P = {
        enabled = false,          -- player module aktif (kalau salah satu on)
        recoverOn = false,        -- Auto Recover
        antiFaintOn = false,      -- Anti-Faint
        selfCareOn = false,       -- Take Care of Myself
        allowCashFood = false,    -- boleh beli makanan bakery saat Hunger
        lowPct = 25,              -- Low need threshold (%)
        targetPct = 90,           -- Target need level (%)
        needs = {                 -- need yang dirawat (self care)
            Hunger = false, Energy = false, Hygiene = false,
            Bladder = false, Fun = false, Comfort = false,
        },
    }

    local st = {
        pendingWake = false,
        pendingUnfreeze = false,
        lastWakeFire = 0,
        lastUnfreezeFire = 0,
        working = false,          -- sedang menjalankan logic player
        selfBusy = false,         -- sesi take care of myself sedang jalan
        skipUntil = {},           -- need yang gagal ditangani: jeda 120s
    }

    -- need yang sedang di-cooldown (gagal ditangani) tidak dihitung
    local function skipped(need)
        local t = st.skipUntil[need]
        if not t then return false end
        if os.clock() < t then return true end
        st.skipUntil[need] = nil
        return false
    end
    local NEEDS_ALL = { "Bladder", "Energy", "Hunger", "Hygiene", "Comfort", "Fun" }

    local function status(s)
        Player.status = s
        logLine("PLAYER", s)
        if Player.onStatus then pcall(Player.onStatus, s) end
    end
    Player.status = "Siap"

    local function ch()
        return LP.Character
    end

    local function root()
        local c = ch()
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function humanoid()
        local c = ch()
        return c and c:FindFirstChildOfClass("Humanoid")
    end

    local function attr(name, def)
        local ok, v = pcall(function() return LP:GetAttribute(name) end)
        if ok and v ~= nil then return v end
        return def
    end

    -- Nilai need dari atribut pemain.
    -- PENTING: kalau atribut BELUM ADA (baru join / belum ter-sync),
    -- kembalikan 100 - BUKAN 0. Dengan 0, semua need terlihat "0%",
    -- self care langsung jalan tanpa alasan, gagal, lalu berhenti dan
    -- menampilkan "selesai". Itu salah satu penyebab bug yang dilaporkan.
    local function needVal(need)
        local ok, v = pcall(function() return LP:GetAttribute("Need_" .. need) end)
        if not ok or v == nil then return 100 end
        return tonumber(v) or 100
    end

    ------------------------------------------------------------
    -- Remotes LifeSystem
    ------------------------------------------------------------
    local function lifeRemotes()
        local ls = RS:FindFirstChild("LifeSystem")
        if not ls then return nil end
        return ls:FindFirstChild("Remotes")
    end

    local function lifeRemote(name)
        local rem = lifeRemotes()
        if not rem then return nil end
        return rem:FindFirstChild(name)
    end

    ------------------------------------------------------------
    -- isFainted / isFrozen  (dari modul asli)
    ------------------------------------------------------------
    function Player.isFainted()
        local c = ch()
        if attr("SimFainted", false) == true then return true end
        if c and c:GetAttribute("FaintActive") == true then return true end
        return false
    end

    function Player.isFrozen()
        return attr("BodyFrozen", false) == true
    end

    function Player.isBlocked()
        return Player.isFainted() or Player.isFrozen()
    end

    ------------------------------------------------------------
    -- AUTO RECOVER  (step: wake / unfreeze)
    ------------------------------------------------------------
    local function wakeStep()
        local c = ch()
        local faint = Player.isFainted()
        if faint then
            local phase = ""
            if c then phase = tostring(c:GetAttribute("FaintPhase") or "") end
            if phase == "Waking" then
                st.pendingWake = true
            elseif os.clock() - st.lastWakeFire >= 1.2 then
                local simSelf = lifeRemote("SimSelfCommand")
                if simSelf then
                    st.lastWakeFire = os.clock()
                    st.pendingWake = true
                    pcall(function() simSelf:FireServer("WakeUp") end)
                end
            end
        elseif st.pendingWake then
            st.pendingWake = false
            status("Bangun dari pingsan")
        end

        local frozen = Player.isFrozen()
        if frozen then
            local thawing = c ~= nil and c:GetAttribute("ColdThawAt") ~= nil
            if thawing then
                st.pendingUnfreeze = true
            elseif os.clock() - st.lastUnfreezeFire >= 1.2 then
                local bt = RS:FindFirstChild("BodyTemp")
                local req = bt and bt:FindFirstChild("Request")
                if req then
                    st.lastUnfreezeFire = os.clock()
                    st.pendingUnfreeze = true
                    pcall(function() req:FireServer("Unfreeze") end)
                end
            end
        elseif st.pendingUnfreeze then
            st.pendingUnfreeze = false
            status("Thaw dari beku")
        end
    end

    ------------------------------------------------------------
    -- Helper: lot sendiri
    ------------------------------------------------------------
    local function ownedLot()
        local builds = workspace:FindFirstChild("PlayerBuilds")
        if not builds then return nil end
        return builds:FindFirstChild("Player_" .. tostring(LP.UserId))
    end

    local function cancelActions()
        local clear = lifeRemote("ClearQueue")
        local cancel = lifeRemote("CancelAction")
        if clear then pcall(function() clear:FireServer() end) end
        if cancel then pcall(function() cancel:FireServer() end) end
    end

    local function goHome()
        local ls = RS:FindFirstChild("LifeSystem")
        if not ls then return false end
        local ret = ls:FindFirstChild("ReturnToClaimedLot")
        if not ret then
            local rem = ls:FindFirstChild("Remotes")
            ret = rem and rem:FindFirstChild("ReturnToClaimedLot")
        end
        if not ret then return false end
        pcall(function()
            if ret:IsA("RemoteFunction") then
                ret:InvokeServer()
            else
                ret:FireServer()
            end
        end)
        local deadline = os.clock() + 8
        while os.clock() < deadline do
            if ownedLot() then return true end
            task.wait(0.4)
        end
        return ownedLot() ~= nil
    end

    ------------------------------------------------------------
    -- Cari spot need di lot sendiri
    ------------------------------------------------------------
    local function findLotSpots(need, fromPos)
        local out = {}
        local lot = ownedLot()
        if lot then
            local build = RS:FindFirstChild("BuildSystem")
            local catalog = build and build:FindFirstChild("Catalog")
            local ok, items = false, nil
            if catalog then
                ok, items = pcall(require, catalog)
            end
            if ok and type(items) == "table" and type(items.Items) == "table" then
                for _, m in ipairs(lot:GetDescendants()) do
                    if m:IsA("Model") then
                        local itemId = m:GetAttribute("ItemId")
                        local buildId = m:GetAttribute("BuildId")
                        if itemId and buildId then
                            local it = items.Items[tostring(itemId)]
                            if type(it) == "table" and type(it.SimInteractions) == "table" then
                                local bestId, bestScore = nil, 0
                                for _, ix in ipairs(it.SimInteractions) do
                                    if type(ix) == "table" and ix.Id then
                                        local cont = type(ix.ContinuousNeeds) == "table"
                                            and tonumber(ix.ContinuousNeeds[need]) or 0
                                        local direct = type(ix.Needs) == "table"
                                            and tonumber(ix.Needs[need]) or 0
                                        local sc = cont > 0 and (cont * 10) or direct
                                        if sc > bestScore then
                                            bestScore = sc
                                            bestId = tostring(ix.Id)
                                        end
                                    end
                                end
                                if bestId then
                                    local part = m:FindFirstChild("InteractionAnchor", true)
                                        or m.PrimaryPart
                                        or m:FindFirstChildWhichIsA("BasePart")
                                    if part then
                                        local d = fromPos
                                            and (part.Position - fromPos).Magnitude or 0
                                        out[#out + 1] = {
                                            model = m, buildId = tostring(buildId),
                                            ixId = bestId, part = part,
                                            pos = part.Position, dist = d,
                                            score = bestScore - d * 0.001,
                                        }
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
        table.sort(out, function(a, b) return a.score > b.score end)
        return out
    end

    ------------------------------------------------------------
    -- Cari fasilitas PUBLIK di kota (bukan lot sendiri).
    -- Diambil dari findPublicNeedSpots di roburbia_mod_recover asli:
    --   Comfort -> PublicSeat (bench/booth), ix "Sit"
    --   Fun     -> PublicSeat/PublicBuild (sandplay, ice rink, dll)
    --   Bladder -> PublicBuild item "PublicRestroom", ix "UseRestroom"
    --   Energy  -> PublicSeat item "BS_Daybed", ix "LoungerNap"
    -- Tanpa ini, lot kosong = tidak ada spot = self care langsung
    -- "selesai" padahal need masih rendah. Itu bug yang dilaporkan.
    ------------------------------------------------------------
    local function publicSpots(need, fromPos)
        local out = {}
        local ok, seats = pcall(function()
            return game:GetService("CollectionService"):GetTagged("PublicSeat")
        end)
        if not ok then seats = {} end
        local ok2, builds = pcall(function()
            return game:GetService("CollectionService"):GetTagged("PublicBuild")
        end)
        if not ok2 then builds = {} end

        local function itemIdOf(inst)
            local v = inst:GetAttribute("ItemId")
            if v == nil and inst.Parent then v = inst.Parent:GetAttribute("ItemId") end
            return v ~= nil and tostring(v) or ""
        end
        local function addSpot(inst, ixId, score, radii)
            local bid = inst:GetAttribute("BuildId")
                or (inst.Parent and inst.Parent:GetAttribute("BuildId"))
            local part = inst:IsA("BasePart") and inst
                or inst:FindFirstChildWhichIsA("BasePart")
            if not bid or not part then return end
            local d = fromPos and (part.Position - fromPos).Magnitude or 0
            out[#out + 1] = {
                model = inst, buildId = tostring(bid), ixId = ixId,
                part = part, pos = part.Position, dist = d,
                radii = radii, public = true,
                score = score - d * 0.02,
            }
        end

        if need == "Comfort" then
            for _, s in ipairs(seats) do
                local id = itemIdOf(s)
                if id ~= "SimPuddle" then
                    local bonus = (id == "DT_ParkBench" or id == "DT_BoothSide"
                        or id == "PK_Bench") and 20 or 0
                    addSpot(s, "Sit", 50 + bonus)
                end
            end
        elseif need == "Fun" then
            local seen = {}
            local function scan(list)
                for _, s in ipairs(list) do
                    local id = itemIdOf(s)
                    local ixId, sc = nil, 50
                    if id == "PK_SandPlay" then ixId, sc = "BuildCastle", 80
                    elseif id == "SN_IceRink" then ixId, sc = "IceSkate", 70
                    elseif id == "PK_Rider" then ixId, sc = "Sit", 60
                    elseif id == "PK_Swing" then ixId, sc = "Sit", 55
                    elseif id == "PK_Seesaw" then ixId, sc = "Sit", 50
                    end
                    if ixId then
                        local bid = s:GetAttribute("BuildId")
                            or (s.Parent and s.Parent:GetAttribute("BuildId"))
                        local key = bid and tostring(bid) or nil
                        if not key or not seen[key] then
                            if key then seen[key] = true end
                            addSpot(s, ixId, sc)
                        end
                    end
                end
            end
            scan(seats)
            scan(builds)
        elseif need == "Bladder" then
            for _, b in ipairs(builds) do
                if itemIdOf(b) == "PublicRestroom" then
                    addSpot(b, "UseRestroom", 90, { 11, 13, 15 })
                end
            end
        elseif need == "Energy" then
            for _, s in ipairs(seats) do
                if itemIdOf(s) == "BS_Daybed" then
                    addSpot(s, "LoungerNap", 80)
                end
            end
        end

        table.sort(out, function(a, b) return a.score > b.score end)
        return out
    end

    -- gabungan: lot sendiri dulu, lalu fasilitas publik
    local function findSpots(need, fromPos)
        local out = findLotSpots(need, fromPos)
        for _, s in ipairs(publicSpots(need, fromPos)) do
            out[#out + 1] = s
        end
        table.sort(out, function(a, b) return a.score > b.score end)
        return out
    end

    ------------------------------------------------------------
    -- Pakai satu spot sampai need MENCAPAI target (bukan ditinggal).
    -- Kalau aksi berhenti tanpa progres, minta ulang (maks 2x).
    ------------------------------------------------------------
    -- Cari titik berdiri yang sah di sekitar fixture (di lantai, tidak
    -- tertutup) - diambil dari fungsi BdVfqacdP di modul recover asli.
    -- Tanpa ini, karakter berdiri di dalam kursi/meja dan aksi makan
    -- tidak pernah benar-benar "sit & eat".
    local function standAround(model, pos, radii)
        local char = ch()
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.FilterDescendantsInstances = { char, model }
        local center = Vector3.new(pos.X, pos.Y + 2.5, pos.Z)
        for _, r in ipairs(radii or { 4.5, 6.5, 8.5 }) do
            for a = 0, 315, 45 do
                local rad = math.rad(a)
                local test = center + Vector3.new(math.cos(rad) * r, 0, math.sin(rad) * r)
                local blocked = workspace:Raycast(test, center - test, params)
                local ground = workspace:Raycast(test + Vector3.new(0, 4, 0),
                    Vector3.new(0, -14, 0), params)
                if not blocked and ground then
                    return Vector3.new(test.X, ground.Position.Y + 3, test.Z)
                end
            end
        end
        return nil
    end

    local function useSpot(need, spot, targetPct)
        local rp = root()
        if not rp or not humanoid() then return false end
        local queue = lifeRemote("QueueInteraction")
        if not queue then return false end

        local target = math.min(99.5, targetPct)
        cancelActions()
        task.wait(0.25)

        -- berdiri di titik sah di sekitar fixture (bukan menembus kursi)
        local stand = standAround(spot.model, spot.pos, spot.radii)
            or (spot.pos + Vector3.new(3, 3, 3))
        Move.slowTo(stand, 55)
        task.wait(0.25)
        pcall(function()
            queue:FireServer({ BuildId = spot.buildId, InteractionId = spot.ixId })
        end)

        local started = os.clock()
        local deadline = started + 120
        local lastVal = needVal(need)
        local lastRise = os.clock()
        local refires = 0
        local acted = false
        while P.selfCareOn and P.enabled and os.clock() < deadline do
            if Player.isBlocked() then break end
            local now = needVal(need)
            if now >= target then break end

            -- Aksi dianggap berjalan kalau SimActionPhase bukan Walking
            -- atau karakter sudah duduk. Kalau tidak, kirim ulang.
            local phase = tostring(attr("SimActionPhase", "") or "")
            local c = ch()
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            local sitting = hum and (hum.Sit or hum.SeatPart ~= nil)
            local walking = phase == "" or string.find(phase, "Walking", 1, true) ~= nil
            if (not walking) or sitting then acted = true end

            if now > lastVal + 0.05 then
                lastVal = now
                lastRise = os.clock()
                acted = true
            elseif os.clock() - started > 3 and not acted and refires < 3 then
                -- aksi tidak pernah mulai (karakter tidak duduk / tidak
                -- sampai): reposisi lalu kirim ulang interaksi
                refires = refires + 1
                local again = standAround(spot.model, spot.pos, spot.radii) or stand
                Move.slowTo(again, 60)
                task.wait(0.25)
                pcall(function()
                    queue:FireServer({ BuildId = spot.buildId, InteractionId = spot.ixId })
                end)
                started = os.clock()
                refires = refires
            elseif os.clock() - lastRise > 8 and refires < 3 then
                refires = refires + 1
                pcall(function()
                    queue:FireServer({ BuildId = spot.buildId, InteractionId = spot.ixId })
                end)
                lastRise = os.clock()
            elseif os.clock() - lastRise > 25 then
                break
            end
            task.wait(0.4)
        end

        cancelActions()
        task.wait(0.3)
        return needVal(need) >= target
    end

    -- Isi makanan yang sedang dipegang / siap di lot
    ------------------------------------------------------------
    local function heldFood()
        local id = LP:GetAttribute("CookingHeldFoodId")
        if id ~= nil and tostring(id) ~= "" then return tostring(id) end
        local c = ch()
        for _, rt in ipairs({ workspace:FindFirstChild("CookingRuntime"), c }) do
            if rt then
                for _, d in ipairs(rt:GetDescendants()) do
                    local fid = d:GetAttribute("CookingFoodId")
                    if fid and d:GetAttribute("CookingKind") == "Meal"
                       and d:GetAttribute("RecipeStage") == "Ready" then
                        local owner = d:GetAttribute("CookingOwnerUserId")
                        if owner == nil or owner == LP.UserId then
                            return tostring(fid)
                        end
                    end
                end
            end
        end
        return nil
    end

    ------------------------------------------------------------
    -- Bakery (Allow Cash Food)
    -- Sumber: roburbia_mod_recover.obf.luau (versi baru)
    --   Urutannya HARUS begini, kalau tidak makanannya tidak dimakan
    --   (muncul "tap to eat" dan Hunger tidak naik):
    --     1) sampai di depan kasir bakery
    --     2) duduk di kursi umum terdekat dengan QueueInteraction
    --        {BuildId=<kursi>, InteractionId="Sit"}
    --     3) tunggu sampai SimActionPhase bukan Walking
    --     4) clear antrean
    --     5) Order("BakeryCakeSlice") lalu ("BakeryCroissant")
    --     6) tunggu makanan di tangan (CookingHeldFoodId / CookingRuntime)
    --     7) EatStanding -> tunggu Hunger naik & CookingBusy selesai
    ------------------------------------------------------------
    ------------------------------------------------------------
    -- Makan dari kulkas rumah (sumber: roburbia_mod_recover, versi lama
    -- yang terobfuskasi sederhana - bagian ini paling lengkap di sana)
    --   siklus: cari kulkas di lot -> OpenRecipes -> pilih resep dengan
    --   Hunger terbesar -> ChooseRecipe -> minigame masak (Auto) ->
    --   tunggu makanan siap di tangan -> Eat
    -- Ini yang dipakai saat Hunger rendah DAN tidak ada makanan siap,
    -- baik Allow Cash Food ON maupun OFF (bakery hanya cadangan).
    ------------------------------------------------------------
    local function recipesHunger()
        local map = {}
        local cs = RS:FindFirstChild("CookingSystem")
        local node = cs and cs:FindFirstChild("Recipes")
        if not node then return map end
        local ok, mod = pcall(require, node)
        if ok and type(mod) == "table" then
            for _, r in ipairs(mod) do
                if type(r) == "table" and r.Id then
                    map[tostring(r.Id)] = tonumber(r.Hunger) or 30
                end
            end
        end
        return map
    end

    local function findFridges(lot)
        local out = {}
        if not lot then return out end
        for _, m in ipairs(lot:GetDescendants()) do
            if m:IsA("Model") and m:GetAttribute("BuildId") then
                local lower = string.lower(m.Name)
                local func = m:GetAttribute("FunctionalRefrigerator") == true
                if func or string.find(lower, "fridge", 1, true) then
                    out[#out + 1] = {
                        model = m,
                        id = tostring(m:GetAttribute("BuildId")),
                        func = func,
                    }
                end
            end
        end
        table.sort(out, function(a, b)
            return (a.func == true) and (b.func ~= true)
        end)
        return out
    end

    -- buka menu resep kulkas, pilih yang Hunger-nya paling besar
    local function pickRecipe(req, fridgeId, hungerMap)
        local cs = RS:FindFirstChild("CookingSystem")
        local menu = cs and cs:FindFirstChild("RecipeMenu")
        local best, done = nil, false
        local conn = req.OnClientEvent:Connect(function(data)
            if type(data) == "table" and data.Event == "Recipes"
               and type(data.Options) == "table" then
                local top = -1
                for _, opt in ipairs(data.Options) do
                    if type(opt) == "table" and opt.Available == true and opt.Id then
                        local id = tostring(opt.Id)
                        local h = hungerMap[id] or 30
                        if h > top then top = h; best = id end
                    end
                end
                done = true
            end
        end)
        pcall(function()
            req:FireServer({ Action = "OpenRecipes", FridgeId = fridgeId })
        end)
        local dl = os.clock() + 2.5
        while not done and os.clock() < dl do task.wait(0.1) end
        pcall(function() conn:Disconnect() end)
        pcall(function()
            if menu then require(menu).Close() end
        end)
        return best
    end

    -- masak sampai makanan siap, lalu makan. true kalau Hunger naik.
    local function eatFromFridge(lot, targetPct)
        local cs = RS:FindFirstChild("CookingSystem")
        local req = cs and cs:FindFirstChild("Request")
        local mg = cs and cs:FindFirstChild("Minigame")
        if not req then return false end

        local target = math.min(99.5, targetPct)
        local hungerMap = recipesHunger()
        local fridges = findFridges(lot)
        if #fridges == 0 then return false end

        local before = needVal("Hunger")

        for _, fr in ipairs(fridges) do
            if needVal("Hunger") >= target then return true end
            if Player.isBlocked() then return false end

            local part = fr.model:FindFirstChildWhichIsA("BasePart")
                or fr.model.PrimaryPart
            if part then
                Move.slowTo(part.Position + Vector3.new(0, 3, 3), 55)
            end

            local recipe = pickRecipe(req, fr.id, hungerMap)
            if recipe then
                status("Self care: masak di kulkas (" .. tostring(recipe) .. ")")
                pcall(function()
                    req:FireServer({ Action = "ChooseRecipe", RecipeId = recipe, FridgeId = fr.id })
                end)

                local food = nil
                local cookingSeen = false
                local cookStart = nil
                local dl = os.clock() + 45
                local lastAuto = 0
                while P.selfCareOn and P.enabled and os.clock() < dl do
                    if Player.isBlocked() then break end
                    local busy = LP:GetAttribute("CookingBusy") == true
                    if busy then cookingSeen = true end

                    local kitchen = ch() and ch():GetAttribute("KitchenAct")
                    if kitchen and kitchen ~= "Fridge" and mg
                       and os.clock() - lastAuto >= 1.0 then
                        lastAuto = os.clock()
                        pcall(function() mg:FireServer("Auto") end)
                    end

                    if not busy then
                        local scanNow = cookingSeen or (os.clock() - lastAuto >= 2.5)
                        food = heldFood()
                        if food then break end
                        if cookingSeen then
                            cookStart = cookStart or os.clock()
                            if os.clock() - cookStart >= 2.5 then break end
                        end
                    end
                    task.wait(0.3)
                end

                if food then
                    status("Self care: makan hasil masak")
                    pcall(function()
                        req:FireServer({ Action = "Eat", FoodId = food })
                    end)
                    local eatDl = os.clock() + 35
                    local rising = false
                    while P.selfCareOn and P.enabled and os.clock() < eatDl do
                        if Player.isBlocked() then break end
                        local now = needVal("Hunger")
                        if now >= target then break end
                        if now > before + 5 then rising = true end
                        local busy = LP:GetAttribute("CookingBusy") == true
                        local phase = tostring(attr("SimActionPhase", "") or "")
                        if rising and not busy and phase == "" then break end
                        task.wait(0.4)
                    end
                    if needVal("Hunger") >= target then return true end
                    if needVal("Hunger") > before + 1 then return true end
                end
            end
        end
        return needVal("Hunger") >= target
    end

    local function bakerySeat(clerkPos)
        local best, bestD = nil, math.huge
        local ok, seats = pcall(function()
            return game:GetService("CollectionService"):GetTagged("PublicSeat")
        end)
        if not ok or type(seats) ~= "table" then return nil end
        for _, s in ipairs(seats) do
            local part = s:IsA("BasePart") and s or s:FindFirstChildWhichIsA("BasePart")
            local bid = s:GetAttribute("BuildId")
                or (s.Parent and s.Parent:GetAttribute("BuildId"))
            if part and bid then
                local d = (part.Position - clerkPos).Magnitude
                if d < bestD then bestD = d; best = { bid = tostring(bid), pos = part.Position } end
            end
        end
        return best
    end

    local function sitForEating(clerkPos)
        local seat = bakerySeat(clerkPos)
        if not seat then return false end
        local queue = lifeRemote("QueueInteraction")
        if not queue then return false end
        pcall(function() LP:RequestStreamAroundAsync(seat.pos) end)

        -- gerak pelan (tween noclip) ke kursi, bukan teleport
        Move.slowTo(seat.pos + Vector3.new(0, 2.5, 0), 55)

        cancelActions()
        task.wait(0.2)
        pcall(function()
            queue:FireServer({ BuildId = seat.bid, InteractionId = "Sit" })
        end)

        local dl = os.clock() + 20
        while P.selfCareOn and os.clock() < dl do
            if Player.isBlocked() then break end
            local phase = tostring(attr("SimActionPhase", "") or "")
            if phase ~= "" and phase ~= "Walking" then
                cancelActions()
                task.wait(0.25)
                return true
            end
            local c = ch()
            local hum = c and c:FindFirstChildOfClass("Humanoid")
            if hum and hum.Sit then return true end
            task.wait(0.3)
        end
        return false
    end

    local function bakeryEat(targetPct)
        local bc = RS:FindFirstChild("BakeryCounter")
        local remotes = bc and bc:FindFirstChild("Remotes")
        local order = remotes and remotes:FindFirstChild("Order")
        local cs = RS:FindFirstChild("CookingSystem")
        local req = cs and cs:FindFirstChild("Request")
        if not order or not req then return false end

        local target = math.min(99.5, targetPct)

        -- kalau makanan sudah di tangan (dari kulkas / sisa), makan dulu
        local held = heldFood()

        if not held then
            local npcs = workspace:FindFirstChild("ShopNPCs")
            local clerk = npcs and npcs:FindFirstChild("BakeryClerk_Register")
            local okPos, clerkPos = pcall(function() return clerk:GetPivot().Position end)
            if not okPos or type(clerkPos) ~= "Vector3" then
                clerkPos = Vector3.new(1224, 350, 3043)
            end

            local rp = root()
            local near = rp and (rp.Position - clerkPos).Magnitude <= 20

            if not near then
                status("Self care: menuju toko roti")
                pcall(function() LP:RequestStreamAroundAsync(clerkPos) end)
                Move.slowTo(clerkPos + Vector3.new(0, 3, 6), 55)
            end

            -- WAJIB duduk dulu: di sinilah minigame makan bakery muncul
            status("Self care: duduk di kursi bakery")
            sitForEating(clerkPos)

            for _, key in ipairs({ "BakeryCakeSlice", "BakeryCroissant" }) do
                if needVal("Hunger") >= target then return true end
                local ok, res = pcall(function() return order:InvokeServer("Order", key) end)
                local accepted = ok and res ~= false
                    and not (type(res) == "table" and res.Ok == false)
                if accepted then
                    local dl = os.clock() + 22
                    while P.selfCareOn and os.clock() < dl do
                        held = heldFood()
                        if held then break end
                        task.wait(0.35)
                    end
                end
                if held then break end
            end

            if not held then
                pcall(function() order:InvokeServer("Cancel") end)
                return needVal("Hunger") >= target
            end
        end

        local function eatWith(action, foodId)
            local before = needVal("Hunger")
            pcall(function()
                req:FireServer({ Action = action, FoodId = foodId })
            end)
            local mg = cs and cs:FindFirstChild("Minigame")
            local until_ = os.clock() + 30
            local rising = false
            while P.selfCareOn and P.enabled and os.clock() < until_ do
                if Player.isBlocked() then break end
                local now = needVal("Hunger")
                if now >= target then break end
                if now > before + 5 then rising = true end
                -- minigame makan (kalau ada) diselesaikan otomatis
                if mg and not rising then
                    pcall(function() mg:FireServer("Auto") end)
                end
                local busy = LP:GetAttribute("CookingBusy") == true
                local phase = tostring(attr("SimActionPhase", "") or "")
                if rising and not busy and phase == "" then break end
                -- berhenti lebih awal kalau makanan sudah tidak di tangan
                if not rising and heldFood() == nil and os.clock() > until_ - 24 then
                    break
                end
                task.wait(0.4)
            end
            return needVal("Hunger") >= target, needVal("Hunger") - before
        end

        status("Self care: makan di bakery (berdiri)")
        local done = eatWith("EatStanding", held)

        -- kalau belum naik: coba duduk lalu pakai aksi Eat (makan duduk)
        if not done then
            local again = heldFood() or held
            if again then
                status("Self care: coba makan sambil duduk")
                local npcs = workspace:FindFirstChild("ShopNPCs")
                local clerk = npcs and npcs:FindFirstChild("BakeryClerk_Register")
                local okPos, clerkPos = pcall(function() return clerk:GetPivot().Position end)
                if not okPos or type(clerkPos) ~= "Vector3" then
                    clerkPos = rp.Position
                end
                sitForEating(clerkPos)
                done = eatWith("Eat", again)
            end
        end
        return done
    end

    ------------------------------------------------------------
    -- Rawat SATU need sampai target. true kalau tercapai.
    ------------------------------------------------------------
    local function careNeed(need)
        local target = math.min(99.5, P.targetPct)
        local tries, used = 0, 0
        -- Nilai awal dicatat: dipakai untuk memutuskan berhasil/tidak
        local startVal = needVal(need)
        while P.selfCareOn and P.enabled and tries < 4 do
            if needVal(need) >= target then return true end
            if Player.isBlocked() then return false end
            tries = tries + 1

            local rp = root()
            if not rp then return false end

            -- Hunger punya urutan sendiri (sama seperti script asli):
            --   1) makanan siap di tangan / CookingRuntime
            --   2) kulkas rumah: masak lalu makan
            --   3) tempat makan di lot (kursi/meja)
            --   4) bakery (hanya kalau Allow Cash Food ON)
            if need == "Hunger" then
                if heldFood() then
                    status("Self care: makan makanan yang ada")
                    local cs = RS:FindFirstChild("CookingSystem")
                    local req = cs and cs:FindFirstChild("Request")
                    if req then
                        pcall(function()
                            req:FireServer({ Action = "Eat", FoodId = heldFood() })
                        end)
                        local dl = os.clock() + 30
                        while P.selfCareOn and os.clock() < dl do
                            if needVal("Hunger") >= target then return true end
                            task.wait(0.4)
                        end
                    end
                end

                if needVal("Hunger") >= target then return true end

                if not ownedLot() then
                    goHome()
                    rp = root()
                end
                local lot = ownedLot()
                if lot and eatFromFridge(lot, target) then return true end

                if needVal("Hunger") >= target then return true end

                local spots = findSpots(need, rp and rp.Position or Vector3.zero)
                if #spots > 0 then
                    used = used % #spots + 1
                    status(string.format("Self care: makan (%d%%) -> %d%%",
                        math.floor(needVal("Hunger")), math.floor(target)))
                    useSpot(need, spots[used], target)
                end

                if needVal("Hunger") >= target then return true end

                if P.allowCashFood then
                    status("Self care: Hunger - beli di bakery")
                    if bakeryEat(target) then return true end
                end

                if needVal("Hunger") < target then
                    if not P.allowCashFood then
                        status("Self care: Hunger - stok makanan kosong (Allow Cash Food OFF)")
                    else
                        status("Self care: Hunger - belum bisa ditangani")
                    end
                    return false
                end
                return true
            end

            -- Cari tempat: lot sendiri + fasilitas publik di kota.
            -- Kalau tidak ada lot sama sekali (belum punya rumah), tetap
            -- bisa memakai fasilitas publik - itu yang dulu hilang.
            local fromPos = rp.Position
            local spots = findSpots(need, fromPos)
            if #spots == 0 and not ownedLot() then
                goHome()
                rp = root()
                spots = findSpots(need, rp and rp.Position or fromPos)
            end

            if #spots > 0 then
                used = used % #spots + 1
                local spot = spots[used]
                status(string.format("Self care: %s (%d%%) -> %d%%%s",
                    need, math.floor(needVal(need)), math.floor(target),
                    spot.public and " [publik]" or ""))
                useSpot(need, spot, target)
            else
                status("Self care: " .. need
                    .. " - tidak ada tempat (lot kosong & fasilitas publik tidak ditemukan)")
                return false
            end

            if needVal(need) >= target then return true end
            -- naik melewati low threshold = sudah tidak butuh, anggap selesai
            if needVal(need) > P.lowPct and needVal(need) > startVal then
                return true
            end
            task.wait(0.3)
        end
        return needVal(need) >= target
            or (needVal(need) > P.lowPct and needVal(need) > startVal)
    end

    ------------------------------------------------------------
    -- Sesi Take Care of Myself
    --   satu need dihabiskan sampai target -> need berikutnya.
    --   Selesai kalau semua need yang di-toggle sudah di atas lowPct
    --   dan yang dikerjakan sudah mencapai target.
    ------------------------------------------------------------
    local function selfCareSession()
        P.working = true
        st.selfBusy = true
        local target = math.min(99.5, P.targetPct)
        local guard = os.clock() + 900

        -- Aturan (sesuai permintaan):
        --   - tiap giliran cek ulang: hanya need yang MASIH di bawah lowPct
        --   - need yang sudah naik di atas lowPct tidak dikerjakan lagi
        --     pada sesi ini (tidak ada penanda "done" permanen)
        --   - sesi baru dianggap selesai kalau TIDAK ADA need ter-toggle
        --     yang masih di bawah lowPct, ATAU semua yang tersisa gagal
        --     ditangani (tidak ada tempat / diblok / cooldown)
        --   Sengaja TIDAK memakai pesan "selesai" kalau masih ada need
        --   rendah yang belum tertangani - itu yang membuat fitur tampak
        --   diam padahal masih butuh kerja.
        local handled = {}          -- need yang sudah dikerjakan sesi ini

        while P.selfCareOn and P.enabled and os.clock() < guard do
            if Player.isBlocked() then
                status("Self care: menunggu pulih (pingsan/beku)")
                task.wait(1)
            else
                -- pilih need terendah yang masih benar-benar butuh
                local pick, pickVal = nil, math.huge
                for _, n in ipairs(NEEDS_ALL) do
                    if P.needs[n] and not skipped(n) and not handled[n] then
                        local v = needVal(n)
                        if v <= P.lowPct and v < target and v < pickVal then
                            pick, pickVal = n, v
                        end
                    end
                end

                if not pick then break end

                status(string.format("Self care: %s (%d%%)",
                    pick, math.floor(needVal(pick))))

                local before = needVal(pick)
                local ok = careNeed(pick)
                local after = needVal(pick)

                -- Tandai sudah dikerjakan pada sesi ini apa pun hasilnya.
                handled[pick] = true

                if ok or after >= target then
                    status(string.format("Self care: %s selesai (%d%%)",
                        pick, math.floor(after)))
                elseif after > before + 0.5 then
                    -- naik tapi belum melewati lowPct: jangan ulang di sesi
                    -- ini, dan beri jeda singkat supaya sesi berikutnya tidak
                    -- langsung mengejar need yang sama tanpa henti.
                    if after <= P.lowPct then
                        st.skipUntil[pick] = os.clock() + 20
                    end
                    status(string.format("Self care: %s naik ke %d%%",
                        pick, math.floor(after)))
                else
                    -- benar-benar tidak ada progres
                    st.skipUntil[pick] = os.clock() + 60
                    status(string.format(
                        "Self care: %s gagal (%d%%), coba need lain",
                        pick, math.floor(after)))
                end
            end
        end

        st.selfBusy = false
        P.working = false

        -- pesan akhir harus jujur: kalau masih ada need rendah yang belum
        -- tertangani, jangan bilang "selesai".
        local left = {}
        for _, n in ipairs(NEEDS_ALL) do
            if P.needs[n] and needVal(n) <= P.lowPct then
                left[#left + 1] = n
            end
        end
        if #left == 0 then
            status("Self care selesai (semua need aman)")
        else
            status("Self care berhenti, belum tertangani: "
                .. table.concat(left, ", "))
        end
    end

    ------------------------------------------------------------
    -- Anti faint: kalau energy rendah, tidur di lot
    ------------------------------------------------------------
    local function needsRest()
        if not P.antiFaintOn then return false end
        if Player.isBlocked() then return false end
        if skipped("Energy") then return false end
        return needVal("Energy") <= P.lowPct
    end

    local function restIfNeeded()
        if not needsRest() then return false end
        local rp = root()
        if not rp then return false end
        local spots = findSpots("Energy", rp.Position)
        if #spots == 0 and not ownedLot() then
            goHome()
            rp = root()
            spots = findSpots("Energy", rp and rp.Position or Vector3.zero)
        end
        if #spots == 0 then
            st.skipUntil["Energy"] = os.clock() + 120
            return false
        end

        local spot = spots[1]
        local queue = lifeRemote("QueueInteraction")
        if not queue then return false end

        status("Anti-Faint: tidur (" .. math.floor(needVal("Energy")) .. "%)")
        P.working = true
        cancelActions()
        task.wait(0.3)
        Move.slowTo(spot.pos + Vector3.new(0, 3.0, 3), 55)
        task.wait(0.25)
        pcall(function()
            queue:FireServer({ BuildId = spot.buildId, InteractionId = spot.ixId })
        end)

        local deadline = os.clock() + 90
        while P.antiFaintOn and os.clock() < deadline do
            if Player.isBlocked() then break end
            local c = ch()
            if c and c:GetAttribute("SleepActive") == true then break end
            if needVal("Energy") > P.lowPct + 5 then break end
            task.wait(0.5)
        end
        P.working = false
        return true
    end

    ------------------------------------------------------------
    -- Apakah Player perlu mengerjakan sesuatu sekarang?
    -- Dipakai loop utama untuk MENAHAN job lebih dulu.
    ------------------------------------------------------------
    function Player.needsAttention()
        if not P.enabled then return false end
        if st.selfBusy then return true end
        if P.recoverOn and Player.isBlocked() then return true end
        if P.antiFaintOn and needsRest() then return true end
        if P.selfCareOn then
            for _, need in ipairs(NEEDS_ALL) do
                if P.needs[need] and needVal(need) <= P.lowPct
                   and not skipped(need) then
                    return true
                end
            end
        end
        return false
    end

    ------------------------------------------------------------
    -- Jalankan pekerjaan Player (blocking). Job sudah ditahan.
    ------------------------------------------------------------
    function Player.step()
        if not P.enabled then return false end
        local did = false

        -- Auto Recover: bangun / thaw (polling cepat)
        if P.recoverOn then
            wakeStep()
            did = true
        end

        -- Anti-Faint: tidur bila energy rendah
        if P.antiFaintOn and needsRest() then
            restIfNeeded()
            did = true
        end

        -- Take Care of Myself: satu sesi, need satu per satu
        if P.selfCareOn and not Player.isBlocked() then
            local anyLow = false
            for _, need in ipairs(NEEDS_ALL) do
                if P.needs[need] and needVal(need) <= P.lowPct
                   and not skipped(need) then
                    anyLow = true
                    break
                end
            end
            if anyLow then
                selfCareSession()
                did = true
            end
        end

        return did
    end

    function Player.isWorking() return P.working end
    function Player.cfg() return P end

    Player.toggle = function()
        P.enabled = P.recoverOn or P.antiFaintOn or P.selfCareOn
        if not P.selfCareOn then st.selfBusy = false end
    end
end

-- ============================================================
-- [3d] JOB BARU: COOK v1 / FISHING v1 / PAINTING v1
--      Semua logika diambil dari modul Justiplay terbaru
--      (roburbia_mod_diner / fishing), hanya bagian
--      gerak manual diganti Move.slowTo (tween noclip) atau
--      teleport cepat sesuai setting Misc.
--
--   Aturan bersama:
--     - satu job aktif pada satu waktu (lock silang di UI)
--     - memakai JobRequest "TeleportToWork"/"ClockIn"/"ClockOut"
--     - menghormati Take Care of Myself (job ditahan saat self care)
-- ============================================================
local JobsCfg = {
    delay = 0,          -- jeda antar tugas (detik), default 0
    flyWait = false,    -- tunggu di langit saat tidak ada tugas
}

-- helper umum untuk semua job baru
local JobLib = {}
do
    local function ch()
        local c = LP.Character
        if not c then return nil end
        return c, c:FindFirstChild("HumanoidRootPart"), c:FindFirstChildOfClass("Humanoid")
    end

    function JobLib.parts()
        local c, rp, hum = ch()
        return c, rp, hum
    end

    function JobLib.attr(name, def)
        local ok, v = pcall(function() return LP:GetAttribute(name) end)
        if ok and v ~= nil then return v end
        return def
    end

    function JobLib.num(v, def)
        local n = tonumber(v)
        if n == nil then return def end
        return n
    end

    function JobLib.remote(path, name)
        local node = RS
        for _, seg in ipairs(path) do
            node = node and node:FindFirstChild(seg)
            if not node then return nil end
        end
        return node:FindFirstChild(name)
    end

    function JobLib.require(path)
        local node = RS
        for _, seg in ipairs(path) do
            node = node and node:FindFirstChild(seg)
            if not node then return nil end
        end
        local ok, mod = pcall(require, node)
        if ok and type(mod) == "table" then return mod end
        return nil
    end

    -- job request lewat RemoteFunction (bisa balik {Ok=..., Message=...})
    function JobLib.invoke(cmd, arg, hasArg)
        if not JobRequest then return { Ok = false, Message = "JobRequest tidak ada" } end
        local ok, res = pcall(function()
            if JobRequest:IsA("RemoteFunction") then
                if hasArg == false then return JobRequest:InvokeServer(cmd) end
                return JobRequest:InvokeServer(cmd, arg)
            else
                if hasArg == false then JobRequest:FireServer(cmd)
                else JobRequest:FireServer(cmd, arg) end
                return nil
            end
        end)
        if not ok then return { Ok = false, Message = tostring(res) } end
        if type(res) == "table" then return res end
        return { Ok = true }
    end

    -- lepas dari duduk / kursi sebelum teleport kerja
    function JobLib.unsit()
        local c, rp, hum = ch()
        if not hum then return end
        local sitting = hum.Sit or hum.SeatPart ~= nil
            or (c and c:GetAttribute("BikeRiding") == true)
        if not sitting then return end
        pcall(function() hum.Sit = false end)
        pcall(function() hum.Jump = true end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
        task.wait(0.25)
    end

    local function skipTutorial(jobId)
        if JobLib.attr("JobTutorial", nil) ~= jobId then return end
        local tut = RS:FindFirstChild("JobTutorial")
        local rem = tut and tut:FindFirstChild("Remote")
        if rem then
            pcall(function() rem:FireServer("Skip", jobId) end)
            task.wait(0.25)
        end
    end
    JobLib.skipTutorial = skipTutorial

    -- Clock in yang benar (urutan diambil dari modul core asli):
    --   1) sudah shift job ini? -> selesai
    --   2) ada shift lain -> ClockOut, tunggu JobShift nil
    --   3) TeleportToWork(jobId) -> cek hasil .Ok / .Target
    --   4) tunggu karakter benar-benar dekat Target (maks 45 stud)
    --   5) ClockIn(jobId) -> tunggu JobShift == jobId
    --   6) skip tutorial kalau ada
    function JobLib.ensureShift(jobId, isActive)
        local function active() return (isActive == nil) or isActive() end
        if not active() then return false, "cancelled" end

        if JobLib.attr("JobShift", nil) == jobId then
            skipTutorial(jobId)
            return true
        end

        local cur = JobLib.attr("JobShift", nil)
        if cur ~= nil and cur ~= "" then
            JobLib.invoke("ClockOut", nil, false)
            local dl = os.clock() + 4
            while active() and os.clock() < dl do
                local now = JobLib.attr("JobShift", nil)
                if now == nil or now == "" then break end
                task.wait(0.1)
            end
            if not active() then return false, "cancelled" end
        end

        JobLib.unsit()
        task.wait(0.2)
        if not active() then return false, "cancelled" end

        -- Teleport ke tempat kerja JOB INI (bukan "Market")
        local res = JobLib.invoke("TeleportToWork", jobId)
        if res.Ok == false then
            -- pesan bisa berisi cooldown "12 s"
            local secs = tonumber(string.match(tostring(res.Message or ""), "(%d+)%s*s"))
            if secs and secs > 0 and secs <= 30 then
                local until_ = os.clock() + secs + 0.6
                while active() and os.clock() < until_ do task.wait(0.2) end
                if not active() then return false, "cancelled" end
                JobLib.unsit()
                res = JobLib.invoke("TeleportToWork", jobId)
            end
        end
        if res.Ok == false then
            return false, tostring(res.Message or ("Gagal teleport ke " .. jobId))
        end

        -- pastikan karakter benar-benar sampai di tempat kerja
        if typeof(res.Target) == "Vector3" then
            local okNear = false
            local dl = os.clock() + 3
            while active() and os.clock() < dl do
                local c, rp = ch()
                if rp and (rp.Position - res.Target).Magnitude <= 45 then
                    okNear = true
                    break
                end
                task.wait(0.1)
            end
            if not okNear then
                -- teleport manual sebagai cadangan
                local c, rp = ch()
                if rp then
                    pcall(function() rp.CFrame = CFrame.new(res.Target + Vector3.new(0, 3, 0)) end)
                    task.wait(0.6)
                end
            end
        end

        task.wait(0.35)
        if not active() then return false, "cancelled" end

        if JobLib.attr("JobShift", nil) ~= jobId then
            local inRes = JobLib.invoke("ClockIn", jobId)
            local dl = os.clock() + 5
            while active() and os.clock() < dl do
                if JobLib.attr("JobShift", nil) == jobId then break end
                task.wait(0.1)
            end
            if JobLib.attr("JobShift", nil) ~= jobId then
                return false, tostring(inRes.Message or ("Tidak bisa ClockIn " .. jobId))
            end
        end

        skipTutorial(jobId)
        return true
    end

    -- Ambil Frame kerja job dengan VALIDASI.
    -- Kalau Frame() error atau menghasilkan CFrame kosong (0,0,0),
    -- jangan dipakai: kalau dipakai, semua koordinat jadi origin dan
    -- karakter "terpental" jauh. Return nil = jangan bergerak.
    function JobLib.frameOf(conf)
        if not conf or type(conf.Frame) ~= "function" then return nil end
        local ok, cf = pcall(function() return conf.Frame() end)
        if not ok or typeof(cf) ~= "CFrame" then return nil end
        if cf.Position.Magnitude < 1 then return nil end
        return cf
    end

    -- Gerak aman: tidak akan melompat ke titik yang terlalu jauh dari
    -- posisi sekarang tanpa alasan (mencegah teleport acak).
    function JobLib.safeGo(pos, maxJump)
        local c, rp = ch()
        if not rp or typeof(pos) ~= "Vector3" then return false end
        local d = (pos - rp.Position).Magnitude
        if maxJump and d > maxJump then
            return false
        end
        return JobLib.go(pos)
    end

    -- Clock out (dipakai saat toggle dimatikan)
    function JobLib.clockOut(ownJob)
        local cur = JobLib.attr("JobShift", nil)
        if cur == nil or cur == "" then return end
        if ownJob and cur ~= ownJob then return end
        JobLib.unsit()
        JobLib.invoke("ClockOut", nil, false)
        local dl = os.clock() + 4
        while os.clock() < dl do
            local now = JobLib.attr("JobShift", nil)
            if now == nil or now == "" then break end
            task.wait(0.1)
        end
    end

    -- gerak ke titik: ikut setting Misc (instant/tween) untuk job baru
    -- Gerak ke titik kerja. Titik = posisi berdiri (persis seperti
    -- script asli memakai MoveTo(stand)), bukan digeser.
    --   instant -> tween sangat cepat + noclip (aman dari rollback)
    --   tween   -> tween sesuai "Tween speed" di Misc
    function JobLib.go(pos, _unusedReach)
        local c, rp, hum = ch()
        if not rp then return false end
        pcall(function() LP:RequestStreamAroundAsync(pos) end)
        task.wait(0.05)

        local dest = pos + Vector3.new(0, 3, 0)
        local dist = (dest - rp.Position).Magnitude
        if dist < 1.5 then return true end

        if shared.mode == "instant" then
            Move.slowTo(dest, 900, 3)          -- cepat tapi tetap noclip
        else
            Move.slowTo(dest, math.max(60, shared.speed or 200))
        end
        task.wait(0.08)
        return true
    end

    -- posisi model (GetPivot) yang aman
    function JobLib.pivot(inst)
        if not inst then return nil end
        local ok, cf = pcall(function() return inst:GetPivot() end)
        if ok and typeof(cf) == "CFrame" then return cf.Position end
        return nil
    end

    -- Fly Wait: simpan posisi, angkat karakter, kunci.
    -- Dipanggil berkali-kali tidak menaikkan lagi (sudah di langit).
    function JobLib.park(sky, key)
        local c, rp = ch()
        if not rp then return end
        if sky[key] then
            pcall(function() rp.Anchored = true end)
            return
        end
        sky[key] = rp.Position
        pcall(function() rp.CFrame = CFrame.new(rp.Position + Vector3.new(0, 120, 0)) end)
        pcall(function() rp.Anchored = true end)
    end

    function JobLib.unpark(sky, key)
        local back = sky[key]
        if not back then
            local c, rp = ch()
            if rp then pcall(function() rp.Anchored = false end) end
            return
        end
        local c, rp = ch()
        if not rp then sky[key] = nil; return end
        pcall(function() rp.Anchored = false end)
        pcall(function() rp.CFrame = CFrame.new(back) end)
        pcall(function() rp.AssemblyLinearVelocity = Vector3.zero end)
        sky[key] = nil
    end
end

-- ============================================================
-- AUTO FLORIST v1
--   Sumber: roburbia_mod_diner.obf.luau
-- AUTO COOK v1 (Diner)
--   Sumber: roburbia_mod_diner.obf.luau
--   ReplicatedStorage.DinerJob: Remote, DinerConfig, State
--     State.Orders -> atribut State(Seated/Cooking/Tip)/Seat/Dish/Got
--     State.Slots  -> atribut Kind / PlacedAt / FlipAt
--   Karakter: atribut DinerHold ("Raw|x|n" atau "Tray|a,b,c|")
--   Aksi: Greet,id | Give,id | Take,idx,time | Flip,idx,time |
--     Place,idx | Scrape,idx | Drop,nil | Grab,kind
-- ============================================================
local Cook = {}
do
    local C = {
        enabled = false,
        delay = 0,
        flyWait = false,
    }
    local st = { working = false, sky = {}, cooldown = {}, cfgCache = nil, stateNode = nil }

    local function status(s)
        Cook.status = s
        logLine("COOK", s)
        if Cook.onStatus then pcall(Cook.onStatus, s) end
    end
    Cook.status = "Siap"

    local function cd(key, sec) st.cooldown[key] = os.clock() + (sec or 0.4) end
    local function ready(key) return os.clock() >= (st.cooldown[key] or 0) end

    local function cfgMod()
        if st.cfgCache then return st.cfgCache end
        st.cfgCache = JobLib.require({ "DinerJob", "DinerConfig" })
        return st.cfgCache
    end

    local function remote()
        return JobLib.remote({ "DinerJob" }, "Remote")
    end

    local function stateRoot()
        if st.stateNode and st.stateNode.Parent then return st.stateNode end
        local job = RS:FindFirstChild("DinerJob")
        st.stateNode = job and job:FindFirstChild("State") or nil
        return st.stateNode
    end

    local function childrenOf(name)
        local root = stateRoot()
        local node = root and root:FindFirstChild(name)
        if not node then return {} end
        return node:GetChildren()
    end

    local function act(name, ...)
        local rem = remote()
        if not rem then return false end
        local args = table.pack(...)
        return (pcall(function() rem:FireServer(table.unpack(args, 1, args.n)) end))
    end

    -- status masak satu slot
    local function slotPhase(conf, kind, placedAt, flipAt, now)
        local item = conf.Items and conf.Items[kind]
        if not item then return nil end
        local readyAt, stage
        if item.Side1 and not flipAt then
            readyAt = placedAt + item.Side1; stage = "Side1"
        elseif item.Side1 then
            readyAt = flipAt + item.Side2; stage = "Side2"
        else
            readyAt = placedAt + (item.Cook or 0); stage = "Cook"
        end
        local over = now - readyAt
        local phase = "Cooking"
        if over >= 0 then
            if over <= conf.Perfect then phase = "Perfect"
            elseif over <= conf.Window then phase = "Good"
            elseif over <= conf.Window + conf.Scorch then phase = "Late"
            else phase = item.Auto and "Perfect" or "Burnt" end
        end
        return { stage = stage, over = over, phase = phase, auto = item.Auto == true }
    end

    -- parse isi tangan
    local function parseHold(conf, holdStr)
        if type(holdStr) ~= "string" or holdStr == "" then
            return nil, nil, 0, {}, {}
        end
        local kind, rest, extra = string.match(holdStr, "^(%w+)|([^|]*)|?(.*)$")
        if kind == "Raw" and conf.Items and conf.Items[rest] then
            return "Raw", rest, JobLib.num(extra, 1), {}, {}
        elseif kind == "Tray" then
            local list, map = {}, {}
            for item in string.gmatch(rest or "", "[^,]+") do
                if conf.Items and conf.Items[item] then
                    list[#list + 1] = item
                    map[item] = (map[item] or 0) + 1
                end
            end
            return "Tray", nil, #list, list, map
        end
        return nil, nil, 0, {}, {}
    end

    -- Kirim satu aksi dike + tunggu konfirmasi (checkFn).
    -- Diambil dari lfrAeiuyIqr di modul diner asli: kalau server menolak
    -- "TooFar", reposisi lalu coba sekali lagi.
    local function FG_on() return C.enabled end

    local function dinerAct(name, checkFn, ...)
        local rem = remote()
        if not rem then return false end
        local args = table.pack(...)
        for attempt = 1, 2 do
            local ok = pcall(function()
                rem:FireServer(table.unpack(args, 1, args.n))
            end)
            if not ok then return false end
            local dl = os.clock() + 0.9
            while FG_on() and os.clock() < dl do
                if checkFn and checkFn() then return true end
                task.wait(0.05)
            end
            if checkFn and checkFn() then return true end
            if attempt == 1 then
                -- kemungkinan TooFar: maju sedikit lalu ulangi
                task.wait(0.25)
            end
        end
        return false
    end

    -- berdiri di dekat posisi dunia (dipakai semua aksi diner)
    local function dinerGo(pos)
        if not pos then return end
        JobLib.safeGo(pos, 400)
    end

    function Cook.step()
        if not C.enabled then return false end
        local c, rp, hum = JobLib.parts()
        if not rp or not hum or hum.Health <= 0 then task.wait(0.5); return true end
        if Player.needsAttention() then
            status("Ditahan: Take Care of Myself"); task.wait(0.5); return true
        end

        local conf = cfgMod()
        if not conf or not remote() then
            status("DinerJob belum siap (config/Remote kosong)"); task.wait(1); return true
        end
        if not stateRoot() then
            status("State DinerJob belum ada, tunggu..."); task.wait(1); return true
        end
        local shifted, why = JobLib.ensureShift("Diner", function() return C.enabled end)
        if not shifted then
            status("Clock in Diner gagal: " .. tostring(why)); task.wait(2); return true
        end

        local frame = JobLib.frameOf(conf)
        if not frame then
            status("Frame kerja Diner belum terbaca, ulangi")
            st.working = false
            task.wait(1)
            return true
        end

        st.working = true
        local now = workspace:GetServerTimeNow()
        local holdStr = c:GetAttribute("DinerHold")
        local hKind, hItem, hCount, hList, hMap = parseHold(conf, holdStr)

        local function world(x, z)
            return frame * Vector3.new(x, (conf.FloorY or 0), z)
        end
        local function slotPos(cfg)
            return world(cfg.X, math.min(cfg.Z - 1.45, 10.35))
        end
        local function servePos2(seat)
            local s = conf.Stools and conf.Stools[seat]
            if not s then return nil end
            return world(s.X, (conf.Counter and conf.Counter.CookZ or 0) + 1.2)
        end
        local function binPos(kind)
            local b = conf.Bins and conf.Bins[kind]
            if not b then return world(conf.Pans.X, conf.Pans.Z - 1.2) end
            return world(b.X, math.min(b.Z - 1.9, 10.35))
        end

        -- ---------- baca state ----------
        local seated, cooking, tips = {}, {}, {}
        local needed = {}
        for _, o in ipairs(childrenOf("Orders")) do
            local id = tonumber(o.Name)
            local state = o:GetAttribute("State")
            local seat = o:GetAttribute("Seat")
            local dish = o:GetAttribute("Dish")
            if id and seat and conf.Stools and conf.Stools[seat] then
                if state == "Seated" then
                    seated[#seated + 1] = { id = id, inst = o, seat = seat,
                        seatedAt = o:GetAttribute("SeatedAt") or 0 }
                elseif state == "Tip" then
                    tips[#tips + 1] = { id = id, inst = o, seat = seat }
                elseif state == "Cooking" and dish and conf.Dishes and conf.Dishes[dish] then
                    local d = conf.Dishes[dish]
                    local need, total = {}, 0
                    for _, item in ipairs(d.Items or {}) do
                        need[item] = (need[item] or 0) + 1
                        total = total + 1
                    end
                    for gotItem in string.gmatch(o:GetAttribute("Got") or "", "[^,]+") do
                        if (need[gotItem] or 0) > 0 then
                            need[gotItem] = need[gotItem] - 1
                            total = total - 1
                        end
                    end
                    for item, n in pairs(need) do
                        if n > 0 then needed[item] = (needed[item] or 0) + n end
                    end
                    cooking[#cooking + 1] = {
                        id = id, inst = o, seat = seat, dish = dish,
                        need = need, total = total,
                        deadline = (o:GetAttribute("SeatedAt") or now)
                            + (o:GetAttribute("Patience") or 120),
                    }
                end
            end
        end
        table.sort(seated, function(a, b) return a.seatedAt < b.seatedAt end)
        table.sort(cooking, function(a, b) return a.deadline < b.deadline end)

        local freeSlots = { Griddle = {}, Fryer = {}, Urn = {}, Iron = {}, Mixer = {} }
        local slotUsed = {}
        local flipTarget, takeTarget, sideTarget, scrapTarget = nil, nil, nil, nil
        local slotsNode = stateRoot() and stateRoot():FindFirstChild("Slots")
        for idx, slotCfg in ipairs(conf.Slots or {}) do
            local inst = slotsNode and slotsNode:FindFirstChild(tostring(idx))
            local kind = inst and inst:GetAttribute("Kind")
            local placed = inst and inst:GetAttribute("PlacedAt")
            local flipAt = inst and inst:GetAttribute("FlipAt")
            if inst and kind and placed then
                slotUsed[kind] = (slotUsed[kind] or 0) + 1
                local ph = slotPhase(conf, kind, placed, flipAt, now)
                if ph then
                    if ph.phase == "Burnt" and not ph.auto then
                        scrapTarget = scrapTarget or { idx = idx, cfg = slotCfg, inst = inst }
                    elseif ph.stage == "Side1" then
                        if ph.over >= 0.04 then
                            if not flipTarget or ph.over > flipTarget.over then
                                flipTarget = { idx = idx, cfg = slotCfg, inst = inst, over = ph.over }
                            end
                        elseif ph.over >= -0.85 then
                            if not sideTarget or ph.over > sideTarget.over then
                                sideTarget = { cfg = slotCfg, stage = "Side1", over = ph.over }
                            end
                        end
                    else
                        if ph.over >= 0.04 then
                            if not takeTarget or ph.over > takeTarget.over then
                                takeTarget = { idx = idx, cfg = slotCfg, inst = inst,
                                               over = ph.over, auto = ph.auto }
                            end
                        elseif ph.over >= -0.85 then
                            if not sideTarget or ph.over > sideTarget.over then
                                sideTarget = { cfg = slotCfg, stage = ph.stage, over = ph.over }
                            end
                        end
                    end
                end
            elseif freeSlots[slotCfg.Kind] then
                freeSlots[slotCfg.Kind][#freeSlots[slotCfg.Kind] + 1] = idx
            end
        end

        local remain = {}
        for item, n in pairs(needed) do
            remain[item] = n - (slotUsed[item] or 0)
                - (hKind == "Tray" and (hMap[item] or 0) or 0)
        end

        local trayMax = conf.TrayMax or 3
        local trayHasRoom = (hKind ~= "Tray") or (hCount < trayMax)
        local did = false

        -- ---------- urutan aksi (persis urutan asli) ----------

        -- 1) FLIP sisi kedua
        if flipTarget then
            dinerGo(slotPos(flipTarget.cfg))
            local inst = flipTarget.inst
            if dinerAct("Flip", function()
                    return not inst.Parent or inst:GetAttribute("FlipAt") ~= nil
                        or inst:GetAttribute("Kind") == nil
                end, "Flip", flipTarget.idx, workspace:GetServerTimeNow()) then
                did = true
                status("Balik masakan slot " .. flipTarget.idx)
            end
        -- 2) TAKE kalau slot lewat matang & tangan bisa menampung
        elseif takeTarget and trayHasRoom then
            dinerGo(slotPos(takeTarget.cfg))
            local inst = takeTarget.inst
            local holdBefore = holdStr
            if dinerAct("Take", function()
                    return inst:GetAttribute("Kind") == nil
                        or c:GetAttribute("DinerHold") ~= holdBefore
                end, "Take", takeTarget.idx, workspace:GetServerTimeNow()) then
                did = true
                status("Angkat masakan slot " .. takeTarget.idx)
            end
        -- 3) PLACE bahan mentah ke slot kosong
        elseif hKind == "Raw" then
            local itemCfg = conf.Items and conf.Items[hItem]
            local stations = {}
            if itemCfg then
                if itemCfg.Station then stations[#stations + 1] = itemCfg.Station end
                if type(itemCfg.Also) == "table" then
                    for k in pairs(itemCfg.Also) do stations[#stations + 1] = k end
                end
            end
            for _, kindName in ipairs(stations) do
                local list = freeSlots[kindName]
                if list and #list > 0 then
                    local idx = list[1]
                    local slotCfg = conf.Slots and conf.Slots[idx]
                    if slotCfg then
                        dinerGo(slotPos(slotCfg))
                        local inst = slotsNode and slotsNode:FindFirstChild(tostring(idx))
                        local holdBefore = holdStr
                        if dinerAct("Place", function()
                                return (inst and inst:GetAttribute("Kind") ~= nil)
                                    or c:GetAttribute("DinerHold") ~= holdBefore
                            end, "Place", idx) then
                            did = true
                            status("Taruh " .. tostring(hItem) .. " ke " .. kindName)
                        end
                    end
                    break
                end
            end
            if not did then
                dinerGo(world(conf.Pans.X, conf.Pans.Z - 1.2))
                local holdBefore = holdStr
                if dinerAct("Drop", function()
                        return c:GetAttribute("DinerHold") ~= holdBefore
                    end, "Drop", nil) then
                    did = true
                end
            end
        -- 4) SCRAPE buang gosong
        elseif scrapTarget then
            dinerGo(slotPos(scrapTarget.cfg))
            local inst = scrapTarget.inst
            if dinerAct("Scrape", function()
                    return inst:GetAttribute("Kind") == nil
                end, "Scrape", scrapTarget.idx) then
                did = true
                status("Buang gosong slot " .. scrapTarget.idx)
            end
        -- 5) SERVE tray ke tamu
        elseif hKind == "Tray" then
            local target = nil
            for _, ord in ipairs(cooking) do
                local hits = 0
                for item, have in pairs(hMap) do
                    local want = ord.need[item] or 0
                    if want > 0 then hits = hits + math.min(have, want) end
                end
                if hits > 0 then
                    if not target or ord.deadline < target.deadline - 2 then
                        target = ord
                    end
                end
            end
            if target then
                dinerGo(servePos2(target.seat))
                local inst = target.inst
                local gotBefore = inst:GetAttribute("Got") or ""
                if dinerAct("Give", function()
                        return not inst.Parent
                            or inst:GetAttribute("State") ~= "Cooking"
                            or (inst:GetAttribute("Got") or "") ~= gotBefore
                    end, "Give", target.id) then
                    did = true
                    status("Antar pesanan #" .. target.id)
                end
            elseif #seated > 0 then
                local ord = seated[1]
                dinerGo(servePos2(ord.seat))
                local inst = ord.inst
                if dinerAct("Give", function()
                        return not inst.Parent or inst:GetAttribute("State") ~= "Seated"
                    end, "Give", ord.id) then
                    did = true
                    status("Sambut tamu #" .. ord.id)
                end
            else
                dinerGo(conf.Scrap and world(conf.Scrap.X, conf.Scrap.Z - 1.5)
                    or world(conf.Pans.X, conf.Pans.Z - 1.2))
                local holdBefore = holdStr
                if dinerAct("Drop", function()
                        return c:GetAttribute("DinerHold") ~= holdBefore
                    end, "Drop", nil) then
                    did = true
                end
            end
        -- 6) GREET tamu yang baru duduk (wajib walau belum masak)
        elseif #seated > 0 then
            local ord = seated[1]
            dinerGo(servePos2(ord.seat))
            local inst = ord.inst
            if dinerAct("Give", function()
                    return not inst.Parent or inst:GetAttribute("State") ~= "Seated"
                end, "Give", ord.id) then
                did = true
                status("Sambut tamu #" .. ord.id)
            end
        -- 7) ambil tip
        elseif #tips > 0 then
            local t = tips[1]
            dinerGo(servePos2(t.seat))
            local inst = t.inst
            local balBefore = JobLib.num(LP:GetAttribute("EconomyBalance"), 0)
            if dinerAct("Give", function()
                    return not inst.Parent
                        or inst:GetAttribute("State") ~= "Tip"
                        or JobLib.num(LP:GetAttribute("EconomyBalance"), 0) > balBefore
                end, "Give", t.id) then
                did = true
                status("Ambil tip #" .. t.id)
            end
        -- 8) ambil bahan mentah
        elseif hKind == nil then
            local wantItem = nil
            for item, n in pairs(needed) do
                if n > 0 and (remain[item] or 0) > 0 then
                    local ic = conf.Items and conf.Items[item]
                    wantItem = (ic and ic.From) or item
                    break
                end
            end
            if wantItem then
                dinerGo(binPos(wantItem))
                local holdBefore = holdStr
                if dinerAct("Grab", function()
                        return c:GetAttribute("DinerHold") ~= holdBefore
                    end, "Grab", wantItem) then
                    did = true
                    status("Ambil " .. tostring(wantItem))
                end
            end
        end

        -- 9) tetap ada slot yang perlu diawasi: tunggu sebentar di dapur
        if not did and (flipTarget or sideTarget or takeTarget) then
            local watch = sideTarget and sideTarget.cfg or (takeTarget and takeTarget.cfg)
            if watch then dinerGo(slotPos(watch)) end
        end

        if not did then
            if C.flyWait then
                JobLib.park(st.sky, "cook")
                status("Fly Wait: menunggu pesanan")
                task.wait(0.5)
            else
                JobLib.unpark(st.sky, "cook")
                status(string.format("Menunggu tamu (%d duduk, %d masak, %d tip)",
                    #seated, #cooking, #tips))
                task.wait(0.4)
            end
        else
            JobLib.unpark(st.sky, "cook")
        end

        st.working = false
        if C.delay > 0 then task.wait(C.delay) end
        return true
    end

    function Cook.setEnabled(on)
        C.enabled = on and true or false
        if not C.enabled then
            st.working = false
            JobLib.unpark(st.sky, "cook")
            JobLib.clockOut("Diner")
            status("Auto Cook OFF")
        else
            status("Auto Cook ON")
        end
    end
    function Cook.cfg() return C end
    function Cook.isWorking() return st.working end
    function Cook.unparkSky() JobLib.unpark(st.sky, "cook") end
end

-- ============================================================
-- AUTO FISHING v1
--   Sumber: roburbia_mod_fishing.obf.luau
--   ReplicatedStorage.FishingSystem.Event
--     Start(spot, false) | Cast(power) | Hook | Stop
--   FishingSpots folder: BasePart dengan tag "FishingSpot"
--   Fight reel: PlayerGui.FishingHUD.Fight.Water.Bar & Fish,
--     kontrol lewat require(FishingSystem.UI).Holding(bool)
-- ============================================================
local Fishing = {}
do
    local FG = {
        enabled = false,
        delay = 0,
    }
    local st = { working = false, spot = nil, conn = nil, ui = nil }

    local function status(s)
        Fishing.status = s
        logLine("FISHING", s)
        if Fishing.onStatus then pcall(Fishing.onStatus, s) end
    end
    Fishing.status = "Siap"

    local function ev()
        return JobLib.remote({ "FishingSystem" }, "Event")
    end

    local function uiMod()
        if st.ui then return st.ui end
        st.ui = JobLib.require({ "FishingSystem", "UI" })
        return st.ui
    end

    local function stopReel()
        if st.conn then pcall(function() st.conn:Disconnect() end); st.conn = nil end
    end

    local function spotsFolder()
        return workspace:FindFirstChild("FishingSpots")
    end

    -- spot bebas: bukan milik orang lain, tidak ada pemain lain di dekatnya
    local function freeSpot(part, hrp)
        local owner = part:GetAttribute("OwnerUserId")
        if type(owner) == "number" and owner ~= 0 and owner ~= LP.UserId then return false end
        for _, other in ipairs(Players:GetPlayers()) do
            if other ~= LP then
                local oc = other.Character
                local orp = oc and oc:FindFirstChild("HumanoidRootPart")
                if orp and (orp.Position - part.Position).Magnitude < 5 then return false end
            end
        end
        return true
    end

    local function findSpot()
        local folder = spotsFolder()
        local c, rp = JobLib.parts()
        if not folder or not rp then return nil end
        local cs = game:GetService("CollectionService")
        local best, bestD = nil, math.huge
        for _, s in ipairs(folder:GetChildren()) do
            if s:IsA("BasePart") and cs:HasTag(s, "FishingSpot") and freeSpot(s, rp) then
                local d = (s.Position - rp.Position).Magnitude
                if d < bestD then bestD = d; best = s end
            end
        end
        return best
    end

    -- kontrol reel: pegang tombol kalau ikan di atas bar
    local function startReel()
        local gui = LP.PlayerGui:FindFirstChild("FishingHUD")
        local fight = gui and gui:FindFirstChild("Fight")
        local water = fight and fight:FindFirstChild("Water")
        local bar = water and water:FindFirstChild("Bar")
        local fish = water and water:FindFirstChild("Fish")
        if not bar or not fish then return false end
        local ui = uiMod()
        if not (ui and type(ui.Holding) == "function") then
            status("Kontrol reel (FishingSystem.UI) tidak tersedia")
            return false
        end
        local holding, lastY, lastT = false, nil, nil
        stopReel()
        st.conn = RunService.RenderStepped:Connect(function()
            if not FG.enabled then stopReel(); return end
            if not bar.Parent or not fish.Parent then stopReel(); return end
            local now = os.clock()
            local barY = bar.Position.Y.Offset + bar.Size.Y.Offset / 2
            local diff = barY - fish.Position.Y.Offset
            local vel = 0
            if lastY and lastT then
                vel = math.clamp((diff - lastY) / math.max(now - lastT, 0.01), -500, 500)
            end
            lastY, lastT = diff, now
            local want = (diff + vel * 0.15) > 0
            if want ~= holding then
                holding = want
                pcall(function()
                    if ui and type(ui.Holding) == "function" then ui.Holding(holding) end
                end)
            end
        end)
        return true
    end

    function Fishing.step()
        if not FG.enabled then return false end
        local c, rp, hum = JobLib.parts()
        if not rp or not hum or hum.Health <= 0 then task.wait(0.5); return true end
        if Player.needsAttention() then
            status("Ditahan: Take Care of Myself")
            task.wait(0.5); return true
        end

        local remoteEv = ev()
        if not remoteEv then
            status("FishingSystem belum siap"); task.wait(1); return true
        end
        local shifted, why = JobLib.ensureShift("Fisher", function() return FG.enabled end)
        if not shifted then
            status("Clock in Fisher gagal: " .. tostring(why)); task.wait(2); return true
        end

        st.working = true

        -- 1) Sesi mancing sebelumnya masih aktif -> Stop dulu
        if LP:GetAttribute("FishingActive") == true then
            status("Menutup sesi mancing sebelumnya")
            pcall(function() remoteEv:FireServer("Stop") end)
            local dl = os.clock() + 3
            while FG.enabled and os.clock() < dl do
                if LP:GetAttribute("FishingActive") ~= true then break end
                task.wait(0.2)
            end
        end

        -- 2) Kalau FishState sudah ada nilainya, berarti masih ada aktivitas
        --    (script asli memakai ini sebagai penanda, bukan menunggu "Idle")
        local cNow = JobLib.parts()
        if cNow and cNow:GetAttribute("FishState") ~= nil then
            pcall(function() remoteEv:FireServer("Stop") end)
            local dl = os.clock() + 3
            while FG.enabled and os.clock() < dl do
                local cc = JobLib.parts()
                if not cc or cc:GetAttribute("FishState") == nil then break end
                task.wait(0.2)
            end
        end

        -- 3) Cari titik mancing
        status("Mencari titik mancing")
        local spot = (st.spot and st.spot.Parent) and st.spot or findSpot()
        if not spot then
            status("Titik mancing belum terlihat, pindah ke area pier")
            JobLib.invoke("TeleportToWork", "Fisher")
            task.wait(1.5)
            spot = findSpot()
        end
        if not spot then
            status("Tidak ada titik mancing bebas")
            st.working = false
            task.wait(3)
            return true
        end
        st.spot = spot

        -- 4) Dekati titik
        JobLib.safeGo(spot.Position, 1200)
        local nearDl = os.clock() + 6
        while FG.enabled and os.clock() < nearDl do
            local c2, rp2 = JobLib.parts()
            if rp2 and (rp2.Position - spot.Position).Magnitude <= 8 then break end
            task.wait(0.15)
        end

        -- 5) Start di titik itu (FishState baru muncul SETELAH ini)
        local beforeTasks = JobLib.attr("JobShiftTasks", 0)
        pcall(function() remoteEv:FireServer("Start", spot, false) end)

        local startDl = os.clock() + 10
        while FG.enabled and os.clock() < startDl do
            if LP:GetAttribute("FishingActive") == true then break end
            task.wait(0.15)
        end
        if LP:GetAttribute("FishingActive") ~= true then
            status("Server belum menerima Start")
            st.working = false
            task.wait(1.5)
            return true
        end

        -- 6) Event disambung SEBELUM cast supaya Bite tidak terlewat
        local hooked, caught, fightAt, lost = false, false, nil, false
        local conn = remoteEv.OnClientEvent:Connect(function(name, first)
            if typeof(name) ~= "string" then return end
            if name == "Bite" and not hooked then
                hooked = true
                pcall(function() remoteEv:FireServer("Hook") end)
            elseif name == "Fight" then
                fightAt = os.clock()
            elseif name == "Caught" then
                caught = true
            elseif name == "Lost" then
                lost = true
            end
        end)

        status("Cast")
        pcall(function() remoteEv:FireServer("Cast", 0.08) end)

        local waitDl = os.clock() + 45
        local reelStarted = false
        while FG.enabled and os.clock() < waitDl do
            if JobLib.attr("JobShiftTasks", 0) > beforeTasks then break end
            if lost then break end
            if fightAt and not reelStarted and not caught then
                reelStarted = startReel()
                if not reelStarted and os.clock() - fightAt > 4 then break end
            end
            task.wait(0.1)
        end
        pcall(function() conn:Disconnect() end)
        stopReel()

        local ok = JobLib.attr("JobShiftTasks", 0) > beforeTasks
        status(ok and "Dapat ikan" or "Tidak dapat ikan")
        pcall(function() remoteEv:FireServer("Stop") end)
        local stopDl = os.clock() + 2
        while FG.enabled and os.clock() < stopDl do
            if LP:GetAttribute("FishingActive") ~= true then break end
            task.wait(0.2)
        end

        st.working = false
        if FG.delay > 0 then task.wait(FG.delay) end
        return true
    end

    function Fishing.setEnabled(on)
        FG.enabled = on and true or false
        if not FG.enabled then
            stopReel()
            st.working = false
            local remoteEv = ev()
            if remoteEv then pcall(function() remoteEv:FireServer("Stop") end) end
            JobLib.clockOut("Fisher")
            status("Auto Fishing OFF")
        else
            status("Auto Fishing ON")
        end
    end
    function Fishing.cfg() return FG end
    function Fishing.isWorking() return st.working end
end

-- ============================================================
-- FAST REEL
--   Saat minigame reel muncul (FishingHUD.Fight), posisi "Fish"
--   dipaksa menempel di tengah "Bar" setiap frame. Kalau script game
--   menghitung keberhasilan dari overlap visual, reel langsung selesai.
--   Tidak mengirim remote palsu - server tetap yang menentukan hasil.
-- ============================================================
local FastReel = {}
do
    local conn = nil
    local uiMod = nil
    local uiTried = false

    local function reelNodes()
        local ok, gui = pcall(function()
            return LP.PlayerGui:FindFirstChild("FishingHUD")
        end)
        if not ok or not gui then return nil end
        local fight = gui:FindFirstChild("Fight")
        local water = fight and fight:FindFirstChild("Water")
        local bar = water and water:FindFirstChild("Bar")
        local fish = water and water:FindFirstChild("Fish")
        return bar, fish
    end

    local function getUI()
        if uiTried then return uiMod end
        uiTried = true
        local ok, mod = pcall(function()
            local fs = RS:FindFirstChild("FishingSystem")
            local node = fs and fs:FindFirstChild("UI")
            if not node then return nil end
            return require(node)
        end)
        if ok and type(mod) == "table" then uiMod = mod end
        return uiMod
    end

    function FastReel.start()
        if conn then return end
        conn = RunService.RenderStepped:Connect(function()
            if not shared.fastReelOn then return end
            local bar, fish = reelNodes()
            if not bar or not fish or not bar.Parent or not fish.Parent then return end
            local barCenter = bar.Position.Y.Offset + bar.Size.Y.Offset / 2
            local halfFish = fish.Size.Y.Offset / 2
            pcall(function()
                fish.Position = UDim2.new(
                    fish.Position.X.Scale, fish.Position.X.Offset,
                    0, barCenter - halfFish)
            end)
            local ui = getUI()
            if ui and type(ui.Holding) == "function" then
                pcall(function() ui.Holding(true) end)
            end
        end)
    end

    function FastReel.stop()
        shared.fastReelOn = false
        if conn then
            pcall(function() conn:Disconnect() end)
            conn = nil
        end
        local ui = getUI()
        if ui and type(ui.Holding) == "function" then
            pcall(function() ui.Holding(false) end)
        end
    end
end

-- ============================================================
-- INSTANT FISHING
--   Versi cepat: tidak memakai kontrol reel. Setelah Cast, langsung
--   kirim Hook saat server memberi Bite, lalu ulangi Cast/Catch
--   secepat setting delay. Cocok untuk mengejar JobShiftTasks.
--   (ini pola yang dulu dipakai di script fishing ZHX: lempar ->
--   tangkap -> lempar lagi tanpa menunggu animasi selesai)
-- ============================================================
local InstFish = {}
do
    local IF = {
        enabled = false,
        -- Instant Fishing [beta] = Auto Fishing biasa + reel dipaksa cepat.
        -- Tidak ada slider: jeda mengikuti "Jeda antar cast" milik
        -- Auto Fishing, dipotong setengah supaya terasa lebih cepat.
        fastReel = true,
    }
    local st = { working = false, spot = nil }

    local function status(s)
        InstFish.status = s
        logLine("INSTFISH", s)
        if InstFish.onStatus then pcall(InstFish.onStatus, s) end
    end
    InstFish.status = "Siap"

    local function ev()
        return JobLib.remote({ "FishingSystem" }, "Event")
    end

    local function findSpot()
        local folder = workspace:FindFirstChild("FishingSpots")
        local c, rp = JobLib.parts()
        if not folder or not rp then return nil end
        local cs = game:GetService("CollectionService")
        local best, bestD = nil, math.huge
        for _, s in ipairs(folder:GetChildren()) do
            if s:IsA("BasePart") and cs:HasTag(s, "FishingSpot") then
                local owner = s:GetAttribute("OwnerUserId")
                local mine = (type(owner) ~= "number" or owner == 0 or owner == LP.UserId)
                if mine then
                    local d = (s.Position - rp.Position).Magnitude
                    if d < bestD then bestD = d; best = s end
                end
            end
        end
        return best
    end

    -- CATATAN: mode ini masih TAHAP AWAL. Untuk benar-benar "blatant"
    -- (skip minigame) kita perlu tahu remote + argumen yang dipakai server
    -- saat Bite / Fight / Caught. Tanpa itu, mode ini hanya Cast + Hook
    -- cepat, dan server tetap menjalankan minigame reel.
    function InstFish.step()
        if not IF.enabled then return false end
        local c, rp, hum = JobLib.parts()
        if not rp or not hum or hum.Health <= 0 then task.wait(0.5); return true end
        if Player.needsAttention() then
            status("Ditahan: Take Care of Myself"); task.wait(0.5); return true
        end

        local remoteEv = ev()
        if not remoteEv then status("FishingSystem belum siap"); task.wait(1); return true end

        local shifted, why = JobLib.ensureShift("Fisher", function() return IF.enabled end)
        if not shifted then
            status("Clock in Fisher gagal: " .. tostring(why)); task.wait(2); return true
        end

        st.working = true
        -- jeda antar cast mengikuti Auto Fishing biasa (tab yang sama),
        -- tapi sedikit lebih cepat supaya terasa "instant".
        local baseDelay = (Fishing.cfg() and Fishing.cfg().delay or 0)
        local castWait = math.max(0.05, baseDelay * 0.5)
        local catchWait = 2.0

        local spot = (st.spot and st.spot.Parent) and st.spot or findSpot()
        if not spot then
            JobLib.invoke("TeleportToWork", "Fisher")
            task.wait(1.2)
            spot = findSpot()
        end
        if not spot then
            status("Tidak ada titik mancing"); st.working = false; task.wait(2); return true
        end
        st.spot = spot
        JobLib.safeGo(spot.Position, 1200)

        -- bersihkan sesi lama
        if LP:GetAttribute("FishingActive") == true then
            pcall(function() remoteEv:FireServer("Stop") end)
            task.wait(0.4)
        end

        local beforeTasks = JobLib.attr("JobShiftTasks", 0)

        -- sambung event dulu (Bite -> langsung Hook)
        local hooked, caught = false, false
        local conn = remoteEv.OnClientEvent:Connect(function(name)
            if typeof(name) ~= "string" then return end
            if name == "Bite" and not hooked then
                hooked = true
                pcall(function() remoteEv:FireServer("Hook") end)
            elseif name == "Fight" then
                -- minigame muncul: aktifkan Fast Reel
                if IF.fastReel then
                    shared.fastReelOn = true
                    FastReel.start()
                end
            elseif name == "Caught" then
                caught = true
            end
        end)

        pcall(function() remoteEv:FireServer("Start", spot, false) end)
        local sdl = os.clock() + 5
        while IF.enabled and os.clock() < sdl do
            if LP:GetAttribute("FishingActive") == true then break end
            task.wait(0.1)
        end

        if LP:GetAttribute("FishingActive") == true then
            pcall(function() remoteEv:FireServer("Cast", 0.08) end)
            status("Instant cast")

            -- Hook dikirim saat Bite/Fight muncul (BUKAN langsung setelah
            -- cast) - hook terlalu cepat membuat ikan lolos.
            local hdl = os.clock() + 8
            while IF.enabled and os.clock() < hdl do
                if hooked then break end
                local ch2 = JobLib.parts()
                local fstate = ch2 and ch2:GetAttribute("FishState")
                if fstate == "Bite" or fstate == "Fight" then
                    hooked = true
                    pcall(function() remoteEv:FireServer("Hook") end)
                    break
                end
                task.wait(0.03)
            end

            -- tunggu hasil; Fast Reel yang mempercepat minigame
            local dl = os.clock() + 20
            while IF.enabled and os.clock() < dl do
                if caught or JobLib.attr("JobShiftTasks", 0) > beforeTasks then break end
                task.wait(0.05)
            end
        end

        pcall(function() conn:Disconnect() end)
        FastReel.stop()
        local got = JobLib.attr("JobShiftTasks", 0) > beforeTasks
        status(got and "Ikan dapat (instant)" or "Gagal, ulangi")

        -- Sesi TIDAK di-Stop tiap siklus (lebih cepat). Stop hanya kalau
        -- server menyatakan sesi berakhir atau setting keepSession OFF.
        if LP:GetAttribute("FishingActive") ~= true then
            pcall(function() remoteEv:FireServer("Stop") end)
            local stopDl = os.clock() + 1.2
            while IF.enabled and os.clock() < stopDl do
                if LP:GetAttribute("FishingActive") ~= true then break end
                task.wait(0.1)
            end
            task.wait(0.2)
            pcall(function() remoteEv:FireServer("Start", spot, false) end)
            task.wait(0.35)
        end

        if baseDelay > 0 then task.wait(baseDelay * 0.5) end

        st.working = false
        return true
    end

    function InstFish.setEnabled(on)
        IF.enabled = on and true or false
        if not IF.enabled then
            st.working = false
            local remoteEv = ev()
            if remoteEv then pcall(function() remoteEv:FireServer("Stop") end) end
            status("Instant Fishing OFF")
        else
            status("Instant Fishing ON")
        end
    end
    function InstFish.cfg() return IF end
    function InstFish.isWorking() return st.working end
end

-- ============================================================
-- AUTO PAINTING v1
--   Sumber: roburbia_mod_paint.obf.luau
--   ReplicatedStorage.PaintingSystem.Remotes.Request
--     :FireServer(easelModel, "Paint") / :FireServer(easelModel, "Sell")
--   Easel di lot sendiri: ItemId diawali "SkillEasel" (bukan TT_Easel)
--     atribut EaselProgress (0..1), EaselValue ($), EaselPainter (userId)
-- ============================================================
local Paint = {}
do
    local Pa = {
        enabled = false,
        autoSell = true,
        fillAll = false,
        delay = 0,
    }
    local st = { working = false, lastProg = nil, lastProgAt = 0, unstuck = 0 }

    local function status(s)
        Paint.status = s
        logLine("PAINT", s)
        if Paint.onStatus then pcall(Paint.onStatus, s) end
    end
    Paint.status = "Siap"

    local function remoteReq()
        return JobLib.remote({ "PaintingSystem", "Remotes" }, "Request")
    end

    local function isEasel(m)
        if not (m and m:IsA("Model")) then return false end
        local id = tostring(m:GetAttribute("ItemId") or "")
        if id == "TT_Easel" then return false end
        return string.sub(id, 1, 10) == "SkillEasel"
    end

    local function ownLot()
        local builds = workspace:FindFirstChild("PlayerBuilds")
        return builds and builds:FindFirstChild("Player_" .. tostring(LP.UserId))
    end

    local function goHome()
        local ls = RS:FindFirstChild("LifeSystem")
        local ret = ls and (ls:FindFirstChild("ReturnToClaimedLot")
            or (ls:FindFirstChild("Remotes") and ls.Remotes:FindFirstChild("ReturnToClaimedLot")))
        if not ret then return false end
        pcall(function()
            if ret:IsA("RemoteFunction") then ret:InvokeServer() else ret:FireServer() end
        end)
        local dl = os.clock() + 8
        while os.clock() < dl do
            if #Paint.findEasels() > 0 then return true end
            task.wait(0.3)
        end
        return #Paint.findEasels() > 0
    end

    function Paint.findEasels()
        local lot = ownLot()
        if not lot then return {} end
        local out = {}
        local seen = {}
        -- easel bisa berada di dalam model/grup, jadi pakai descendants
        for _, m in ipairs(lot:GetDescendants()) do
            if m:IsA("Model") and not seen[m] and isEasel(m) then
                seen[m] = true
                out[#out + 1] = m
            end
        end
        if #out == 0 then
            local cs = game:GetService("CollectionService")
            for _, m in ipairs(out) do seen[m] = true end
            for _, e in ipairs(cs:GetTagged("PaintingEasel")) do
                if not seen[e] and e:IsDescendantOf(lot) and isEasel(e) then
                    seen[e] = true
                    out[#out + 1] = e
                end
            end
        end
        return out
    end

    -- ringkasan untuk label UI: "Easels: 2/4 filled | 1 in progress | $250 ready"
    function Paint.summary()
        local list = Paint.findEasels()
        if #list == 0 then return "Easels: 0 (pergi ke lot rumah)" end
        local filled, partial, blank, readyVal = 0, 0, 0, 0
        for _, e in ipairs(list) do
            local p = e:GetAttribute("EaselProgress")
            if type(p) == "number" and p >= 1 then
                filled = filled + 1
                readyVal = readyVal + math.floor(JobLib.num(e:GetAttribute("EaselValue"), 0))
            elseif type(p) == "number" and p > 0 then
                partial = partial + 1
            else
                blank = blank + 1
            end
        end
        local parts = { string.format("Easels: %d/%d filled", filled, filled + partial + blank) }
        if partial > 0 then parts[#parts + 1] = partial .. " in progress" end
        parts[#parts + 1] = "$" .. readyVal .. " ready"
        return table.concat(parts, " | ")
    end

    local function countLists()
        local filled, partial, blank = {}, {}, {}
        for _, e in ipairs(Paint.findEasels()) do
            local p = e:GetAttribute("EaselProgress")
            if type(p) == "number" and p >= 1 then filled[#filled + 1] = e
            elseif type(p) == "number" and p > 0 then partial[#partial + 1] = e
            else blank[#blank + 1] = e end
        end
        return filled, partial, blank
    end

    local function standPos(easel)
        local ok, cf = pcall(function() return easel:GetPivot() end)
        if not ok or typeof(cf) ~= "CFrame" then return nil end
        local look = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
        look = look.Magnitude > 0.01 and look.Unit or Vector3.new(0, 0, -1)
        local right = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
        right = right.Magnitude > 0.01 and right.Unit or Vector3.new(1, 0, 0)
        local pos = Vector3.new(
            cf.Position.X + look.X * 1.85 + right.X * 0.45,
            cf.Position.Y + 2.5,
            cf.Position.Z + look.Z * 1.85 + right.Z * 0.45)
        return CFrame.lookAt(pos, Vector3.new(cf.Position.X, pos.Y, cf.Position.Z))
    end

    -- jual semua yang sudah 100%
    function Paint.sellAllFinished()
        local req = remoteReq()
        if not req then return 0 end
        local filled = select(1, countLists())
        if #filled == 0 then return 0 end
        local before = JobLib.num(LP:GetAttribute("EconomyBalance"), 0)
        for _, e in ipairs(filled) do
            pcall(function() req:FireServer(e, "Sell") end)
        end
        local dl = os.clock() + 3
        while os.clock() < dl do
            local still = 0
            for _, e in ipairs(filled) do
                if e.Parent and JobLib.num(e:GetAttribute("EaselProgress"), 0) >= 1 then
                    still = still + 1
                end
            end
            if still == 0 then break end
            task.wait(0.1)
        end
        local after = JobLib.num(LP:GetAttribute("EconomyBalance"), before)
        local earned = math.max(0, after - before)
        status(string.format("Jual %d lukisan (+$%d)", #filled, earned))
        return #filled, earned
    end

    function Paint.step()
        if not Pa.enabled then return false end
        local req = remoteReq()
        if not req then
            status("PaintingSystem belum siap"); task.wait(1); return true
        end
        local c, rp, hum = JobLib.parts()
        if not rp or not hum or hum.Health <= 0 then task.wait(0.5); return true end
        if Player.needsAttention() then
            status("Ditahan: Take Care of Myself"); task.wait(0.5); return true
        end

        -- painting bukan job shift: clock out kalau sedang shift
        local shift = JobLib.attr("JobShift", nil)
        if shift and shift ~= "" then
            JobLib.clockOut()
            task.wait(0.6)
        end

        local list = Paint.findEasels()
        if #list == 0 then
            if not goHome() then
                status("Tidak ada easel di lot rumah")
                task.wait(2)
                return true
            end
        end

        st.working = true
        local filled, partial, blank = countLists()

        -- pilih target
        local target
        for _, e in ipairs(list) do
            if e:GetAttribute("EaselPainter") == LP.UserId then
                local p = e:GetAttribute("EaselProgress")
                if not (type(p) == "number" and p >= 1) then target = e; break end
            end
        end
        if not target and not Pa.fillAll and Pa.autoSell and #filled > 0 then
            target = filled[1]
        end
        if not target and #partial > 0 then target = partial[1] end
        if not target and #blank > 0 then target = blank[1] end

        if not target then
            if Pa.autoSell then
                -- semua easel penuh -> jual sekaligus lalu mulai lagi
                Paint.sellAllFinished()
            else
                status(string.format("Semua easel penuh (%d) - isi Auto Sell untuk menjual", #filled))
            end
            st.working = false
            task.wait(0.8)
            return true
        end

        local cf = standPos(target)
        if not cf then st.working = false; task.wait(0.3); return true end

        -- kalau lukisan sudah selesai dan bukan fillAll -> jual
        local prog = target:GetAttribute("EaselProgress")
        if not Pa.fillAll and type(prog) == "number" and prog >= 1 then
            if Pa.autoSell then
                JobLib.safeGo(cf.Position, 400)
                local before = JobLib.num(LP:GetAttribute("EconomyBalance"), 0)
                pcall(function() req:FireServer(target, "Sell") end)
                local dl = os.clock() + 3
                while os.clock() < dl do
                    if target:GetAttribute("EaselProgress") == nil
                       or JobLib.num(LP:GetAttribute("EconomyBalance"), 0) > before then break end
                    task.wait(0.08)
                end
                status("Lukisan terjual")
            else
                status("Lukisan selesai (Auto Sell OFF)")
                task.wait(0.8)
            end
            st.working = false
            return true
        end

        -- mulai / lanjut melukis
        JobLib.safeGo(cf.Position, 400)
        pcall(function() req:FireServer(target, "Paint") end)
        status("Mulai melukis")

        local lastProg, lastProgAt = prog, os.clock()
        local dl = os.clock() + 60
        while Pa.enabled and os.clock() < dl do
            if Player.needsAttention() then break end
            local p = target:GetAttribute("EaselProgress")
            if type(p) == "number" and p >= 1 then break end
            if type(p) == "number" and (lastProg == nil or p > lastProg) then
                lastProg, lastProgAt = p, os.clock()
                status(string.format("Melukis (%d%%)", math.floor(p * 100 + 0.5)))
            elseif os.clock() - lastProgAt > 8 then
                -- macet: teleport balik ke posisi berdiri lalu ulangi
                st.unstuck = st.unstuck + 1
                JobLib.safeGo(cf.Position, 400)
                pcall(function() req:FireServer(target, "Paint") end)
                lastProgAt = os.clock()
                if st.unstuck >= 3 then
                    st.unstuck = 0
                    goHome()
                end
            end
            task.wait(0.1)
        end

        st.working = false
        if Pa.delay > 0 then task.wait(Pa.delay) end
        return true
    end

    function Paint.setEnabled(on)
        Pa.enabled = on and true or false
        if not Pa.enabled then
            st.working = false
            status("Auto Paint OFF")
        else
            status("Auto Paint ON")
        end
    end
    function Paint.cfg() return Pa end
    function Paint.isWorking() return st.working end
end

-- ============================================================
-- [3c] SKILLS v1.1
-- Sumber logika: roburbia_mod_skills.obf.luau (deobfuscated)
--   Level/XP   : atribut SkillLevel_<skill> dan SkillXP_<skill>
--                butuh XP next dari ReplicatedStorage.SkillSystem.SkillConfig
--                -> XPToNext(level)
--   Sumber xp  : lot sendiri (computer, buku, gym, alat musik, easel,
--                dapur) dan tempat umum (tag PublicBuild / PublicSeat),
--                plus ngobrol NPC (tag RoburbiaResident) untuk Charisma
--   Remote     : <Sistem>.Remotes.Request  (GymSystem, MusicSystem,
--                PaintingSystem, ComputerSystem, ReadingSystem)
--                LifeSystem.Remotes.ResidentTalk untuk Charisma
--
-- Menghormati Take Care of Myself: kalau Player sedang self care,
-- auto skill up ditahan dulu, lanjut lagi setelah sesi selesai.
-- ============================================================
local Skills = {}
do
    local S = {
        enabled = false,
        focus = {},            -- kosong = semua skill (lowest first)
        targetLevel = 10,
    }
    local SKILLS_ALL = { "Cooking", "Charisma", "Fitness", "Logic", "Music", "Painting" }
    local TOPICS = { "Chat", "Joke", "Compliment", "Hobbies", "HowAreYou", "Hello" }

    local st = {
        working = false,
        cooldown = {},         -- key sumber -> waktu boleh dipakai lagi
        talkCooldown = {},     -- npc/topik -> waktu boleh dipakai lagi
        lotCache = nil,
        lotAt = 0,
        gained = {},           -- xp terkumpul per skill
    }
    local cachedConfig = nil

    local function status(s)
        Skills.status = s
        logLine("SKILLS", s)
        if Skills.onStatus then pcall(Skills.onStatus, s) end
    end
    Skills.status = "Siap"

    local function ch()
        return LP.Character
    end

    local function root()
        local c = ch()
        return c and c:FindFirstChild("HumanoidRootPart")
    end

    local function skillConfig()
        if cachedConfig then return cachedConfig end
        local ss = RS:FindFirstChild("SkillSystem")
        local cfg = ss and ss:FindFirstChild("SkillConfig")
        if not cfg then return nil end
        local ok, mod = pcall(require, cfg)
        if ok and type(mod) == "table" then cachedConfig = mod; return mod end
        return nil
    end

    function Skills.skillInfo(name)
        local lv = tonumber(LP:GetAttribute("SkillLevel_" .. name)) or 1
        local xp = tonumber(LP:GetAttribute("SkillXP_" .. name)) or 0
        local need = 100
        local cfg = skillConfig()
        if cfg and type(cfg.XPToNext) == "function" then
            local ok, n = pcall(cfg.XPToNext, math.floor(lv))
            if ok and tonumber(n) and tonumber(n) > 0 then need = tonumber(n) end
        end
        return math.floor(lv), xp, need
    end

    function Skills.gainedOf(name) return st.gained[name] or 0 end

    local function onCooldown(key)
        local t = st.cooldown[key]
        return t ~= nil and os.clock() < t
    end

    local function setCooldown(key, sec)
        st.cooldown[key] = os.clock() + (sec or 45)
    end

    local function cleanCooldowns()
        local now = os.clock()
        for k, v in pairs(st.cooldown) do
            if now >= v then st.cooldown[k] = nil end
        end
        for k, v in pairs(st.talkCooldown) do
            if now >= v then st.talkCooldown[k] = nil end
        end
    end

    ------------------------------------------------------------
    -- Teleport dekat titik (pengganti jalan kaki, sama seperti job)
    ------------------------------------------------------------
    local function goNear(pos, reach)
        local rp = root()
        if not rp then return false end
        pcall(function() LP:RequestStreamAroundAsync(pos) end)
        task.wait(0.15)
        pcall(function()
            rp.CFrame = CFrame.new(pos + Vector3.new(0, 3, (reach or 4)))
        end)
        task.wait(0.3)
        return true
    end

    ------------------------------------------------------------
    -- Lot sendiri: scan sekali, cache 60 detik
    ------------------------------------------------------------
    local function ownedLot()
        local builds = workspace:FindFirstChild("PlayerBuilds")
        if not builds then return nil end
        return builds:FindFirstChild("Player_" .. tostring(LP.UserId))
    end

    local function goHome()
        local ls = RS:FindFirstChild("LifeSystem")
        if not ls then return false end
        local ret = ls:FindFirstChild("ReturnToClaimedLot")
        if not ret then
            local rem = ls:FindFirstChild("Remotes")
            ret = rem and rem:FindFirstChild("ReturnToClaimedLot")
        end
        if not ret then return false end
        pcall(function()
            if ret:IsA("RemoteFunction") then
                ret:InvokeServer()
            else
                ret:FireServer()
            end
        end)
        local dl = os.clock() + 8
        while os.clock() < dl do
            if ownedLot() then return true end
            task.wait(0.4)
        end
        return ownedLot() ~= nil
    end

    local function scanLot(force)
        if not force and st.lotCache and os.clock() - st.lotAt < 60 then
            return st.lotCache
        end
        local lot = ownedLot()
        if not lot then return nil end

        local out = {
            cook = {}, gym = {}, music = {}, paint = {},
            comp = {}, book = {}, fridge = nil, seats = {},
        }

        -- lewati sekali untuk ambil posisi model (kursi butuh ini dulu)
        local models = {}
        for _, d in ipairs(lot:GetDescendants()) do
            if d:IsA("Model") then
                local okPos, p = pcall(function() return d:GetPivot().Position end)
                if okPos and p then
                    models[#models + 1] = { obj = d, pos = p,
                        key = tostring(d:GetAttribute("ItemId") or d.Name):lower(),
                        nm = string.lower(d.Name) }
                end
            end
        end

        -- kursi dulu, supaya komputer bisa dicek kedekatannya
        for _, m in ipairs(models) do
            local key = m.key
            if key:find("chair", 1, true) or key:find("stool", 1, true)
               or key:find("seat", 1, true) then
                out.seats[#out.seats + 1] = m.pos
            end
        end

        for _, m in ipairs(models) do
            local key, nm, d, pos = m.key, m.nm, m.obj, m.pos
            local id = tostring(d)
            if d:GetAttribute("BuildId")
               and (d:GetAttribute("FunctionalRefrigerator") == true
                    or nm:find("fridge", 1, true)) then
                if not out.fridge then
                    out.fridge = { id = tostring(d:GetAttribute("BuildId")),
                                   pos = pos, model = d }
                end
            end
            if key:find("fridge", 1, true) or key:find("range", 1, true)
               or key:find("stove", 1, true) or key:find("oven", 1, true) then
                out.cook[#out.cook + 1] = { model = d, pos = pos, id = id }
            elseif key:find("gym", 1, true) then
                out.gym[#out.gym + 1] = { model = d, pos = pos, id = id }
            elseif key:find("guitar", 1, true) or key:find("piano", 1, true)
               or key:find("music", 1, true) or key:find("drum", 1, true)
               or key:find("violin", 1, true)
               or d:GetAttribute("MusicProp") == true then
                out.music[#out.music + 1] = { model = d, pos = pos, id = id }
            elseif key:find("easel", 1, true) then
                out.paint[#out.paint + 1] = { model = d, pos = pos, id = id }
            elseif key:find("computer", 1, true) then
                -- komputer hanya berguna kalau ada kursi di dekatnya
                for _, sp in ipairs(out.seats) do
                    if (sp - pos).Magnitude <= 8 then
                        out.comp[#out.comp + 1] = { model = d, pos = pos, id = id }
                        break
                    end
                end
            elseif key:find("bookcase", 1, true) or key:find("bookshelf", 1, true) then
                out.book[#out.book + 1] = { model = d, pos = pos, id = id }
            end
        end

        st.lotCache = out
        st.lotAt = os.clock()
        return out
    end

    ------------------------------------------------------------
    -- Tempat umum (kalau lot tidak punya alatnya)
    ------------------------------------------------------------
    local CS = game:GetService("CollectionService")

    local function publicSpots(prefixes)
        local out = {}
        for _, m in ipairs(CS:GetTagged("PublicBuild")) do
            if m:IsA("Model") then
                local key = tostring(m:GetAttribute("ItemId") or m.Name):lower()
                for _, p in ipairs(prefixes) do
                    if key:find(p, 1, true) then
                        local ok, pos = pcall(function() return m:GetPivot().Position end)
                        if ok and pos then
                            out[#out + 1] = { model = m, pos = pos, id = m.Name }
                        end
                        break
                    end
                end
            end
        end
        local rp = root()
        if rp and #out > 1 then
            table.sort(out, function(a, b)
                return (a.pos - rp.Position).Magnitude < (b.pos - rp.Position).Magnitude
            end)
        end
        return out
    end

    ------------------------------------------------------------
    -- Sumber per skill: dikembalikan berurutan
    ------------------------------------------------------------
    local function sourcesFor(skill, level)
        local cat = scanLot(false)
        local list = {}
        local bookTier = level >= 7 and 3 or (level >= 4 and 2 or 1)

        local function add(items, kind, extra)
            for _, it in ipairs(items or {}) do
                local s = { kind = kind, model = it.model, pos = it.pos }
                if extra then
                    for k, v in pairs(extra) do s[k] = v end
                end
                s.key = kind .. ":" .. tostring(it.id)
                list[#list + 1] = s
            end
        end

        local activity = ({
            Fitness = "ResearchFitness", Logic = "Program",
            Music = "ResearchMusic", Painting = "ResearchPainting",
            Cooking = "ResearchCooking",
        })[skill]

        if skill == "Fitness" then
            add(cat and cat.gym, "gym")
            add(publicSpots({ "yogamat", "gym" }), "gym")
            if #list == 0 then
                -- alun-alun kota (titik yang dipakai script asli)
                list[#list + 1] = { kind = "gym", pos = Vector3.new(897, 351, 2942),
                                    key = "gym:plaza" }
            end
        elseif skill == "Charisma" then
            list[#list + 1] = { kind = "talk", key = "talk:town" }
        elseif skill == "Logic" then
            add(cat and cat.comp, "computer", { activity = activity })
        elseif skill == "Music" then
            add(cat and cat.music, "music")
            add(publicSpots({ "music", "piano", "guitar", "drum" }), "music")
        elseif skill == "Painting" then
            add(cat and cat.paint, "paint")
            add(publicSpots({ "easel" }), "paint")
        elseif skill == "Cooking" then
            local fridge = cat and cat.fridge
            if fridge then
                list[#list + 1] = { kind = "cook", pos = fridge.pos,
                                    key = "cook:" .. tostring(fridge.id) }
            end
        end

        -- Cadangan terakhir (sama seperti script asli): belajar dari buku.
        -- bookId = <Skill>_<tier>, tier 1/2/3 mengikuti level.
        if activity and cat then
            for _, it in ipairs(cat.book or {}) do
                list[#list + 1] = {
                    kind = "read", bookId = skill .. "_" .. tostring(bookTier),
                    model = it.model, pos = it.pos,
                    key = "read:" .. skill .. ":" .. tostring(it.id),
                }
            end
        end
        return list
    end

    local function pickSource(skill, level)
        for _, s in ipairs(sourcesFor(skill, level)) do
            if not onCooldown(s.key) then return s end
        end
        return nil
    end

    ------------------------------------------------------------
    -- Remote per sistem
    ------------------------------------------------------------
    local function sysRemote(sys)
        local root_ = RS:FindFirstChild(sys)
        local rem = root_ and root_:FindFirstChild("Remotes")
        return rem and rem:FindFirstChild("Request") or nil
    end

    local function lifeRemote(name)
        local ls = RS:FindFirstChild("LifeSystem")
        local rem = ls and ls:FindFirstChild("Remotes")
        return rem and rem:FindFirstChild(name) or nil
    end

    ------------------------------------------------------------
    -- Tindakan per jenis sumber
    ------------------------------------------------------------
    local function startAction(src, skill)
        if src.kind == "gym" then
            local r = sysRemote("GymSystem")
            if not r then return false end
            r:FireServer(src.model, "Use")
            return true
        elseif src.kind == "music" then
            local r = sysRemote("MusicSystem")
            if not r then return false end
            r:FireServer(src.model, "Play")
            return true
        elseif src.kind == "paint" then
            local r = sysRemote("PaintingSystem")
            if not r then return false end
            r:FireServer(src.model, "Paint")
            return true
        elseif src.kind == "computer" then
            local r = sysRemote("ComputerSystem")
            if not r then return false end
            r:FireServer(src.model, "Use", src.activity or "Program")
            return true
        elseif src.kind == "read" then
            local r = sysRemote("ReadingSystem")
            if not r then return false end
            r:FireServer(src.model, "Read", src.bookId)
            return true
        end
        return false
    end

    ------------------------------------------------------------
    -- Watchdog: tunggu sampai level/xp naik
    ------------------------------------------------------------
    local function watch(skill, targetLevel)
        local lv0, xp0 = Skills.skillInfo(skill)
        local gained = false
        local firstGainAt = nil
        local start = os.clock()
        local limit = start + 26
        while S.enabled and os.clock() < limit do
            if Player.isBlocked() then break end
            if Player.needsAttention() then break end
            local lv, xp = Skills.skillInfo(skill)
            if lv > lv0 or xp > xp0 + 0.05 then
                local d = (lv > lv0) and (xp + 100) or (xp - xp0)
                if d > 0 then
                    st.gained[skill] = (st.gained[skill] or 0) + d
                end
                gained = true
                firstGainAt = firstGainAt or os.clock()
                lv0, xp0 = lv, xp
                if lv >= targetLevel or lv >= 10 then break end
            end
            if firstGainAt and os.clock() - firstGainAt > 6.5 then break end
            task.wait(0.7)
        end
        return gained
    end

    ------------------------------------------------------------
    -- Cooking: buka resep dari kulkas lalu masak
    ------------------------------------------------------------
    local function cookOnce(targetLevel)
        if not goHome() then return false end
        local cat = scanLot(true)
        local fridge = cat and cat.fridge
        if not fridge then return false end

        local cs = RS:FindFirstChild("CookingSystem")
        local req = cs and cs:FindFirstChild("Request")
        if not req then return false end

        local pick, got = nil, false
        local conn = req.OnClientEvent:Connect(function(data)
            if type(data) == "table" and data.Event == "Recipes"
               and type(data.Options) == "table" then
                for _, o in ipairs(data.Options) do
                    if type(o) == "table" and o.Available == true and o.Id then
                        pick = tostring(o.Id)
                        break
                    end
                end
                got = true
            end
        end)

        goNear(fridge.pos, 6)
        pcall(function()
            req:FireServer({ Action = "OpenRecipes", FridgeId = fridge.id })
        end)
        local dl = os.clock() + 3
        while not got and os.clock() < dl do task.wait(0.1) end
        pcall(function() conn:Disconnect() end)

        if not pick then
            setCooldown("cook:" .. tostring(fridge.id), 60)
            return false
        end

        local lv0, xp0 = Skills.skillInfo("Cooking")
        pcall(function()
            req:FireServer({ Action = "ChooseRecipe", RecipeId = pick, FridgeId = fridge.id })
        end)

        local mg = cs:FindFirstChild("Minigame")
        local until_ = os.clock() + 35
        local gained = false
        local firstGainAt = nil
        while S.enabled and os.clock() < until_ do
            if Player.isBlocked() then break end
            if Player.needsAttention() then break end
            local lv, xp = Skills.skillInfo("Cooking")
            if lv > lv0 or xp > xp0 + 0.05 then
                gained = true
                firstGainAt = firstGainAt or os.clock()
                lv0, xp0 = lv, xp
                if lv >= targetLevel or lv >= 10 then break end
            end
            -- minigame masak diselesaikan otomatis (sama seperti script asli)
            if mg then pcall(function() mg:FireServer("Auto") end) end
            if firstGainAt and os.clock() - firstGainAt > 6.5 then break end
            task.wait(0.8)
        end
        return gained
    end

    ------------------------------------------------------------
    -- Charisma: ngobrol NPC (ResidentTalk)
    ------------------------------------------------------------
    local function nextTopic(npcId)
        local now = os.clock()
        if (st.talkCooldown["npc:" .. npcId] or 0) > now then return nil end
        for _, topic in ipairs(TOPICS) do
            local k = npcId .. ":" .. topic
            if (st.talkCooldown[k] or 0) <= now then return topic end
        end
        return nil
    end

    local function talkOnce(targetLevel)
        local rtalk = lifeRemote("ResidentTalk")
        if not rtalk then return false end

        local npcs = {}
        local rp = root()
        for _, npc in ipairs(CS:GetTagged("RoburbiaResident")) do
            if npc:IsA("Model") then
                local nm = npc.Name
                if nm:match("^Resident_") or nm:match("^CityHall")
                   or nm == "BambooSpaClerk" then
                    local ok, pos = pcall(function() return npc:GetPivot().Position end)
                    if ok and pos then
                        local d = rp and (pos - rp.Position).Magnitude or 999
                        npcs[#npcs + 1] = { model = npc, pos = pos, id = nm, dist = d }
                    end
                end
            end
        end
        table.sort(npcs, function(a, b) return a.dist < b.dist end)

        for _, npc in ipairs(npcs) do
            local topic = nextTopic(npc.id)
            if topic then
                if npc.dist > 18 then goNear(npc.pos, 8) end
                local lv0, xp0 = Skills.skillInfo("Charisma")
                status("Charisma: ngobrol " .. npc.id .. " (" .. topic .. ")")
                pcall(function() rtalk:FireServer(npc.model, topic) end)
                st.talkCooldown["npc:" .. npc.id] = os.clock() + 12
                st.talkCooldown[npc.id .. ":" .. topic] = os.clock() + 46
                task.wait(1.3)
                local lv, xp = Skills.skillInfo("Charisma")
                if lv > lv0 or xp > xp0 + 0.05 then
                    st.gained.Charisma = (st.gained.Charisma or 0)
                        + ((lv > lv0) and (xp + 100 - xp0) or (xp - xp0))
                    return true
                end
            end
        end
        return false
    end

    ------------------------------------------------------------
    -- Pilih skill berikutnya
    ------------------------------------------------------------
    local function focusList()
        if type(S.focus) == "table" and #S.focus > 0 then
            local out = {}
            for _, s in ipairs(S.focus) do
                if s ~= "All (Lowest First)" then out[#out + 1] = s end
            end
            if #out > 0 then return out end
        end
        return SKILLS_ALL
    end

    -- Skill berikutnya: level terendah dulu (sama seperti script asli),
    -- kalau level sama pakai XP yang paling sedikit.
    -- Hasil kedua: masih ada skill di bawah target (walau sumbernya
    -- sedang cooldown) - dipakai supaya toggle tidak mati keliru.
    local function pickSkill(target)
        local best, bestLv, bestRatio = nil, math.huge, math.huge
        local anyBelow = false
        for _, s in ipairs(focusList()) do
            local lv, xp, need = Skills.skillInfo(s)
            if lv < target and lv < 10 then
                anyBelow = true
                if not onCooldown("nosrc:" .. s) then
                    local ratio = need > 0 and (xp / need) or 0
                    if lv < bestLv or (lv == bestLv and ratio < bestRatio) then
                        best, bestLv, bestRatio = s, lv, ratio
                    end
                end
            end
        end
        return best, anyBelow
    end

    ------------------------------------------------------------
    -- Satu siklus: satu sumber, satu skill
    ------------------------------------------------------------
    function Skills.step()
        if not S.enabled then return false end
        if Player.isBlocked() then
            status("Ditahan: karakter tidak bisa bergerak")
            task.wait(1)
            return true
        end
        if Player.needsAttention() then
            status("Ditahan: Take Care of Myself sedang bekerja")
            task.wait(0.5)
            return true
        end

        cleanCooldowns()
        local target = math.clamp(math.floor(S.targetLevel or 10), 1, 10)
        local skill, anyBelow = pickSkill(target)
        if not skill then
            if not anyBelow then
                status("Selesai: semua skill fokus sudah level " .. tostring(target))
                S.enabled = false
                if Skills.onAutoStop then pcall(Skills.onAutoStop) end
                return false
            end
            status("Menunggu sumber skill (cooldown)")
            task.wait(3)
            return true
        end

        local src = pickSource(skill, Skills.skillInfo(skill))
        if not src then
            setCooldown("nosrc:" .. skill, 45)
            status("Tidak ada sumber untuk " .. skill .. " (45s)")
            task.wait(2)
            return true
        end

        st.working = true
        if src.kind == "talk" then
            status("Charisma: cari NPC")
            talkOnce(target)
        elseif src.kind == "cook" then
            status("Cooking: masak di rumah")
            cookOnce(target)
            task.wait(0.4)
        else
            -- Buku dan komputer ada di rumah: pastikan sudah di lot dulu.
            if src.kind == "read" and not ownedLot() then goHome() end
            if src.pos then goNear(src.pos, 5) end

            -- Gym alun-alun: model belum diketahui, cari setelah tiba.
            if src.kind == "gym" and not src.model then
                local mats = publicSpots({ "yogamat", "gym" })
                if #mats > 0 then
                    src.model, src.pos = mats[1].model, mats[1].pos
                    goNear(src.pos, 4)
                end
            end

            status(string.format("%s: %s", skill, src.kind))
            if not startAction(src, skill) then
                setCooldown(src.key, 45)
                st.working = false
                return true
            end
            local gained = watch(skill, target)
            if not gained then setCooldown(src.key, 45) end
            task.wait(0.4)
        end
        st.working = false
        return true
    end

    function Skills.cfg() return S end
    function Skills.setEnabled(on)
        S.enabled = on and true or false
        if not S.enabled then
            st.working = false
            status("Auto Skill Up OFF")
        else
            status("Auto Skill Up ON (target Lv" .. tostring(S.targetLevel) .. ")")
        end
    end
    Skills.skillNames = SKILLS_ALL
end

-- ============================================================
-- [3e] WEBHOOK (Discord)
--   Kirim embed sederhana berisi informasi akun:
--     - username Roblox
--     - saldo koin (Ekonomi balance akurat)
--     - level player (kalau ada atributnya)
--     - level tiap skill
--     - job yang sedang aktif
--   Warna embed: emas (gold). Footer: ZHX ROBURBIA
--
--   Kirim otomatis tiap interval (kalau toggle ON) dan bisa
--   manual lewat tombol "Test Webhook Now".
-- ============================================================
local Webhook = {}
do
    local W = {
        enabled = false,
        url = "",
        intervalMin = 60,   -- menit (1..720)
    }
    local st = { lastSent = 0, thread = nil, lastError = nil }

    local SKILLS = { "Cooking", "Charisma", "Fitness", "Logic", "Music", "Painting" }

    local function num(v, def)
        local n = tonumber(v)
        if n == nil then return def end
        return n
    end

    -- saldo koin: atribut EconomyBalance di player (akurat, dari server)
    function Webhook.balance()
        local ok, v = pcall(function() return LP:GetAttribute("EconomyBalance") end)
        if ok and v ~= nil then return num(v, 0) end
        return 0
    end

    -- level player: coba beberapa sumber yang mungkin ada
    function Webhook.level()
        for _, name in ipairs({ "PlayerLevel", "Level", "SimLevel", "HouseLevel" }) do
            local ok, v = pcall(function() return LP:GetAttribute(name) end)
            if ok and v ~= nil then return num(v, 0) end
        end
        local ok, v = pcall(function()
            local ls = LP:FindFirstChild("leaderstats")
            local lv = ls and ls:FindFirstChild("Level")
            return lv and lv.Value
        end)
        if ok and v ~= nil then return num(v, 0) end
        return nil
    end

    local NEEDS = { "Hunger", "Energy", "Hygiene", "Bladder", "Fun", "Comfort" }

    -- 100000 -> "100.000" (pemisah ribuan titik)
    local function fmtNum(n)
        local num = math.floor(tonumber(n) or 0)
        local neg = num < 0
        local str = tostring(math.abs(num))
        local out = str
        while true do
            local replaced
            out, replaced = string.gsub(out, "^(%d+)(%d%d%d)", "%1.%2")
            if replaced == 0 then break end
        end
        return (neg and "-" or "") .. out
    end
    Webhook.fmt = fmtNum

    local function needLine()
        local out = {}
        for _, n in ipairs(NEEDS) do
            local v = tonumber(LP:GetAttribute("Need_" .. n)) or 0
            out[#out + 1] = string.format("%s **%d%%**", n, math.floor(v + 0.5))
        end
        return table.concat(out, " · ")
    end

    local function skillLine()
        local out = {}
        for _, s in ipairs(SKILLS) do
            local lv = num(LP:GetAttribute("SkillLevel_" .. s), 1)
            out[#out + 1] = string.format("%s **%d**", s, math.floor(lv))
        end
        return table.concat(out, " · ")
    end

    local function jobLine()
        local active = {}
        if Delivery.cfg().enabled then active[#active + 1] = "Delivery" end
        if Market.cfg().enabled then active[#active + 1] = "Market" end
        if Cook.cfg().enabled then active[#active + 1] = "Cook" end
        if Fishing.cfg().enabled then active[#active + 1] = "Fishing" end
        if Paint.cfg().enabled then active[#active + 1] = "Painting" end
        if Skills.cfg().enabled then active[#active + 1] = "SkillUp" end
        local shift = LP:GetAttribute("JobShift")
        if shift and shift ~= "" then active[#active + 1] = "shift:" .. tostring(shift) end
        if #active == 0 then return "idle" end
        return table.concat(active, ", ")
    end

    function Webhook.buildPayload()
        local bal = Webhook.balance()
        local lv = Webhook.level()
        local fields = {
            { name = "Username", value = "@" .. LP.Name, inline = true },
            { name = "Balance", value = "**" .. fmtNum(bal) .. "** koin", inline = true },
        }
        if lv then
            fields[#fields + 1] = { name = "Player Level", value = "**" .. math.floor(lv) .. "**", inline = true }
        end
        fields[#fields + 1] = { name = "Needs", value = needLine(), inline = false }
        fields[#fields + 1] = { name = "Skills", value = skillLine(), inline = false }
        fields[#fields + 1] = { name = "Aktif", value = jobLine(), inline = false }

        return {
            username = "ZHX ROBURBIA",
            embeds = {
                {
                    title = "CURRENT INFORMATION",
                    color = 0xF1C40F,   -- gold
                    fields = fields,
                    footer = { text = "ZHX ROBURBIA" },
                    timestamp = os.date("!%Y-%m-%dT%H:%M:%SZ"),
                },
            },
        }
    end

    function Webhook.send()
        if W.url == "" or not string.find(W.url, "https://", 1, true) then
            st.lastError = "URL webhook belum diisi"
            return false, st.lastError
        end
        local okPayload, body = pcall(function()
            return game:GetService("HttpService"):JSONEncode(Webhook.buildPayload())
        end)
        if not okPayload then
            st.lastError = "Gagal membuat payload"
            return false, st.lastError
        end

        local ok = pcall(function()
            local req = (syn and syn.request) or (http and http.request)
                or http_request or request
            if req then
                req({
                    Url = W.url,
                    Method = "POST",
                    Headers = { ["Content-Type"] = "application/json" },
                    Body = body,
                })
            else
                error("request tidak tersedia di executor ini")
            end
        end)
        st.lastSent = os.clock()
        if ok then
            st.lastError = nil
            if Webhook.onStatus then pcall(Webhook.onStatus, "Webhook terkirim") end
            return true
        end
        st.lastError = "Gagal mengirim (executor tidak mendukung request)"
        if Webhook.onStatus then pcall(Webhook.onStatus, st.lastError) end
        return false, st.lastError
    end

    local function startLoop()
        if st.thread then return end
        local myGen = (st.gen or 0) + 1
        st.gen = myGen
        st.thread = task.spawn(function()
            while W.enabled and st.gen == myGen do
                -- hanya lewat INTERVAL, tidak pernah kirim karena koin naik
                local waitS = math.clamp(num(W.intervalMin, 60), 1, 720) * 60
                local t0 = os.clock()
                while W.enabled and st.gen == myGen and os.clock() - t0 < waitS do
                    task.wait(1)
                end
                if not W.enabled or st.gen ~= myGen then break end
                pcall(Webhook.send)
            end
            if st.gen == myGen then st.thread = nil end
        end)
    end

    function Webhook.setEnabled(on)
        W.enabled = on and true or false
        if W.enabled then
            startLoop()
            if Webhook.onStatus then pcall(Webhook.onStatus, string.format("Webhook ON (tiap %d menit = %s)", W.intervalMin, Webhook.hourText(W.intervalMin))) end
        else
            st.gen = (st.gen or 0) + 1      -- hentikan loop lama
            st.thread = nil
            if Webhook.onStatus then pcall(Webhook.onStatus, "Webhook OFF") end
        end
    end

    -- dipanggil saat slider interval berubah: mulai ulang hitungan
    function Webhook.restart()
        if not W.enabled then return end
        st.gen = (st.gen or 0) + 1
        st.thread = nil
        startLoop()
    end

    -- teks konversi menit -> jam, mis. 60 -> "1 jam", 45 -> "0,75 jam"
    function Webhook.hourText(minutes)
        local m = math.clamp(tonumber(minutes) or 0, 0, 720)
        local h = m / 60
        local s
        if h == math.floor(h) then
            s = tostring(math.floor(h))
        else
            s = string.format("%.2f", h)
            s = string.gsub(s, "0+$", "")
            s = string.gsub(s, "%.$", "")
            s = string.gsub(s, "%.", ",")
        end
        return s .. " jam"
    end

    function Webhook.cfg() return W end
    function Webhook.lastError() return st.lastError end
end

-- ============================================================
-- [3f] AFK MODE (blank screen / no-render overlay)
--   Layar ditutup panel hitam penuh, di atas semua UI game.
--   Isinya: judul ZHX ROBURBIA, garis pemisah, lalu statistik live
--   (username, koin, level, skill, need, job aktif, status).
--   UI arod sengaja di DisplayOrder lebih tinggi, jadi panel tetap
--   bisa dibuka/dipakai walau layar hitam.
-- ============================================================
local AfkMode = {}
do
    local A = { on = false }
    local gui, root, titleLbl, hud = nil, nil, nil, nil
    local rows = {}          -- label per baris statistik

    -- ==== antrean +COIN (FIFO) ====
    local FEED_MAX = 8            -- maksimal baris tampil
    local FEED_TTL = 10           -- detik tiap entri bertahan
    local gainBox = nil
    local gainRows = {}
    local feed = {}               -- [1] = terbaru, [n] = terlama

    -- garis pemisah blok
    local function addSep(order)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(0.55, 0, 0, 1)
        f.BackgroundColor3 = Color3.fromRGB(57, 255, 20)
        f.BackgroundTransparency = 0.45
        f.BorderSizePixel = 0
        f.LayoutOrder = order
        f.ZIndex = 2
        f.Parent = hud
        return f
    end

    local function holder()
        local ok, h = pcall(function() return gethui() end)
        return (ok and h) or game:GetService("CoreGui")
    end

    local function fmt(n)
        if Webhook and Webhook.fmt then return Webhook.fmt(n) end
        return tostring(math.floor(tonumber(n) or 0))
    end

    local function safeBalance()
        if Webhook and type(Webhook.balance) == "function" then
            local ok, v = pcall(Webhook.balance)
            if ok and v then return v end
        end
        return tonumber(LP:GetAttribute("EconomyBalance")) or 0
    end

    local function safeLevel()
        if Webhook and type(Webhook.level) == "function" then
            local ok, v = pcall(Webhook.level)
            if ok then return v end
        end
        return nil
    end

    local function addRow(order, size, color, bold)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, 0, 0, 0)
        l.AutomaticSize = Enum.AutomaticSize.Y
        l.BackgroundTransparency = 1
        l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
        l.TextSize = size
        l.TextColor3 = color or Color3.fromRGB(225, 255, 230)
        l.TextXAlignment = Enum.TextXAlignment.Center
        l.TextYAlignment = Enum.TextYAlignment.Top
        l.TextWrapped = true
        l.LayoutOrder = order
        l.Text = ""
        l.Parent = hud
        return l
    end

    local function build()
        gui = Instance.new("ScreenGui")
        gui.Name = "ZHX_AFK_Blank"
        gui.IgnoreGuiInset = true
        gui.ResetOnSpawn = false
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        gui.DisplayOrder = -1          -- arod = 10, jadi panel tetap di atas
        gui.Parent = holder()

        -- panel hitam penuh (lebih besar dari layar, tanpa celah)
        root = Instance.new("Frame")
        root.Name = "Blank"
        root.Size = UDim2.new(1, 0, 1, 0)
        root.Position = UDim2.new(0, 0, 0, 0)
        root.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        root.BackgroundTransparency = 0
        root.BorderSizePixel = 0
        root.ZIndex = 1
        root.Parent = gui

        -- kolom tengah yang menampung judul + garis + statistik
        local col = Instance.new("Frame")
        col.Name = "Column"
        col.AnchorPoint = Vector2.new(0.5, 0.5)
        col.Position = UDim2.new(0.5, 0, 0.5, 0)
        col.Size = UDim2.new(0.9, 0, 0.9, 0)
        col.BackgroundTransparency = 1
        col.ZIndex = 2
        col.Parent = root

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Vertical
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        layout.VerticalAlignment = Enum.VerticalAlignment.Center
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.Padding = UDim.new(0, 10)
        layout.Parent = col

        -- judul
        titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(1, 0, 0, 34)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Font = Enum.Font.LuckiestGuy
        titleLbl.TextScaled = true
        titleLbl.TextColor3 = Color3.fromRGB(225, 255, 230)
        titleLbl.Text = HUB_TITLE
        titleLbl.LayoutOrder = 1
        titleLbl.ZIndex = 2
        titleLbl.Parent = col

        -- garis pemisah
        local sep = Instance.new("Frame")
        sep.Name = "Separator"
        sep.Size = UDim2.new(0.7, 0, 0, 2)
        sep.BackgroundColor3 = Color3.fromRGB(57, 255, 20)
        sep.BorderSizePixel = 0
        sep.LayoutOrder = 2
        sep.ZIndex = 2
        sep.Parent = col

        -- wadah statistik (punya layout sendiri: spasi antar baris)
        hud = Instance.new("Frame")
        hud.Name = "Stats"
        hud.Size = UDim2.new(1, 0, 0, 0)
        hud.AutomaticSize = Enum.AutomaticSize.Y
        hud.BackgroundTransparency = 1
        hud.LayoutOrder = 3
        hud.ZIndex = 2
        hud.Parent = col

        local hudLayout = Instance.new("UIListLayout")
        hudLayout.FillDirection = Enum.FillDirection.Vertical
        hudLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        hudLayout.SortOrder = Enum.SortOrder.LayoutOrder
        hudLayout.Padding = UDim.new(0, 14)     -- jarak vertikal antar blok
        hudLayout.Parent = hud

        -- ---------- BLOK 1: USER + LEVEL + COIN + RATA-RATA ----------
        rows.user  = addRow(1, 20, Color3.fromRGB(57, 255, 20), true)
        rows.coin  = addRow(2, 26, Color3.fromRGB(255, 215, 0), true)
        rows.rate  = addRow(3, 17, Color3.fromRGB(240, 200, 90), false)

        addSep(4)

        -- ---------- BLOK 2: SKILL ----------
        rows.skillTitle = addRow(5, 16, Color3.fromRGB(57, 255, 20), true)
        rows.skillTitle.Text = "SKILL"
        rows.skills = addRow(6, 17, nil, false)

        addSep(7)

        -- ---------- BLOK 3: NEED ----------
        rows.needTitle = addRow(8, 16, Color3.fromRGB(57, 255, 20), true)
        rows.needTitle.Text = "NEED"
        rows.needs = addRow(9, 17, nil, false)

        addSep(10)

        -- ---------- BLOK 4: AKTIF ----------
        rows.active = addRow(11, 18, Color3.fromRGB(160, 255, 180), true)

        addSep(12)

        -- ---------- BLOK 5: ANTREAN +COIN (FIFO, maks 8 baris) ----------
        -- Wadah sendiri supaya tiap entri bisa ditumpuk ke bawah
        -- tanpa mengganggu baris statistik di atasnya.
        gainBox = Instance.new("Frame")
        gainBox.Name = "GainFeed"
        gainBox.Size = UDim2.new(1, 0, 0, 0)
        gainBox.AutomaticSize = Enum.AutomaticSize.Y
        gainBox.BackgroundTransparency = 1
        gainBox.LayoutOrder = 13
        gainBox.ZIndex = 2
        gainBox.Parent = hud

        local gLayout = Instance.new("UIListLayout")
        gLayout.FillDirection = Enum.FillDirection.Vertical
        gLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        gLayout.SortOrder = Enum.SortOrder.LayoutOrder
        gLayout.Padding = UDim.new(0, 2)
        gLayout.Parent = gainBox

        for i = 1, FEED_MAX do
            local l = Instance.new("TextLabel")
            l.Size = UDim2.new(1, 0, 0, 20)
            l.BackgroundTransparency = 1
            l.Font = Enum.Font.GothamBold
            l.TextSize = 17
            l.TextColor3 = Color3.fromRGB(255, 215, 0)
            l.TextXAlignment = Enum.TextXAlignment.Center
            l.LayoutOrder = i
            l.Text = ""
            l.Visible = false
            l.ZIndex = 2
            l.Parent = gainBox
            gainRows[i] = l
        end
    end

    local function refresh()
        if not A.on or not hud then return end
        local skills, needs, act = {}, {}, {}

        -- Level menempel di sebelah username
        local lv = safeLevel()
        local userLine = "USER  ·  " .. LP.Name
        if lv then userLine = userLine .. "  (Lv " .. math.floor(lv) .. ")" end
        rows.user.Text = userLine

        rows.coin.Text = fmt(safeBalance()) .. " COIN"

        -- Rata-rata coin per menit (dihitung tiap 40 detik)
        rows.rate.Text = "RATA-RATA  " .. fmtRate() .. " COIN / MENIT"

        -- SKILL: "Cooking 1 | Charisma 5 | ..."
        for _, s in ipairs({ "Cooking", "Charisma", "Fitness", "Logic", "Music", "Painting" }) do
            local v = tonumber(LP:GetAttribute("SkillLevel_" .. s)) or 1
            skills[#skills + 1] = s .. " " .. math.floor(v)
        end
        rows.skills.Text = table.concat(skills, "  |  ")

        -- NEED: "Hunger 82% | Energy 64% | ..."
        for _, n in ipairs({ "Hunger", "Energy", "Hygiene", "Bladder", "Fun", "Comfort" }) do
            local v = tonumber(LP:GetAttribute("Need_" .. n)) or 0
            needs[#needs + 1] = n .. " " .. math.floor(v + 0.5) .. "%"
        end
        rows.needs.Text = table.concat(needs, "  |  ")

        if Delivery.cfg().enabled then act[#act + 1] = "Delivery" end
        if Market.cfg().enabled then act[#act + 1] = "Market" end
        if Cook.cfg().enabled then act[#act + 1] = "Cook" end
        if Fishing.cfg().enabled then act[#act + 1] = "Fishing" end
        if InstFish.cfg().enabled then act[#act + 1] = "InstantFish" end
        if Paint.cfg().enabled then act[#act + 1] = "Painting" end
        if Skills.cfg().enabled then act[#act + 1] = "SkillUp" end
        rows.active.Text = "AKTIF   " .. (#act > 0 and table.concat(act, ", ") or "idle")

        renderFeed()
    end

    -- ---- sembunyikan GUI bawaan game selama AFK ----
    local hidden = {}
    local conn = nil

    local function shouldHide(g)
        if not g:IsA("ScreenGui") then return false end
        -- overlay AFK sendiri, panel hub, dan FPS Monitor tetap terlihat
        if g.Name == "ZHX_AFK_Blank" or g.Name == "455HubGui"
            or g.Name == "ZHX_FPS_Monitor" then return false end
        return true
    end

    local function hideGuis()
        hidden = {}
        local function scan(rootNode)
            if not rootNode then return end
            for _, g in ipairs(rootNode:GetChildren()) do
                if shouldHide(g) then
                    hidden[#hidden + 1] = { gui = g, was = g.Enabled }
                    pcall(function() g.Enabled = false end)
                end
            end
        end
        pcall(function() scan(LP:FindFirstChild("PlayerGui")) end)
        pcall(function() scan(holder()) end)

        if conn then pcall(function() conn:Disconnect() end); conn = nil end
        local pg = LP:FindFirstChild("PlayerGui")
        if pg then
            conn = pg.ChildAdded:Connect(function(g)
                if A.on and shouldHide(g) then
                    pcall(function() g.Enabled = false end)
                end
            end)
        end
    end

    local function showGuis()
        if conn then pcall(function() conn:Disconnect() end); conn = nil end
        for _, rec in ipairs(hidden) do
            pcall(function()
                if rec.gui and rec.gui.Parent then
                    rec.gui.Enabled = rec.was ~= false
                end
            end)
        end
        hidden = {}
    end

    -- ---- pelacak koin masuk ----
    -- refresh() lebih awal dari fungsi-fungsi ini, jadi dipakai
    -- forward declaration lalu diisi di bawah.
    local renderFeed = function() end
    local fmtRate = function() return "0" end

    -- Rata-rata coin/menit.
    -- Penghasilan random per job, jadi diambil rata-rata dari jendela waktu
    -- bergulir: total coin masuk selama jendela / menit.
    local RATE_WINDOW = 40          -- detik per hitungan
    local rateTotal = 0             -- coin masuk dalam jendela berjalan
    local rateLastAt = os.clock()   -- awal jendela
    local ratePerMin = 0            -- hasil terakhir

    local function tickRate()
        local now = os.clock()
        local dt = now - rateLastAt
        if dt < RATE_WINDOW then return end
        ratePerMin = rateTotal * (60 / dt)
        rateTotal = 0
        rateLastAt = now
    end

    fmtRate = function()
        local v = math.floor(ratePerMin + 0.5)
        if v >= 1000 then return fmt(v) end
        return tostring(v)
    end

    -- Antrean FIFO: [1] terbaru, [n] terlama.
    local function pushFeed(amount, reason)
        table.insert(feed, 1, {
            amount = amount,
            reason = tostring(reason or "other"),
            at = os.clock(),
        })
        while #feed > FEED_MAX do table.remove(feed) end
    end

    -- Buang entri yang sudah lewat 10 detik.
    local function pruneFeed()
        local now = os.clock()
        for i = #feed, 1, -1 do
            if now - feed[i].at >= FEED_TTL then table.remove(feed, i) end
        end
    end

    renderFeed = function()
        if not gainBox then return end
        pruneFeed()
        for i = 1, FEED_MAX do
            local lbl = gainRows[i]
            if lbl then
                local e = feed[i]
                if e then
                    lbl.Text = "+" .. fmt(e.amount) .. " COIN  ·  " .. e.reason
                    -- entri paling baru paling terang, makin lama makin pudar
                    local age = os.clock() - e.at
                    lbl.TextTransparency = math.clamp(age / FEED_TTL, 0, 1) * 0.55
                    lbl.Visible = true
                else
                    lbl.Text = ""
                    lbl.Visible = false
                end
            end
        end
    end

    function AfkMode.lastGain()
        pruneFeed()          -- entri kedaluwarsa jangan dilaporkan
        if feed[1] then return feed[1] end
        return { amount = 0, reason = "other", at = 0 }
    end

    -- Dipanggil dari listener EconomyEvent (Delta + Reason dari server)
    function AfkMode.reportGain(amount, reason)
        local n = tonumber(amount) or 0
        if n <= 0 then return end
        pushFeed(n, reason)
        rateTotal = rateTotal + n
        tickRate()
    end

    function AfkMode.setOn(on)
        A.on = on and true or false
        if A.on then
            if not gui or not root or not root.Parent then pcall(build) end
            if root then root.Visible = true end
            pcall(hideGuis)
            pcall(refresh)
            AfkMode.loop = task.spawn(function()
                while A.on do
                    pcall(refresh)
                    -- feed perlu lebih sering supaya fade 10 detik terlihat
                    pcall(renderFeed)
                    pcall(tickRate)
                    task.wait(0.5)
                end
            end)
        else
            if root then root.Visible = false end
            pcall(showGuis)
        end
    end

    function AfkMode.isOn() return A.on end
    function AfkMode.destroy()
        A.on = false
        pcall(showGuis)
        if gui then pcall(function() gui:Destroy() end) end
        gui, root, titleLbl, hud, rows = nil, nil, nil, nil, {}
    end
end

-- ============================================================
-- [3h] FPS MONITOR
-- Kapsul vertikal kecil (neon hijau) berisi FPS, MS, MEM.
--   - bisa di-drag, default tengah-atas
--   - warna angka mengikuti kondisi: hijau / kuning / merah
--   - angka dihaluskan (moving average) + toleransi ambang supaya
--     tidak berkedip saat nilainya naik-turun tipis
--   - DisplayOrder tinggi: tetap terlihat walau AFK Mode aktif
--   - murah: satu koneksi Heartbeat, teks hanya ditulis bila berubah
-- ============================================================
local FpsMon = {}
do
    local F = {
        on = false,
        fpsGood = 50,       -- FPS >= ini = hijau
        fpsWarn = 25,       -- FPS >= ini = kuning, di bawah = merah
        msGood  = 80,       -- ping <= ini = hijau
        msWarn  = 160,      -- ping <= ini = kuning
        smooth  = 0.18,     -- bobot nilai baru (kecil = lebih halus)
        window  = 0.5,      -- detik per sampel
    }

    -- Waktu script mulai dieksekusi. Dihitung SEJAK AWAL, bukan saat
    -- indikator dinyalakan, supaya uptime mencerminkan umur script.
    local BOOT_TIME = os.clock()

    local gui, pill, dragArea
    local cells = {}
    local conn = nil
    local lastText = {}

    -- Nilai yang sudah dihaluskan
    local fpsAvg  = 60
    local pingAvg = 40

    -- Nilai yang sedang DITAMPILKAN (untuk deadband anti-kedip)
    local shown = { ms = -1, fps = -1 }

    -- state histeresis per metrik: 1=hijau 2=kuning 3=merah
    local stMs, stFps = 1, 1

    local acc, accN = 0, 0

    local NEON   = Color3.fromRGB(57, 255, 20)
    local YELLOW = Color3.fromRGB(255, 214, 64)
    local RED    = Color3.fromRGB(255, 70, 70)
    local DIM    = Color3.fromRGB(120, 190, 140)
    local BG     = Color3.fromRGB(4, 14, 8)

    local function holder()
        local ok, h = pcall(function() return gethui() end)
        return (ok and h) or game:GetService("CoreGui")
    end

    ------------------------------------------------------------
    -- Histeresis: ambang naik dan turun dibedakan 12%.
    -- Tanpa ini, angka yang duduk tepat di ambang akan berkedip
    -- hijau-kuning setiap kali update.
    -- higherBetter = true untuk FPS (makin besar makin baik).
    ------------------------------------------------------------
    local function stepState(st, v, good, warn, higherBetter)
        local b = 0.12
        if higherBetter then
            if st == 1 then
                if v < good * (1 - b) then
                    st = (v >= warn * (1 - b)) and 2 or 3
                end
            elseif st == 2 then
                if v >= good * (1 + b) then st = 1
                elseif v < warn * (1 - b) then st = 3 end
            else
                if v >= warn * (1 + b) then
                    st = (v >= good * (1 + b)) and 1 or 2
                end
            end
        else
            if st == 1 then
                if v > good * (1 + b) then
                    st = (v <= warn * (1 + b)) and 2 or 3
                end
            elseif st == 2 then
                if v <= good * (1 - b) then st = 1
                elseif v > warn * (1 + b) then st = 3 end
            else
                if v <= warn * (1 - b) then
                    st = (v <= good * (1 - b)) and 1 or 2
                end
            end
        end
        return st
    end

    local function colorOf(st)
        if st == 1 then return NEON end
        if st == 2 then return YELLOW end
        return RED
    end

    ------------------------------------------------------------
    -- Data asli dari Stats (bukan tebakan)
    ------------------------------------------------------------
    local function readPing()
        local out = nil
        pcall(function()
            local net = game:GetService("Stats").Network
            local item = net and net.ServerStatsItem["Data Ping"]
            if item then out = item:GetValue() end
        end)
        return out
    end

    -- Uptime: durasi sejak script dieksekusi, format jam:menit:detik.
    -- Dihitung dari BOOT_TIME, jadi tetap benar walau indikator baru
    -- dinyalakan belakangan.
    local function uptimeText()
        local t = math.max(0, math.floor(os.clock() - BOOT_TIME))
        local h = math.floor(t / 3600)
        local m = math.floor((t % 3600) / 60)
        local s = t % 60
        return string.format("%02d:%02d:%02d", h, m, s)
    end

    ------------------------------------------------------------
    -- Bangun kapsul: pipih, horizontal (MS | UPTIME | FPS)
    ------------------------------------------------------------
    local function makeCell(order, width)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(0, width or 46, 1, 0)
        l.BackgroundTransparency = 1
        l.Font = Enum.Font.GothamBold
        l.TextSize = 12
        l.TextColor3 = DIM
        l.TextXAlignment = Enum.TextXAlignment.Center
        l.TextYAlignment = Enum.TextYAlignment.Center
        l.LayoutOrder = order
        l.Text = ""
        l.Parent = pill
        return l
    end

    -- Garis pemisah tipis antar info: "10 MS | 01:59:31 | 60 FPS"
    local function makeSep(order)
        local f = Instance.new("Frame")
        f.Size = UDim2.new(0, 1, 0, 12)
        f.BackgroundColor3 = DIM
        f.BackgroundTransparency = 0.6
        f.BorderSizePixel = 0
        f.LayoutOrder = order
        f.Parent = pill
        return f
    end

    local function build()
        gui = Instance.new("ScreenGui")
        gui.Name = "ZHX_FPS_Monitor"
        gui.IgnoreGuiInset = true
        gui.ResetOnSpawn = false
        gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        gui.DisplayOrder = 20        -- di atas arod (10) dan AFK (-1)
        gui.Parent = holder()

        pill = Instance.new("Frame")
        pill.Name = "Pill"
        pill.AnchorPoint = Vector2.new(0.5, 0)
        pill.Position = UDim2.new(0.5, 0, 0, 10)   -- default: tengah atas
        -- 42 (ms) + 1 + 68 (uptime) + 1 + 46 (fps) + padding kiri/kanan
        pill.Size = UDim2.new(0, 182, 0, 26)       -- kecil & pipih
        pill.BackgroundColor3 = BG
        pill.BackgroundTransparency = 0.2
        pill.BorderSizePixel = 0
        pill.Active = true
        pill.Parent = gui

        -- radius = tinggi/2 -> bentuk kapsul penuh (bukan kotak)
        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = pill

        local stroke = Instance.new("UIStroke")
        stroke.Color = NEON
        stroke.Thickness = 1
        stroke.Transparency = 0.35
        stroke.Parent = pill

        local pad = Instance.new("UIPadding")
        pad.PaddingLeft = UDim.new(0, 8)
        pad.PaddingRight = UDim.new(0, 8)
        pad.Parent = pill

        local layout = Instance.new("UIListLayout")
        layout.FillDirection = Enum.FillDirection.Horizontal
        layout.SortOrder = Enum.SortOrder.LayoutOrder
        layout.VerticalAlignment = Enum.VerticalAlignment.Center
        layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        layout.Padding = UDim.new(0, 0)
        layout.Parent = pill

        -- urutan: MS | UPTIME | FPS
        cells.ms     = makeCell(1, 42)
        makeSep(2)
        cells.uptime = makeCell(3, 68)
        makeSep(4)
        cells.fps    = makeCell(5, 46)

        dragArea = pill
    end

    -- drag: aman di semua executor (tidak memakai AbsoluteSize)
    local dragging, dragStart, startPos = false, nil, nil
    local function bindDrag()
        local input = game:GetService("UserInputService")
        dragArea.InputBegan:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1
                or i.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = i.Position
                startPos = pill.Position
            end
        end)
        input.InputChanged:Connect(function(i)
            if not dragging then return end
            if i.UserInputType == Enum.UserInputType.MouseMovement
                or i.UserInputType == Enum.UserInputType.Touch then
                local d = i.Position - dragStart
                pill.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + d.X,
                    startPos.Y.Scale, startPos.Y.Offset + d.Y)
            end
        end)
        input.InputEnded:Connect(function(i)
            if i.UserInputType == Enum.UserInputType.MouseButton1
                or i.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
    end

    local function setText(cell, key, txt)
        if lastText[key] ~= txt then
            lastText[key] = txt
            cell.Text = txt
        end
    end

    -- Deadband: nilai tampil hanya berubah kalau selisihnya cukup besar.
    -- Ini yang menghilangkan kedip "naik-turun 1 angka" di layar.
    local function quantize(prev, cur, dead)
        if prev < 0 then return cur end
        if math.abs(cur - prev) >= dead then return cur end
        return prev
    end

    local function start()
        if conn then return end
        conn = game:GetService("RunService").Heartbeat:Connect(function(dt)
            acc = acc + dt
            accN = accN + 1
            if acc < F.window then return end

            -- FPS dari jumlah frame / waktu (jendela 0.5 dtk, bukan 5 frame)
            local fpsNow = accN / math.max(acc, 0.0001)
            acc, accN = 0, 0

            local ping = readPing()

            local a = F.smooth
            fpsAvg = fpsAvg + (fpsNow - fpsAvg) * a
            if ping then pingAvg = pingAvg + (ping - pingAvg) * a end

            -- ---- MS (ping) ----
            local msShow = quantize(shown.ms, math.floor(pingAvg + 0.5), 4)
            shown.ms = msShow
            setText(cells.ms, "ms", msShow .. " MS")
            if ping then
                stMs = stepState(stMs, pingAvg, F.msGood, F.msWarn, false)
                cells.ms.TextColor3 = colorOf(stMs)
            else
                cells.ms.TextColor3 = DIM
                setText(cells.ms, "ms", "-- MS")
            end

            -- ---- UPTIME (sejak script dieksekusi) ----
            setText(cells.uptime, "uptime", uptimeText())
            cells.uptime.TextColor3 = DIM

            -- ---- FPS ----
            local fpsShow = quantize(shown.fps, math.floor(fpsAvg + 0.5), 2)
            shown.fps = fpsShow
            setText(cells.fps, "fps", fpsShow .. " FPS")
            stFps = stepState(stFps, fpsAvg, F.fpsGood, F.fpsWarn, true)
            cells.fps.TextColor3 = colorOf(stFps)
        end)
    end

    local function stop()
        if conn then
            pcall(function() conn:Disconnect() end)
            conn = nil
        end
    end

    function FpsMon.setOn(on)
        on = on and true or false
        if on == F.on then return end
        F.on = on
        shared.fpsMonitor = on
        if on then
            if not gui or not gui.Parent then
                pcall(build)
                pcall(bindDrag)
            end
            if gui then gui.Enabled = true end
            pcall(start)
        else
            pcall(stop)
            if gui then gui.Enabled = false end
        end
    end

    function FpsMon.cfg() return F end
    function FpsMon.isOn() return F.on end
    function FpsMon.destroy()
        pcall(stop)
        if gui then pcall(function() gui:Destroy() end) end
        gui, pill, dragArea, cells = nil, nil, nil, {}
    end
end

-- ============================================================
-- [4] UI (arod)
-- ============================================================
local AROD_URL = "https://raw.githubusercontent.com/Religius-Star/Main/refs/heads/main/ui%20libary/arod.luau"

-- ------------------------------------------------------------
-- Perbesar UI +20% (permintaan): konstanta tata letak arod
-- diubah SEBELUM library dimuat. Ini cara paling aman karena
-- arod tetap menghitung sendiri tinggi tiap baris dan memotong
-- tinggi window sesuai layar (kalau pakai UIScale, bagian bawah
-- window bisa keluar layar di HP).
-- Kalau versi library berubah dan pola tidak cocok, tidak ada
-- yang berubah - UI hanya tetap di ukuran aslinya.
-- ------------------------------------------------------------
local function scaleArodSource(src)
    -- ganti pola (pertama kali ketemu)
    local function sub(pat, to)
        src = string.gsub(src, pat, to, 1)
    end
    -- ganti teks persis (semua yang ketemu); pakai ini untuk potongan
    -- kode yang mengandung karakter khusus pola Lua seperti ( ) .
    local function lit(from, to)
        local out, i = {}, 1
        while true do
            local a, b = string.find(src, from, i, true)
            if not a then break end
            out[#out + 1] = string.sub(src, i, a - 1)
            out[#out + 1] = to
            i = b + 1
        end
        out[#out + 1] = string.sub(src, i)
        src = table.concat(out)
    end
    sub("WIN_W%s*=%s*200",       "WIN_W = 368")
    sub("WIN_MIN_W%s*=%s*160",   "WIN_MIN_W = 294")
    sub("WIN_MAR%s*=%s*12",      "WIN_MAR = 18")
    sub("WIN_GAP%s*=%s*8",       "WIN_GAP = 13")
    sub("WIN_Y%s*=%s*8",         "WIN_Y = 13")
    sub("TITLE_H%s*=%s*36",      "TITLE_H = 48")
    sub("_ROW_PAD%s*=%s*12",     "_ROW_PAD = 18")
    sub("_SCROLL_PAD%s*=%s*5",   "_SCROLL_PAD = 8")
    sub("_FOLDER_PAD%s*=%s*4",   "_FOLDER_PAD = 7")
    sub("row%s*=%s*{ { size = 12, lines = 4 } }",    "row    = { { size = 18, lines = 4 } }")
    sub("note%s*=%s*{ { size = 11, lines = 4 } }",   "note   = { { size = 17, lines = 4 } }")
    sub("header%s*=%s*{ { size = 10, lines = 2 } }", "header = { { size = 15, lines = 2 } }")
    sub("head%s*=%s*{ { size = 10, lines = 3 } }",   "head   = { { size = 15, lines = 3 } }")
    sub("path%s*=%s*{ { size = 10, lines = 2 } }",   "path   = { { size = 15, lines = 2 } }")
    sub("title%s*=%s*{ { size = 15, lines = 1 }, { size = 14, lines = 1 }, { size = 13, lines = 1 }, "
        .. "{ size = 12, lines = 2 }, { size = 10, lines = 2 } }",
        "title  = { { size = 23, lines = 1 }, { size = 22, lines = 1 }, { size = 21, lines = 1 }, "
        .. "{ size = 18, lines = 2 }, { size = 15, lines = 2 } }")
    sub("maxH%s*=%s*380",        "maxH = 513")
    sub("minH%s*=%s*70",         "minH = 95")

    -- Tinggi baris (px) ikut naik. Semua nilai di bawah dihitung dari
    -- nilai ASLI arod (200px) dikali 1.56. Diganti lewat peta placeholder
    -- supaya hasil satu penggantian tidak tertukar dengan pola lain.
    local SIZE_MAP = {
        [1] = { { "UDim2.new(1, 0, 0, 34)", "UDim2.new(1, 0, 0, 53)" },   -- tombol/toggle/row
                { "UDim2.new(1, 0, 0, 32)", "UDim2.new(1, 0, 0, 50)" },   -- row dalam folder
                { "UDim2.new(1, 0, 0, 44)", "UDim2.new(1, 0, 0, 69)" },   -- dropdown
                { "UDim2.new(1, 0, 0, 30)", "UDim2.new(1, 0, 0, 47)" },   -- tab
                { "UDim2.new(1, 0, 0, 24)", "UDim2.new(1, 0, 0, 37)" },   -- judul section
                { "UDim2.new(1, 0, 0, 22)", "UDim2.new(1, 0, 0, 34)" },   -- label
                { "UDim2.new(1, 0, 0, 20)", "UDim2.new(1, 0, 0, 31)" },   -- label dalam folder
                { "UDim2.new(1, 0, 0, 60)", "UDim2.new(1, 0, 0, 94)" },   -- slider
                { "UDim2.new(1, 0, 0, 54)", "UDim2.new(1, 0, 0, 84)" },   -- text box
                { "UDim2.new(1, 0, 0, 28)", "UDim2.new(1, 0, 0, 44)" },   -- opsi dropdown
                { "UDim2.new(0, 24, 0, 24)", "UDim2.new(0, 37, 0, 37)" }, -- tutup/lipat
                { "UDim2.new(0, 36, 0, 20)", "UDim2.new(0, 56, 0, 31)" }, -- kotak angka slider
                { "UDim2.new(0, 44, 0, 22)", "UDim2.new(0, 69, 0, 34)" }, -- tombol keybind
                { "UDim2.new(0, 22, 0, 22)", "UDim2.new(0, 34, 0, 34)" }, -- clear keybind
                { "UDim2.new(0, 32, 0, 18)", "UDim2.new(0, 50, 0, 28)" }, -- pill toggle
                { "UDim2.new(0, 12, 0, 12)", "UDim2.new(0, 19, 0, 19)" }, -- knob toggle
                { "UDim2.new(1, -16, 0, 22)", "UDim2.new(1, -25, 0, 34)" },
                { "UDim2.new(1, -60, 0, 20)", "UDim2.new(1, -94, 0, 31)" },
        },
        [2] = { { "_rowHeight(th, 34, _ROW_PAD)", "_rowHeight(th, 53, _ROW_PAD)" },
                { "_rowHeight(th, 32, _ROW_PAD)", "_rowHeight(th, 50, _ROW_PAD)" },
                { "_rowHeight(th, 30, 10)", "_rowHeight(th, 47, 16)" },
                { "_rowHeight(th, 24, 10)", "_rowHeight(th, 37, 16)" },
                { "_rowHeight(th, 22, 10)", "_rowHeight(th, 34, 16)" },
                { "_rowHeight(th, 22, 6)", "_rowHeight(th, 34, 9)" },
                { "_rowHeight(th, 20, 6)", "_rowHeight(th, 31, 9)" },
                { "_rowHeight(th, 20, 2)", "_rowHeight(th, 31, 3)" },
        },
    }
    -- ---- POSISI TOMBOL HEADER ----
    -- Tombol close/lipat diperbesar (37px) tapi posisinya masih lama
    -- (-6 dan -34) sehingga saling menimpa dan menutupi judul.
    -- Di sini posisinya ikut digeser agar tidak bertumpuk.
    lit("closeBtn.Position           = UDim2.new(1, -6, 0.5, 0)",
        "closeBtn.Position           = UDim2.new(1, -6, 0.5, 0)")
    lit("colBtn.Position           = UDim2.new(1, -34, 0.5, 0)",
        "colBtn.Position           = UDim2.new(1, -48, 0.5, 0)")
    lit("titleLbl.Size             = UDim2.new(1, -(titleTextX + 64), 1, -4)",
        "titleLbl.Size             = UDim2.new(1, -(titleTextX + 88), 1, -4)")
    lit("_fitLabel(titleLbl, w - (titleTextX + 64), _STEPS.title)",
        "_fitLabel(titleLbl, w - (titleTextX + 88), _STEPS.title)")

    -- ---- MINIMIZE COMPACT ----
    -- Saat di-minimize, window jadi bar sempit: hanya ikon + "ZHX" +
    -- tombol + dan X. Saat dibuka lagi, ukuran & judul penuh kembali.
    local COLLAPSED_W = 150
    local function patchCollapsed()
        lit("local collapsed: boolean = false",
            "local collapsed: boolean = false local ZHX_fullTitle = titleLbl.Text "
            .. "local function zhxSetCollapsed(on) "
            .. "if on then titleLbl.Text = \"ZHX\" "
            .. "titleLbl.Size = UDim2.new(1, -(titleTextX + 88), 1, -4) "
            .. "titleLbl.TextXAlignment = Enum.TextXAlignment.Left else "
            .. "titleLbl.Text = ZHX_fullTitle "
            .. "titleLbl.Size = UDim2.new(1, -(titleTextX + 88), 1, -4) "
            .. "titleLbl.TextXAlignment = Enum.TextXAlignment.Left end "
            .. "local okT = pcall(_fitLabel, titleLbl, "
            .. "(on and " .. tostring(COLLAPSED_W - 40) .. " or (winData.w - (titleTextX + 64))), _STEPS.title) "
            .. "end")
        lit("colImage.Image = _icon(\"plus\") or \"\"",
            "colImage.Image = _icon(\"plus\") or \"\" zhxSetCollapsed(true)")
        lit("colImage.Image = _icon(\"minus\") or \"\"",
            "colImage.Image = _icon(\"minus\") or \"\" zhxSetCollapsed(false)")
        -- lebar saat collapsed (size langsung di place() dan tween di setCollapsed)
        lit("frame.Size = UDim2.new(0, w, 0, collapsed and T.TITLE_H or fitHeight())",
            "frame.Size = UDim2.new(0, collapsed and " .. tostring(COLLAPSED_W) .. " or w, "
            .. "0, collapsed and T.TITLE_H or fitHeight())")
        lit("twMed(frame, { Size = UDim2.new(0, winData.w, 0, T.TITLE_H) })",
            "twMed(frame, { Size = UDim2.new(0, " .. tostring(COLLAPSED_W) .. ", 0, T.TITLE_H) })")
    end
    local okCollapse = pcall(patchCollapsed)

    -- Tahap 1: ganti teks asli dengan placeholder dulu
    local tokens = {}
    for pass = 1, 2 do
        tokens[pass] = {}
        for i, entry in ipairs(SIZE_MAP[pass]) do
            local from, to = entry[1], entry[2]
            if string.find(src, from, 1, true) then
                local tok = "@@ZHXSZ" .. pass .. "_" .. i .. "@@"
                lit(from, tok)
                tokens[pass][i] = { tok = tok, to = to }
            end
        end
    end
    -- Tahap 2: placeholder -> ukuran final
    for pass = 1, 2 do
        for _, t in pairs(tokens[pass]) do
            lit(t.tok, t.to)
        end
    end
    return src
end

local arodSource = game:HttpGet(AROD_URL)
do
    local ok, scaled = pcall(scaleArodSource, arodSource)
    if ok and type(scaled) == "string" and #scaled > 0 then arodSource = scaled end
end
local Library = loadstring(arodSource)()

-- Tema neon hijau (custom, sesuai palette arod)
Library:AddTheme("NeonGreen", {
    BG         = Color3.fromRGB(4, 14, 8),
    SURFACE    = Color3.fromRGB(8, 30, 16),
    SURFACE2   = Color3.fromRGB(14, 52, 28),
    BORDER     = Color3.fromRGB(30, 120, 60),
    ACCENT     = Color3.fromRGB(57, 255, 20),
    ACCENT_DIM = Color3.fromRGB(28, 140, 20),
    TEXT       = Color3.fromRGB(225, 255, 230),
    TEXT_DIM   = Color3.fromRGB(120, 190, 140),
})
Library:SetTheme("NeonGreen")

-- pastikan panel arod selalu di ATAS overlay AFK
pcall(function()
    local ok, h = pcall(function() return gethui() end)
    local holder = (ok and h) or game:GetService("CoreGui")
    local g = holder:FindFirstChild("455HubGui")
    if g then g.DisplayOrder = 10 end
end)

local Window = Library:CreateWindow(HUB_TITLE, "cpu")


-- Pesan singkat di tab Misc kalau ada aksi ditolak (lock silang)
local noticeLabel
local function notice(msg)
    if noticeLabel then noticeLabel:Set(msg) end
    logLine("ZHX", msg)
end

-- ------------------------------------------------------------
-- Lock silang + pause saat Player bekerja
-- Hanya satu fitur job (Delivery/Market) boleh aktif. Player
-- boleh aktif bersama, tapi saat Player bekerja, job dihentikan
-- sementara lalu dilanjutkan setelah Player selesai.
-- ------------------------------------------------------------
-- Job yang ditahan saat Player bekerja. Bisa lebih dari satu.
local pausedList = {}
local jobsPaused = false

local function setDeliveryEnabled(on)
    local D = Delivery.cfg()
    if on then
        if Market.cfg().enabled then
            D.enabled = false
            return false, "Tidak bisa: Auto Market masih ON. Matikan dulu."
        end
        D.enabled = true
        task.spawn(function() pcall(Delivery.start) end)
    else
        D.enabled = false
        task.spawn(function() pcall(Delivery.stop) end)
    end
    return true
end

local function setMarketEnabled(on)
    local M = Market.cfg()
    if on then
        if Delivery.cfg().enabled then
            M.enabled = false
            return false, "Tidak bisa: Auto Delivery masih ON. Matikan dulu."
        end
        M.enabled = true
        task.spawn(function() pcall(Market.start) end)
    else
        M.enabled = false
        task.spawn(function() pcall(Market.stop) end)
    end
    return true
end

-- ------------------------------------------------------------
-- Lock silang semua job / fokus karakter.
-- Karakter cuma bisa mengerjakan satu hal: job (Delivery/Market)
-- atau auto job baru atau Skills. Hanya satu yang boleh ON.
-- ------------------------------------------------------------
local JOB_REG = {
    delivery = { label = "Auto Delivery", get = function() return Delivery.cfg() end,
        on = setDeliveryEnabled },
    market   = { label = "Auto Market",   get = function() return Market.cfg() end,
        on = setMarketEnabled },
    cook     = { label = "Auto Cook",     get = function() return Cook.cfg() end,
        on = Cook.setEnabled },
    fishing  = { label = "Auto Fishing",  get = function() return Fishing.cfg() end,
        on = Fishing.setEnabled },
    instfish = { label = "Instant Fishing", get = function() return InstFish.cfg() end,
        on = InstFish.setEnabled },
    paint    = { label = "Auto Painting", get = function() return Paint.cfg() end,
        on = Paint.setEnabled },
    skills   = { label = "Auto Skill Up", get = function() return Skills.cfg() end,
        on = Skills.setEnabled },
}

local function activeJobKey()
    for key, reg in pairs(JOB_REG) do
        if reg.get().enabled then return key end
    end
    return nil
end

-- Nama fungsi ini dipakai semua toggle job baru.
-- on=true  -> matikan job lain dulu, baru nyalakan yang ini
-- on=false -> cukup matikan yang ini
function setJobEnabled(key, on)
    local reg = JOB_REG[key]
    if not reg then return false, "Job tidak dikenal" end
    if not on then
        reg.on(false)
        return true
    end
    local cur = activeJobKey()
    if cur and cur ~= key then
        local other = JOB_REG[cur]
        other.on(false)
        task.wait(0.4)
    end
    local ok, why = reg.on(true)
    if ok == false then return false, why end
    return true
end

-- ---------------- TAB: AUTO DELIVERY v6.1 ----------------
local deliveryFolder = Window:CreateFolder("AUTO DELIVERY v6.2", "truck")

local dStatus = deliveryFolder:Label("Siap")

local dToggle = deliveryFolder:Toggle("Aktifkan Auto Delivery", false, function(on)
    local ok, why = setJobEnabled("delivery", on)
    if not ok then
        dToggle:Set(false)
        dStatus:Set(why)
        notice(why)
    else
        notice(on and "Auto Delivery ON" or "Auto Delivery OFF")
    end
end, "play")

deliveryFolder:Section("Penanganan Titik")
local dRetry = deliveryFolder:Toggle("Retry saat belum terbaca sampai", true, function(v)
    Delivery.cfg().retryOn = v
end, "redo")
local dStuck = deliveryFolder:Toggle("Stuck detector", true, function(v)
    Delivery.cfg().stuckOn = v
end, "alert-triangle")
local dStuckT = deliveryFolder:Slider("Stuck setelah (detik)", 10, 300, 60, function(v)
    Delivery.cfg().stuckTimeout = v
end)

deliveryFolder:Section("Jeda")
local dPost = deliveryFolder:Slider("Jeda lanjut setelah kirim (0.1s)", 0, 100, 0, function(v)
    Delivery.cfg().postDelay = v / 10
end)
local dRetryI = deliveryFolder:Slider("Jeda antar retry (0.01s)", 0, 500, 0, function(v)
    Delivery.cfg().retryInterval = v / 100
end)

-- ---------------- TAB: AUTO MARKET v5.6 ----------------
local marketFolder = Window:CreateFolder("AUTO MARKET v5.7", "shopping-cart")

local mStatus = marketFolder:Label("Siap")

local mToggle = marketFolder:Toggle("Aktifkan Auto Market", false, function(on)
    local ok, why = setJobEnabled("market", on)
    if not ok then
        mToggle:Set(false)
        mStatus:Set(why)
        notice(why)
    else
        notice(on and "Auto Market ON" or "Auto Market OFF")
    end
end, "play")

marketFolder:Section("Tugas")
local mCart = marketFolder:Toggle("Kembalikan cart", true, function(v)
    Market.cfg().autoCart = v
end, "shopping-bag")
local mFly = marketFolder:Toggle("Fly Wait (tunggu di langit)", false, function(v)
    Market.cfg().flyWait = v
    if not v then Market.leaveSky() end
end, "cloud")

marketFolder:Section("Jeda")
local mDelay = marketFolder:Slider("Delay per titik (0.1s)", 0, 300, 0, function(v)
    Market.cfg().delayPerSpot = v / 10
end)

-- ---------------- TAB: PLAYER v1.1 ----------------
local playerFolder = Window:CreateFolder("PLAYER v1.5", "user")

local pStatus = playerFolder:Label("Siap")
Player.onStatus = function(s) pStatus:Set(s) end

local pRecover = playerFolder:Toggle("Auto Recover", false, function(v)
    Player.cfg().recoverOn = v
    Player.toggle()
end, "heart")

local pAntiFaint = playerFolder:Toggle("Anti-Faint", false, function(v)
    Player.cfg().antiFaintOn = v
    Player.toggle()
end, "moon")

local pSelfCare = playerFolder:Toggle("Take Care of Myself", false, function(v)
    Player.cfg().selfCareOn = v
    Player.toggle()
end, "home")

playerFolder:Section("Need yang dirawat")
local needKeys = { "Hunger", "Energy", "Hygiene", "Bladder", "Fun", "Comfort" }
local pNeeds = {}
for _, n in ipairs(needKeys) do
    pNeeds[n] = playerFolder:Toggle(n, false, function(v)
        Player.cfg().needs[n] = v
    end, "check")
end

playerFolder:Section("Ambang")
local pLow = playerFolder:Slider("Low need threshold (%)", 0, 100, 25, function(v)
    Player.cfg().lowPct = v
end)
local pTarget = playerFolder:Slider("Target need level (%)", 0, 100, 90, function(v)
    Player.cfg().targetPct = v
end)

playerFolder:Section("Lainnya")
local pCashFood = playerFolder:Toggle("Allow Cash Food (beli bakery)", false, function(v)
    Player.cfg().allowCashFood = v
end, "coffee")

-- ---------------- TAB: SKILLS v1 ----------------
local skillsFolder = Window:CreateFolder("SKILLS v1.1", "graduation-cap")

local skStatus = skillsFolder:Label("Siap")
Skills.onStatus = function(s) skStatus:Set(s) end

skillsFolder:Section("Current Skills")
local skLabels = {}
for _, name in ipairs(Skills.skillNames) do
    skLabels[name] = skillsFolder:Label(name .. ": -")
end

local function refreshSkillLabel()
    for name, lbl in pairs(skLabels) do
        local ok, lv, xp, need = pcall(Skills.skillInfo, name)
        if ok then
            local gained = Skills.gainedOf(name)
            lbl:Set(string.format("%s  Lv%d  %.0f/%.0f%s", name, lv, xp, need,
                gained > 0 and string.format("  (+%.0f)", gained) or ""))
        end
    end
end
refreshSkillLabel()

skillsFolder:Section("Fokus skill")
local skSkills = Skills.skillNames
local skOptions = { "All (Lowest First)" }
for _, s in ipairs(skSkills) do skOptions[#skOptions + 1] = s end

local skFocus = skillsFolder:Dropdown("Skill fokus (bisa pilih banyak)", skOptions,
    function(list)
        local sel = {}
        if type(list) == "table" then
            for _, v in ipairs(list) do sel[#sel + 1] = v end
        elseif type(list) == "string" then
            sel[1] = list
        end
        Skills.cfg().focus = sel
    end, "target", true, #skOptions)
skFocus:Set({ "All (Lowest First)" })
Skills.cfg().focus = { "All (Lowest First)" }

local skTarget = skillsFolder:Slider("Target level skill", 1, 10, 10, function(v)
    Skills.cfg().targetLevel = v
end)
Skills.cfg().targetLevel = 10

skillsFolder:Section("Jalankan")
local skToggle
skToggle = skillsFolder:Toggle("Auto Skill Up", false, function(on)
    local ok, why = setJobEnabled("skills", on)
    if not ok then
        skToggle:Set(false)
        skStatus:Set(why)
        notice(why)
    elseif not on then
        skStatus:Set("Auto Skill Up OFF")
    end
end, "play")

Skills.onAutoStop = function()
    if skToggle then pcall(skToggle.Set, skToggle, false) end
end

-- ---------------- TAB: AUTO COOK v1 ----------------
local cookFolder = Window:CreateFolder("AUTO COOK v1.1", "utensils")

local ckStatus = cookFolder:Label("Siap")
Cook.onStatus = function(s) ckStatus:Set(s) end

local ckToggle = cookFolder:Toggle("Aktifkan Auto Cook", false, function(on)
    local ok, why = setJobEnabled("cook", on)
    if not ok then
        ckToggle:Set(false)
        ckStatus:Set(why)
        notice(why)
    end
end, "play")

cookFolder:Section("Tugas")
local ckFly = cookFolder:Toggle("Fly Wait (tunggu di langit)", false, function(v)
    Cook.cfg().flyWait = v
    if not v then Cook.unparkSky() end
end, "cloud")

cookFolder:Section("Jeda")
local ckDelay = cookFolder:Slider("Jeda antar tugas (0.1s)", 0, 300, 0, function(v)
    Cook.cfg().delay = v / 10
end)

-- ---------------- TAB: AUTO FISHING v1 ----------------
local fishFolder = Window:CreateFolder("AUTO FISHING v1.4", "waves")

local fsStatus = fishFolder:Label("Siap")
Fishing.onStatus = function(s) fsStatus:Set(s) end

local fsToggle = fishFolder:Toggle("Aktifkan Auto Fishing", false, function(on)
    local ok, why = setJobEnabled("fishing", on)
    if not ok then
        fsToggle:Set(false)
        fsStatus:Set(why)
        notice(why)
    end
end, "play")

fishFolder:Section("Jeda")
local fsDelay = fishFolder:Slider("Jeda antar cast (0.1s)", 0, 300, 0, function(v)
    Fishing.cfg().delay = v / 10
end)

-- ---- Instant Fishing [beta] ----
-- Sama seperti Auto Fishing biasa (pakai jeda cast yang sama), tapi
-- minigame reel dipaksa cepat selesai. Tanpa slider tambahan.
fishFolder:Section("Instant Fishing [beta]")
local ifToggle = fishFolder:Toggle("Aktifkan Instant Fishing [beta]", false, function(on)
    local ok, why = setJobEnabled("instfish", on)
    if not ok then
        ifToggle:Set(false)
        notice(why)
    end
end, "play")

-- ---------------- TAB: AUTO PAINTING v1 ----------------
local paintFolder = Window:CreateFolder("AUTO PAINTING v1", "palette")

local ptStatus = paintFolder:Label("Siap")
Paint.onStatus = function(s) ptStatus:Set(s) end

paintFolder:Section("Easel")
local ptSummary = paintFolder:Label("Easels: -")

local function refreshPaintSummary()
    local ok, s = pcall(Paint.summary)
    if ok and s then ptSummary:Set(s) end
end
refreshPaintSummary()

paintFolder:Section("Tugas")
local ptToggle = paintFolder:Toggle("Auto Paint", false, function(on)
    local ok, why = setJobEnabled("paint", on)
    if not ok then
        ptToggle:Set(false)
        ptStatus:Set(why)
        notice(why)
    end
end, "play")

local ptSell = paintFolder:Toggle("Auto Sell", true, function(v)
    Paint.cfg().autoSell = v
end, "dollar-sign")

local ptFillAll = paintFolder:Toggle("Fill All Easels First", false, function(v)
    Paint.cfg().fillAll = v
end, "layout-grid")

local ptDelay = paintFolder:Slider("Jeda antar tugas (0.1s)", 0, 300, 0, function(v)
    Paint.cfg().delay = v / 10
end)

paintFolder:Button("Sell All Finished Now", function()
    local ok, n, earned = pcall(Paint.sellAllFinished)
    if ok and n and n > 0 then
        ptStatus:Set(string.format("Terjual %d lukisan (+$%d)", n, earned or 0))
    else
        ptStatus:Set("Tidak ada lukisan selesai")
    end
    refreshPaintSummary()
end, "shopping-cart")

-- ---------------- TAB: WEBHOOK ----------------
local webhookFolder = Window:CreateFolder("WEBHOOK", "message-circle")

local whStatus = webhookFolder:Label("Siap")
Webhook.onStatus = function(s) whStatus:Set(s) end

local whRow = webhookFolder:InputRow("URL webhook Discord", "Simpan URL", function(text)
    Webhook.cfg().url = tostring(text or "")
    whStatus:Set(#Webhook.cfg().url > 0 and "URL disimpan" or "URL kosong")
end)
-- simpan juga saat kotak kehilangan fokus, supaya Save config selalu dapat
-- URL terbaru walau user tidak menekan tombol "Simpan URL"
pcall(function()
    if whRow and whRow.Box then
        whRow.Box.FocusLost:Connect(function()
            Webhook.cfg().url = tostring(whRow:Get() or "")
        end)
    end
end)
whRow:Set(Webhook.cfg().url)

local whToggle = webhookFolder:Toggle("Aktifkan Webhook", false, function(on)
    Webhook.setEnabled(on)
end, "send")

local whHour

local whInterval = webhookFolder:Slider("Interval kirim (menit)", 1, 720, 60, function(v)
    Webhook.cfg().intervalMin = v
    if whHour then whHour:Set("[" .. Webhook.hourText(v) .. "]") end
    Webhook.restart()
end)

-- keterangan konversi jam, tampil tepat di bawah slider
whHour = webhookFolder:Label("[1 jam]")
whHour:Set("[" .. Webhook.hourText(whInterval:Get()) .. "]")

webhookFolder:Button("Test Webhook Now", function()
    local ok, err = Webhook.send()
    whStatus:Set(ok and "Webhook test terkirim" or ("Gagal: " .. tostring(err)))
end, "send")

-- ---------------- TAB: MISC ----------------
local miscFolder = Window:CreateFolder("MISC v1.9", "settings")

local miscStatus = miscFolder:Label("Siap")
noticeLabel = miscFolder:Label("")

miscFolder:ThemePicker("Tema UI", "palette")

-- FPS Boost: sudah termasuk pembersihan terrain & pemangkasan aksesori.
-- Satu tombol saja supaya tidak ada kontrol mirip yang saling bentrok.
local miscBoost = miscFolder:Toggle("FPS Boost (termasuk terrain)", false, function(on)
    if on then
        task.spawn(function()
            Boost.run(function(s) miscStatus:Set(s) end)
        end)
    else
        Boost.stop()
        miscStatus:Set("FPS Boost OFF")
    end
end, "gauge")

local miscAfk = miscFolder:Toggle("Anti-AFK", false, function(on)
    AntiAFK.setOn(on)
    miscStatus:Set(on and "Anti-AFK ON" or "Anti-AFK OFF")
end, "clock")

local miscAfkMode = miscFolder:Toggle("AFK Mode (layar hitam + info)", false, function(on)
    AfkMode.setOn(on)
    miscStatus:Set(on and "AFK Mode ON (panel UI tetap di atas)" or "AFK Mode OFF")
end, "monitor")

local miscCam = miscFolder:Toggle("Cam Lock (kamera diam di langit)", false, function(on)
    CamLock.setOn(on)
    miscStatus:Set(on and "Cam Lock ON" or "Cam Lock OFF")
end, "camera")

-- Anti Lag: blok tekstur/mesh/sound berat, tetap jalan selama ON
local miscAntiLag = miscFolder:Toggle("Anti Lag (blok tekstur/mesh/sound)", false, function(on)
    AntiLag.setOn(on, function(s) miscStatus:Set(s) end)
end, "zap")

local miscAntiAnim = miscFolder:Toggle("Anti Lag: animasi juga", false, function(on)
    AntiLag.setAnim(on)
end, "activity")

-- FPS Monitor: kapsul neon kecil, bisa di-drag, selalu paling atas
local miscFpsMon = miscFolder:Toggle("FPS Monitor (kapsul neon)", false, function(on)
    FpsMon.setOn(on)
    miscStatus:Set(on and "FPS Monitor ON" or "FPS Monitor OFF")
end, "activity")

-- Mode gerak: dropdown seperti theme picker (bisa buka daftar pilihan)
local modeDrop = miscFolder:Dropdown("Mode gerak", { "INSTANT", "TWEEN" }, function(v)
    shared.mode = (v == "TWEEN") and "tween" or "instant"
end, "move")
modeDrop:Set(shared.mode == "tween" and "TWEEN" or "INSTANT")

local miscSpeed = miscFolder:Slider("Tween speed", 30, 5000, shared.speed, function(v)
    shared.speed = v
end)

-- ---------------- TAB: CONFIG ----------------
local configFolder = Window:CreateFolder("CONFIG", "save")
local cfgStatus = configFolder:Label("Siap")

local Cfg = Library:CreateConfig("ZHX_Roburbia", "default")

------------------------------------------------------------
-- Daftarkan semua kontrol supaya bisa disimpan/dimuat
------------------------------------------------------------
-- Delivery
Cfg:Register("delivery_on", dToggle, false)
Cfg:Register("delivery_retry", dRetry, true)
Cfg:Register("delivery_stuck", dStuck, true)
Cfg:Register("delivery_stuck_t", dStuckT, 60)
Cfg:Register("delivery_post", dPost, 0)
Cfg:Register("delivery_retry_i", dRetryI, 0)
-- Market
Cfg:Register("market_on", mToggle, false)
Cfg:Register("market_cart", mCart, true)
Cfg:Register("market_fly", mFly, false)
Cfg:Register("market_delay", mDelay, 0)
-- Player
Cfg:Register("player_recover", pRecover, false)
Cfg:Register("player_antifaint", pAntiFaint, false)
Cfg:Register("player_selfcare", pSelfCare, false)
Cfg:Register("player_low", pLow, 25)
Cfg:Register("player_target", pTarget, 90)
Cfg:Register("player_cashfood", pCashFood, false)
for _, n in ipairs(needKeys) do
    Cfg:Register("player_need_" .. n, pNeeds[n], false)
end
-- Skills
Cfg:Register("skills_on", skToggle, false)
Cfg:Register("skills_focus", skFocus, { "All (Lowest First)" })
Cfg:Register("skills_target", skTarget, 10)
-- Misc
Cfg:Register("misc_boost", miscBoost, false)
Cfg:Register("misc_afk", miscAfk, false)
Cfg:Register("misc_afkmode", miscAfkMode, false)
Cfg:Register("instfish_on", ifToggle, false)
Cfg:Register("misc_cam", miscCam, false)
Cfg:Register("misc_antilag", miscAntiLag, false)
Cfg:Register("misc_antianim", miscAntiAnim, false)
Cfg:Register("misc_fpsmon", miscFpsMon, false)
Cfg:Register("misc_mode", modeDrop, "INSTANT")
Cfg:Register("misc_speed", miscSpeed, 200)
-- Job baru
Cfg:Register("cook_on", ckToggle, false)
Cfg:Register("cook_fly", ckFly, false)
Cfg:Register("cook_delay", ckDelay, 0)
Cfg:Register("fishing_on", fsToggle, false)
Cfg:Register("fishing_delay", fsDelay, 0)
Cfg:Register("paint_on", ptToggle, false)
Cfg:Register("paint_sell", ptSell, true)
Cfg:Register("paint_fillall", ptFillAll, false)
Cfg:Register("paint_delay", ptDelay, 0)
-- Webhook
Cfg:Register("webhook_on", whToggle, false)
Cfg:Register("webhook_url", whRow, "")
Cfg:Register("webhook_interval_min", whInterval, 60)

------------------------------------------------------------
-- Setelah cfg dimuat: terapkan nilai ke logic + jalankan
------------------------------------------------------------
local function loadDeliveryCfg()
    local D = Delivery.cfg()
    D.retryOn = dRetry:Get()
    D.stuckOn = dStuck:Get()
    D.stuckTimeout = dStuckT:Get()
    D.postDelay = dPost:Get() / 10
    D.retryInterval = dRetryI:Get() / 100
end

local function loadMarketCfg()
    local M = Market.cfg()
    M.autoCart = mCart:Get()
    M.flyWait = mFly:Get()
    if not M.flyWait then pcall(Market.leaveSky) end
    M.delayPerSpot = mDelay:Get() / 10
end

local function loadPlayerCfg()
    local Pc = Player.cfg()
    Pc.selfCareOn = pSelfCare:Get()
    Pc.antiFaintOn = pAntiFaint:Get()
    Pc.recoverOn = pRecover:Get()
    Pc.allowCashFood = pCashFood:Get()
    Pc.lowPct = pLow:Get()
    Pc.targetPct = pTarget:Get()
    for _, n in ipairs(needKeys) do
        Pc.needs[n] = pNeeds[n]:Get()
    end
    Player.toggle()
end

local function loadSkillsCfg()
    local Sc = Skills.cfg()
    local focus = skFocus:Get()
    if type(focus) == "string" then focus = { focus } end
    if type(focus) ~= "table" then focus = {} end
    Sc.focus = focus
    Sc.targetLevel = skTarget:Get()
    Skills.setEnabled(skToggle:Get() and true or false)
    refreshSkillLabel()
end

local function loadMiscCfg()
    shared.speed = miscSpeed:Get()
    shared.mode = (modeDrop:Get() == "TWEEN") and "tween" or "instant"
    CamLock.setOn(miscCam:Get())
    AntiAFK.setOn(miscAfk:Get())
    AfkMode.setOn(miscAfkMode:Get())
    -- Anti Lag: set anim dulu, baru ON, supaya animasi tidak sempat jalan
    AntiLag.setAnim(miscAntiAnim:Get())
    AntiLag.setOn(miscAntiLag:Get(), function(s) miscStatus:Set(s) end)
    FpsMon.setOn(miscFpsMon:Get())
end

local function loadJobsCfg()
    local Ck = Cook.cfg()
    Ck.flyWait = ckFly:Get()
    Ck.delay = ckDelay:Get() / 10
    local Fg = Fishing.cfg()
    Fg.delay = fsDelay:Get() / 10
    local Pa = Paint.cfg()
    Pa.autoSell = ptSell:Get()
    Pa.fillAll = ptFillAll:Get()
    Pa.delay = ptDelay:Get() / 10
    refreshPaintSummary()
end

local function loadWebhookCfg()
    local Wh = Webhook.cfg()
    Wh.url = tostring(whRow:Get() or "")
    Wh.intervalMin = whInterval:Get()
    whHour:Set("[" .. Webhook.hourText(Wh.intervalMin) .. "]")
    Webhook.setEnabled(whToggle:Get() and true or false)
end

-- Jalankan job sesuai state yang tersimpan.
-- Lock silang: hanya SATU job/fokus yang boleh jalan. Urutan prioritas
-- saat config punya beberapa ON: Delivery > Market > Cook >
-- Fishing > Painting > Skills.
local function loadJobState()
    local order = {
        { "delivery", dToggle, setDeliveryEnabled },
        { "market",   mToggle, setMarketEnabled },
        { "cook",     ckToggle, function(v) return setJobEnabled("cook", v) end },
        { "fishing",  fsToggle, function(v) return setJobEnabled("fishing", v) end },
        { "instfish", ifToggle, function(v) return setJobEnabled("instfish", v) end },
        { "paint",    ptToggle, function(v) return setJobEnabled("paint", v) end },
        { "skills",   skToggle, function(v) return setJobEnabled("skills", v) end },
    }
    local started = false
    for _, ent in ipairs(order) do
        local tg = ent[2]
        local setter = ent[3]
        if tg:Get() and not started then
            if not setter(true) then tg:Set(false) end
            started = true
        elseif tg:Get() then
            tg:Set(false)          -- lebih dari satu ON: sisanya dimatikan
            setter(false)
        else
            setter(false)
        end
    end
end

-- FPS Boost PALING AKHIR: toggle bisa saja sudah ON dari config,
-- tapi proses boost tetap harus dijalankan ulang setelah semua
-- nilai lain diterapkan.
local function loadBoostCfg()
    if miscBoost:Get() then
        task.spawn(function()
            Boost.run(function(s) miscStatus:Set(s) end)
        end)
    else
        Boost.stop()
        miscStatus:Set("FPS Boost OFF")
    end
end

local function applyLoadedConfig()
    pcall(loadDeliveryCfg)
    pcall(loadMarketCfg)
    pcall(loadPlayerCfg)
    pcall(loadSkillsCfg)
    pcall(loadMiscCfg)
    pcall(loadJobsCfg)
    pcall(loadWebhookCfg)
    pcall(loadJobState)
    pcall(loadBoostCfg)
end

-- nama input + tombol
local nameRow = configFolder:InputRow("Nama config baru", "Buat / Simpan", function(text)
    local ok, res = Cfg:SaveAs(text)
    if ok then cfgStatus:Set("Tersimpan: " .. tostring(res))
    else cfgStatus:Set("Gagal: " .. tostring(res)) end
end)

local cfgList
cfgList = configFolder:ConfigList("Daftar config", Cfg:List(), {
    onSelect = function() end,
    onRename = function(old, new) return Cfg:Rename(old, new) end,
    onDelete = function(name) return Cfg:Delete(name) end,
    onRefresh = function() return Cfg:Refresh() end,
}, "folder")

configFolder:Button("Load config terpilih", function()
    local sel = cfgList:Get()
    if not sel then cfgStatus:Set("Pilih config dulu di daftar"); return end
    local ok, res = Cfg:LoadFrom(sel)
    if ok then
        applyLoadedConfig()
        cfgStatus:Set("Dimuat: " .. tostring(res))
    else
        cfgStatus:Set("Gagal load: " .. tostring(res))
    end
end, "download")

configFolder:Button("Overwrite / Save ke terpilih", function()
    local sel = cfgList:Get()
    if not sel then cfgStatus:Set("Pilih config dulu di daftar"); return end
    local ok, res = Cfg:SaveAs(sel)
    if ok then cfgStatus:Set("Ditimpa: " .. tostring(res))
    else cfgStatus:Set("Gagal: " .. tostring(res)) end
end, "save")

configFolder:Button("Delete config terpilih", function()
    local sel = cfgList:Get()
    if not sel then cfgStatus:Set("Pilih config dulu di daftar"); return end
    local ok, err = Cfg:Delete(sel)
    if ok then
        cfgList:SetItems(Cfg:List())
        cfgStatus:Set("Dihapus: " .. tostring(sel))
    else
        cfgStatus:Set("Gagal hapus: " .. tostring(err))
    end
end, "trash-2")

configFolder:Button("Refresh daftar config", function()
    cfgList:SetItems(Cfg:Refresh())
    cfgStatus:Set("Daftar di-refresh")
end, "refresh-cw")

local autoLoadBtn = configFolder:Button("Set Auto Load (pakai terpilih)", function()
    local sel = cfgList:Get()
    if not sel then cfgStatus:Set("Pilih config dulu di daftar"); return end
    Cfg:SetCurrent(sel)
    local ok, err = Cfg:SetAutoLoad(true)
    if ok then cfgStatus:Set("Auto load ON: " .. tostring(sel))
    else cfgStatus:Set("Gagal: " .. tostring(err)) end
end, "save")

configFolder:Button("Remove Auto Load", function()
    local ok, err = Cfg:SetAutoLoad(false)
    if ok then cfgStatus:Set("Auto load OFF")
    else cfgStatus:Set("Gagal: " .. tostring(err)) end
end, "refresh-cw")

-- Muat config saat startup (kalau ada autoload, terpakai)
pcall(function()
    Cfg:Load()
    applyLoadedConfig()
end)

Library:Start()

-- ============================================================
-- LOOP UTAMA (satu loop untuk semua fitur)
-- ============================================================
local _lastD, _lastM, _lastP, _lastS = "", "", "", ""

safe(function()
    task.spawn(function()
        while true do
            local ok, err = pcall(function()
                -- 1) Apakah Player perlu bekerja? Kalau ya, SEMUA job yang
                --    butuh gerakan ditahan dulu (delivery, market, cook,
                --    fishing, painting, skills). Player selalu prioritas.
                local need = Player.needsAttention()

                if need and not jobsPaused then
                    -- catat job mana saja yang aktif, lalu matikan semuanya
                    pausedList = {}
                    for key, reg in pairs(JOB_REG) do
                        if reg.get().enabled then
                            pausedList[#pausedList + 1] = key
                        end
                    end
                    if #pausedList > 0 then
                        for _, key in ipairs(pausedList) do
                            local reg = JOB_REG[key]
                            if reg then pcall(reg.on, false) end
                        end
                        logLine("ZHX", "Job ditahan: Player bekerja ("
                            .. table.concat(pausedList, ", ") .. ")")
                    end
                    jobsPaused = true
                end

                -- 2) Player bekerja (blocking sampai sesi selesai).
                if need or jobsPaused then
                    pcall(Player.step)
                    task.wait(0.1)
                end

                -- 3) Selesai? nyalakan lagi job yang tadi ditahan.
                if jobsPaused and not Player.needsAttention() then
                    for _, key in ipairs(pausedList) do
                        local reg = JOB_REG[key]
                        if reg then pcall(reg.on, true) end
                    end
                    if #pausedList > 0 then
                        logLine("ZHX", "Job dilanjutkan setelah Player selesai")
                    end
                    pausedList = {}
                    jobsPaused = false
                end
                local working = jobsPaused or Player.isWorking()

                -- 4) Delivery
                if Delivery.cfg().enabled and not working then
                    Delivery.step()
                    local s = Delivery.status or ""
                    if s ~= _lastD then
                        _lastD = s
                        dStatus:Set(s)
                    end
                end

                -- 5) Market
                if Market.cfg().enabled and not working then
                    Market.step()
                    local s = Market.status or ""
                    local wp = Market.waterPct and Market.waterPct() or nil
                    if wp then s = s .. " | air " .. wp .. "%" end
                    if s ~= _lastM then
                        _lastM = s
                        mStatus:Set(s)
                    end
                end

                -- 5b) Job baru (Cook / Fishing / Instant Fishing / Painting)
                --     Jalan bergantian dengan job lain karena lock silang.
                if not working and not Player.isWorking() then
                    -- error TIDAK boleh ditelan diam-diam: tampilkan di status
                    local jok, jerr = pcall(function()
                        if Cook.cfg().enabled then
                            Cook.step()
                        elseif Fishing.cfg().enabled then
                            Fishing.step()
                        elseif InstFish.cfg().enabled then
                            InstFish.step()
                        elseif Paint.cfg().enabled then
                            Paint.step()
                        end
                    end)
                    if not jok then
                        logLine("ZHX", "job error: " .. tostring(jerr))
                        local who = Cook.cfg().enabled and Cook
                            or Fishing.cfg().enabled and Fishing
                            or Paint.cfg().enabled and Paint
                        if who then who.status = "ERROR: " .. tostring(jerr) end
                        task.wait(0.5)
                    end
                end

                -- 6) Skills
                --    Berhenti kalau job jalan (sama-sama menggerakkan
                --    karakter) atau Take Care of Myself sedang bekerja.
                if Skills.cfg().enabled then
                    local jobBusy = Delivery.cfg().enabled or Market.cfg().enabled
                        or Cook.cfg().enabled
                        or Fishing.cfg().enabled or InstFish.cfg().enabled
                        or Paint.cfg().enabled
                    if Player.isWorking() or Player.needsAttention() then
                        Skills.status = "Ditahan: Take Care of Myself sedang bekerja"
                    elseif jobBusy or working then
                        Skills.status = "Ditahan: job sedang jalan (matikan job dulu)"
                    else
                        Skills.step()
                    end
                end
                local skS = Skills.status or ""
                if skS ~= _lastS then
                    _lastS = skS
                    skStatus:Set(skS)
                end

                -- 7) status Player
                local ps = Player.status or ""
                if ps ~= _lastP then
                    _lastP = ps
                    pStatus:Set(ps)
                end

                task.wait(0.05)
            end)
            if not ok then
                logLine("ZHX", "loop: " .. tostring(err))
                task.wait(0.5)
            end
        end
    end)
end, "main loop")

-- Statistik skill + easel diperbarui berkala (bukan tiap frame)
safe(function()
    task.spawn(function()
        while true do
            task.wait(5)
            pcall(refreshSkillLabel)
            pcall(refreshPaintSummary)
        end
    end)
end, "label refresh")

-- ============================================================
-- STUCK DETECTOR (sama seperti Auto Delivery v5.9)
--   tiap 1 detik: kalau tidak ada progres lebih dari stuckTimeout,
--   clock out lalu clock in ulang (mulai siklus shift dari awal).
--   Diabaikan selama Player sedang bekerja.
-- ============================================================
safe(function()
    task.spawn(function()
        while true do
            task.wait(1)
            local D = Delivery.cfg()
            if D.enabled and D.stuckOn and Delivery.isRunning() and not Player.isWorking() then
                if tick() - Delivery.lastProgress() > D.stuckTimeout then
                    logLine("DELIVERY", "STUCK " .. tostring(D.stuckTimeout) .. "s - ulang shift")
                    pcall(Delivery.stop)
                    task.wait(2)
                    if D.enabled then pcall(Delivery.start) end
                end
            end
        end
    end)
end, "loop stuck")

-- ============================================================
-- JOBEVENT -> dua fitur
-- ============================================================
-- ============================================================
-- EKONOMI: koin masuk (untuk indikator AFK)
--   payload: {Type="Balance", Balance=133645, Delta=44, Reason="JobEarnings"}
--   Reason dipakai apa adanya. Kalau tidak ada -> "other".
-- ============================================================
safe(function()
    if not EconomyEvent then
        logLine("ZHX", "EconomyEvent tidak ditemukan (info +coin pakai selisih saldo)")
        -- fallback: pantau atribut EconomyBalance
        task.spawn(function()
            local last = tonumber(LP:GetAttribute("EconomyBalance")) or 0
            while true do
                task.wait(1)
                local now = tonumber(LP:GetAttribute("EconomyBalance")) or last
                if now > last then
                    pcall(AfkMode.reportGain, now - last, "other")
                end
                last = now
            end
        end)
        return
    end
    EconomyEvent.OnClientEvent:Connect(function(data)
        pcall(function()
            if type(data) ~= "table" then return end
            if data.Type ~= "Balance" then return end
            local delta = tonumber(data.Delta) or 0
            if delta <= 0 then return end
            local REASON_ID = {
                JobEarnings = "job task",
                Task = "job task",
                Salary = "salary",
                Shop = "shop",
                Tip = "tip",
                Sell = "sell",
                LevelUp = "level up",
                Quest = "quest",
                Daily = "daily",
                Gift = "gift",
                Refund = "refund",
            }
            local raw = tostring(data.Reason or "other")
            AfkMode.reportGain(delta, REASON_ID[raw] or raw)
        end)
    end)
    logLine("ZHX", "EconomyEvent terpasang (info +coin aktif)")
end, "economy event")

safe(function()
    if not JobEvent then
        logLine("ZHX", "JobEvent tidak ditemukan")
        return
    end
    JobEvent.OnClientEvent:Connect(function(data)
        pcall(function() Delivery.onEvent(data) end)
        pcall(function() Market.onEvent(data) end)
    end)
end, "JobEvent hub")

logLine("ZHX", "ZHX ROBURBIA v2.53 siap - Delivery v6.2 + Market v5.7 + Player v1.5 + Skills v1.1 + Cook/Fishing/Painting + Webhook + AFK + AntiLag + FpsMon")
