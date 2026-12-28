local _0xF6C0 = game:GetService(string.char(80,108,97,121,101,114,115))
local _0x7550 = game:GetService(string.char(82,101,112,108,105,99,97,116,101,100,83,116,111,114,97,103,101))
local _0x74E9 = game:GetService(string.char(84,119,101,101,110,83,101,114,118,105,99,101))
local _0x245B = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
local _0xC35F = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101))
local _0x29D5 = _0xF6C0.LocalPlayer
local _0xD527 =string.char(90,72,88,32,82,79,66,85,82,66,73,65,32,118,50,46,53,49)local function _0x3F6C(tag, msg)
print(string.char(91).. tostring(tag) ..string.char(93,32).. tostring(msg))
end
local function _0xBE14(fn, label)
local _0x25E9, _0x461A = pcall(fn)
if not _0x25E9 then
_0x3F6C(string.char(90,72,88),string.char(69,82,82,79,82,32).. tostring(label) ..string.char(58,32).. tostring(_0x461A))
end
endlocal _0x8DBA = {}
do
local _0xF36E = 55local function _0x1175()
local _0xAE39 = _0x29D5.Character
if not _0xAE39 then return nil end
local _0x7EC4 = _0xAE39:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xBB8B = _0xAE39:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then return nil end
return _0xAE39, _0x7EC4, _0xBB8B
endlocal function _0xE28A(_0xAE39, on)
for _, _0x7DBB in ipairs(_0xAE39:GetDescendants()) do
if _0x7DBB:IsA(string.char(66,97,115,101,80,97,114,116)) then
if on then
if _0x7DBB:GetAttribute(string.char(90,72,88,95,67,111,108,108,105,100,101)) == nil then
_0x7DBB:SetAttribute(string.char(90,72,88,95,67,111,108,108,105,100,101), _0x7DBB.CanCollide)
end
_0x7DBB.CanCollide = false
else
local _0xF8DB = _0x7DBB:GetAttribute(string.char(90,72,88,95,67,111,108,108,105,100,101))
if _0xF8DB ~= nil then
_0x7DBB.CanCollide = _0xF8DB
_0x7DBB:SetAttribute(string.char(90,72,88,95,67,111,108,108,105,100,101), nil)
end
end
end
end
endfunction _0x8DBA.slowTo(_0xF18A, speed, timeout)
local _0xAE39, _0x7EC4, _0xBB8B = _0x1175()
if not _0x7EC4 then return false end
pcall(function() if _0xBB8B.Sit then _0xBB8B.Sit = false end end)
pcall(function() _0xBB8B.PlatformStand = false end)
pcall(function() _0x7EC4.Anchored = false end)
_0xE28A(_0xAE39, true)
local _0xD864 = false
local _0x9CDC = math.max(20, tonumber(speed) or _0xF36E)
local _0xA976 = (_0xF18A - _0x7EC4.Position).Magnitude
local _0x98BB = math.clamp(_0xA976 / _0x9CDC, 0.25, 30)
local _0x8CB8 = os.clock() + (timeout or (_0x98BB + 6))
local _0x25E9 = pcall(function()
local _0xE1D8 = _0x74E9:Create(_0x7EC4,
TweenInfo.new(_0x98BB, Enum.EasingStyle.Linear),
{ CFrame = CFrame.new(_0xF18A) })
_0xE1D8:Play()
while _0xE1D8.PlaybackState == Enum.PlaybackState.Playing do
if os.clock() > _0x8CB8 then _0xE1D8:Cancel(); break end
task.wait(0.05)
end
end)
pcall(function() _0x7EC4.AssemblyLinearVelocity = Vector3.zero end)
_0xE28A(_0xAE39, false)
pcall(function() _0x7EC4.Anchored = _0xD864 end)
if not _0x25E9 then return false end
return (_0xF18A - _0x7EC4.Position).Magnitude <= 12
end
function _0x8DBA.char()
local _0xAE39, _0x7EC4, _0xBB8B = _0x1175()
return _0xAE39, _0x7EC4, _0xBB8B
end
end
local function _0x5CC6(_0xDAF7, prefer)
local _0xEBE6
for _, _0xB6CF in ipairs(_0x7550:GetDescendants()) do
if _0xB6CF:IsA(string.char(82,101,109,111,116,101,69,118,101,110,116)) or _0xB6CF:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
if _0xB6CF.Name == _0xDAF7 then
if not _0xEBE6 then _0xEBE6 = _0xB6CF end
if prefer and string.find(_0xB6CF:GetFullName(), prefer, 1, true) then
return _0xB6CF
end
end
end
end
return _0xEBE6
end
local _0xB494 = _0x5CC6(string.char(74,111,98,69,118,101,110,116),string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
local _0x04DA = _0x5CC6(string.char(74,111,98,82,101,113,117,101,115,116),string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
local _0x996E = _0x5CC6(string.char(82,101,109,111,116,101),string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))local _0x1E36 = nil
do
local _0xC449 = _0x7550:FindFirstChild(string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
local _0xD30B = _0xC449 and _0xC449:FindFirstChild(string.char(82,101,109,111,116,101,115))
_0x1E36 = _0xD30B and _0xD30B:FindFirstChild(string.char(69,99,111,110,111,109,121,69,118,101,110,116)) or nil
if not _0x1E36 then
_0x1E36 = _0x5CC6(string.char(69,99,111,110,111,109,121,69,118,101,110,116),string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
end
endlocal _0x76B3 = {
mode =string.char(105,110,115,116,97,110,116),speed = 200,boosted = false,boostOn = false,removeTerrain = false,camLock = false,antiAfk = false,}local _0x64C2 = {}
do
local _0xD0AE = {
_0x1F41 = false,
claiming = false,
claimDelay = 2.5,retryOn = true,postDelay = 0,retryInterval = 0,
baseY = 2.5,
stuckOn = true,
stuckTimeout = 60,
reloadNudge = 1.0,
}
local _0x55FE = {
_0xFE6E = nil,
label ="",
_0x976F = 0,
_0x9E32 = false,
_0xFDE8 = false,
_0xF57C = false,
lastSeen = tick(),
lastProgress = tick(),
inShift = false,
lastStart = 0,
tasks0 = nil,earn0 = nil,note0 ="",attempted = false,atPoint = false,}
local _0x7038 = false
local _0xB2FD = 0
local _0xFF15 = 0
local _0x6A2A = 0
local _0x8A78 = {}
local _0x130E = nil
local _0x0A36 = nil
local _0xA437 = { 0, 0.6, 1.2, 1.8, 1.2, 0.4 }
local function _0xAA8C(_0xADED)
_0x64C2.status = _0xADED
_0x3F6C(string.char(68,69,76,73,86,69,82,89), _0xADED)
end
_0x64C2.status =string.char(83,105,97,112)local function _0xE769()
if _0x0A36 then return _0x0A36 end
pcall(function()
local _0xC449 = _0x7550:FindFirstChild(string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
if not _0xC449 then return end
local _0x63BA = _0xC449:FindFirstChild(string.char(87,111,114,107,71,117,105,100,101))
if not _0x63BA then return end
_0x0A36 = require(_0x63BA)
end)
return _0x0A36
end
local function _0x4E4A(cmd, arg, hasArg)
if not _0x04DA then return end
pcall(function()
if hasArg then
if _0x04DA:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x04DA:InvokeServer(cmd, arg)
else
_0x04DA:FireServer(cmd, arg)
end
else
if _0x04DA:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x04DA:InvokeServer(cmd)
else
_0x04DA:FireServer(cmd)
end
end
end)
endlocal function _0x6B92()
local _0x25E9, _0xF8DB = pcall(function()
return tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115))) or 0
end)
return _0x25E9 and _0xF8DB or 0
end
local function _0x896F()
local _0x25E9, _0xF8DB = pcall(function()
return tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,69,97,114,110,105,110,103,115))) or 0
end)
return _0x25E9 and _0xF8DB or 0
endlocal function _0x3033()
local _0x25E9, _0xF8DB = pcall(function()
return tostring(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,78,111,116,101)) or"")
end)
return _0x25E9 and _0xF8DB or""endlocal function _0xA8D0()
local _0x63BA = _0xE769()
if not _0x63BA or type(_0x63BA.Snapshot) ~=string.char(102,117,110,99,116,105,111,110)then return nil end
local _0x25E9, _0x60B9 = pcall(_0x63BA.Snapshot)
if _0x25E9 and type(_0x60B9) ==string.char(116,97,98,108,101)then return _0x60B9 end
return nil
end
local function _0xC361()
while #_0x8A78 > 0 do
local _0x114B = table.remove(_0x8A78, 1)_0x55FE.gen = _0x55FE.gen + 1
_0x55FE.target = _0x114B.target
_0x55FE.label = _0x114B.label
_0x55FE.isReload = _0x114B.isReload
_0x55FE.isDepot = _0x114B.isDepot or _0x114B.isReload
_0x55FE.done = false
_0x55FE.attempted = false
_0x55FE.atPoint = false
_0xFF15 = 0_0x55FE.tasks0 = _0x6B92()
_0x55FE.earn0 = _0x896F()
_0x55FE.note0 = _0x3033()
_0xAA8C(string.char(62,32).. _0x114B.label .. (_0x55FE.isDepot andstring.char(32,40,100,101,112,111,116,41)or""))
return true
end
_0x55FE.target = nil
_0x55FE.label =""_0x55FE.isReload = false
_0x55FE.isDepot = false
_0x55FE.done = false
return false
endlocal function _0xA8DA(pt, _0x94C1)
if pt and pt.Y > 20 then return pt.Y end
return (_0x94C1 or 0) - 3.0
endlocal function _0x991C(destPos)
local _0x1175 = _0x29D5.Character
if not _0x1175 then return false end
local _0x7EC4 = _0x1175:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xBB8B = _0x1175:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then return false end
pcall(function() if _0xBB8B.Sit then _0xBB8B.Sit = false end end)
local _0x1489 = {}
for _, _0x7DBB in ipairs(_0x1175:GetDescendants()) do
if _0x7DBB:IsA(string.char(66,97,115,101,80,97,114,116)) then
_0x1489[_0x7DBB] = _0x7DBB.CanCollide
_0x7DBB.CanCollide = false
end
end
local _0xD864 = _0x7EC4.Anchored
_0x7EC4.Anchored = true
local _0x25E9 = pcall(function()
if _0x76B3.mode ==string.char(105,110,115,116,97,110,116)then
_0x7EC4.CFrame = CFrame.new(destPos)
else
local _0xA976 = (destPos - _0x7EC4.Position).Magnitude
local _0x9CDC = math.max(30, _0x76B3.speed)
local _0x98BB = math.clamp(_0xA976 / _0x9CDC, 0.2, 12)
local _0xE1D8 = _0x74E9:Create(_0x7EC4,
TweenInfo.new(_0x98BB, Enum.EasingStyle.Linear),
{ CFrame = CFrame.new(destPos) })
_0xE1D8:Play()
_0xE1D8.Completed:Wait()
end
end)
task.wait()
pcall(function() _0x7EC4.AssemblyLinearVelocity = Vector3.zero end)
_0x7EC4.Anchored = _0xD864
for _0x7DBB, _0xF8DB in pairs(_0x1489) do
if _0x7DBB and _0x7DBB.Parent then _0x7DBB.CanCollide = _0xF8DB end
end
return _0x25E9
end
local function _0x138D(_0xCDAC)
local _0x83E7 = (_0xCDAC % #_0xA437) + 1
return Vector3.new(
(math.random() * 2 - 1) * 0.5,
_0xA437[_0x83E7],
(math.random() * 2 - 1) * 0.5)
end
function _0x64C2.start()
if not _0x04DA then
_0xAA8C(string.char(74,111,98,82,101,113,117,101,115,116,32,116,105,100,97,107,32,97,100,97))
return
end
if tick() - _0x55FE.lastStart < 4 then return end
_0x55FE.lastStart = tick()
_0xAA8C(string.char(77,117,108,97,105,32,115,104,105,102,116,32,68,101,108,105,118,101,114,121,46,46,46))
_0xD0AE.claiming = true
_0x4E4A(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107),string.char(68,101,108,105,118,101,114,121), true)
task.wait(1.2)
_0x4E4A(string.char(67,108,111,99,107,73,110),string.char(68,101,108,105,118,101,114,121), true)
_0x55FE.lastSeen = tick()
_0x55FE.lastProgress = tick()
_0x55FE.inShift = true
_0x8A78 = {}
_0x55FE.target = nil
_0x55FE.done = false
_0x55FE.isReload = false
_0x55FE.isDepot = false
_0x130E = nil
_0xFF15 = 0
_0x6A2A = 0
_0xB2FD = tick() + 4
_0xAA8C(string.char(67,108,97,105,109,32,115,104,105,102,116,46,46,46,32).. tostring(_0xD0AE.claimDelay) ..string.char(115))
task.wait(_0xD0AE.claimDelay)
_0xD0AE.claiming = false
end
function _0x64C2.stop()
if _0x7038 then return end
_0x7038 = true
_0xAA8C(string.char(67,108,111,99,107,79,117,116,46,46,46))
_0x4E4A(string.char(67,108,111,99,107,79,117,116), nil, true)
task.wait(0.5)
_0x55FE.inShift = false
_0x55FE.target = nil
_0x55FE.done = false
_0x55FE.isReload = false
_0x55FE.isDepot = false
_0x130E = nil
_0xFF15 = 0
_0xD0AE.claiming = false
_0x7038 = false
endfunction _0x64C2.onEvent(data)
if type(data) ~=string.char(116,97,98,108,101)then return end
local _0x5816 = data.Type
if _0x5816 ==string.char(71,117,105,100,101)and data.Target then
local _0x3A48 = data.Label or""local _0xBA4E = string.lower(_0x3A48)
local _0x74CC = data.Target
local _0xFDE8 = string.find(_0xBA4E,string.char(114,101,108,111,97,100), 1, true) ~= nil
local _0xF57C = false
if not _0xFDE8 then
if _0x130E and (_0x74CC - _0x130E).Magnitude <= 12 then
_0xF57C = true
elseif string.find(_0xBA4E,string.char(112,97,114,99,101,108,32,99,111), 1, true) then
_0xF57C = true
end
end
_0x8A78[#_0x8A78 + 1] = {
_0xFE6E = _0x74CC, label = _0x3A48,
_0xFDE8 = _0xFDE8, _0xF57C = _0xF57C,
}
_0x55FE.lastSeen = tick()
_0x55FE.lastProgress = tick()
if _0x55FE.target == nil and tick() >= _0x6A2A then
_0xC361()
end
elseif _0x5816 ==string.char(68,101,108,105,118,101,114,121,82,111,117,116,101)then
if data.Depot then _0x130E = data.Depot end
_0x55FE.lastProgress = tick()
elseif _0x5816 ==string.char(68,101,108,105,118,101,114,101,100)then
_0x55FE.done = true
_0x55FE.lastProgress = tick()
_0x6A2A = tick() + _0xD0AE.postDelay
_0xAA8C(string.char(79,75,32,84,101,114,107,105,114,105,109,32,40).. tostring(data.Grade) ..string.char(41))
elseif _0x5816 ==string.char(83,104,105,102,116,83,116,97,114,116,101,100)then
_0x55FE.inShift = true
_0x55FE.lastProgress = tick()
if not _0xD0AE.claiming then _0xAA8C(string.char(83,104,105,102,116,32,97,107,116,105,102)) end
elseif _0x5816 ==string.char(83,104,105,102,116,69,110,100,101,100)then
if tick() < _0xB2FD then return end
_0x55FE.inShift = false
_0x55FE.target = nil
_0x55FE.done = false
local _0xADED = data.Summary or {}
_0xAA8C(string.char(83,104,105,102,116,32,98,101,114,97,107,104,105,114,32,45,32).. tostring(_0xADED.JobName orstring.char(68,101,108,105,118,101,114,121)))
end
endfunction _0x64C2.step()
if not _0xD0AE.enabled or _0xD0AE.claiming then return false end
if tick() < _0x6A2A then return false end
if _0x55FE.done or _0x55FE.target == nil then
_0xC361()
end
if not _0x55FE.target or _0x55FE.done then return false endif _0x55FE.attempted and not _0xD0AE.retryOn then
return false
end
local _0xD4C8 = _0x55FE.gen
local _0x74CC = _0x55FE.target
local _0x1175 = _0x29D5.Character
local _0x7EC4 = _0x1175 and _0x1175:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x94C1 = _0x7EC4 and _0x7EC4.Position.Y or 0
local _0xB732
if _0x55FE.isDepot then
_0xB732 = Vector3.new(
(math.random() * 2 - 1) * _0xD0AE.reloadNudge,
_0xA437[(_0xFF15 % #_0xA437) + 1],
(math.random() * 2 - 1) * _0xD0AE.reloadNudge)
else
_0xB732 = _0x138D(_0xFF15)
end
local _0xB1E1 = Vector3.new(_0x74CC.X, _0xA8DA(_0x74CC, _0x94C1) + _0xD0AE.baseY, _0x74CC.Z) + _0xB732
if _0xFF15 == 0 then
_0xB1E1 = Vector3.new(_0x74CC.X, _0xA8DA(_0x74CC, _0x94C1) + _0xD0AE.baseY, _0x74CC.Z)
end
_0x991C(_0xB1E1)
_0x55FE.attempted = truelocal _0x1D66 = _0x1175 and _0x1175:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x39D8 = math.huge
if _0x1D66 then
_0x39D8 = Vector2.new(_0x1D66.Position.X - _0x74CC.X, _0x1D66.Position.Z - _0x74CC.Z).Magnitude
end
if _0x39D8 <= 3 then
_0x55FE.atPoint = true
endlocal _0x155E = false
if _0x55FE.tasks0 and _0x6B92() > _0x55FE.tasks0 then _0x155E = true end
if _0x55FE.earn0 and _0x896F() > _0x55FE.earn0 then _0x155E = true endif not _0x155E then
local _0xB662 = _0x3033()
if _0xB662 ~= _0x55FE.note0
and string.find(string.lower(_0xB662),string.char(112,97,114,99,101,108), 1, true) then
_0x155E = true
end
end
if not _0x155E then
local _0x60B9 = _0xA8D0()
if _0x60B9 and typeof(_0x60B9.Target) ==string.char(86,101,99,116,111,114,51)and (_0x60B9.Target - _0x74CC).Magnitude > 3 then
_0x155E = true
end
end
if _0x155E then
_0x55FE.done = true
_0x55FE.lastProgress = tick()
endif _0x55FE.done or _0x55FE.gen ~= _0xD4C8 or not _0xD0AE.enabled then
_0xFF15 = 0
return true
end
if _0x55FE.atPoint thentask.wait(0.12)
end
if _0xD0AE.retryOn then
local _0x0A46 = math.max(0.01, _0xD0AE.retryInterval)
local _0x465A = tick()
while _0xD0AE.enabled and _0x55FE.gen == _0xD4C8 and not _0x55FE.done
and (tick() - _0x465A) < _0x0A46 do
task.wait(0.02)
end
_0xFF15 = _0xFF15 + 1
end
return true
end
function _0x64C2.isRunning()
return _0x55FE.inShift and _0xD0AE.enabled
end
function _0x64C2.lastProgress()
return _0x55FE.lastProgress
end
function _0x64C2.cfg() return _0xD0AE end
endlocal _0x1B16 = {}local _0x13DA
do
local _0xD519 = 200
local _0x94FA = 1.5local _0xA5A5 = 2500local _0x2D60 = false
local _0x43F7 = nil
local _0xC4DF = setmetatable({}, { __mode =string.char(107)})local function _0x6C3A(_0xB6CF)
for _, plr in ipairs(_0xF6C0:GetPlayers()) do
local _0xAE39 = plr.Character
if _0xAE39 and _0xB6CF:IsDescendantOf(_0xAE39) then return true end
end
return false
end
local _0xDBFD = {
ParticleEmitter = true, Smoke = true, Fire = true, Sparkles = true,
Beam = true, Trail = true, PointLight = true, SpotLight = true,
SurfaceLight = true, Decal = true, Texture = true,
Sky = true, Atmosphere = true, Clouds = true,
BlurEffect = true, BloomEffect = true, SunRaysEffect = true,
DepthOfFieldEffect = true, ColorCorrectionEffect = true,
Highlight = true, SelectionBox = true, SelectionSphere = true,
}
local function _0x95B3(_0xB6CF)
local _0x25BA = _0xB6CF.ClassName
if not _0xDBFD[_0x25BA] then return end
if _0x25BA ==string.char(68,101,99,97,108)or _0x25BA ==string.char(84,101,120,116,117,114,101)then
pcall(function() _0xB6CF.Transparency = 1 end)
elseif _0x25BA ==string.char(83,101,108,101,99,116,105,111,110,66,111,120)or _0x25BA ==string.char(83,101,108,101,99,116,105,111,110,83,112,104,101,114,101)then
pcall(function() _0xB6CF.Visible = false end)
elseif _0x25BA ==string.char(83,107,121)then
pcall(function()
_0xB6CF.SkyboxBk =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,98,107,46,116,101,120)_0xB6CF.SkyboxDn =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,100,110,46,116,101,120)_0xB6CF.SkyboxFt =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,102,116,46,116,101,120)_0xB6CF.SkyboxLf =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,108,102,46,116,101,120)_0xB6CF.SkyboxRt =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,114,116,46,116,101,120)_0xB6CF.SkyboxUp =string.char(114,98,120,97,115,115,101,116,58,47,47,116,101,120,116,117,114,101,115,47,115,107,121,47,115,107,121,53,49,50,95,117,112,46,116,101,120)_0xB6CF.StarCount = 0
_0xB6CF.SunAngularSize = 0
_0xB6CF.MoonAngularSize = 0
_0xB6CF.CelestialBodiesShown = false
end)
elseif _0x25BA ==string.char(65,116,109,111,115,112,104,101,114,101)then
pcall(function() _0xB6CF.Density = 0; _0xB6CF.Haze = 0 end)
elseif _0x25BA ==string.char(67,108,111,117,100,115)then
pcall(function() _0xB6CF.Enabled = false; _0xB6CF.Cover = 0; _0xB6CF.Density = 0 end)
else
pcall(function() _0xB6CF.Enabled = false end)
end
end
local function _0x4642(_0xB6CF, keepLook)
if _0xB6CF:IsA(string.char(66,97,115,101,80,97,114,116)) then
pcall(function()
_0xB6CF.Material = Enum.Material.Plastic
_0xB6CF.Reflectance = 0
_0xB6CF.CastShadow = false
end)
if _0xB6CF:IsA(string.char(77,101,115,104,80,97,114,116)) and not keepLook then
pcall(function() _0xB6CF.TextureID =""end)
end
pcall(function()
local _0x093D = _0xB6CF:FindFirstChildOfClass(string.char(83,117,114,102,97,99,101,65,112,112,101,97,114,97,110,99,101))
if _0x093D then _0x093D:Destroy() end
end)
elseif _0xB6CF.ClassName ==string.char(83,112,101,99,105,97,108,77,101,115,104)then
pcall(function() _0xB6CF.TextureId =""end)
end
endlocal _0xA8EE = {string.char(101,97,115,101,108),string.char(102,114,105,100,103,101),string.char(114,101,102,114,105,103,101,114,97,116,111,114),string.char(115,116,111,118,101),string.char(114,97,110,103,101),string.char(111,118,101,110),string.char(99,111,117,110,116,101,114),string.char(115,105,110,107),string.char(116,111,105,108,101,116),string.char(115,104,111,119,101,114),string.char(98,101,100),string.char(115,111,102,97),string.char(99,104,97,105,114),string.char(115,116,111,111,108),string.char(115,101,97,116),string.char(99,111,109,112,117,116,101,114),string.char(98,111,111,107,99,97,115,101),string.char(98,111,111,107,115,104,101,108,102),string.char(112,105,97,110,111),string.char(103,117,105,116,97,114),string.char(100,114,117,109),string.char(118,105,111,108,105,110),string.char(101,97,115,101,108),string.char(103,121,109),string.char(121,111,103,97,109,97,116),string.char(112,97,110,115),string.char(115,108,111,116,115),string.char(111,114,100,101,114,115),string.char(98,101,100,115),string.char(119,114,97,112,115),string.char(116,105,108,108),string.char(102,108,111,114,105,115,116),string.char(100,105,110,101,114),string.char(109,97,114,107,101,116),string.char(115,112,105,108,108),string.char(99,97,114,116),string.char(109,111,112),string.char(98,117,99,107,101,116),string.char(102,105,115,104),string.char(102,105,115,104,105,110,103),string.char(119,97,116,101,114),string.char(112,105,101,114),string.char(98,97,107,101,114,121),string.char(99,108,101,114,107),string.char(114,101,103,105,115,116,101,114),string.char(112,97,114,99,101,108),string.char(100,101,112,111,116),string.char(100,111,111,114),string.char(115,116,97,105,114,115),string.char(108,97,100,100,101,114),string.char(102,108,111,111,114),string.char(119,97,108,108),
}
local function _0x795C(_0xB6CF)
local _0xDAF7 = string.lower(tostring(_0xB6CF.Name))
for _, _0x0A46 in ipairs(_0xA8EE) do
if string.find(_0xDAF7, _0x0A46, 1, true) then return true end
endlocal _0x7DBB = _0xB6CF.Parent
local _0x4441 = 0
while _0x7DBB and _0x4441 < 4 do
local _0x577C = string.lower(tostring(_0x7DBB.Name))
for _, _0x0A46 in ipairs(_0xA8EE) do
if string.find(_0x577C, _0x0A46, 1, true) then return true end
end
_0x7DBB = _0x7DBB.Parent
_0x4441 = _0x4441 + 1
end
return false
endlocal function _0x5988(_0xB6CF)
if not _0xB6CF:IsA(string.char(66,97,115,101,80,97,114,116)) then return end
if _0x6C3A(_0xB6CF) then return end
if _0xB6CF.CanCollide then return endif _0x795C(_0xB6CF) then return endpcall(function()
if _0xB6CF.Transparency < 1 then _0xB6CF.Transparency = 1 end
_0xB6CF.CastShadow = false
end)
endlocal function _0xD679(_0xB6CF)
if _0xC4DF[_0xB6CF] then return false end
_0xC4DF[_0xB6CF] = true
local _0x1D61 = _0xB6CF:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x795C(_0xB6CF) or false
_0x95B3(_0xB6CF)
_0x4642(_0xB6CF, _0x1D61)
_0x5988(_0xB6CF)
return true
end
local function _0xBFF2()
local _0x94FE = game:GetService(string.char(76,105,103,104,116,105,110,103))
pcall(function()
_0x94FE.GlobalShadows = false
_0x94FE.ShadowSoftness = 0
_0x94FE.Brightness = 1
_0x94FE.EnvironmentDiffuseScale = 0
_0x94FE.EnvironmentSpecularScale = 0
_0x94FE.Ambient = Color3.fromRGB(120, 120, 120)
_0x94FE.OutdoorAmbient = Color3.fromRGB(170, 170, 170)
_0x94FE.FogEnd = 100000
end)
endlocal function _0x505A()
local _0x25E9, _0x3422 = pcall(function()
return workspace:FindFirstChildOfClass(string.char(84,101,114,114,97,105,110))
end)
if not _0x25E9 or not _0x3422 then return end
pcall(function()
_0x3422.Decoration = false
_0x3422.WaterWaveSize = 0
_0x3422.WaterWaveSpeed = 0
_0x3422.WaterReflectance = 0
end)
end
local function _0xC7F6()
for _, plr in ipairs(_0xF6C0:GetPlayers()) do
local _0x1175 = plr.Character
if _0x1175 then
local _0xBB8B = _0x1175:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xBB8B then pcall(function() _0xBB8B:RemoveAccessories() end) end
for _, _0xAE39 in ipairs(_0x1175:GetChildren()) do
if _0xAE39:IsA(string.char(65,99,99,101,115,115,111,114,121)) or _0xAE39:IsA(string.char(72,97,116)) then
pcall(function() _0xAE39:Destroy() end)
end
end
end
end
endlocal function _0x8703() end
local function _0xEE02() end
function _0x1B16.run(onStatus)
local function _0xE06D(_0xADED) if onStatus then pcall(onStatus, _0xADED) end end
_0x76B3.boostOn = true
_0x8703()
if _0x2D60 then
_0xE06D(string.char(66,79,79,83,84,58,32,115,117,100,97,104,32,97,107,116,105,102,44,32,115,99,97,110,32,108,111,111,112,32,116,101,116,97,112,32,106,97,108,97,110))
return
end_0x2D60 = true
_0xE06D(string.char(66,79,79,83,84,32,49,47,53,58,32,101,102,101,107,32,38,32,99,97,104,97,121,97))
_0xC4DF = setmetatable({}, { __mode =string.char(107)})
_0xBFF2()
local _0xAD5C = {}
pcall(function() _0xAD5C = workspace:GetDescendants() end)
pcall(function()
local _0x94FE = game:GetService(string.char(76,105,103,104,116,105,110,103))
for _, _0x00A7 in ipairs(_0x94FE:GetDescendants()) do _0xAD5C[#_0xAD5C + 1] = _0x00A7 end
end)
local _0x1F64 = #_0xAD5C
task.wait()
for _0xCDAC = 1, _0x1F64 do
_0xD679(_0xAD5C[_0xCDAC])
if _0xCDAC % _0xD519 == 0 then
_0xE06D(string.format(string.char(66,79,79,83,84,32,49,47,53,32,37,100,32,47,32,37,100), _0xCDAC, _0x1F64))
task.wait()
end
end
_0xE06D(string.char(66,79,79,83,84,32,50,47,53,58,32,109,101,110,121,97,109,97,107,97,110,32,109,97,116,101,114,105,97,108))
for _0xCDAC = 1, _0x1F64 do
_0x4642(_0xAD5C[_0xCDAC])
if _0xCDAC % _0xD519 == 0 then
_0xE06D(string.format(string.char(66,79,79,83,84,32,50,47,53,32,37,100,32,47,32,37,100), _0xCDAC, _0x1F64))
task.wait()
end
end
_0xE06D(string.char(66,79,79,83,84,32,51,47,53,58,32,116,101,114,114,97,105,110,32,38,32,108,97,110,103,105,116))
pcall(_0x505A)
_0xE06D(string.char(66,79,79,83,84,32,52,47,53,58,32,97,107,115,101,115,111,114,105,32,107,97,114,97,107,116,101,114))
pcall(_0xC7F6)
_0x76B3.boosted = true
_0x2D60 = false
_0xE06D(string.char(66,79,79,83,84,32,53,47,53,58,32,115,101,108,101,115,97,105,32,45,32,115,99,97,110,32,108,111,111,112,32,97,107,116,105,102))
end
function _0x1B16.stop()
_0x76B3.boostOn = false
_0xEE02()if _0x76B3.antiLag and _0x13DA and _0x13DA.onBoostStopped then
pcall(_0x13DA.onBoostStopped)
end
end
endlocal _0x90A7 = {}
do
local _0x1F41 = false
local _0x336B = nil
local _0xD59A = 0
local _0x976F = 0
local function _0x2C94()
if not _0x1F41 then return end
local _0xD15D = os.clock()
if _0xD15D - _0xD59A < 1.5 then return end
_0xD59A = _0xD15D
pcall(function()
local _0xC810 = game:GetService(string.char(86,105,114,116,117,97,108,85,115,101,114))
local _0x0750 = workspace.CurrentCamera
local _0x7109 = (_0x0750 and _0x0750.CFrame) or CFrame.new()
_0xC810:CaptureController()
_0xC810:ClickButton2(Vector2.new())
task.spawn(function()
pcall(function()
_0xC810:Button2Down(Vector2.new(0, 0), _0x7109)
task.wait(0.05)
_0xC810:Button2Up(Vector2.new(0, 0), _0x7109)
end)
end)
end)
end
function _0x90A7.setOn(on)
_0x1F41 = on and true or false
_0x76B3.antiAfk = _0x1F41
if _0x336B then pcall(function() _0x336B:Disconnect() end); _0x336B = nil end
if not _0x1F41 then return end
_0x336B = _0x29D5.Idled:Connect(function() _0x2C94() end)
_0x2C94()
_0x976F = _0x976F + 1
local _0x193C = _0x976F
task.spawn(function()
while _0x1F41 and _0x193C == _0x976F do
task.wait(60)
if _0x1F41 and _0x193C == _0x976F then _0x2C94() end
end
end)
end
endlocal _0x77CC = {}
do
local _0xFA15 = false
local _0x1489 = nillocal _0xC60F = nil
local function _0x1087()
local _0x0750 = workspace.CurrentCamera
if not _0x0750 or not _0xC60F then return end
pcall(function()
_0x0750.CameraType = Enum.CameraType.Scriptable
_0x0750.CFrame = _0xC60F
end)
end
local function _0xC7C4()
if _0x1489 then return end
local _0x0750 = workspace.CurrentCamera
if not _0x0750 then return end
local _0x25E9, _0x8950 = pcall(function()
return { camType = _0x0750.CameraType, _0x7109 = _0x0750.CFrame,
subject = _0x0750.CameraSubject }
end)
if _0x25E9 then _0x1489 = _0x8950 end
end
local function _0x7B52()
local _0x272B = _0x29D5.Character
local _0xD5E3 = _0x272B and _0x272B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x3B18 = _0xD5E3 and _0xD5E3.Position or Vector3.new(0, 0, 0)local _0xB1E1 = Vector3.new(_0x3B18.X, _0x3B18.Y + 80, _0x3B18.Z)
return CFrame.lookAt(_0xB1E1, Vector3.new(_0x3B18.X, _0x3B18.Y, _0x3B18.Z))
end
local _0x336B = nil
function _0x77CC.setOn(on)
if on == _0xFA15 then return end
_0xFA15 = on
_0x76B3.camLock = on
if on then
_0xC7C4()
_0xC60F = _0x7B52()
_0x1087()if not _0x336B then
_0x336B = _0xC35F.RenderStepped:Connect(function()
if _0xFA15 then _0x1087() end
end)
end
else
if _0x336B then
pcall(function() _0x336B:Disconnect() end)
_0x336B = nil
end
if _0x1489 then
local _0x0750 = workspace.CurrentCamera
if _0x0750 then
pcall(function()
_0x0750.CameraType = _0x1489.camType
_0x0750.CFrame = _0x1489.cf
_0x0750.CameraSubject = _0x1489.subject
end)
end
_0x1489 = nil
end
_0xC60F = nil
end
end
function _0x77CC.isOn() return _0xFA15 end
end_0x13DA = {}
do
local _0x9206 = {
on = false,
tex = true,
mesh = true,
sound = true,
anim = false,}local _0x1489 = {
decal = setmetatable({}, { __mode =string.char(107)}),
surface = setmetatable({}, { __mode =string.char(107)}),
meshPart = setmetatable({}, { __mode =string.char(107)}),
specialMesh = setmetatable({}, { __mode =string.char(107)}),
sound = setmetatable({}, { __mode =string.char(107)}),
}
local _0xAB68 = nil
local _0xB60E = nil
local _0x301D = setmetatable({}, { __mode =string.char(107)})local _0xAC51 = setmetatable({}, { __mode =string.char(118)})
local _0x88CE = 0
local _0xE70F = 0
local _0x6184 = { tex = 0, mesh = 0, sound = 0, anim = 0 }
local function _0x25B8(_0xADED)
if _0x13DA.onStatus then pcall(_0x13DA.onStatus, _0xADED) end
end
local function _0x6C3A(_0xB6CF)
local _0x272B = _0x29D5.Character
if not _0x272B then return false end
local _0x25E9, _0x9E9B = pcall(function() return _0xB6CF:IsDescendantOf(_0x272B) end)
return _0x25E9 and _0x9E9B
endlocal _0xA8EE = {string.char(101,97,115,101,108),string.char(102,114,105,100,103,101),string.char(114,101,102,114,105,103,101,114,97,116,111,114),string.char(115,116,111,118,101),string.char(114,97,110,103,101),string.char(111,118,101,110),string.char(99,111,117,110,116,101,114),string.char(115,105,110,107),string.char(116,111,105,108,101,116),string.char(115,104,111,119,101,114),string.char(98,101,100),string.char(115,111,102,97),string.char(99,104,97,105,114),string.char(115,116,111,111,108),string.char(115,101,97,116),string.char(99,111,109,112,117,116,101,114),string.char(98,111,111,107,99,97,115,101),string.char(98,111,111,107,115,104,101,108,102),string.char(112,105,97,110,111),string.char(103,117,105,116,97,114),string.char(100,114,117,109),string.char(118,105,111,108,105,110),string.char(103,121,109),string.char(121,111,103,97,109,97,116),string.char(112,97,110,115),string.char(115,108,111,116,115),string.char(111,114,100,101,114,115),string.char(98,101,100,115),string.char(119,114,97,112,115),string.char(116,105,108,108),string.char(102,108,111,114,105,115,116),string.char(100,105,110,101,114),string.char(109,97,114,107,101,116),string.char(115,112,105,108,108),string.char(99,97,114,116),string.char(109,111,112),string.char(98,117,99,107,101,116),string.char(102,105,115,104),string.char(102,105,115,104,105,110,103),string.char(119,97,116,101,114),string.char(112,105,101,114),string.char(98,97,107,101,114,121),string.char(99,108,101,114,107),string.char(114,101,103,105,115,116,101,114),string.char(112,97,114,99,101,108),string.char(100,101,112,111,116),string.char(100,111,111,114),string.char(115,116,97,105,114,115),string.char(108,97,100,100,101,114),string.char(102,108,111,111,114),string.char(119,97,108,108),
}
local function _0x795C(_0xB6CF)
local function _0x9ABF(_0x2142)
if not _0x2142 then return false end
local _0x5006 = _0x2142.Name
if _0x5006 == nil then return false end
_0x5006 = string.lower(tostring(_0x5006))
for _, _0x0A46 in ipairs(_0xA8EE) do
if string.find(_0x5006, _0x0A46, 1, true) then return true end
end
return false
end
if _0x9ABF(_0xB6CF) then return true end
local _0x7DBB, _0x4441 = _0xB6CF.Parent, 0
while _0x7DBB and _0x4441 < 3 do
if _0x9ABF(_0x7DBB) then return true end
_0x7DBB, _0x4441 = _0x7DBB.Parent, _0x4441 + 1
end
return false
endlocal function _0xF08B(_0xB6CF)
local _0x25BA = _0xB6CF.ClassName
if _0x25BA ==string.char(68,101,99,97,108)or _0x25BA ==string.char(84,101,120,116,117,114,101)then
if _0x301D[_0xB6CF] then return end
_0x301D[_0xB6CF] = true
local _0x25E9, _0x5624 = pcall(function() return _0xB6CF.Transparency end)
_0x1489.decal[_0xB6CF] = _0x25E9 and _0x5624 or 0
pcall(function() _0xB6CF.Transparency = 1 end)
_0x6184.tex = _0x6184.tex + 1
elseif _0x25BA ==string.char(83,117,114,102,97,99,101,65,112,112,101,97,114,97,110,99,101)thenif _0x301D[_0xB6CF] then return end
_0x301D[_0xB6CF] = true
local _0x26C7 = {}
for _, _0x7DBB in ipairs({string.char(67,111,108,111,114,77,97,112),string.char(78,111,114,109,97,108,77,97,112),string.char(82,111,117,103,104,110,101,115,115,77,97,112),string.char(77,101,116,97,108,110,101,115,115,77,97,112),string.char(69,109,105,115,115,105,118,101,77,97,115,107,67,111,110,116,101,110,116)}) do
local _0x25E9, _0xF8DB = pcall(function() return _0xB6CF[_0x7DBB] end)
if _0x25E9 then _0x26C7[_0x7DBB] = _0xF8DB end
end
_0x1489.surface[_0xB6CF] = _0x26C7
pcall(function()
_0xB6CF.ColorMap =""_0xB6CF.NormalMap =""_0xB6CF.RoughnessMap =""_0xB6CF.MetalnessMap =""end)
_0x6184.tex = _0x6184.tex + 1
end
endlocal function _0xAF8F(_0xB6CF)
if _0xB6CF:IsA(string.char(77,101,115,104,80,97,114,116)) then
if _0x6C3A(_0xB6CF) then return end
if _0x301D[_0xB6CF] then return end
if _0xB6CF.CanCollide then return endif _0x795C(_0xB6CF) then return end_0x301D[_0xB6CF] = true
local _0x26C7 = {}
local _0xE56D, _0x5624 = pcall(function() return _0xB6CF.Transparency end)
_0x26C7.tr = _0xE56D and _0x5624 or 0
local _0xE8C5, _0x1096 = pcall(function() return _0xB6CF.TextureID end)
_0x26C7.tex = _0xE8C5 and _0x1096 or""local _0xE9B3, _0x14AF = pcall(function() return _0xB6CF.CastShadow end)
_0x26C7.shadow = _0xE9B3 and _0x14AF or true
_0x1489.meshPart[_0xB6CF] = _0x26C7
pcall(function()
_0xB6CF.TextureID =""_0xB6CF.Transparency = 1
_0xB6CF.CastShadow = false
end)local _0x093D = _0xB6CF:FindFirstChildOfClass(string.char(83,117,114,102,97,99,101,65,112,112,101,97,114,97,110,99,101))
if _0x093D then pcall(_0xF08B, _0x093D) end
_0x6184.mesh = _0x6184.mesh + 1
elseif _0xB6CF.ClassName ==string.char(83,112,101,99,105,97,108,77,101,115,104)then
if _0x795C(_0xB6CF) then return end
if _0x301D[_0xB6CF] then return end
local _0xE165 = _0xB6CF.Parent
if _0xE165 and _0xE165:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xE165.CanCollide then return end
_0x301D[_0xB6CF] = true
local _0x25E9, _0xDFEC = pcall(function() return _0xB6CF.Scale end)
_0x1489.specialMesh[_0xB6CF] = (_0x25E9 and _0xDFEC) or Vector3.new(1, 1, 1)
pcall(function() _0xB6CF.Scale = Vector3.new(0.001, 0.001, 0.001) end)
_0x6184.mesh = _0x6184.mesh + 1
end
endlocal _0x5C9Dlocal function _0xB178(_0xB6CF)
if not _0xB6CF:IsA(string.char(83,111,117,110,100)) then return end
if _0x301D[_0xB6CF] then return end
_0x301D[_0xB6CF] = true
local _0xAC36, _0xCF2B = pcall(function() return _0xB6CF.Volume end)
_0x1489.sound[_0xB6CF] = { _0xCF2B = (_0xAC36 and _0xCF2B) or 1 }
_0x5C9D(_0xB6CF)
_0x6184.sound = _0x6184.sound + 1
endlocal _0x09E0 = {}
local _0x3A59 = setmetatable({}, { __mode =string.char(107)})local _0x48F5 = nil
local function _0x730A(anim)
local _0x25E9, _0xE508 = pcall(function() return anim:GetPlayingAnimationTracks() end)
if not _0x25E9 or not _0xE508 then return end
for _, _0x5624 in ipairs(_0xE508) do
pcall(function() _0x5624:Stop(0) end)
_0x6184.anim = _0x6184.anim + 1
end
end
local function _0x9B77(anim)
pcall(_0x730A, anim)
if _0x3A59[anim] then return end
local _0x25E9, _0xAE39 = pcall(function()
return anim.AnimationPlayed:Connect(function(track)
if _0x9206.on and _0x9206.anim then pcall(function() track:Stop(0) end) end
end)
end)
if _0x25E9 then _0x3A59[anim] = _0xAE39 end
end
local function _0x397B()
for _, _0xAE39 in pairs(_0x3A59) do pcall(function() _0xAE39:Disconnect() end) end
_0x3A59 = setmetatable({}, { __mode =string.char(107)})
endlocal function _0x7C98(_0xD5E3)
if not _0xD5E3 then return end
if _0xD5E3:IsA(string.char(65,110,105,109,97,116,111,114)) then _0x9B77(_0xD5E3) end
local _0x25E9, _0x292B = pcall(function() return _0xD5E3:GetDescendants() end)
if not _0x25E9 or not _0x292B then return end
for _, _0x00A7 in ipairs(_0x292B) do
if _0x00A7:IsA(string.char(65,110,105,109,97,116,111,114)) then _0x9B77(_0x00A7) end
end
end
local function _0x0F63()
for _, plr in ipairs(_0xF6C0:GetPlayers()) do
local _0x272B = plr.Character
if _0x272B then
for _, _0xDFEC in ipairs(_0x272B:GetChildren()) do
if _0xDFEC:IsA(string.char(66,97,115,101,83,99,114,105,112,116)) and _0xDFEC.Name ==string.char(65,110,105,109,97,116,101)and _0xDFEC.Enabled then
_0x09E0[_0xDFEC] = true
pcall(function() _0xDFEC.Enabled = false end)
end
end
_0x7C98(_0x272B)
end
endif not _0x48F5 then
_0x48F5 = _0xF6C0.PlayerAdded:Connect(function(plr)
plr.CharacterAdded:Connect(function(_0x272B)
if not (_0x9206.on and _0x9206.anim) then return end
task.wait(0.4)
if not (_0x9206.on and _0x9206.anim) then return end
for _, _0xDFEC in ipairs(_0x272B:GetChildren()) do
if _0xDFEC:IsA(string.char(66,97,115,101,83,99,114,105,112,116)) and _0xDFEC.Name ==string.char(65,110,105,109,97,116,101)then
_0x09E0[_0xDFEC] = true
pcall(function() _0xDFEC.Enabled = false end)
end
end
_0x7C98(_0x272B)
end)
end)
end
end
local function _0x0950()
for _0xDFEC in pairs(_0x09E0) do
pcall(function() if _0xDFEC and _0xDFEC.Parent then _0xDFEC.Enabled = true end end)
end
_0x09E0 = {}
_0x397B()
if _0x48F5 then
pcall(function() _0x48F5:Disconnect() end)
_0x48F5 = nil
end
endlocal _0xF1B1 = nil
local _0xF319 = setmetatable({}, { __mode =string.char(107)})
local function _0x8DC9()
if _0xF1B1 and _0xF1B1.Parent then return _0xF1B1 end
local _0x6CE8 = game:GetService(string.char(83,111,117,110,100,83,101,114,118,105,99,101))
local _0xD4C8 = _0x6CE8:FindFirstChild(string.char(90,72,88,95,77,117,116,101))
if not _0xD4C8 then
_0xD4C8 = Instance.new(string.char(83,111,117,110,100,71,114,111,117,112))
_0xD4C8.Name =string.char(90,72,88,95,77,117,116,101)pcall(function() _0xD4C8.Volume = 0 end)
_0xD4C8.Parent = _0x6CE8
end
pcall(function() _0xD4C8.Volume = 0 end)
_0xF1B1 = _0xD4C8
return _0xD4C8
end
_0x5C9D = function(_0xB6CF)
if not _0xB6CF:IsA(string.char(83,111,117,110,100)) then return end
local _0xD4C8 = _0x8DC9()
if not _0xD4C8 then return end
if _0xF319[_0xB6CF] == nil then
local _0x25E9, _0xDCDD = pcall(function() return _0xB6CF.SoundGroup end)
_0xF319[_0xB6CF] = _0x25E9 and _0xDCDD or false
end
pcall(function()
if _0xB6CF.SoundGroup ~= _0xD4C8 then _0xB6CF.SoundGroup = _0xD4C8 end
if _0xB6CF.Playing then _0xB6CF.Playing = false end
if _0xB6CF.Volume > 0 then _0xB6CF.Volume = 0 end
end)
end
local function _0xCC73()
for _0xB6CF, prev in pairs(_0xF319) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then
_0xB6CF.SoundGroup = (prev ~= false and prev) or nil
end
end)
end
_0xF319 = setmetatable({}, { __mode =string.char(107)})
if _0xF1B1 then
pcall(function() _0xF1B1:Destroy() end)
_0xF1B1 = nil
endfor _0xB6CF, _0x26C7 in pairs(_0x1489.sound) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then _0xB6CF.Volume = _0x26C7.vol end
end)
end
endlocal _0xF9A8 = nil
local function _0xC671()
if _0xF9A8 then return end
_0xF9A8 = task.spawn(function()
while _0x9206.on and _0x9206.sound do
task.wait(0.8)
if not (_0x9206.on and _0x9206.sound) then break end
pcall(function()
for _0xB6CF in pairs(_0xF319) do
if _0xB6CF and _0xB6CF.Parent and _0xB6CF.Playing then _0x5C9D(_0xB6CF) end
end
end)
end
_0xF9A8 = nil
end)
endlocal function _0x2A48(_0xB6CF, _0xDC3E)
local _0xBB14 = _0x301D[_0xB6CF]
if _0x9206.tex and not _0xDC3E then _0xF08B(_0xB6CF) end
if _0x9206.mesh and not _0xDC3E then _0xAF8F(_0xB6CF) end
if _0x9206.sound then _0xB178(_0xB6CF) end
if _0x9206.anim and _0xB6CF:IsA(string.char(65,110,105,109,97,116,111,114)) then _0x9B77(_0xB6CF) end
if not _0xBB14 and _0x301D[_0xB6CF] then
_0x88CE = _0x88CE + 1
_0xAC51[_0x88CE] = _0xB6CF
end
endlocal function _0x2123(_0x292B, onStatus, tag, _0xDC3E)
local _0x1F64 = #_0x292B
for _0xCDAC = 1, _0x1F64 do
pcall(_0x2A48, _0x292B[_0xCDAC], _0xDC3E)
if _0xCDAC % 400 == 0 then
if onStatus then
pcall(onStatus, string.format(string.char(65,110,116,105,32,76,97,103,32,37,115,58,32,37,100,32,47,32,37,100), tag or"",
_0xCDAC, _0x1F64))
end
task.wait()
end
end
end
local function _0xB6F0()
local _0xAABA = {}
local _0x25E9, _0xAA58 = pcall(function() return workspace:GetDescendants() end)
if _0x25E9 and _0xAA58 then
for _0xCDAC = 1, #_0xAA58 do _0xAABA[#_0xAABA + 1] = _0xAA58[_0xCDAC] end
end
pcall(function()
local _0x6CE8 = game:GetService(string.char(83,111,117,110,100,83,101,114,118,105,99,101)):GetDescendants()
for _0xCDAC = 1, #_0x6CE8 do _0xAABA[#_0xAABA + 1] = _0x6CE8[_0xCDAC] end
end)
pcall(function()
local _0xF55B = _0x29D5.PlayerGui:GetDescendants()
for _0xCDAC = 1, #_0xF55B do _0xAABA[#_0xF55B + 1] = _0xF55B[_0xCDAC] end
end)
pcall(function()
local _0x94FE = game:GetService(string.char(76,105,103,104,116,105,110,103)):GetDescendants()
for _0xCDAC = 1, #_0x94FE do _0xAABA[#_0x94FE + 1] = _0x94FE[_0xCDAC] end
end)
return _0xAABA
endlocal function _0x9A78(_0xB6CF)
local _0x25BA = _0xB6CF.ClassName
if _0x25BA ==string.char(68,101,99,97,108)or _0x25BA ==string.char(84,101,120,116,117,114,101)then
pcall(function() if _0xB6CF.Transparency < 1 then _0xB6CF.Transparency = 1 end end)
elseif _0x25BA ==string.char(83,117,114,102,97,99,101,65,112,112,101,97,114,97,110,99,101)then
pcall(function()
if _0xB6CF.ColorMap ~=""then _0xB6CF.ColorMap =""end
if _0xB6CF.NormalMap ~=""then _0xB6CF.NormalMap =""end
if _0xB6CF.RoughnessMap ~=""then _0xB6CF.RoughnessMap =""end
if _0xB6CF.MetalnessMap ~=""then _0xB6CF.MetalnessMap =""end
end)
elseif _0x25BA ==string.char(77,101,115,104,80,97,114,116)then
pcall(function()
if _0xB6CF.TextureID ~=""then _0xB6CF.TextureID =""end
if _0xB6CF.Transparency < 1 then _0xB6CF.Transparency = 1 end
end)
elseif _0x25BA ==string.char(83,112,101,99,105,97,108,77,101,115,104)then
pcall(function()
local _0xADED = _0xB6CF.Scale
if _0xADED.X > 0.01 then _0xB6CF.Scale = Vector3.new(0.001, 0.001, 0.001) end
end)
elseif _0xB6CF:IsA(string.char(83,111,117,110,100)) thenpcall(_0x5C9D, _0xB6CF)
elseif _0x25BA ==string.char(65,110,105,109,97,116,111,114)and _0x9206.anim then
_0x9B77(_0xB6CF)
end
endlocal _0x8A78 = {}
local _0x8B49, _0xBF6B = 1, 0
local _0x0F3B = nil
local function _0x95D5(_0xB6CF)
_0xBF6B = _0xBF6B + 1
_0x8A78[_0xBF6B] = _0xB6CF
end
local function _0x71F5()
while _0x9206.on do
if _0x8B49 > _0xBF6B then
task.wait(0.15)
else
local _0x3339 = _0x8B49 + 200
if _0x3339 > _0xBF6B then _0x3339 = _0xBF6B end
for _0xCDAC = _0x8B49, _0x3339 do
local _0xB6CF = _0x8A78[_0xCDAC]
if _0xB6CF then pcall(_0x2A48, _0xB6CF) end
_0x8A78[_0xCDAC] = nil
end
_0x8B49 = _0x3339 + 1
if _0x8B49 > _0xBF6B then _0x8B49, _0xBF6B = 1, 0 end
task.wait()
end
end
_0x8A78, _0x8B49, _0xBF6B = {}, 1, 0
_0x0F3B = nil
end
local function _0x8EF8(onStatus)
if not _0xAB68 then_0xAB68 = game.DescendantAdded:Connect(function(_0xB6CF)
if _0x9206.on then _0x95D5(_0xB6CF) end
end)
end
if not _0x0F3B then _0x0F3B = task.spawn(_0x71F5) end
if _0xB60E then return end_0xB60E = task.spawn(function()
local _0x0988 = 0
while _0x9206.on do
task.wait(0.8)
if not _0x9206.on then break end
local _0x5006 = _0x88CE
if _0x5006 > 0 then
local _0x3339 = _0xE70F + 120
if _0x3339 > _0x5006 then _0x3339 = _0x5006 end
for _0xCDAC = _0xE70F + 1, _0x3339 do
local _0xB6CF = _0xAC51[_0xCDAC]
if _0xB6CF and _0xB6CF.Parent then pcall(_0x9A78, _0xB6CF) end
end
_0xE70F = (_0x3339 >= _0x5006) and 0 or _0x3339
end
local _0x5816 = os.clock()
if onStatus and (_0x5816 - _0x0988) >= 3 then
_0x0988 = _0x5816
pcall(onStatus, string.format(string.char(65,110,116,105,32,76,97,103,32,79,78,32,194,183,32,116,101,120,32,37,100,32,194,183,32,109,101,115,104,32,37,100,32,194,183,32,115,111,117,110,100,32,37,100),
_0x6184.tex, _0x6184.mesh, _0x6184.sound))
end
end
_0xB60E = nil
end)
end
local function _0x45B2()
if _0xAB68 then
pcall(function() _0xAB68:Disconnect() end)
_0xAB68 = nil
end
endlocal function _0x81CA(_0x6ED2)
if not _0x6ED2 then
for _0xB6CF, _0x5624 in pairs(_0x1489.decal) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then _0xB6CF.Transparency = _0x5624 end
end)
end
for _0xB6CF, _0x26C7 in pairs(_0x1489.surface) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then
for _0x7DBB, _0xF8DB in pairs(_0x26C7) do
pcall(function() _0xB6CF[_0x7DBB] = _0xF8DB end)
end
end
end)
end
for _0xB6CF, _0x26C7 in pairs(_0x1489.meshPart) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then
_0xB6CF.TextureID = _0x26C7.tex
_0xB6CF.Transparency = _0x26C7.tr
_0xB6CF.CastShadow = _0x26C7.shadow
end
end)
end
for _0xB6CF, _0xDFEC in pairs(_0x1489.specialMesh) do
pcall(function()
if _0xB6CF and _0xB6CF.Parent then _0xB6CF.Scale = _0xDFEC end
end)
end
end
_0x1489.decal = setmetatable({}, { __mode =string.char(107)})
_0x1489.surface = setmetatable({}, { __mode =string.char(107)})
_0x1489.meshPart = setmetatable({}, { __mode =string.char(107)})
_0x1489.specialMesh = setmetatable({}, { __mode =string.char(107)})pcall(_0xCC73)
_0x1489.sound = setmetatable({}, { __mode =string.char(107)})
_0x301D = setmetatable({}, { __mode =string.char(107)})
_0xAC51 = setmetatable({}, { __mode =string.char(118)})
_0x88CE, _0xE70F = 0, 0
_0x6184.tex, _0x6184.mesh, _0x6184.sound, _0x6184.anim = 0, 0, 0, 0
endfunction _0x13DA.setOn(on, onStatus)
on = on and true or false
if on == _0x9206.on then return end
_0x9206.on = on
_0x76B3.antiLag = on
if on then
_0x25B8(string.char(65,110,116,105,32,76,97,103,32,79,78,58,32,109,101,109,98,108,111,107,32,97,115,115,101,116,46,46,46))
if _0x9206.anim then pcall(_0x0F63) end
if _0x9206.sound then pcall(_0xC671) end
task.spawn(function()local _0xDC3E = _0x76B3.boostOn == true
_0x2123(_0xB6F0(), onStatus,string.char(115,99,97,110), _0xDC3E)
_0x8EF8(onStatus)
if onStatus then
pcall(onStatus, string.format(string.char(65,110,116,105,32,76,97,103,32,79,78,32,194,183,32,116,101,120,32,37,100,32,194,183,32,109,101,115,104,32,37,100,32,194,183,32,115,111,117,110,100,32,37,100,37,115),
_0x6184.tex, _0x6184.mesh, _0x6184.sound,
_0xDC3E andstring.char(32,40,118,105,115,117,97,108,58,32,70,80,83,32,66,111,111,115,116,41)or""))
end
end)
else
_0x45B2()
pcall(_0x0950)
local _0x6ED2 = _0x76B3.boostOn == true
_0x81CA(_0x6ED2)
_0x25B8(_0x6ED2 andstring.char(65,110,116,105,32,76,97,103,32,79,70,70,32,40,118,105,115,117,97,108,32,116,101,116,97,112,58,32,70,80,83,32,66,111,111,115,116,32,79,78,41)orstring.char(65,110,116,105,32,76,97,103,32,79,70,70,58,32,118,105,115,117,97,108,32,100,105,107,101,109,98,97,108,105,107,97,110))
if onStatus then pcall(onStatus,string.char(65,110,116,105,32,76,97,103,32,79,70,70)) end
end
end
function _0x13DA.cfg() return _0x9206 end
function _0x13DA.stats() return _0x6184 end
function _0x13DA.isOn() return _0x9206.on endfunction _0x13DA.onBoostStopped()
if not _0x9206.on then return end
task.spawn(function()
_0x2123(_0xB6F0(), nil,string.char(97,109,98,105,108,32,97,108,105,104), false)
end)
end
function _0x13DA.setAnim(on)
on = on and true or false
if on == _0x9206.anim then return end
_0x9206.anim = on
if not _0x9206.on then return end
if on then
task.spawn(function() pcall(_0x0F63) end)
else
pcall(_0x0950)
end
end
endlocal _0xD5F1 = {}
do
local _0x7D40 = {
_0x1F41 = false,
claimDelay = 2.5,delayPerSpot = 0,
settle = 0.12,
squirtWait = 0.3,
baseY = 3.0,
flyWait = false,
flyHeight = 120,
autoCart = true,
stickyKinds = {
[string.char(84,111,109,97,116,111,32,115,97,117,99,101)] = true,
[string.char(67,108,101,97,110,117,112,32,99,97,108,108)] = true,
},
}
local _0xF482 = {
_0x497B = false,
claiming = false,
taskDone = 0,
skip = {},
spillCleaned = 0,
cartDocked = 0,
sky = false,
parkBack = nil,
}
local _0x4BE7 = 349.2
local _0x484F = nil
local function _0xAA8C(_0xADED)
_0xD5F1.status = _0xADED
_0x3F6C(string.char(77,65,82,75,69,84), _0xADED)
end
_0xD5F1.status =string.char(83,105,97,112)local function _0x1E91()
local _0x5EC9 = _0x29D5.Character and _0x29D5.Character:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x5EC9 then return Vector3.new(0, 0, 0) end
return _0x5EC9.Position
endlocal _0x5B60 = RaycastParams.new()
pcall(function() _0x5B60.FilterType = Enum.RaycastFilterType.Exclude end)
pcall(function()
if _0x5B60.FilterType ~= Enum.RaycastFilterType.Exclude then
_0x5B60.FilterType = Enum.RaycastFilterType.Blacklist
end
end)
_0x5B60.IgnoreWater = true
local function _0x7A5A(_0x6AAA, _0x7F65, fromY)
local _0x272B = _0x29D5.Character
pcall(function()
_0x5B60.FilterDescendantsInstances = _0x272B and { _0x272B } or {}
end)
local _0xC233 = (type(fromY) ==string.char(110,117,109,98,101,114)) and fromY or 0
local _0x25E9, _0x9E9B = pcall(function()
return workspace:Raycast(Vector3.new(_0x6AAA, _0xC233, _0x7F65), Vector3.new(0, -120, 0), _0x5B60)
end)
if _0x25E9 and _0x9E9B then return _0x9E9B.Position.Y end
return nil
end
local function _0x46C9(_0xF18A, _0x94C1)
local _0xA764 = _0xF18A.Y
if type(_0x94C1) ==string.char(110,117,109,98,101,114)then _0xA764 = math.min(_0xF18A.Y, _0x94C1) end
local _0x9C78 = _0x7A5A(_0xF18A.X, _0xF18A.Z, _0xA764 + 6)
if _0x9C78 then return Vector3.new(_0xF18A.X, _0x9C78 + _0x7D40.baseY, _0xF18A.Z) end
if type(_0x94C1) ==string.char(110,117,109,98,101,114)then return Vector3.new(_0xF18A.X, _0x94C1, _0xF18A.Z) end
return _0xF18A
end
local function _0xD6CB(_0xF18A)
local _0x1175 = _0x29D5.Character
if not _0x1175 then return false end
local _0x7EC4 = _0x1175:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0xBB8B = _0x1175:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then return false end
pcall(function() if _0xBB8B.Sit then _0xBB8B.Sit = false end end)
_0xF18A = _0x46C9(_0xF18A, _0x7EC4.Position.Y)
if _0x76B3.mode ==string.char(116,119,101,101,110)then
local _0x00A7 = (_0xF18A - _0x7EC4.Position).Magnitude
local _0x5816 = math.clamp(_0x00A7 / math.max(20, _0x76B3.speed), 0.05, 2.5)
local _0xE1D8 = _0x74E9:Create(_0x7EC4, TweenInfo.new(_0x5816, Enum.EasingStyle.Linear),
{ CFrame = CFrame.new(_0xF18A) })
pcall(function() _0xE1D8:Play() end)
pcall(function() _0xE1D8.Completed:Wait() end)
return true
end
pcall(function() _0x7EC4.CFrame = CFrame.new(_0xF18A) end)
return true
end
local function _0xBE4C(maxT)
local _0x1175 = _0x29D5.Character
local _0xBB8B = _0x1175 and _0x1175:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x465A = tick()
while tick() - _0x465A < (maxT or 0.6) do
if _0xBB8B and _0xBB8B.FloorMaterial ~= Enum.Material.Air then break end
task.wait(0.02)
end
task.wait(_0x7D40.settle)
endlocal function _0x318F(on)
local _0x272B = _0x29D5.Character
local _0x7EC4 = _0x272B and _0x272B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x7EC4 then return end
pcall(function() _0x7EC4.Anchored = on end)
local _0xBB8B = _0x272B:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xBB8B then pcall(function() _0xBB8B.PlatformStand = on end) end
end
local function _0xFED1()
local _0x272B = _0x29D5.Character
local _0x7EC4 = _0x272B and _0x272B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if not _0x7EC4 or _0xF482.sky then return false end
_0xF482.parkBack = _0x7EC4.Position
local _0xF18A = Vector3.new(_0x7EC4.Position.X, _0x4BE7 + _0x7D40.flyHeight, _0x7EC4.Position.Z)
if _0x76B3.mode ==string.char(116,119,101,101,110)then
local _0xE1D8 = _0x74E9:Create(_0x7EC4, TweenInfo.new(0.6, Enum.EasingStyle.Linear),
{ CFrame = CFrame.new(_0xF18A) })
pcall(function() _0xE1D8:Play() end)
pcall(function() _0xE1D8.Completed:Wait() end)
else
pcall(function() _0x7EC4.CFrame = CFrame.new(_0xF18A) end)
end
_0x318F(true)
_0xF482.sky = true
return true
end
local function _0x5012()
if not _0xF482.sky then return end
local _0x272B = _0x29D5.Character
local _0x7EC4 = _0x272B and _0x272B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0x7EC4 and _0xF482.parkBack then
pcall(function() _0x7EC4.CFrame = CFrame.new(_0x46C9(_0xF482.parkBack, nil)) end)
end
_0x318F(false)
_0xF482.sky = false
_0xF482.parkBack = nil
end
_0xBE14(function()
_0x29D5.CharacterAdded:Connect(function() _0xF482.sky = false end)
end,string.char(109,97,114,107,101,116,32,114,101,115,112,97,119,110))
local _0x1986 = _0x5CC6(string.char(82,101,109,111,116,101),string.char(77,97,114,107,101,116,74,111,98))
local _0x8CAE = _0x5CC6(string.char(65,99,116,105,118,101),string.char(69,99,111,110,111,109,121,83,121,115,116,101,109))
local function _0xF043()
local _0x25E9, _0x5816 = pcall(function() return workspace:GetServerTimeNow() end)
if _0x25E9 and type(_0x5816) ==string.char(110,117,109,98,101,114)then return _0x5816 end
return os.clock()
end
local function _0xE1D3()
if _0x8CAE then pcall(function() _0x8CAE:FireServer() end) end
end
local function _0xF702(_0xB1E1)
if _0x1986 then
pcall(function() _0x1986:FireServer(string.char(83,113,117,105,114,116), _0xF043(), _0xB1E1) end)
end
end
local function _0x3426(bucketCF)
if _0x1986 then
pcall(function() _0x1986:FireServer(string.char(84,111,111,108),string.char(77,111,112), _0xF043(), bucketCF) end)
end
end
local function _0x8545()
if _0x1986 then
pcall(function() _0x1986:FireServer(string.char(84,111,111,108),string.char(67,97,114,114,121), _0xF043(), nil) end)
end
end
local function _0xD189(_0x040E, _0x8EDA)
if _0x1986 then
pcall(function() _0x1986:FireServer(string.char(83,99,114,117,98), _0x040E, _0x8EDA) end)
end
end
local function _0x826E(model)
if _0x1986 then
pcall(function() _0x1986:FireServer(string.char(71,114,97,98), model) end)
end
end
local function _0xFE44()
if _0x1986 then pcall(function() _0x1986:FireServer(string.char(68,111,99,107)) end) end
end
local function _0xEE8A()
if _0x1986 then pcall(function() _0x1986:FireServer(string.char(82,101,108,101,97,115,101)) end) end
end
local function _0x2615()
if _0x484F ~= nil then return _0x484F or nil end
local _0x25E9, _0x94A0 = pcall(function()
local _0x019A = _0x7550:FindFirstChild(string.char(77,97,114,107,101,116,74,111,98))
if not _0x019A then return nil end
local _0x272F = _0x019A:FindFirstChild(string.char(77,97,114,107,101,116,67,111,110,102,105,103))
if not _0x272F then return nil end
local _0x188D, _0x0C02 = pcall(require, _0x272F)
if _0x188D and type(_0x0C02) ==string.char(116,97,98,108,101)then return _0x0C02 end
return nil
end)
if _0x25E9 and type(_0x94A0) ==string.char(116,97,98,108,101)then _0x484F = _0x94A0; return _0x94A0 end
_0x484F = false
return nil
end
local function _0xA71C(_0x6AAA, _0x7F65)
local _0x0C02 = _0x2615()
if _0x0C02 and type(_0x0C02.World) ==string.char(102,117,110,99,116,105,111,110)then
local _0x0175 = (type(_0x0C02.FloorY) ==string.char(110,117,109,98,101,114)) and _0x0C02.FloorY or 0
local _0x25E9, _0xF8DB = pcall(_0x0C02.World, _0x6AAA, _0x7F65, _0x0175)
if _0x25E9 and typeof(_0xF8DB) ==string.char(86,101,99,116,111,114,51)then
return Vector3.new(_0xF8DB.X, _0x4BE7, _0xF8DB.Z)
end
end
return Vector3.new(_0x6AAA, _0x4BE7, _0x7F65)
end
local function _0x3DB8(vec)
local _0x0C02 = _0x2615()
if _0x0C02 and type(_0x0C02.Local) ==string.char(102,117,110,99,116,105,111,110)then
local _0x25E9, _0xF8DB = pcall(_0x0C02.Local, vec)
if _0x25E9 and typeof(_0xF8DB) ==string.char(86,101,99,116,111,114,51)then return _0xF8DB end
end
return vec
end
local function _0x9A0B(_0x2142, _0xDAF7, def)
local _0x25E9, _0xF8DB = pcall(function() return _0x2142:GetAttribute(_0xDAF7) end)
if _0x25E9 and type(_0xF8DB) ==string.char(110,117,109,98,101,114)then return _0xF8DB end
return def
end
local function _0x079F()
local _0x25E9, _0xD9DB = pcall(function()
local _0x019A = _0x7550:FindFirstChild(string.char(77,97,114,107,101,116,74,111,98))
local _0x8950 = _0x019A and _0x019A:FindFirstChild(string.char(83,116,97,116,101))
return _0x8950 and _0x8950:FindFirstChild(string.char(83,112,105,108,108,115))
end)
if _0x25E9 then return _0xD9DB end
return nil
end
local function _0xC856(_0x3D0D)
if not _0x3D0D then return nil end
local _0x2745 = workspace:FindFirstChild(string.char(77,97,114,107,101,116,74,111,98,80,114,111,112,115))
local _0xC3E3 = _0x2745 and _0x2745:FindFirstChild(string.char(83,112,105,108,108,115))
if not _0xC3E3 then return nil end
local _0x5961 =string.char(115,112,105,108,108,95).. tostring(_0x3D0D)
for _, _0x0C02 in ipairs(_0xC3E3:GetChildren()) do
if string.lower(_0x0C02.Name) == _0x5961 then
local _0xADD7 = _0x0C02:FindFirstChild(string.char(80,117,100,100,108,101))
if _0xADD7 and _0xADD7:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0xADD7.Position end
local _0x25E9, _0x1752 = pcall(function() return _0x0C02:GetPivot().Position end)
if _0x25E9 then return _0x1752 end
end
end
return nil
end
local function _0x5A0A()
local _0xC3E3 = _0x079F()
if not _0xC3E3 then return {} end
local _0x9332 = _0x1E91()
local _0xEAC9 = _0x3DB8(_0x9332)
local _0xAABA = {}
for _, _0x0C02 in ipairs(_0xC3E3:GetChildren()) do
local _0x6AAA = _0x9A0B(_0x0C02,string.char(88), nil)
local _0x7F65 = _0x9A0B(_0x0C02,string.char(90), nil)
if _0x6AAA and _0x7F65 then
local _0xEF2E = math.clamp(math.floor(_0x9A0B(_0x0C02,string.char(67,111,117,110,116), 6)), 1, 20)
local _0xFAA8 = math.floor(_0x9A0B(_0x0C02,string.char(67,108,101,97,110), 0))
local _0xD44A = math.floor(2 ^ _0xEF2E) - 1
local _0xF628 = _0xF482.skip[_0x0C02]
if _0xFAA8 < _0xD44A and (not _0xF628 or tick() > _0xF628) then
if _0xF628 then _0xF482.skip[_0x0C02] = nil end
local _0x7DBB = _0xA71C(_0x6AAA, _0x7F65)
local _0x3D0D = tonumber(_0x0C02.Name)
if not _0x3D0D then
local _0x2F27, _0x5E49 = pcall(function()
return string.match(_0x0C02.Name,string.char(40,37,100,43,41))
end)
if _0x2F27 and _0x5E49 then _0x3D0D = tonumber(_0x5E49) end
end
local _0x0014 = _0x2615()
local _0x311A = _0x0014 and type(_0x0014.World) ==string.char(102,117,110,99,116,105,111,110)if not _0x311A then
local _0x316F = _0xC856(_0x3D0D)
if _0x316F then _0x7DBB = _0x316F end
end
local _0x4A4D =string.char(87,97,116,101,114)pcall(function()
local _0x83BF = _0x0C02:GetAttribute(string.char(75,105,110,100))
if _0x83BF then _0x4A4D = tostring(_0x83BF) end
end)
local _0xB5A1 = false
pcall(function() _0xB5A1 = _0x0C02:GetAttribute(string.char(85,114,103,101,110,116)) ~= nil end)
local _0xD60D = Vector2.new(_0xEAC9.X - _0x6AAA, _0xEAC9.Z - _0x7F65).Magnitude
local _0x5805 = Vector2.new(_0x9332.X - _0x7DBB.X, _0x9332.Z - _0x7DBB.Z).Magnitude
local _0xA2F5 = _0x5805
if _0x311A and _0xD60D > 0 and _0xD60D < 200 then _0xA2F5 = _0xD60D end
_0xAABA[#_0xAABA + 1] = {
model = _0x0C02, _0xB1E1 = _0x7DBB, _0x00A7 = _0xA2F5, _0x040E = _0x3D0D,
_0xEF2E = _0xEF2E, _0xFAA8 = _0xFAA8, _0xD44A = _0xD44A,
_0x4A4D = _0x4A4D, _0xB5A1 = _0xB5A1,
}
end
end
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1)
if _0x8DAB.urgent ~= _0xEBF1.urgent then return _0x8DAB.urgent end
return _0x8DAB.d < _0xEBF1.d
end)
return _0xAABA
end
local function _0xB46F()
local _0x0A46 = workspace:FindFirstChild(string.char(87,111,114,108,100))
local _0xB42F = _0x0A46 and _0x0A46:FindFirstChild(string.char(68,111,119,110,116,111,119,110))
local _0x8DAB = _0xB42F and _0xB42F:FindFirstChild(string.char(66,108,111,99,107,65))
return _0x8DAB and _0x8DAB:FindFirstChild(string.char(77,97,105,110,83,116,114,101,101,116,77,97,114,107,101,116))
end
local function _0xCAA8()
local _0x80C9 = _0xB46F()
local _0xDA14 = _0x80C9 and _0x80C9:FindFirstChild(string.char(80,97,114,107,105,110,103,76,111,116))
local _0xF5C7 = _0xDA14 and _0xDA14:FindFirstChild(string.char(67,97,114,116,67,111,114,114,97,108))
local _0x87FF = _0xF5C7 and _0xF5C7:FindFirstChild(string.char(67,97,114,116,68,111,99,107))
if _0x87FF and _0x87FF:IsA(string.char(66,97,115,101,80,97,114,116)) then return _0x87FF.Position end
if _0xF5C7 then
local _0x25E9, _0x1752 = pcall(function() return _0xF5C7:GetPivot().Position end)
if _0x25E9 then return _0x1752 end
end
return nil
end
local function _0x16D1()
local _0x80C9 = _0xB46F()
if not _0x80C9 then return {} end
local _0xDE88 = {}
local _0xDA14 = _0x80C9:FindFirstChild(string.char(80,97,114,107,105,110,103,76,111,116))
if _0xDA14 then
for _, _0xAE39 in ipairs(_0xDA14:GetChildren()) do
local _0x25E9, _0x8950 = pcall(function() return _0xAE39:GetAttribute(string.char(67,97,114,116,83,116,97,116,101)) end)
if _0x25E9 and _0x8950 ~= nil then _0xDE88[#_0xDE88 + 1] = _0xAE39 end
end
end
if #_0xDE88 == 0 then
for _, _0xAE39 in ipairs(_0x80C9:GetDescendants()) do
local _0x25E9, _0x8950 = pcall(function() return _0xAE39:GetAttribute(string.char(67,97,114,116,83,116,97,116,101)) end)
if _0x25E9 and _0x8950 ~= nil then _0xDE88[#_0xDE88 + 1] = _0xAE39 end
end
end
return _0xDE88
end
local function _0xE61B()
local _0x9332 = _0x1E91()
local _0xAABA = {}
for _, _0xB6CF in ipairs(_0x16D1()) do
if _0xB6CF and _0xB6CF.Parent then
local _0xEBEA, _0x8950 = pcall(function() return _0xB6CF:GetAttribute(string.char(67,97,114,116,83,116,97,116,101)) end)
local _0xF111, _0x961B = pcall(function() return _0xB6CF:GetAttribute(string.char(67,97,114,116,80,117,115,104,101,114)) end)
if _0xEBEA and _0x8950 ==string.char(83,116,114,97,121)and not _0x961B then
local _0x25E9, _0x1752 = pcall(function() return _0xB6CF:GetPivot().Position end)
if _0x25E9 then
local _0xF628 = _0xF482.skip[_0xB6CF]
if not _0xF628 or tick() > _0xF628 then
if _0xF628 then _0xF482.skip[_0xB6CF] = nil end
_0xAABA[#_0xAABA + 1] = {
model = _0xB6CF, _0xB1E1 = _0x1752,
_0x00A7 = Vector2.new(_0x9332.X - _0x1752.X, _0x9332.Z - _0x1752.Z).Magnitude,
}
end
end
end
end
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1) return _0x8DAB.d < _0xEBF1.d end)
return _0xAABA
end
local function _0xD52B()
for _, _0xB6CF in ipairs(_0x16D1()) do
if _0xB6CF and _0xB6CF.Parent then
local _0xEBEA, _0x8950 = pcall(function() return _0xB6CF:GetAttribute(string.char(67,97,114,116,83,116,97,116,101)) end)
local _0xF111, _0x961B = pcall(function() return _0xB6CF:GetAttribute(string.char(67,97,114,116,80,117,115,104,101,114)) end)
if _0xEBEA and _0x8950 ==string.char(84,114,97,105,110)and _0xF111 and _0x961B == _0x29D5.UserId then
return _0xB6CF
end
end
end
return nil
end
local function _0x3B94()
local _0x272B = _0x29D5.Character
if not _0x272B then return nil, nil end
local _0x25E9, _0x5816 = pcall(function() return _0x272B:GetAttribute(string.char(77,97,114,107,101,116,84,111,111,108)) end)
local _0xBEB7, _0xEBF1 = pcall(function() return _0x272B:GetAttribute(string.char(77,97,114,107,101,116,66,117,99,107,101,116)) end)
return (_0x25E9 and _0x5816) or nil, (_0xBEB7 and _0xEBF1) or nil
end
local function _0x2DC7()
local _0x272B = _0x29D5.Character
if not _0x272B then return false end
local _0x5816, _0xD085 = _0x3B94()
if _0x5816 ==string.char(77,111,112)then return true end
local _0x617F, _0x258F = pcall(function() return _0x272B:GetAttribute(string.char(77,97,114,107,101,116,84,111,111,108,65,116)) end)
if _0x617F and type(_0x258F) ==string.char(110,117,109,98,101,114)then
local _0x0A46 = 0.82 - (_0xF043() - _0x258F)
if _0x0A46 > 0 and _0x0A46 < 2 then task.wait(_0x0A46) end
end
local _0xD5E3 = _0x272B:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
local _0x7109 = _0xD085
if typeof(_0x7109) ~=string.char(67,70,114,97,109,101)then
local _0x3B18 = _0xD5E3 and _0xD5E3.Position or Vector3.new(0, 0, 0)
_0x7109 = CFrame.new(_0x3B18 + Vector3.new(1, -2.5, 0))
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,66,117,99,107,101,116), _0x7109) end)
end
local _0xD15D = _0xF043()
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,84,111,111,108,65,116), _0xD15D) end)
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,84,111,111,108),string.char(77,111,112)) end)
_0x3426(_0x7109)
task.wait(0.18)
return select(1, _0x3B94()) ==string.char(77,111,112)end
local function _0x22B9()
local _0x272B = _0x29D5.Character
if not _0x272B then return false end
for attempt = 1, 2 do
local _0x5816, _0xD085 = _0x3B94()
if _0x5816 ==string.char(67,97,114,114,121)and _0xD085 == nil then return true end
local _0x617F, _0x258F = pcall(function() return _0x272B:GetAttribute(string.char(77,97,114,107,101,116,84,111,111,108,65,116)) end)
if _0x617F and type(_0x258F) ==string.char(110,117,109,98,101,114)then
local _0x0A46 = 0.85 - (_0xF043() - _0x258F)
if _0x0A46 > 0 and _0x0A46 < 2 then task.wait(_0x0A46) end
end
if attempt == 2 and typeof(_0xD085) ==string.char(67,70,114,97,109,101)then
local _0xB156 = _0xD085.Position
local _0x9332 = _0x1E91()
if Vector2.new(_0x9332.X - _0xB156.X, _0x9332.Z - _0xB156.Z).Magnitude > 3.5 then
_0xD6CB(_0xB156)
_0xBE4C(0.4)
end
end
local _0xD15D = _0xF043()
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,66,117,99,107,101,116), nil) end)
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,84,111,111,108,65,116), _0xD15D) end)
pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,84,111,111,108),string.char(67,97,114,114,121)) end)
_0x8545()
task.wait(0.38)
if select(1, _0x3B94()) ==string.char(67,97,114,114,121)then return true end
task.wait(0.85)
end
return select(1, _0x3B94()) ==string.char(67,97,114,114,121)end
local function _0x81ED(_0xFAA8, _0xEF2E)
local _0x8EDA = 0
for bit = 1, _0xEF2E do
if math.floor(_0xFAA8 / (2 ^ (bit - 1))) % 2 == 0 then
_0x8EDA = _0x8EDA + (2 ^ (bit - 1))
end
end
return _0x8EDA
end
local function _0x36CB(_0x4A4D)
local _0x0C02 = _0x2615()
if _0x0C02 and type(_0x0C02.Kinds) ==string.char(116,97,98,108,101)then
local _0x83BF = _0x0C02.Kinds[_0x4A4D]
if type(_0x83BF) ==string.char(116,97,98,108,101)and _0x83BF.Sticky ~= nil then
return _0x83BF.Sticky == true
end
end
return _0x7D40.stickyKinds[_0x4A4D] == true
end
local function _0x2C82(sp)
if not sp.id then return false end
_0xD6CB(sp.pos)
_0xBE4C()
if not _0x2DC7() then
_0xAA8C(string.char(103,97,103,97,108,32,112,97,115,97,110,103,32,109,111,112))
return false
end
if _0x36CB(sp.kind) then
_0xF702(sp.pos)
task.wait(_0x7D40.squirtWait)
end
local _0xA8FB = 0
pcall(function() _0xA8FB = tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,69,97,114,110,105,110,103,115))) or 0 end)
local _0x518C = 1
while _0x518C <= 5 and _0x7D40.enabled do
if not sp.model.Parent then break end
local _0x124E = math.floor(_0x9A0B(sp.model,string.char(67,108,101,97,110), 0))
if _0x124E >= sp.fullMask then break end
local _0x8EDA = _0x81ED(_0x124E, sp.count)
if _0x8EDA <= 0 then break end
_0xD189(sp.id, _0x8EDA)
_0xAA8C(string.char(112,101,108,32).. tostring(sp.id) ..string.char(32,109,97,115,107,32).. tostring(_0x8EDA) ..string.char(32,40).. _0x518C ..string.char(41))
task.wait(0.45)
_0x518C = _0x518C + 1
end
local _0x8DDF = sp.fullMask
if sp.model.Parent then
_0x8DDF = math.floor(_0x9A0B(sp.model,string.char(67,108,101,97,110), 0))
end
local _0xE914 = 0
pcall(function() _0xE914 = tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,69,97,114,110,105,110,103,115))) or 0 end)
_0x22B9()
if _0x8DDF >= sp.fullMask or _0xE914 > _0xA8FB then
_0xF482.spillCleaned = _0xF482.spillCleaned + 1
_0xAA8C(string.char(79,75,32,112,101,108,32).. tostring(sp.id) ..string.char(32).. _0x8DDF ..string.char(47).. sp.fullMask)
return true
end
_0xAA8C(string.char(112,101,108,32).. tostring(sp.id) ..string.char(32,103,97,103,97,108))
return false
end
local function _0x5102()
if not _0xD52B() then return true end
local _0x87FF = _0xCAA8()
if not _0x87FF then
_0xAA8C(string.char(99,97,114,116,58,32,100,111,99,107,32,116,105,100,97,107,32,97,100,97))
_0xEE8A()
return false
end
local _0xA8FB = 0
pcall(function() _0xA8FB = tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,69,97,114,110,105,110,103,115))) or 0 end)
_0xD6CB(_0x87FF)
_0xBE4C()
_0xFE44()
task.wait(0.6)
local _0xE914 = 0
pcall(function() _0xE914 = tonumber(_0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116,69,97,114,110,105,110,103,115))) or 0 end)
if (not _0xD52B()) or _0xE914 > _0xA8FB then
_0xF482.cartDocked = _0xF482.cartDocked + 1
_0xAA8C(string.char(99,97,114,116,32,79,75))
return true
end
_0xEE8A()
task.wait(0.35)
_0xAA8C(string.char(99,97,114,116,32,103,97,103,97,108,40,100,111,99,107,41))
return false
end
local function _0xF4BB(_0x89BC)
if not _0x1986 then return false end
if not _0x22B9() then
_0xAA8C(string.char(99,97,114,116,58,32,103,97,103,97,108,32,115,105,97,112,107,97,110,32,67,97,114,114,121))
return false
end
_0xD6CB(_0x89BC.pos)
_0xBE4C()
pcall(function()
_0x89BC.model:SetAttribute(string.char(67,97,114,116,80,117,115,104,101,114), _0x29D5.UserId)
_0x89BC.model:SetAttribute(string.char(67,97,114,116,73,110,100,101,120), 1)
_0x89BC.model:SetAttribute(string.char(67,97,114,116,83,116,97,116,101),string.char(84,114,97,105,110))
end)
local _0x272B = _0x29D5.Character
if _0x272B then pcall(function() _0x272B:SetAttribute(string.char(77,97,114,107,101,116,84,111,111,108),string.char(67,97,114,116)) end) end
_0x826E(_0x89BC.model)
task.wait(0.45)
if not _0xD52B() then
_0xAA8C(string.char(99,97,114,116,58,32,71,114,97,98,32,100,105,116,111,108,97,107))
return false
end
return _0x5102()
end
local function _0x8238()
local _0x4526 = _0x29D5:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if not _0x4526 then return nil end
local _0x8BBA = _0x4526:FindFirstChild(string.char(77,97,114,107,101,116,74,111,98,72,85,68))
local _0x87FF = _0x8BBA and _0x8BBA:FindFirstChild(string.char(68,111,99,107))
if not _0x87FF then return nil end
for _, _0xB6CF in ipairs(_0x87FF:GetDescendants()) do
if _0xB6CF:IsA(string.char(84,101,120,116,76,97,98,101,108)) then
local _0xB646 = string.match(tostring(_0xB6CF.Text or""),string.char(94,40,37,100,43,41,37,37,36))
if _0xB646 then return tonumber(_0xB646) end
end
end
return nil
end
_0xD5F1.waterPct = _0x8238
local function _0xE59E()
if not _0x7D40.enabled or not _0xF482.shifted then return false end
if _0xF482.claiming then return false end
if _0xD52B() then
_0x5102()
task.wait(0.1)
return true
end
local _0x7220 = _0x5A0A()
local _0x49FF = _0x7220[1]
local _0xF1B3 = _0x49FF and _0x49FF.d or math.huge
local _0xB5A1 = _0x49FF and _0x49FF.urgent or false
local _0x89BC = nil
if _0x7D40.autoCart then
local _0xC026 = _0xE61B()
_0x89BC = _0xC026[1]
if _0x89BC then
if not _0x49FF thenelseif _0x89BC.d + 10 < _0xF1B3 thenelseif _0xB5A1 then
_0x89BC = nil
else
_0x89BC = nil
end
end
end
if _0x89BC then
_0x5012()
local _0xA4BE = _0xF4BB(_0x89BC)
if not _0xA4BE and _0x89BC.model.Parent then
_0xF482.skip[_0x89BC.model] = tick() + 3
end
if _0x7D40.delayPerSpot > 0 then task.wait(_0x7D40.delayPerSpot) end
return true
end
if _0x49FF then
_0x5012()
local _0x9E32 = _0x2C82(_0x49FF)
if not _0x9E32 and _0x49FF.model.Parent then
_0xF482.skip[_0x49FF.model] = tick() + 4
end
if _0x7D40.delayPerSpot > 0 then task.wait(_0x7D40.delayPerSpot) end
return true
end
if _0x7D40.flyWait then
if not _0xF482.sky then
_0xFED1()
_0xAA8C(string.char(109,101,110,117,110,103,103,117,32,100,105,32,108,97,110,103,105,116))
end
else
_0x5012()
_0xAA8C(string.char(109,101,110,117,110,103,103,117,32,115,112,105,108,108))
end
task.wait(0.4)
return false
end
local function _0x4E4A(cmd, arg, hasArg)
if not _0x04DA then return end
pcall(function()
if hasArg then
if _0x04DA:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x04DA:InvokeServer(cmd, arg)
else
_0x04DA:FireServer(cmd, arg)
end
else
if _0x04DA:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x04DA:InvokeServer(cmd)
else
_0x04DA:FireServer(cmd)
end
end
end)
end
function _0xD5F1.start()
if not _0x04DA then
_0xAA8C(string.char(74,111,98,82,101,113,117,101,115,116,32,116,105,100,97,107,32,97,100,97))
return
end
_0xAA8C(string.char(77,117,108,97,105,32,115,104,105,102,116,32,77,97,114,107,101,116,46,46,46))
_0xF482.claiming = true
_0x4E4A(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107),string.char(77,97,114,107,101,116), true)
task.wait(0.7)
_0x4E4A(string.char(67,108,111,99,107,73,110),string.char(77,97,114,107,101,116), true)
task.wait(0.4)
_0xE1D3()
_0xAA8C(string.char(67,108,97,105,109,32,115,104,105,102,116,46,46,46,32).. tostring(_0x7D40.claimDelay) ..string.char(115))
task.wait(_0x7D40.claimDelay)
_0xF482.claiming = false
_0xF482.shifted = true
_0xF482.taskDone = 0
end
function _0xD5F1.stop()
_0xAA8C(string.char(67,108,111,99,107,79,117,116,46,46,46))
_0x5012()
_0xF482.claiming = false
_0x4E4A(string.char(67,108,111,99,107,79,117,116), nil, true)
_0xF482.shifted = false
end
function _0xD5F1.onEvent(data)
if type(data) ~=string.char(116,97,98,108,101)then return end
local _0x5816 = data.Type
if _0x5816 ==string.char(83,104,105,102,116,83,116,97,114,116,101,100)then
_0xF482.shifted = true
if not _0xF482.claiming then _0xAA8C(string.char(83,104,105,102,116,32,97,107,116,105,102)) end
elseif _0x5816 ==string.char(83,104,105,102,116,69,110,100,101,100)then
_0xF482.shifted = false
_0x5012()
_0xAA8C(string.char(83,104,105,102,116,32,98,101,114,97,107,104,105,114))
elseif _0x5816 ==string.char(84,97,115,107)then
_0xF482.taskDone = _0xF482.taskDone + 1
elseif _0x5816 ==string.char(78,111,116,105,99,101)then
_0xAA8C(string.char(66,79,78,85,83,58,32).. tostring(data.Text or""))
end
end
function _0xD5F1.step()
return _0xE59E()
end
function _0xD5F1.cfg() return _0x7D40 end
function _0xD5F1.leaveSky() _0x5012() end
endlocal _0xE4EF = {}
do
local _0x2B2E = {
_0x1F41 = false,recoverOn = false,antiFaintOn = false,selfCareOn = false,allowCashFood = false,lowPct = 25,targetPct = 90,_0xDD56 = {Hunger = false, Energy = false, Hygiene = false,
Bladder = false, Fun = false, Comfort = false,
},
}
local _0x8950 = {
pendingWake = false,
pendingUnfreeze = false,
lastWakeFire = 0,
lastUnfreezeFire = 0,
_0x2DF5 = false,selfBusy = false,skipUntil = {},}local function _0x43A8(_0xB6A7)
local _0x5816 = _0x8950.skipUntil[_0xB6A7]
if not _0x5816 then return false end
if os.clock() < _0x5816 then return true end
_0x8950.skipUntil[_0xB6A7] = nil
return false
end
local _0xCA50 = {string.char(66,108,97,100,100,101,114),string.char(69,110,101,114,103,121),string.char(72,117,110,103,101,114),string.char(72,121,103,105,101,110,101),string.char(67,111,109,102,111,114,116),string.char(70,117,110)}
local function _0xAA8C(_0xADED)
_0xE4EF.status = _0xADED
_0x3F6C(string.char(80,76,65,89,69,82), _0xADED)
if _0xE4EF.onStatus then pcall(_0xE4EF.onStatus, _0xADED) end
end
_0xE4EF.status =string.char(83,105,97,112)local function _0x272B()
return _0x29D5.Character
end
local function _0xD5E3()
local _0xAE39 = _0x272B()
return _0xAE39 and _0xAE39:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
local function _0x193A()
local _0xAE39 = _0x272B()
return _0xAE39 and _0xAE39:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
local function _0x1D96(_0xDAF7, def)
local _0x25E9, _0xF8DB = pcall(function() return _0x29D5:GetAttribute(_0xDAF7) end)
if _0x25E9 and _0xF8DB ~= nil then return _0xF8DB end
return def
endlocal function _0x140E(_0xB6A7)
local _0x25E9, _0xF8DB = pcall(function() return _0x29D5:GetAttribute(string.char(78,101,101,100,95).. _0xB6A7) end)
if not _0x25E9 or _0xF8DB == nil then return 100 end
return tonumber(_0xF8DB) or 100
endlocal function _0x4A05()
local _0xCC7C = _0x7550:FindFirstChild(string.char(76,105,102,101,83,121,115,116,101,109))
if not _0xCC7C then return nil end
return _0xCC7C:FindFirstChild(string.char(82,101,109,111,116,101,115))
end
local function _0xC61A(_0xDAF7)
local _0xD30B = _0x4A05()
if not _0xD30B then return nil end
return _0xD30B:FindFirstChild(_0xDAF7)
endfunction _0xE4EF.isFainted()
local _0xAE39 = _0x272B()
if _0x1D96(string.char(83,105,109,70,97,105,110,116,101,100), false) == true then return true end
if _0xAE39 and _0xAE39:GetAttribute(string.char(70,97,105,110,116,65,99,116,105,118,101)) == true then return true end
return false
end
function _0xE4EF.isFrozen()
return _0x1D96(string.char(66,111,100,121,70,114,111,122,101,110), false) == true
end
function _0xE4EF.isBlocked()
return _0xE4EF.isFainted() or _0xE4EF.isFrozen()
endlocal function _0x71A7()
local _0xAE39 = _0x272B()
local _0x9310 = _0xE4EF.isFainted()
if _0x9310 then
local _0x1DB1 =""if _0xAE39 then _0x1DB1 = tostring(_0xAE39:GetAttribute(string.char(70,97,105,110,116,80,104,97,115,101)) or"") end
if _0x1DB1 ==string.char(87,97,107,105,110,103)then
_0x8950.pendingWake = true
elseif os.clock() - _0x8950.lastWakeFire >= 1.2 then
local _0x69D9 = _0xC61A(string.char(83,105,109,83,101,108,102,67,111,109,109,97,110,100))
if _0x69D9 then
_0x8950.lastWakeFire = os.clock()
_0x8950.pendingWake = true
pcall(function() _0x69D9:FireServer(string.char(87,97,107,101,85,112)) end)
end
end
elseif _0x8950.pendingWake then
_0x8950.pendingWake = false
_0xAA8C(string.char(66,97,110,103,117,110,32,100,97,114,105,32,112,105,110,103,115,97,110))
end
local _0x73DA = _0xE4EF.isFrozen()
if _0x73DA then
local _0x6546 = _0xAE39 ~= nil and _0xAE39:GetAttribute(string.char(67,111,108,100,84,104,97,119,65,116)) ~= nil
if _0x6546 then
_0x8950.pendingUnfreeze = true
elseif os.clock() - _0x8950.lastUnfreezeFire >= 1.2 then
local _0xCED5 = _0x7550:FindFirstChild(string.char(66,111,100,121,84,101,109,112))
local _0x347F = _0xCED5 and _0xCED5:FindFirstChild(string.char(82,101,113,117,101,115,116))
if _0x347F then
_0x8950.lastUnfreezeFire = os.clock()
_0x8950.pendingUnfreeze = true
pcall(function() _0x347F:FireServer(string.char(85,110,102,114,101,101,122,101)) end)
end
end
elseif _0x8950.pendingUnfreeze then
_0x8950.pendingUnfreeze = false
_0xAA8C(string.char(84,104,97,119,32,100,97,114,105,32,98,101,107,117))
end
endlocal function _0x978C()
local _0x6725 = workspace:FindFirstChild(string.char(80,108,97,121,101,114,66,117,105,108,100,115))
if not _0x6725 then return nil end
return _0x6725:FindFirstChild(string.char(80,108,97,121,101,114,95).. tostring(_0x29D5.UserId))
end
local function _0x2C7F()
local _0x6AAC = _0xC61A(string.char(67,108,101,97,114,81,117,101,117,101))
local _0x4A5B = _0xC61A(string.char(67,97,110,99,101,108,65,99,116,105,111,110))
if _0x6AAC then pcall(function() _0x6AAC:FireServer() end) end
if _0x4A5B then pcall(function() _0x4A5B:FireServer() end) end
end
local function _0xC580()
local _0xCC7C = _0x7550:FindFirstChild(string.char(76,105,102,101,83,121,115,116,101,109))
if not _0xCC7C then return false end
local _0x4CED = _0xCC7C:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))
if not _0x4CED then
local _0xD30B = _0xCC7C:FindFirstChild(string.char(82,101,109,111,116,101,115))
_0x4CED = _0xD30B and _0xD30B:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))
end
if not _0x4CED then return false end
pcall(function()
if _0x4CED:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x4CED:InvokeServer()
else
_0x4CED:FireServer()
end
end)
local _0x778E = os.clock() + 8
while os.clock() < _0x778E do
if _0x978C() then return true end
task.wait(0.4)
end
return _0x978C() ~= nil
endlocal function _0x606D(_0xB6A7, _0x385E)
local _0xAABA = {}
local _0xDA14 = _0x978C()
if _0xDA14 then
local _0x6318 = _0x7550:FindFirstChild(string.char(66,117,105,108,100,83,121,115,116,101,109))
local _0x1C49 = _0x6318 and _0x6318:FindFirstChild(string.char(67,97,116,97,108,111,103))
local _0x25E9, _0x7DB5 = false, nil
if _0x1C49 then
_0x25E9, _0x7DB5 = pcall(require, _0x1C49)
end
if _0x25E9 and type(_0x7DB5) ==string.char(116,97,98,108,101)and type(_0x7DB5.Items) ==string.char(116,97,98,108,101)then
for _, _0x0C02 in ipairs(_0xDA14:GetDescendants()) do
if _0x0C02:IsA(string.char(77,111,100,101,108)) then
local _0x24F0 = _0x0C02:GetAttribute(string.char(73,116,101,109,73,100))
local _0x554E = _0x0C02:GetAttribute(string.char(66,117,105,108,100,73,100))
if _0x24F0 and _0x554E then
local _0xE106 = _0x7DB5.Items[tostring(_0x24F0)]
if type(_0xE106) ==string.char(116,97,98,108,101)and type(_0xE106.SimInteractions) ==string.char(116,97,98,108,101)then
local _0xC0B5, _0x0B77 = nil, 0
for _, ix in ipairs(_0xE106.SimInteractions) do
if type(ix) ==string.char(116,97,98,108,101)and ix.Id then
local _0xF98C = type(ix.ContinuousNeeds) ==string.char(116,97,98,108,101)and tonumber(ix.ContinuousNeeds[_0xB6A7]) or 0
local _0x2E66 = type(ix.Needs) ==string.char(116,97,98,108,101)and tonumber(ix.Needs[_0xB6A7]) or 0
local _0xDFEC = _0xF98C > 0 and (_0xF98C * 10) or _0x2E66
if _0xDFEC > _0x0B77 then
_0x0B77 = _0xDFEC
_0xC0B5 = tostring(ix.Id)
end
end
end
if _0xC0B5 then
local _0x0495 = _0x0C02:FindFirstChild(string.char(73,110,116,101,114,97,99,116,105,111,110,65,110,99,104,111,114), true)
or _0x0C02.PrimaryPart
or _0x0C02:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
if _0x0495 then
local _0x00A7 = _0x385E
and (_0x0495.Position - _0x385E).Magnitude or 0
_0xAABA[#_0xAABA + 1] = {
model = _0x0C02, _0x554E = tostring(_0x554E),
_0x0097 = _0xC0B5, _0x0495 = _0x0495,
_0xB1E1 = _0x0495.Position, _0xA976 = _0x00A7,
score = _0x0B77 - _0x00A7 * 0.001,
}
end
end
end
end
end
end
end
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1) return _0x8DAB.score > _0xEBF1.score end)
return _0xAABA
endlocal function _0x3646(_0xB6A7, _0x385E)
local _0xAABA = {}
local _0x25E9, _0xF8C9 = pcall(function()
return game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101)):GetTagged(string.char(80,117,98,108,105,99,83,101,97,116))
end)
if not _0x25E9 then _0xF8C9 = {} end
local _0xE8C5, _0x6725 = pcall(function()
return game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101)):GetTagged(string.char(80,117,98,108,105,99,66,117,105,108,100))
end)
if not _0xE8C5 then _0x6725 = {} end
local function _0x1FA6(_0x2142)
local _0xF8DB = _0x2142:GetAttribute(string.char(73,116,101,109,73,100))
if _0xF8DB == nil and _0x2142.Parent then _0xF8DB = _0x2142.Parent:GetAttribute(string.char(73,116,101,109,73,100)) end
return _0xF8DB ~= nil and tostring(_0xF8DB) or""end
local function _0x98C3(_0x2142, _0x0097, score, radii)
local _0x912B = _0x2142:GetAttribute(string.char(66,117,105,108,100,73,100))
or (_0x2142.Parent and _0x2142.Parent:GetAttribute(string.char(66,117,105,108,100,73,100)))
local _0x0495 = _0x2142:IsA(string.char(66,97,115,101,80,97,114,116)) and _0x2142
or _0x2142:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
if not _0x912B or not _0x0495 then return end
local _0x00A7 = _0x385E and (_0x0495.Position - _0x385E).Magnitude or 0
_0xAABA[#_0xAABA + 1] = {
model = _0x2142, _0x554E = tostring(_0x912B), _0x0097 = _0x0097,
_0x0495 = _0x0495, _0xB1E1 = _0x0495.Position, _0xA976 = _0x00A7,
radii = radii, public = true,
score = score - _0x00A7 * 0.02,
}
end
if _0xB6A7 ==string.char(67,111,109,102,111,114,116)then
for _, _0xADED in ipairs(_0xF8C9) do
local _0x040E = _0x1FA6(_0xADED)
if _0x040E ~=string.char(83,105,109,80,117,100,100,108,101)then
local _0x7635 = (_0x040E ==string.char(68,84,95,80,97,114,107,66,101,110,99,104)or _0x040E ==string.char(68,84,95,66,111,111,116,104,83,105,100,101)or _0x040E ==string.char(80,75,95,66,101,110,99,104)) and 20 or 0
_0x98C3(_0xADED,string.char(83,105,116), 50 + _0x7635)
end
end
elseif _0xB6A7 ==string.char(70,117,110)then
local _0x9903 = {}
local function _0x2724(_0x292B)
for _, _0xADED in ipairs(_0x292B) do
local _0x040E = _0x1FA6(_0xADED)
local _0x0097, _0xDFEC = nil, 50
if _0x040E ==string.char(80,75,95,83,97,110,100,80,108,97,121)then _0x0097, _0xDFEC =string.char(66,117,105,108,100,67,97,115,116,108,101), 80
elseif _0x040E ==string.char(83,78,95,73,99,101,82,105,110,107)then _0x0097, _0xDFEC =string.char(73,99,101,83,107,97,116,101), 70
elseif _0x040E ==string.char(80,75,95,82,105,100,101,114)then _0x0097, _0xDFEC =string.char(83,105,116), 60
elseif _0x040E ==string.char(80,75,95,83,119,105,110,103)then _0x0097, _0xDFEC =string.char(83,105,116), 55
elseif _0x040E ==string.char(80,75,95,83,101,101,115,97,119)then _0x0097, _0xDFEC =string.char(83,105,116), 50
end
if _0x0097 then
local _0x912B = _0xADED:GetAttribute(string.char(66,117,105,108,100,73,100))
or (_0xADED.Parent and _0xADED.Parent:GetAttribute(string.char(66,117,105,108,100,73,100)))
local _0x6DA7 = _0x912B and tostring(_0x912B) or nil
if not _0x6DA7 or not _0x9903[_0x6DA7] then
if _0x6DA7 then _0x9903[_0x6DA7] = true end
_0x98C3(_0xADED, _0x0097, _0xDFEC)
end
end
end
end
_0x2724(_0xF8C9)
_0x2724(_0x6725)
elseif _0xB6A7 ==string.char(66,108,97,100,100,101,114)then
for _, _0xEBF1 in ipairs(_0x6725) do
if _0x1FA6(_0xEBF1) ==string.char(80,117,98,108,105,99,82,101,115,116,114,111,111,109)then
_0x98C3(_0xEBF1,string.char(85,115,101,82,101,115,116,114,111,111,109), 90, { 11, 13, 15 })
end
end
elseif _0xB6A7 ==string.char(69,110,101,114,103,121)then
for _, _0xADED in ipairs(_0xF8C9) do
if _0x1FA6(_0xADED) ==string.char(66,83,95,68,97,121,98,101,100)then
_0x98C3(_0xADED,string.char(76,111,117,110,103,101,114,78,97,112), 80)
end
end
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1) return _0x8DAB.score > _0xEBF1.score end)
return _0xAABA
endlocal function _0x110C(_0xB6A7, _0x385E)
local _0xAABA = _0x606D(_0xB6A7, _0x385E)
for _, _0xADED in ipairs(_0x3646(_0xB6A7, _0x385E)) do
_0xAABA[#_0xAABA + 1] = _0xADED
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1) return _0x8DAB.score > _0xEBF1.score end)
return _0xAABA
endlocal function _0x84A6(model, _0xB1E1, radii)
local _0x1175 = _0x272B()
local _0x19B2 = RaycastParams.new()
_0x19B2.FilterType = Enum.RaycastFilterType.Exclude
_0x19B2.FilterDescendantsInstances = { _0x1175, model }
local _0xE5EF = Vector3.new(_0xB1E1.X, _0xB1E1.Y + 2.5, _0xB1E1.Z)
for _, _0x5EC9 in ipairs(radii or { 4.5, 6.5, 8.5 }) do
for _0x8DAB = 0, 315, 45 do
local _0xB942 = math.rad(_0x8DAB)
local _0x944A = _0xE5EF + Vector3.new(math.cos(_0xB942) * _0x5EC9, 0, math.sin(_0xB942) * _0x5EC9)
local _0xDFF9 = workspace:Raycast(_0x944A, _0xE5EF - _0x944A, _0x19B2)
local _0x3974 = workspace:Raycast(_0x944A + Vector3.new(0, 4, 0),
Vector3.new(0, -14, 0), _0x19B2)
if not _0xDFF9 and _0x3974 then
return Vector3.new(_0x944A.X, _0x3974.Position.Y + 3, _0x944A.Z)
end
end
end
return nil
end
local function _0x04D6(_0xB6A7, _0x1332, targetPct)
local _0x7EC4 = _0xD5E3()
if not _0x7EC4 or not _0x193A() then return false end
local _0x8A78 = _0xC61A(string.char(81,117,101,117,101,73,110,116,101,114,97,99,116,105,111,110))
if not _0x8A78 then return false end
local _0xFE6E = math.min(99.5, targetPct)
_0x2C7F()
task.wait(0.25)local _0x024D = _0x84A6(_0x1332.model, _0x1332.pos, _0x1332.radii)
or (_0x1332.pos + Vector3.new(3, 3, 3))
_0x8DBA.slowTo(_0x024D, 55)
task.wait(0.25)
pcall(function()
_0x8A78:FireServer({ BuildId = _0x1332.buildId, InteractionId = _0x1332.ixId })
end)
local _0x4065 = os.clock()
local _0x778E = _0x4065 + 120
local _0xD2A6 = _0x140E(_0xB6A7)
local _0x808B = os.clock()
local _0x67DD = 0
local _0x3E95 = false
while _0x2B2E.selfCareOn and _0x2B2E.enabled and os.clock() < _0x778E do
if _0xE4EF.isBlocked() then break end
local _0xD15D = _0x140E(_0xB6A7)
if _0xD15D >= _0xFE6E then break endlocal _0x1DB1 = tostring(_0x1D96(string.char(83,105,109,65,99,116,105,111,110,80,104,97,115,101),"") or"")
local _0xAE39 = _0x272B()
local _0xBB8B = _0xAE39 and _0xAE39:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
local _0x71B4 = _0xBB8B and (_0xBB8B.Sit or _0xBB8B.SeatPart ~= nil)
local _0xED3E = _0x1DB1 ==""or string.find(_0x1DB1,string.char(87,97,108,107,105,110,103), 1, true) ~= nil
if (not _0xED3E) or _0x71B4 then _0x3E95 = true end
if _0xD15D > _0xD2A6 + 0.05 then
_0xD2A6 = _0xD15D
_0x808B = os.clock()
_0x3E95 = true
elseif os.clock() - _0x4065 > 3 and not _0x3E95 and _0x67DD < 3 then_0x67DD = _0x67DD + 1
local _0x98E7 = _0x84A6(_0x1332.model, _0x1332.pos, _0x1332.radii) or _0x024D
_0x8DBA.slowTo(_0x98E7, 60)
task.wait(0.25)
pcall(function()
_0x8A78:FireServer({ BuildId = _0x1332.buildId, InteractionId = _0x1332.ixId })
end)
_0x4065 = os.clock()
_0x67DD = _0x67DD
elseif os.clock() - _0x808B > 8 and _0x67DD < 3 then
_0x67DD = _0x67DD + 1
pcall(function()
_0x8A78:FireServer({ BuildId = _0x1332.buildId, InteractionId = _0x1332.ixId })
end)
_0x808B = os.clock()
elseif os.clock() - _0x808B > 25 then
break
end
task.wait(0.4)
end
_0x2C7F()
task.wait(0.3)
return _0x140E(_0xB6A7) >= _0xFE6E
endlocal function _0x8F9B()
local _0x040E = _0x29D5:GetAttribute(string.char(67,111,111,107,105,110,103,72,101,108,100,70,111,111,100,73,100))
if _0x040E ~= nil and tostring(_0x040E) ~=""then return tostring(_0x040E) end
local _0xAE39 = _0x272B()
for _, rt in ipairs({ workspace:FindFirstChild(string.char(67,111,111,107,105,110,103,82,117,110,116,105,109,101)), _0xAE39 }) do
if rt then
for _, _0x00A7 in ipairs(rt:GetDescendants()) do
local _0x1EF9 = _0x00A7:GetAttribute(string.char(67,111,111,107,105,110,103,70,111,111,100,73,100))
if _0x1EF9 and _0x00A7:GetAttribute(string.char(67,111,111,107,105,110,103,75,105,110,100)) ==string.char(77,101,97,108)and _0x00A7:GetAttribute(string.char(82,101,99,105,112,101,83,116,97,103,101)) ==string.char(82,101,97,100,121)then
local _0x4094 = _0x00A7:GetAttribute(string.char(67,111,111,107,105,110,103,79,119,110,101,114,85,115,101,114,73,100))
if _0x4094 == nil or _0x4094 == _0x29D5.UserId then
return tostring(_0x1EF9)
end
end
end
end
end
return nil
endlocal function _0x9ED5()
local _0x3F4D = {}
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x0375 = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,99,105,112,101,115))
if not _0x0375 then return _0x3F4D end
local _0x25E9, _0x94A0 = pcall(require, _0x0375)
if _0x25E9 and type(_0x94A0) ==string.char(116,97,98,108,101)then
for _, _0x5EC9 in ipairs(_0x94A0) do
if type(_0x5EC9) ==string.char(116,97,98,108,101)and _0x5EC9.Id then
_0x3F4D[tostring(_0x5EC9.Id)] = tonumber(_0x5EC9.Hunger) or 30
end
end
end
return _0x3F4D
end
local function _0x2BF7(_0xDA14)
local _0xAABA = {}
if not _0xDA14 then return _0xAABA end
for _, _0x0C02 in ipairs(_0xDA14:GetDescendants()) do
if _0x0C02:IsA(string.char(77,111,100,101,108)) and _0x0C02:GetAttribute(string.char(66,117,105,108,100,73,100)) then
local _0x5958 = string.lower(_0x0C02.Name)
local _0x5B69 = _0x0C02:GetAttribute(string.char(70,117,110,99,116,105,111,110,97,108,82,101,102,114,105,103,101,114,97,116,111,114)) == true
if _0x5B69 or string.find(_0x5958,string.char(102,114,105,100,103,101), 1, true) then
_0xAABA[#_0xAABA + 1] = {
model = _0x0C02,
_0x040E = tostring(_0x0C02:GetAttribute(string.char(66,117,105,108,100,73,100))),
_0x5B69 = _0x5B69,
}
end
end
end
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1)
return (_0x8DAB.func == true) and (_0xEBF1.func ~= true)
end)
return _0xAABA
endlocal function _0x1667(_0x347F, fridgeId, _0xC26D)
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x5275 = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,99,105,112,101,77,101,110,117))
local _0x9BFE, _0x9E32 = nil, false
local _0x336B = _0x347F.OnClientEvent:Connect(function(data)
if type(data) ==string.char(116,97,98,108,101)and data.Event ==string.char(82,101,99,105,112,101,115)and type(data.Options) ==string.char(116,97,98,108,101)then
local _0xC233 = -1
for _, opt in ipairs(data.Options) do
if type(opt) ==string.char(116,97,98,108,101)and opt.Available == true and opt.Id then
local _0x040E = tostring(opt.Id)
local _0xC5BE = _0xC26D[_0x040E] or 30
if _0xC5BE > _0xC233 then _0xC233 = _0xC5BE; _0x9BFE = _0x040E end
end
end
_0x9E32 = true
end
end)
pcall(function()
_0x347F:FireServer({ Action =string.char(79,112,101,110,82,101,99,105,112,101,115), FridgeId = fridgeId })
end)
local _0x0AC1 = os.clock() + 2.5
while not _0x9E32 and os.clock() < _0x0AC1 do task.wait(0.1) end
pcall(function() _0x336B:Disconnect() end)
pcall(function()
if _0x5275 then require(_0x5275).Close() end
end)
return _0x9BFE
endlocal function _0xB6D0(_0xDA14, targetPct)
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x347F = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,113,117,101,115,116))
local _0x1CB1 = _0xFD61 and _0xFD61:FindFirstChild(string.char(77,105,110,105,103,97,109,101))
if not _0x347F then return false end
local _0xFE6E = math.min(99.5, targetPct)
local _0xC26D = _0x9ED5()
local _0x65FF = _0x2BF7(_0xDA14)
if #_0x65FF == 0 then return false end
local _0x9232 = _0x140E(string.char(72,117,110,103,101,114))
for _, fr in ipairs(_0x65FF) do
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
if _0xE4EF.isBlocked() then return false end
local _0x0495 = fr.model:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
or fr.model.PrimaryPart
if _0x0495 then
_0x8DBA.slowTo(_0x0495.Position + Vector3.new(0, 3, 3), 55)
end
local _0xFA16 = _0x1667(_0x347F, fr.id, _0xC26D)
if _0xFA16 then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,97,115,97,107,32,100,105,32,107,117,108,107,97,115,32,40).. tostring(_0xFA16) ..string.char(41))
pcall(function()
_0x347F:FireServer({ Action =string.char(67,104,111,111,115,101,82,101,99,105,112,101), RecipeId = _0xFA16, FridgeId = fr.id })
end)
local _0xCDE2 = nil
local _0x595D = false
local _0x4C27 = nil
local _0x0AC1 = os.clock() + 45
local _0x529D = 0
while _0x2B2E.selfCareOn and _0x2B2E.enabled and os.clock() < _0x0AC1 do
if _0xE4EF.isBlocked() then break end
local _0x7E10 = _0x29D5:GetAttribute(string.char(67,111,111,107,105,110,103,66,117,115,121)) == true
if _0x7E10 then _0x595D = true end
local _0xD63A = _0x272B() and _0x272B():GetAttribute(string.char(75,105,116,99,104,101,110,65,99,116))
if _0xD63A and _0xD63A ~=string.char(70,114,105,100,103,101)and _0x1CB1
and os.clock() - _0x529D >= 1.0 then
_0x529D = os.clock()
pcall(function() _0x1CB1:FireServer(string.char(65,117,116,111)) end)
end
if not _0x7E10 then
local _0x700E = _0x595D or (os.clock() - _0x529D >= 2.5)
_0xCDE2 = _0x8F9B()
if _0xCDE2 then break end
if _0x595D then
_0x4C27 = _0x4C27 or os.clock()
if os.clock() - _0x4C27 >= 2.5 then break end
end
end
task.wait(0.3)
end
if _0xCDE2 then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,97,107,97,110,32,104,97,115,105,108,32,109,97,115,97,107))
pcall(function()
_0x347F:FireServer({ Action =string.char(69,97,116), FoodId = _0xCDE2 })
end)
local _0x71E6 = os.clock() + 35
local _0xA3DE = false
while _0x2B2E.selfCareOn and _0x2B2E.enabled and os.clock() < _0x71E6 do
if _0xE4EF.isBlocked() then break end
local _0xD15D = _0x140E(string.char(72,117,110,103,101,114))
if _0xD15D >= _0xFE6E then break end
if _0xD15D > _0x9232 + 5 then _0xA3DE = true end
local _0x7E10 = _0x29D5:GetAttribute(string.char(67,111,111,107,105,110,103,66,117,115,121)) == true
local _0x1DB1 = tostring(_0x1D96(string.char(83,105,109,65,99,116,105,111,110,80,104,97,115,101),"") or"")
if _0xA3DE and not _0x7E10 and _0x1DB1 ==""then break end
task.wait(0.4)
end
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
if _0x140E(string.char(72,117,110,103,101,114)) > _0x9232 + 1 then return true end
end
end
end
return _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E
end
local function _0xAE2F(_0x0BEF)
local _0x9BFE, _0x1F2D = nil, math.huge
local _0x25E9, _0xF8C9 = pcall(function()
return game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101)):GetTagged(string.char(80,117,98,108,105,99,83,101,97,116))
end)
if not _0x25E9 or type(_0xF8C9) ~=string.char(116,97,98,108,101)then return nil end
for _, _0xADED in ipairs(_0xF8C9) do
local _0x0495 = _0xADED:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xADED or _0xADED:FindFirstChildWhichIsA(string.char(66,97,115,101,80,97,114,116))
local _0x912B = _0xADED:GetAttribute(string.char(66,117,105,108,100,73,100))
or (_0xADED.Parent and _0xADED.Parent:GetAttribute(string.char(66,117,105,108,100,73,100)))
if _0x0495 and _0x912B then
local _0x00A7 = (_0x0495.Position - _0x0BEF).Magnitude
if _0x00A7 < _0x1F2D then _0x1F2D = _0x00A7; _0x9BFE = { _0x912B = tostring(_0x912B), _0xB1E1 = _0x0495.Position } end
end
end
return _0x9BFE
end
local function _0xEDC8(_0x0BEF)
local _0x93FC = _0xAE2F(_0x0BEF)
if not _0x93FC then return false end
local _0x8A78 = _0xC61A(string.char(81,117,101,117,101,73,110,116,101,114,97,99,116,105,111,110))
if not _0x8A78 then return false end
pcall(function() _0x29D5:RequestStreamAroundAsync(_0x93FC.pos) end)_0x8DBA.slowTo(_0x93FC.pos + Vector3.new(0, 2.5, 0), 55)
_0x2C7F()
task.wait(0.2)
pcall(function()
_0x8A78:FireServer({ BuildId = _0x93FC.bid, InteractionId =string.char(83,105,116)})
end)
local _0x0AC1 = os.clock() + 20
while _0x2B2E.selfCareOn and os.clock() < _0x0AC1 do
if _0xE4EF.isBlocked() then break end
local _0x1DB1 = tostring(_0x1D96(string.char(83,105,109,65,99,116,105,111,110,80,104,97,115,101),"") or"")
if _0x1DB1 ~=""and _0x1DB1 ~=string.char(87,97,108,107,105,110,103)then
_0x2C7F()
task.wait(0.25)
return true
end
local _0xAE39 = _0x272B()
local _0xBB8B = _0xAE39 and _0xAE39:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
if _0xBB8B and _0xBB8B.Sit then return true end
task.wait(0.3)
end
return false
end
local function _0x8694(targetPct)
local _0x355D = _0x7550:FindFirstChild(string.char(66,97,107,101,114,121,67,111,117,110,116,101,114))
local _0xAE14 = _0x355D and _0x355D:FindFirstChild(string.char(82,101,109,111,116,101,115))
local _0xCBE3 = _0xAE14 and _0xAE14:FindFirstChild(string.char(79,114,100,101,114))
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x347F = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,113,117,101,115,116))
if not _0xCBE3 or not _0x347F then return false end
local _0xFE6E = math.min(99.5, targetPct)local _0xE599 = _0x8F9B()
if not _0xE599 then
local _0x0431 = workspace:FindFirstChild(string.char(83,104,111,112,78,80,67,115))
local _0xA46E = _0x0431 and _0x0431:FindFirstChild(string.char(66,97,107,101,114,121,67,108,101,114,107,95,82,101,103,105,115,116,101,114))
local _0x7253, _0x0BEF = pcall(function() return _0xA46E:GetPivot().Position end)
if not _0x7253 or type(_0x0BEF) ~=string.char(86,101,99,116,111,114,51)then
_0x0BEF = Vector3.new(1224, 350, 3043)
end
local _0x7EC4 = _0xD5E3()
local _0x96B1 = _0x7EC4 and (_0x7EC4.Position - _0x0BEF).Magnitude <= 20
if not _0x96B1 then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,101,110,117,106,117,32,116,111,107,111,32,114,111,116,105))
pcall(function() _0x29D5:RequestStreamAroundAsync(_0x0BEF) end)
_0x8DBA.slowTo(_0x0BEF + Vector3.new(0, 3, 6), 55)
end_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,100,117,100,117,107,32,100,105,32,107,117,114,115,105,32,98,97,107,101,114,121))
_0xEDC8(_0x0BEF)
for _, _0x6DA7 in ipairs({string.char(66,97,107,101,114,121,67,97,107,101,83,108,105,99,101),string.char(66,97,107,101,114,121,67,114,111,105,115,115,97,110,116)}) do
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
local _0x25E9, _0x9E9B = pcall(function() return _0xCBE3:InvokeServer(string.char(79,114,100,101,114), _0x6DA7) end)
local _0x7373 = _0x25E9 and _0x9E9B ~= false
and not (type(_0x9E9B) ==string.char(116,97,98,108,101)and _0x9E9B.Ok == false)
if _0x7373 then
local _0x0AC1 = os.clock() + 22
while _0x2B2E.selfCareOn and os.clock() < _0x0AC1 do
_0xE599 = _0x8F9B()
if _0xE599 then break end
task.wait(0.35)
end
end
if _0xE599 then break end
end
if not _0xE599 then
pcall(function() _0xCBE3:InvokeServer(string.char(67,97,110,99,101,108)) end)
return _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E
end
end
local function _0xC577(action, foodId)
local _0x9232 = _0x140E(string.char(72,117,110,103,101,114))
pcall(function()
_0x347F:FireServer({ Action = action, FoodId = foodId })
end)
local _0x1CB1 = _0xFD61 and _0xFD61:FindFirstChild(string.char(77,105,110,105,103,97,109,101))
local _0x8FDB = os.clock() + 30
local _0xA3DE = false
while _0x2B2E.selfCareOn and _0x2B2E.enabled and os.clock() < _0x8FDB do
if _0xE4EF.isBlocked() then break end
local _0xD15D = _0x140E(string.char(72,117,110,103,101,114))
if _0xD15D >= _0xFE6E then break end
if _0xD15D > _0x9232 + 5 then _0xA3DE = true endif _0x1CB1 and not _0xA3DE then
pcall(function() _0x1CB1:FireServer(string.char(65,117,116,111)) end)
end
local _0x7E10 = _0x29D5:GetAttribute(string.char(67,111,111,107,105,110,103,66,117,115,121)) == true
local _0x1DB1 = tostring(_0x1D96(string.char(83,105,109,65,99,116,105,111,110,80,104,97,115,101),"") or"")
if _0xA3DE and not _0x7E10 and _0x1DB1 ==""then break endif not _0xA3DE and _0x8F9B() == nil and os.clock() > _0x8FDB - 24 then
break
end
task.wait(0.4)
end
return _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E, _0x140E(string.char(72,117,110,103,101,114)) - _0x9232
end
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,97,107,97,110,32,100,105,32,98,97,107,101,114,121,32,40,98,101,114,100,105,114,105,41))
local _0x9E32 = _0xC577(string.char(69,97,116,83,116,97,110,100,105,110,103), _0xE599)if not _0x9E32 then
local _0x98E7 = _0x8F9B() or _0xE599
if _0x98E7 then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,99,111,98,97,32,109,97,107,97,110,32,115,97,109,98,105,108,32,100,117,100,117,107))
local _0x0431 = workspace:FindFirstChild(string.char(83,104,111,112,78,80,67,115))
local _0xA46E = _0x0431 and _0x0431:FindFirstChild(string.char(66,97,107,101,114,121,67,108,101,114,107,95,82,101,103,105,115,116,101,114))
local _0x7253, _0x0BEF = pcall(function() return _0xA46E:GetPivot().Position end)
if not _0x7253 or type(_0x0BEF) ~=string.char(86,101,99,116,111,114,51)then
_0x0BEF = _0x7EC4.Position
end
_0xEDC8(_0x0BEF)
_0x9E32 = _0xC577(string.char(69,97,116), _0x98E7)
end
end
return _0x9E32
endlocal function _0xE6CC(_0xB6A7)
local _0xFE6E = math.min(99.5, _0x2B2E.targetPct)
local _0x3300, _0x4A20 = 0, 0local _0x5BC5 = _0x140E(_0xB6A7)
while _0x2B2E.selfCareOn and _0x2B2E.enabled and _0x3300 < 4 do
if _0x140E(_0xB6A7) >= _0xFE6E then return true end
if _0xE4EF.isBlocked() then return false end
_0x3300 = _0x3300 + 1
local _0x7EC4 = _0xD5E3()
if not _0x7EC4 then return false endif _0xB6A7 ==string.char(72,117,110,103,101,114)then
if _0x8F9B() then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,97,107,97,110,32,109,97,107,97,110,97,110,32,121,97,110,103,32,97,100,97))
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x347F = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,113,117,101,115,116))
if _0x347F then
pcall(function()
_0x347F:FireServer({ Action =string.char(69,97,116), FoodId = _0x8F9B() })
end)
local _0x0AC1 = os.clock() + 30
while _0x2B2E.selfCareOn and os.clock() < _0x0AC1 do
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
task.wait(0.4)
end
end
end
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
if not _0x978C() then
_0xC580()
_0x7EC4 = _0xD5E3()
end
local _0xDA14 = _0x978C()
if _0xDA14 and _0xB6D0(_0xDA14, _0xFE6E) then return true end
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
local _0x18E0 = _0x110C(_0xB6A7, _0x7EC4 and _0x7EC4.Position or Vector3.zero)
if #_0x18E0 > 0 then
_0x4A20 = _0x4A20 % #_0x18E0 + 1
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,109,97,107,97,110,32,40,37,100,37,37,41,32,45,62,32,37,100,37,37),
math.floor(_0x140E(string.char(72,117,110,103,101,114))), math.floor(_0xFE6E)))
_0x04D6(_0xB6A7, _0x18E0[_0x4A20], _0xFE6E)
end
if _0x140E(string.char(72,117,110,103,101,114)) >= _0xFE6E then return true end
if _0x2B2E.allowCashFood then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,72,117,110,103,101,114,32,45,32,98,101,108,105,32,100,105,32,98,97,107,101,114,121))
if _0x8694(_0xFE6E) then return true end
end
if _0x140E(string.char(72,117,110,103,101,114)) < _0xFE6E then
if not _0x2B2E.allowCashFood then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,72,117,110,103,101,114,32,45,32,115,116,111,107,32,109,97,107,97,110,97,110,32,107,111,115,111,110,103,32,40,65,108,108,111,119,32,67,97,115,104,32,70,111,111,100,32,79,70,70,41))
else
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,72,117,110,103,101,114,32,45,32,98,101,108,117,109,32,98,105,115,97,32,100,105,116,97,110,103,97,110,105))
end
return false
end
return true
endlocal _0x385E = _0x7EC4.Position
local _0x18E0 = _0x110C(_0xB6A7, _0x385E)
if #_0x18E0 == 0 and not _0x978C() then
_0xC580()
_0x7EC4 = _0xD5E3()
_0x18E0 = _0x110C(_0xB6A7, _0x7EC4 and _0x7EC4.Position or _0x385E)
end
if #_0x18E0 > 0 then
_0x4A20 = _0x4A20 % #_0x18E0 + 1
local _0x1332 = _0x18E0[_0x4A20]
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,37,115,32,40,37,100,37,37,41,32,45,62,32,37,100,37,37,37,115),
_0xB6A7, math.floor(_0x140E(_0xB6A7)), math.floor(_0xFE6E),
_0x1332.public andstring.char(32,91,112,117,98,108,105,107,93)or""))
_0x04D6(_0xB6A7, _0x1332, _0xFE6E)
else
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32).. _0xB6A7
..string.char(32,45,32,116,105,100,97,107,32,97,100,97,32,116,101,109,112,97,116,32,40,108,111,116,32,107,111,115,111,110,103,32,38,32,102,97,115,105,108,105,116,97,115,32,112,117,98,108,105,107,32,116,105,100,97,107,32,100,105,116,101,109,117,107,97,110,41))
return false
end
if _0x140E(_0xB6A7) >= _0xFE6E then return true endif _0x140E(_0xB6A7) > _0x2B2E.lowPct and _0x140E(_0xB6A7) > _0x5BC5 then
return true
end
task.wait(0.3)
end
return _0x140E(_0xB6A7) >= _0xFE6E
or (_0x140E(_0xB6A7) > _0x2B2E.lowPct and _0x140E(_0xB6A7) > _0x5BC5)
endlocal function _0x6240()
_0x2B2E.working = true
_0x8950.selfBusy = true
local _0xFE6E = math.min(99.5, _0x2B2E.targetPct)
local _0xAE43 = os.clock() + 900local _0x301D = {}while _0x2B2E.selfCareOn and _0x2B2E.enabled and os.clock() < _0xAE43 do
if _0xE4EF.isBlocked() then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,58,32,109,101,110,117,110,103,103,117,32,112,117,108,105,104,32,40,112,105,110,103,115,97,110,47,98,101,107,117,41))
task.wait(1)
elselocal _0x91CA, _0x850F = nil, math.huge
for _, _0x5006 in ipairs(_0xCA50) do
if _0x2B2E.needs[_0x5006] and not _0x43A8(_0x5006) and not _0x301D[_0x5006] then
local _0xF8DB = _0x140E(_0x5006)
if _0xF8DB <= _0x2B2E.lowPct and _0xF8DB < _0xFE6E and _0xF8DB < _0x850F then
_0x91CA, _0x850F = _0x5006, _0xF8DB
end
end
end
if not _0x91CA then break end
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,37,115,32,40,37,100,37,37,41),
_0x91CA, math.floor(_0x140E(_0x91CA))))
local _0x9232 = _0x140E(_0x91CA)
local _0x25E9 = _0xE6CC(_0x91CA)
local _0x78CD = _0x140E(_0x91CA)_0x301D[_0x91CA] = true
if _0x25E9 or _0x78CD >= _0xFE6E then
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,37,115,32,115,101,108,101,115,97,105,32,40,37,100,37,37,41),
_0x91CA, math.floor(_0x78CD)))
elseif _0x78CD > _0x9232 + 0.5 thenif _0x78CD <= _0x2B2E.lowPct then
_0x8950.skipUntil[_0x91CA] = os.clock() + 20
end
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,37,115,32,110,97,105,107,32,107,101,32,37,100,37,37),
_0x91CA, math.floor(_0x78CD)))
else_0x8950.skipUntil[_0x91CA] = os.clock() + 60
_0xAA8C(string.format(string.char(83,101,108,102,32,99,97,114,101,58,32,37,115,32,103,97,103,97,108,32,40,37,100,37,37,41,44,32,99,111,98,97,32,110,101,101,100,32,108,97,105,110),
_0x91CA, math.floor(_0x78CD)))
end
end
end
_0x8950.selfBusy = false
_0x2B2E.working = falselocal _0xFDB1 = {}
for _, _0x5006 in ipairs(_0xCA50) do
if _0x2B2E.needs[_0x5006] and _0x140E(_0x5006) <= _0x2B2E.lowPct then
_0xFDB1[#_0xFDB1 + 1] = _0x5006
end
end
if #_0xFDB1 == 0 then
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,32,115,101,108,101,115,97,105,32,40,115,101,109,117,97,32,110,101,101,100,32,97,109,97,110,41))
else
_0xAA8C(string.char(83,101,108,102,32,99,97,114,101,32,98,101,114,104,101,110,116,105,44,32,98,101,108,117,109,32,116,101,114,116,97,110,103,97,110,105,58,32).. table.concat(_0xFDB1,string.char(44,32)))
end
endlocal function _0xC17A()
if not _0x2B2E.antiFaintOn then return false end
if _0xE4EF.isBlocked() then return false end
if _0x43A8(string.char(69,110,101,114,103,121)) then return false end
return _0x140E(string.char(69,110,101,114,103,121)) <= _0x2B2E.lowPct
end
local function _0xB70C()
if not _0xC17A() then return false end
local _0x7EC4 = _0xD5E3()
if not _0x7EC4 then return false end
local _0x18E0 = _0x110C(string.char(69,110,101,114,103,121), _0x7EC4.Position)
if #_0x18E0 == 0 and not _0x978C() then
_0xC580()
_0x7EC4 = _0xD5E3()
_0x18E0 = _0x110C(string.char(69,110,101,114,103,121), _0x7EC4 and _0x7EC4.Position or Vector3.zero)
end
if #_0x18E0 == 0 then
_0x8950.skipUntil[string.char(69,110,101,114,103,121)] = os.clock() + 120
return false
end
local _0x1332 = _0x18E0[1]
local _0x8A78 = _0xC61A(string.char(81,117,101,117,101,73,110,116,101,114,97,99,116,105,111,110))
if not _0x8A78 then return false end
_0xAA8C(string.char(65,110,116,105,45,70,97,105,110,116,58,32,116,105,100,117,114,32,40).. math.floor(_0x140E(string.char(69,110,101,114,103,121))) ..string.char(37,41))
_0x2B2E.working = true
_0x2C7F()
task.wait(0.3)
_0x8DBA.slowTo(_0x1332.pos + Vector3.new(0, 3.0, 3), 55)
task.wait(0.25)
pcall(function()
_0x8A78:FireServer({ BuildId = _0x1332.buildId, InteractionId = _0x1332.ixId })
end)
local _0x778E = os.clock() + 90
while _0x2B2E.antiFaintOn and os.clock() < _0x778E do
if _0xE4EF.isBlocked() then break end
local _0xAE39 = _0x272B()
if _0xAE39 and _0xAE39:GetAttribute(string.char(83,108,101,101,112,65,99,116,105,118,101)) == true then break end
if _0x140E(string.char(69,110,101,114,103,121)) > _0x2B2E.lowPct + 5 then break end
task.wait(0.5)
end
_0x2B2E.working = false
return true
endfunction _0xE4EF.needsAttention()
if not _0x2B2E.enabled then return false end
if _0x8950.selfBusy then return true end
if _0x2B2E.recoverOn and _0xE4EF.isBlocked() then return true end
if _0x2B2E.antiFaintOn and _0xC17A() then return true end
if _0x2B2E.selfCareOn then
for _, _0xB6A7 in ipairs(_0xCA50) do
if _0x2B2E.needs[_0xB6A7] and _0x140E(_0xB6A7) <= _0x2B2E.lowPct
and not _0x43A8(_0xB6A7) then
return true
end
end
end
return false
endfunction _0xE4EF.step()
if not _0x2B2E.enabled then return false end
local _0x77C6 = falseif _0x2B2E.recoverOn then
_0x71A7()
_0x77C6 = true
endif _0x2B2E.antiFaintOn and _0xC17A() then
_0xB70C()
_0x77C6 = true
endif _0x2B2E.selfCareOn and not _0xE4EF.isBlocked() then
local _0x6B28 = false
for _, _0xB6A7 in ipairs(_0xCA50) do
if _0x2B2E.needs[_0xB6A7] and _0x140E(_0xB6A7) <= _0x2B2E.lowPct
and not _0x43A8(_0xB6A7) then
_0x6B28 = true
break
end
end
if _0x6B28 then
_0x6240()
_0x77C6 = true
end
end
return _0x77C6
end
function _0xE4EF.isWorking() return _0x2B2E.working end
function _0xE4EF.cfg() return _0x2B2E end
_0xE4EF.toggle = function()
_0x2B2E.enabled = _0x2B2E.recoverOn or _0x2B2E.antiFaintOn or _0x2B2E.selfCareOn
if not _0x2B2E.selfCareOn then _0x8950.selfBusy = false end
end
endlocal _0xFAA2 = {
delay = 0,flyWait = false,}local _0xBB1A = {}
do
local function _0x272B()
local _0xAE39 = _0x29D5.Character
if not _0xAE39 then return nil end
return _0xAE39, _0xAE39:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116)), _0xAE39:FindFirstChildOfClass(string.char(72,117,109,97,110,111,105,100))
end
function _0xBB1A.parts()
local _0xAE39, _0x7EC4, _0xBB8B = _0x272B()
return _0xAE39, _0x7EC4, _0xBB8B
end
function _0xBB1A.attr(_0xDAF7, def)
local _0x25E9, _0xF8DB = pcall(function() return _0x29D5:GetAttribute(_0xDAF7) end)
if _0x25E9 and _0xF8DB ~= nil then return _0xF8DB end
return def
end
function _0xBB1A.num(_0xF8DB, def)
local _0x5006 = tonumber(_0xF8DB)
if _0x5006 == nil then return def end
return _0x5006
end
function _0xBB1A.remote(path, _0xDAF7)
local _0x0375 = _0x7550
for _, seg in ipairs(path) do
_0x0375 = _0x0375 and _0x0375:FindFirstChild(seg)
if not _0x0375 then return nil end
end
return _0x0375:FindFirstChild(_0xDAF7)
end
function _0xBB1A.require(path)
local _0x0375 = _0x7550
for _, seg in ipairs(path) do
_0x0375 = _0x0375 and _0x0375:FindFirstChild(seg)
if not _0x0375 then return nil end
end
local _0x25E9, _0x94A0 = pcall(require, _0x0375)
if _0x25E9 and type(_0x94A0) ==string.char(116,97,98,108,101)then return _0x94A0 end
return nil
endfunction _0xBB1A.invoke(cmd, arg, hasArg)
if not _0x04DA then return { Ok = false, Message =string.char(74,111,98,82,101,113,117,101,115,116,32,116,105,100,97,107,32,97,100,97)} end
local _0x25E9, _0x9E9B = pcall(function()
if _0x04DA:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
if hasArg == false then return _0x04DA:InvokeServer(cmd) end
return _0x04DA:InvokeServer(cmd, arg)
else
if hasArg == false then _0x04DA:FireServer(cmd)
else _0x04DA:FireServer(cmd, arg) end
return nil
end
end)
if not _0x25E9 then return { Ok = false, Message = tostring(_0x9E9B) } end
if type(_0x9E9B) ==string.char(116,97,98,108,101)then return _0x9E9B end
return { Ok = true }
endfunction _0xBB1A.unsit()
local _0xAE39, _0x7EC4, _0xBB8B = _0x272B()
if not _0xBB8B then return end
local _0x71B4 = _0xBB8B.Sit or _0xBB8B.SeatPart ~= nil
or (_0xAE39 and _0xAE39:GetAttribute(string.char(66,105,107,101,82,105,100,105,110,103)) == true)
if not _0x71B4 then return end
pcall(function() _0xBB8B.Sit = false end)
pcall(function() _0xBB8B.Jump = true end)
pcall(function() _0xBB8B:ChangeState(Enum.HumanoidStateType.GettingUp) end)
task.wait(0.25)
end
local function _0x700F(jobId)
if _0xBB1A.attr(string.char(74,111,98,84,117,116,111,114,105,97,108), nil) ~= jobId then return end
local _0xFC77 = _0x7550:FindFirstChild(string.char(74,111,98,84,117,116,111,114,105,97,108))
local _0xD30B = _0xFC77 and _0xFC77:FindFirstChild(string.char(82,101,109,111,116,101))
if _0xD30B then
pcall(function() _0xD30B:FireServer(string.char(83,107,105,112), jobId) end)
task.wait(0.25)
end
end
_0xBB1A.skipTutorial = _0x700Ffunction _0xBB1A.ensureShift(jobId, isActive)
local function _0xFA15() return (isActive == nil) or isActive() end
if not _0xFA15() then return false,string.char(99,97,110,99,101,108,108,101,100)end
if _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil) == jobId then
_0x700F(jobId)
return true
end
local _0xDCDD = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil)
if _0xDCDD ~= nil and _0xDCDD ~=""then
_0xBB1A.invoke(string.char(67,108,111,99,107,79,117,116), nil, false)
local _0x0AC1 = os.clock() + 4
while _0xFA15() and os.clock() < _0x0AC1 do
local _0xD15D = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil)
if _0xD15D == nil or _0xD15D ==""then break end
task.wait(0.1)
end
if not _0xFA15() then return false,string.char(99,97,110,99,101,108,108,101,100)end
end
_0xBB1A.unsit()
task.wait(0.2)
if not _0xFA15() then return false,string.char(99,97,110,99,101,108,108,101,100)endlocal _0x9E9B = _0xBB1A.invoke(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107), jobId)
if _0x9E9B.Ok == false thenlocal _0xC3A8 = tonumber(string.match(tostring(_0x9E9B.Message or""),string.char(40,37,100,43,41,37,115,42,115)))
if _0xC3A8 and _0xC3A8 > 0 and _0xC3A8 <= 30 then
local _0x8FDB = os.clock() + _0xC3A8 + 0.6
while _0xFA15() and os.clock() < _0x8FDB do task.wait(0.2) end
if not _0xFA15() then return false,string.char(99,97,110,99,101,108,108,101,100)end
_0xBB1A.unsit()
_0x9E9B = _0xBB1A.invoke(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107), jobId)
end
end
if _0x9E9B.Ok == false then
return false, tostring(_0x9E9B.Message or (string.char(71,97,103,97,108,32,116,101,108,101,112,111,114,116,32,107,101,32).. jobId))
endif typeof(_0x9E9B.Target) ==string.char(86,101,99,116,111,114,51)then
local _0x4727 = false
local _0x0AC1 = os.clock() + 3
while _0xFA15() and os.clock() < _0x0AC1 do
local _0xAE39, _0x7EC4 = _0x272B()
if _0x7EC4 and (_0x7EC4.Position - _0x9E9B.Target).Magnitude <= 45 then
_0x4727 = true
break
end
task.wait(0.1)
end
if not _0x4727 thenlocal _0xAE39, _0x7EC4 = _0x272B()
if _0x7EC4 then
pcall(function() _0x7EC4.CFrame = CFrame.new(_0x9E9B.Target + Vector3.new(0, 3, 0)) end)
task.wait(0.6)
end
end
end
task.wait(0.35)
if not _0xFA15() then return false,string.char(99,97,110,99,101,108,108,101,100)end
if _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil) ~= jobId then
local _0x2904 = _0xBB1A.invoke(string.char(67,108,111,99,107,73,110), jobId)
local _0x0AC1 = os.clock() + 5
while _0xFA15() and os.clock() < _0x0AC1 do
if _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil) == jobId then break end
task.wait(0.1)
end
if _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil) ~= jobId then
return false, tostring(_0x2904.Message or (string.char(84,105,100,97,107,32,98,105,115,97,32,67,108,111,99,107,73,110,32).. jobId))
end
end
_0x700F(jobId)
return true
endfunction _0xBB1A.frameOf(_0xB593)
if not _0xB593 or type(_0xB593.Frame) ~=string.char(102,117,110,99,116,105,111,110)then return nil end
local _0x25E9, _0x7109 = pcall(function() return _0xB593.Frame() end)
if not _0x25E9 or typeof(_0x7109) ~=string.char(67,70,114,97,109,101)then return nil end
if _0x7109.Position.Magnitude < 1 then return nil end
return _0x7109
endfunction _0xBB1A.safeGo(_0xB1E1, maxJump)
local _0xAE39, _0x7EC4 = _0x272B()
if not _0x7EC4 or typeof(_0xB1E1) ~=string.char(86,101,99,116,111,114,51)then return false end
local _0x00A7 = (_0xB1E1 - _0x7EC4.Position).Magnitude
if maxJump and _0x00A7 > maxJump then
return false
end
return _0xBB1A.go(_0xB1E1)
endfunction _0xBB1A.clockOut(ownJob)
local _0xDCDD = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil)
if _0xDCDD == nil or _0xDCDD ==""then return end
if ownJob and _0xDCDD ~= ownJob then return end
_0xBB1A.unsit()
_0xBB1A.invoke(string.char(67,108,111,99,107,79,117,116), nil, false)
local _0x0AC1 = os.clock() + 4
while os.clock() < _0x0AC1 do
local _0xD15D = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil)
if _0xD15D == nil or _0xD15D ==""then break end
task.wait(0.1)
end
endfunction _0xBB1A.go(_0xB1E1, _unusedReach)
local _0xAE39, _0x7EC4, _0xBB8B = _0x272B()
if not _0x7EC4 then return false end
pcall(function() _0x29D5:RequestStreamAroundAsync(_0xB1E1) end)
task.wait(0.05)
local _0xF18A = _0xB1E1 + Vector3.new(0, 3, 0)
local _0xA976 = (_0xF18A - _0x7EC4.Position).Magnitude
if _0xA976 < 1.5 then return true end
if _0x76B3.mode ==string.char(105,110,115,116,97,110,116)then
_0x8DBA.slowTo(_0xF18A, 900, 3)else
_0x8DBA.slowTo(_0xF18A, math.max(60, _0x76B3.speed or 200))
end
task.wait(0.08)
return true
endfunction _0xBB1A.pivot(_0x2142)
if not _0x2142 then return nil end
local _0x25E9, _0x7109 = pcall(function() return _0x2142:GetPivot() end)
if _0x25E9 and typeof(_0x7109) ==string.char(67,70,114,97,109,101)then return _0x7109.Position end
return nil
endfunction _0xBB1A.park(sky, _0x6DA7)
local _0xAE39, _0x7EC4 = _0x272B()
if not _0x7EC4 then return end
if sky[_0x6DA7] then
pcall(function() _0x7EC4.Anchored = true end)
return
end
sky[_0x6DA7] = _0x7EC4.Position
pcall(function() _0x7EC4.CFrame = CFrame.new(_0x7EC4.Position + Vector3.new(0, 120, 0)) end)
pcall(function() _0x7EC4.Anchored = true end)
end
function _0xBB1A.unpark(sky, _0x6DA7)
local _0x387E = sky[_0x6DA7]
if not _0x387E then
local _0xAE39, _0x7EC4 = _0x272B()
if _0x7EC4 then pcall(function() _0x7EC4.Anchored = false end) end
return
end
local _0xAE39, _0x7EC4 = _0x272B()
if not _0x7EC4 then sky[_0x6DA7] = nil; return end
pcall(function() _0x7EC4.Anchored = false end)
pcall(function() _0x7EC4.CFrame = CFrame.new(_0x387E) end)
pcall(function() _0x7EC4.AssemblyLinearVelocity = Vector3.zero end)
sky[_0x6DA7] = nil
end
endlocal _0x4A1A = {}
do
local _0x799D = {
_0x1F41 = false,
delay = 0,
flyWait = false,
}
local _0x8950 = { _0x2DF5 = false, sky = {}, cooldown = {}, cfgCache = nil, stateNode = nil }
local function _0xAA8C(_0xADED)
_0x4A1A.status = _0xADED
_0x3F6C(string.char(67,79,79,75), _0xADED)
if _0x4A1A.onStatus then pcall(_0x4A1A.onStatus, _0xADED) end
end
_0x4A1A.status =string.char(83,105,97,112)local function _0xBBCC(_0x6DA7, sec) _0x8950.cooldown[_0x6DA7] = os.clock() + (sec or 0.4) end
local function _0x1103(_0x6DA7) return os.clock() >= (_0x8950.cooldown[_0x6DA7] or 0) end
local function _0xDDB7()
if _0x8950.cfgCache then return _0x8950.cfgCache end
_0x8950.cfgCache = _0xBB1A.require({string.char(68,105,110,101,114,74,111,98),string.char(68,105,110,101,114,67,111,110,102,105,103)})
return _0x8950.cfgCache
end
local function _0x18FA()
return _0xBB1A.remote({string.char(68,105,110,101,114,74,111,98)},string.char(82,101,109,111,116,101))
end
local function _0x8492()
if _0x8950.stateNode and _0x8950.stateNode.Parent then return _0x8950.stateNode end
local _0x0310 = _0x7550:FindFirstChild(string.char(68,105,110,101,114,74,111,98))
_0x8950.stateNode = _0x0310 and _0x0310:FindFirstChild(string.char(83,116,97,116,101)) or nil
return _0x8950.stateNode
end
local function _0xA728(_0xDAF7)
local _0xD5E3 = _0x8492()
local _0x0375 = _0xD5E3 and _0xD5E3:FindFirstChild(_0xDAF7)
if not _0x0375 then return {} end
return _0x0375:GetChildren()
end
local function _0x4CCA(_0xDAF7, ...)
local _0xD30B = _0x18FA()
if not _0xD30B then return false end
local _0x4EDE = table.pack(...)
return (pcall(function() _0xD30B:FireServer(table.unpack(_0x4EDE, 1, _0x4EDE.n)) end))
endlocal function _0xEB7D(_0xB593, _0x4A4D, placedAt, _0xD3C2, _0xD15D)
local _0x5038 = _0xB593.Items and _0xB593.Items[_0x4A4D]
if not _0x5038 then return nil end
local _0x6E32, _0x20FC
if _0x5038.Side1 and not _0xD3C2 then
_0x6E32 = placedAt + _0x5038.Side1; _0x20FC =string.char(83,105,100,101,49)elseif _0x5038.Side1 then
_0x6E32 = _0xD3C2 + _0x5038.Side2; _0x20FC =string.char(83,105,100,101,50)else
_0x6E32 = placedAt + (_0x5038.Cook or 0); _0x20FC =string.char(67,111,111,107)end
local _0x709B = _0xD15D - _0x6E32
local _0x1DB1 =string.char(67,111,111,107,105,110,103)if _0x709B >= 0 then
if _0x709B <= _0xB593.Perfect then _0x1DB1 =string.char(80,101,114,102,101,99,116)elseif _0x709B <= _0xB593.Window then _0x1DB1 =string.char(71,111,111,100)elseif _0x709B <= _0xB593.Window + _0xB593.Scorch then _0x1DB1 =string.char(76,97,116,101)else _0x1DB1 = _0x5038.Auto andstring.char(80,101,114,102,101,99,116)orstring.char(66,117,114,110,116)end
end
return { _0x20FC = _0x20FC, _0x709B = _0x709B, _0x1DB1 = _0x1DB1, auto = _0x5038.Auto == true }
endlocal function _0x812F(_0xB593, _0xA769)
if type(_0xA769) ~=string.char(115,116,114,105,110,103)or _0xA769 ==""then
return nil, nil, 0, {}, {}
end
local _0x4A4D, _0x5B5C, _0x16A2 = string.match(_0xA769,string.char(94,40,37,119,43,41,124,40,91,94,124,93,42,41,124,63,40,46,42,41,36))
if _0x4A4D ==string.char(82,97,119)and _0xB593.Items and _0xB593.Items[_0x5B5C] then
returnstring.char(82,97,119), _0x5B5C, _0xBB1A.num(_0x16A2, 1), {}, {}
elseif _0x4A4D ==string.char(84,114,97,121)then
local _0x292B, _0x3F4D = {}, {}
for _0x5038 in string.gmatch(_0x5B5C or"",string.char(91,94,44,93,43)) do
if _0xB593.Items and _0xB593.Items[_0x5038] then
_0x292B[#_0x292B + 1] = _0x5038
_0x3F4D[_0x5038] = (_0x3F4D[_0x5038] or 0) + 1
end
end
returnstring.char(84,114,97,121), nil, #_0x292B, _0x292B, _0x3F4D
end
return nil, nil, 0, {}, {}
endlocal function _0x2DFA() return _0x799D.enabled end
local function _0x4FAE(_0xDAF7, checkFn, ...)
local _0xD30B = _0x18FA()
if not _0xD30B then return false end
local _0x4EDE = table.pack(...)
for attempt = 1, 2 do
local _0x25E9 = pcall(function()
_0xD30B:FireServer(table.unpack(_0x4EDE, 1, _0x4EDE.n))
end)
if not _0x25E9 then return false end
local _0x0AC1 = os.clock() + 0.9
while _0x2DFA() and os.clock() < _0x0AC1 do
if checkFn and checkFn() then return true end
task.wait(0.05)
end
if checkFn and checkFn() then return true end
if attempt == 1 thentask.wait(0.25)
end
end
return false
endlocal function _0xF426(_0xB1E1)
if not _0xB1E1 then return end
_0xBB1A.safeGo(_0xB1E1, 400)
end
function _0x4A1A.step()
if not _0x799D.enabled then return false end
local _0xAE39, _0x7EC4, _0xBB8B = _0xBB1A.parts()
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then task.wait(0.5); return true end
if _0xE4EF.needsAttention() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102)); task.wait(0.5); return true
end
local _0xB593 = _0xDDB7()
if not _0xB593 or not _0x18FA() then
_0xAA8C(string.char(68,105,110,101,114,74,111,98,32,98,101,108,117,109,32,115,105,97,112,32,40,99,111,110,102,105,103,47,82,101,109,111,116,101,32,107,111,115,111,110,103,41)); task.wait(1); return true
end
if not _0x8492() then
_0xAA8C(string.char(83,116,97,116,101,32,68,105,110,101,114,74,111,98,32,98,101,108,117,109,32,97,100,97,44,32,116,117,110,103,103,117,46,46,46)); task.wait(1); return true
end
local _0x497B, _0xF61B = _0xBB1A.ensureShift(string.char(68,105,110,101,114), function() return _0x799D.enabled end)
if not _0x497B then
_0xAA8C(string.char(67,108,111,99,107,32,105,110,32,68,105,110,101,114,32,103,97,103,97,108,58,32).. tostring(_0xF61B)); task.wait(2); return true
end
local _0x27C5 = _0xBB1A.frameOf(_0xB593)
if not _0x27C5 then
_0xAA8C(string.char(70,114,97,109,101,32,107,101,114,106,97,32,68,105,110,101,114,32,98,101,108,117,109,32,116,101,114,98,97,99,97,44,32,117,108,97,110,103,105))
_0x8950.working = false
task.wait(1)
return true
end
_0x8950.working = true
local _0xD15D = workspace:GetServerTimeNow()
local _0xA769 = _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100))
local _0xDFF5, _0xC13B, _0xC5E3, _0x63E1, _0x8AB5 = _0x812F(_0xB593, _0xA769)
local function _0x7293(_0x6AAA, _0x7F65)
return _0x27C5 * Vector3.new(_0x6AAA, (_0xB593.FloorY or 0), _0x7F65)
end
local function _0x5F1D(_0x9DDD)
return _0x7293(_0x9DDD.X, math.min(_0x9DDD.Z - 1.45, 10.35))
end
local function _0x1BAD(_0x93FC)
local _0xADED = _0xB593.Stools and _0xB593.Stools[_0x93FC]
if not _0xADED then return nil end
return _0x7293(_0xADED.X, (_0xB593.Counter and _0xB593.Counter.CookZ or 0) + 1.2)
end
local function _0xCDAF(_0x4A4D)
local _0xEBF1 = _0xB593.Bins and _0xB593.Bins[_0x4A4D]
if not _0xEBF1 then return _0x7293(_0xB593.Pans.X, _0xB593.Pans.Z - 1.2) end
return _0x7293(_0xEBF1.X, math.min(_0xEBF1.Z - 1.9, 10.35))
endlocal _0xA657, _0xF7D9, _0x104A = {}, {}, {}
local _0xCE92 = {}
for _, _0xB6CF in ipairs(_0xA728(string.char(79,114,100,101,114,115))) do
local _0x040E = tonumber(_0xB6CF.Name)
local _0xF482 = _0xB6CF:GetAttribute(string.char(83,116,97,116,101))
local _0x93FC = _0xB6CF:GetAttribute(string.char(83,101,97,116))
local _0x27D8 = _0xB6CF:GetAttribute(string.char(68,105,115,104))
if _0x040E and _0x93FC and _0xB593.Stools and _0xB593.Stools[_0x93FC] then
if _0xF482 ==string.char(83,101,97,116,101,100)then
_0xA657[#_0xA657 + 1] = { _0x040E = _0x040E, _0x2142 = _0xB6CF, _0x93FC = _0x93FC,
seatedAt = _0xB6CF:GetAttribute(string.char(83,101,97,116,101,100,65,116)) or 0 }
elseif _0xF482 ==string.char(84,105,112)then
_0x104A[#_0x104A + 1] = { _0x040E = _0x040E, _0x2142 = _0xB6CF, _0x93FC = _0x93FC }
elseif _0xF482 ==string.char(67,111,111,107,105,110,103)and _0x27D8 and _0xB593.Dishes and _0xB593.Dishes[_0x27D8] then
local _0x00A7 = _0xB593.Dishes[_0x27D8]
local _0xB6A7, _0x1F64 = {}, 0
for _, _0x5038 in ipairs(_0x00A7.Items or {}) do
_0xB6A7[_0x5038] = (_0xB6A7[_0x5038] or 0) + 1
_0x1F64 = _0x1F64 + 1
end
for gotItem in string.gmatch(_0xB6CF:GetAttribute(string.char(71,111,116)) or"",string.char(91,94,44,93,43)) do
if (_0xB6A7[gotItem] or 0) > 0 then
_0xB6A7[gotItem] = _0xB6A7[gotItem] - 1
_0x1F64 = _0x1F64 - 1
end
end
for _0x5038, _0x5006 in pairs(_0xB6A7) do
if _0x5006 > 0 then _0xCE92[_0x5038] = (_0xCE92[_0x5038] or 0) + _0x5006 end
end
_0xF7D9[#_0xF7D9 + 1] = {
_0x040E = _0x040E, _0x2142 = _0xB6CF, _0x93FC = _0x93FC, _0x27D8 = _0x27D8,
_0xB6A7 = _0xB6A7, _0x1F64 = _0x1F64,
_0x778E = (_0xB6CF:GetAttribute(string.char(83,101,97,116,101,100,65,116)) or _0xD15D)
+ (_0xB6CF:GetAttribute(string.char(80,97,116,105,101,110,99,101)) or 120),
}
end
end
end
table.sort(_0xA657, function(_0x8DAB, _0xEBF1) return _0x8DAB.seatedAt < _0xEBF1.seatedAt end)
table.sort(_0xF7D9, function(_0x8DAB, _0xEBF1) return _0x8DAB.deadline < _0xEBF1.deadline end)
local _0x166A = { Griddle = {}, Fryer = {}, Urn = {}, Iron = {}, Mixer = {} }
local _0x5D99 = {}
local _0x9DEE, _0xB850, _0xAE75, _0xE553 = nil, nil, nil, nil
local _0x6D21 = _0x8492() and _0x8492():FindFirstChild(string.char(83,108,111,116,115))
for _0x83E7, _0x3783 in ipairs(_0xB593.Slots or {}) do
local _0x2142 = _0x6D21 and _0x6D21:FindFirstChild(tostring(_0x83E7))
local _0x4A4D = _0x2142 and _0x2142:GetAttribute(string.char(75,105,110,100))
local _0x835D = _0x2142 and _0x2142:GetAttribute(string.char(80,108,97,99,101,100,65,116))
local _0xD3C2 = _0x2142 and _0x2142:GetAttribute(string.char(70,108,105,112,65,116))
if _0x2142 and _0x4A4D and _0x835D then
_0x5D99[_0x4A4D] = (_0x5D99[_0x4A4D] or 0) + 1
local _0x67A0 = _0xEB7D(_0xB593, _0x4A4D, _0x835D, _0xD3C2, _0xD15D)
if _0x67A0 then
if _0x67A0.phase ==string.char(66,117,114,110,116)and not _0x67A0.auto then
_0xE553 = _0xE553 or { _0x83E7 = _0x83E7, _0x9DDD = _0x3783, _0x2142 = _0x2142 }
elseif _0x67A0.stage ==string.char(83,105,100,101,49)then
if _0x67A0.over >= 0.04 then
if not _0x9DEE or _0x67A0.over > _0x9DEE.over then
_0x9DEE = { _0x83E7 = _0x83E7, _0x9DDD = _0x3783, _0x2142 = _0x2142, _0x709B = _0x67A0.over }
end
elseif _0x67A0.over >= -0.85 then
if not _0xAE75 or _0x67A0.over > _0xAE75.over then
_0xAE75 = { _0x9DDD = _0x3783, _0x20FC =string.char(83,105,100,101,49), _0x709B = _0x67A0.over }
end
end
else
if _0x67A0.over >= 0.04 then
if not _0xB850 or _0x67A0.over > _0xB850.over then
_0xB850 = { _0x83E7 = _0x83E7, _0x9DDD = _0x3783, _0x2142 = _0x2142,
_0x709B = _0x67A0.over, auto = _0x67A0.auto }
end
elseif _0x67A0.over >= -0.85 then
if not _0xAE75 or _0x67A0.over > _0xAE75.over then
_0xAE75 = { _0x9DDD = _0x3783, _0x20FC = _0x67A0.stage, _0x709B = _0x67A0.over }
end
end
end
end
elseif _0x166A[_0x3783.Kind] then
_0x166A[_0x3783.Kind][#_0x166A[_0x3783.Kind] + 1] = _0x83E7
end
end
local _0xCB98 = {}
for _0x5038, _0x5006 in pairs(_0xCE92) do
_0xCB98[_0x5038] = _0x5006 - (_0x5D99[_0x5038] or 0)
- (_0xDFF5 ==string.char(84,114,97,121)and (_0x8AB5[_0x5038] or 0) or 0)
end
local _0x9E37 = _0xB593.TrayMax or 3
local _0xC521 = (_0xDFF5 ~=string.char(84,114,97,121)) or (_0xC5E3 < _0x9E37)
local _0x77C6 = falseif _0x9DEE then
_0xF426(_0x5F1D(_0x9DEE.cfg))
local _0x2142 = _0x9DEE.inst
if _0x4FAE(string.char(70,108,105,112), function()
return not _0x2142.Parent or _0x2142:GetAttribute(string.char(70,108,105,112,65,116)) ~= nil
or _0x2142:GetAttribute(string.char(75,105,110,100)) == nil
end,string.char(70,108,105,112), _0x9DEE.idx, workspace:GetServerTimeNow()) then
_0x77C6 = true
_0xAA8C(string.char(66,97,108,105,107,32,109,97,115,97,107,97,110,32,115,108,111,116,32).. _0x9DEE.idx)
endelseif _0xB850 and _0xC521 then
_0xF426(_0x5F1D(_0xB850.cfg))
local _0x2142 = _0xB850.inst
local _0x80B8 = _0xA769
if _0x4FAE(string.char(84,97,107,101), function()
return _0x2142:GetAttribute(string.char(75,105,110,100)) == nil
or _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100)) ~= _0x80B8
end,string.char(84,97,107,101), _0xB850.idx, workspace:GetServerTimeNow()) then
_0x77C6 = true
_0xAA8C(string.char(65,110,103,107,97,116,32,109,97,115,97,107,97,110,32,115,108,111,116,32).. _0xB850.idx)
endelseif _0xDFF5 ==string.char(82,97,119)then
local _0x6E11 = _0xB593.Items and _0xB593.Items[_0xC13B]
local _0x0998 = {}
if _0x6E11 then
if _0x6E11.Station then _0x0998[#_0x0998 + 1] = _0x6E11.Station end
if type(_0x6E11.Also) ==string.char(116,97,98,108,101)then
for _0x83BF in pairs(_0x6E11.Also) do _0x0998[#_0x0998 + 1] = _0x83BF end
end
end
for _, kindName in ipairs(_0x0998) do
local _0x292B = _0x166A[kindName]
if _0x292B and #_0x292B > 0 then
local _0x83E7 = _0x292B[1]
local _0x3783 = _0xB593.Slots and _0xB593.Slots[_0x83E7]
if _0x3783 then
_0xF426(_0x5F1D(_0x3783))
local _0x2142 = _0x6D21 and _0x6D21:FindFirstChild(tostring(_0x83E7))
local _0x80B8 = _0xA769
if _0x4FAE(string.char(80,108,97,99,101), function()
return (_0x2142 and _0x2142:GetAttribute(string.char(75,105,110,100)) ~= nil)
or _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100)) ~= _0x80B8
end,string.char(80,108,97,99,101), _0x83E7) then
_0x77C6 = true
_0xAA8C(string.char(84,97,114,117,104,32).. tostring(_0xC13B) ..string.char(32,107,101,32).. kindName)
end
end
break
end
end
if not _0x77C6 then
_0xF426(_0x7293(_0xB593.Pans.X, _0xB593.Pans.Z - 1.2))
local _0x80B8 = _0xA769
if _0x4FAE(string.char(68,114,111,112), function()
return _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100)) ~= _0x80B8
end,string.char(68,114,111,112), nil) then
_0x77C6 = true
end
endelseif _0xE553 then
_0xF426(_0x5F1D(_0xE553.cfg))
local _0x2142 = _0xE553.inst
if _0x4FAE(string.char(83,99,114,97,112,101), function()
return _0x2142:GetAttribute(string.char(75,105,110,100)) == nil
end,string.char(83,99,114,97,112,101), _0xE553.idx) then
_0x77C6 = true
_0xAA8C(string.char(66,117,97,110,103,32,103,111,115,111,110,103,32,115,108,111,116,32).. _0xE553.idx)
endelseif _0xDFF5 ==string.char(84,114,97,121)then
local _0xFE6E = nil
for _, _0xAC47 in ipairs(_0xF7D9) do
local _0x45D9 = 0
for _0x5038, have in pairs(_0x8AB5) do
local _0x5961 = _0xAC47.need[_0x5038] or 0
if _0x5961 > 0 then _0x45D9 = _0x45D9 + math.min(have, _0x5961) end
end
if _0x45D9 > 0 then
if not _0xFE6E or _0xAC47.deadline < _0xFE6E.deadline - 2 then
_0xFE6E = _0xAC47
end
end
end
if _0xFE6E then
_0xF426(_0x1BAD(_0xFE6E.seat))
local _0x2142 = _0xFE6E.inst
local _0xAB34 = _0x2142:GetAttribute(string.char(71,111,116)) or""if _0x4FAE(string.char(71,105,118,101), function()
return not _0x2142.Parent
or _0x2142:GetAttribute(string.char(83,116,97,116,101)) ~=string.char(67,111,111,107,105,110,103)or (_0x2142:GetAttribute(string.char(71,111,116)) or"") ~= _0xAB34
end,string.char(71,105,118,101), _0xFE6E.id) then
_0x77C6 = true
_0xAA8C(string.char(65,110,116,97,114,32,112,101,115,97,110,97,110,32,35).. _0xFE6E.id)
end
elseif #_0xA657 > 0 then
local _0xAC47 = _0xA657[1]
_0xF426(_0x1BAD(_0xAC47.seat))
local _0x2142 = _0xAC47.inst
if _0x4FAE(string.char(71,105,118,101), function()
return not _0x2142.Parent or _0x2142:GetAttribute(string.char(83,116,97,116,101)) ~=string.char(83,101,97,116,101,100)end,string.char(71,105,118,101), _0xAC47.id) then
_0x77C6 = true
_0xAA8C(string.char(83,97,109,98,117,116,32,116,97,109,117,32,35).. _0xAC47.id)
end
else
_0xF426(_0xB593.Scrap and _0x7293(_0xB593.Scrap.X, _0xB593.Scrap.Z - 1.5)
or _0x7293(_0xB593.Pans.X, _0xB593.Pans.Z - 1.2))
local _0x80B8 = _0xA769
if _0x4FAE(string.char(68,114,111,112), function()
return _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100)) ~= _0x80B8
end,string.char(68,114,111,112), nil) then
_0x77C6 = true
end
endelseif #_0xA657 > 0 then
local _0xAC47 = _0xA657[1]
_0xF426(_0x1BAD(_0xAC47.seat))
local _0x2142 = _0xAC47.inst
if _0x4FAE(string.char(71,105,118,101), function()
return not _0x2142.Parent or _0x2142:GetAttribute(string.char(83,116,97,116,101)) ~=string.char(83,101,97,116,101,100)end,string.char(71,105,118,101), _0xAC47.id) then
_0x77C6 = true
_0xAA8C(string.char(83,97,109,98,117,116,32,116,97,109,117,32,35).. _0xAC47.id)
endelseif #_0x104A > 0 then
local _0x5816 = _0x104A[1]
_0xF426(_0x1BAD(_0x5816.seat))
local _0x2142 = _0x5816.inst
local _0x8DAF = _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), 0)
if _0x4FAE(string.char(71,105,118,101), function()
return not _0x2142.Parent
or _0x2142:GetAttribute(string.char(83,116,97,116,101)) ~=string.char(84,105,112)or _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), 0) > _0x8DAF
end,string.char(71,105,118,101), _0x5816.id) then
_0x77C6 = true
_0xAA8C(string.char(65,109,98,105,108,32,116,105,112,32,35).. _0x5816.id)
endelseif _0xDFF5 == nil then
local _0x6DB3 = nil
for _0x5038, _0x5006 in pairs(_0xCE92) do
if _0x5006 > 0 and (_0xCB98[_0x5038] or 0) > 0 then
local _0xD1D5 = _0xB593.Items and _0xB593.Items[_0x5038]
_0x6DB3 = (_0xD1D5 and _0xD1D5.From) or _0x5038
break
end
end
if _0x6DB3 then
_0xF426(_0xCDAF(_0x6DB3))
local _0x80B8 = _0xA769
if _0x4FAE(string.char(71,114,97,98), function()
return _0xAE39:GetAttribute(string.char(68,105,110,101,114,72,111,108,100)) ~= _0x80B8
end,string.char(71,114,97,98), _0x6DB3) then
_0x77C6 = true
_0xAA8C(string.char(65,109,98,105,108,32).. tostring(_0x6DB3))
end
end
endif not _0x77C6 and (_0x9DEE or _0xAE75 or _0xB850) then
local _0xFEFC = _0xAE75 and _0xAE75.cfg or (_0xB850 and _0xB850.cfg)
if _0xFEFC then _0xF426(_0x5F1D(_0xFEFC)) end
end
if not _0x77C6 then
if _0x799D.flyWait then
_0xBB1A.park(_0x8950.sky,string.char(99,111,111,107))
_0xAA8C(string.char(70,108,121,32,87,97,105,116,58,32,109,101,110,117,110,103,103,117,32,112,101,115,97,110,97,110))
task.wait(0.5)
else
_0xBB1A.unpark(_0x8950.sky,string.char(99,111,111,107))
_0xAA8C(string.format(string.char(77,101,110,117,110,103,103,117,32,116,97,109,117,32,40,37,100,32,100,117,100,117,107,44,32,37,100,32,109,97,115,97,107,44,32,37,100,32,116,105,112,41),
#_0xA657, #_0xF7D9, #_0x104A))
task.wait(0.4)
end
else
_0xBB1A.unpark(_0x8950.sky,string.char(99,111,111,107))
end
_0x8950.working = false
if _0x799D.delay > 0 then task.wait(_0x799D.delay) end
return true
end
function _0x4A1A.setEnabled(on)
_0x799D.enabled = on and true or false
if not _0x799D.enabled then
_0x8950.working = false
_0xBB1A.unpark(_0x8950.sky,string.char(99,111,111,107))
_0xBB1A.clockOut(string.char(68,105,110,101,114))
_0xAA8C(string.char(65,117,116,111,32,67,111,111,107,32,79,70,70))
else
_0xAA8C(string.char(65,117,116,111,32,67,111,111,107,32,79,78))
end
end
function _0x4A1A.cfg() return _0x799D end
function _0x4A1A.isWorking() return _0x8950.working end
function _0x4A1A.unparkSky() _0xBB1A.unpark(_0x8950.sky,string.char(99,111,111,107)) end
endlocal _0x4339 = {}
do
local _0x1429 = {
_0x1F41 = false,
delay = 0,
}
local _0x8950 = { _0x2DF5 = false, _0x1332 = nil, _0x336B = nil, _0x3D28 = nil }
local function _0xAA8C(_0xADED)
_0x4339.status = _0xADED
_0x3F6C(string.char(70,73,83,72,73,78,71), _0xADED)
if _0x4339.onStatus then pcall(_0x4339.onStatus, _0xADED) end
end
_0x4339.status =string.char(83,105,97,112)local function _0x430A()
return _0xBB1A.remote({string.char(70,105,115,104,105,110,103,83,121,115,116,101,109)},string.char(69,118,101,110,116))
end
local function _0xA911()
if _0x8950.ui then return _0x8950.ui end
_0x8950.ui = _0xBB1A.require({string.char(70,105,115,104,105,110,103,83,121,115,116,101,109),string.char(85,73)})
return _0x8950.ui
end
local function _0x73F9()
if _0x8950.conn then pcall(function() _0x8950.conn:Disconnect() end); _0x8950.conn = nil end
end
local function _0x1523()
return workspace:FindFirstChild(string.char(70,105,115,104,105,110,103,83,112,111,116,115))
endlocal function _0xBBCE(_0x0495, hrp)
local _0x4094 = _0x0495:GetAttribute(string.char(79,119,110,101,114,85,115,101,114,73,100))
if type(_0x4094) ==string.char(110,117,109,98,101,114)and _0x4094 ~= 0 and _0x4094 ~= _0x29D5.UserId then return false end
for _, _0xFC19 in ipairs(_0xF6C0:GetPlayers()) do
if _0xFC19 ~= _0x29D5 then
local _0xAD73 = _0xFC19.Character
local _0xAD5E = _0xAD73 and _0xAD73:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
if _0xAD5E and (_0xAD5E.Position - _0x0495.Position).Magnitude < 5 then return false end
end
end
return true
end
local function _0xCF7C()
local _0xC3E3 = _0x1523()
local _0xAE39, _0x7EC4 = _0xBB1A.parts()
if not _0xC3E3 or not _0x7EC4 then return nil end
local _0xFD61 = game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101))
local _0x9BFE, _0x1F2D = nil, math.huge
for _, _0xADED in ipairs(_0xC3E3:GetChildren()) do
if _0xADED:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xFD61:HasTag(_0xADED,string.char(70,105,115,104,105,110,103,83,112,111,116)) and _0xBBCE(_0xADED, _0x7EC4) then
local _0x00A7 = (_0xADED.Position - _0x7EC4.Position).Magnitude
if _0x00A7 < _0x1F2D then _0x1F2D = _0x00A7; _0x9BFE = _0xADED end
end
end
return _0x9BFE
endlocal function _0x304C()
local _0xA08C = _0x29D5.PlayerGui:FindFirstChild(string.char(70,105,115,104,105,110,103,72,85,68))
local _0x0849 = _0xA08C and _0xA08C:FindFirstChild(string.char(70,105,103,104,116))
local _0xDD7D = _0x0849 and _0x0849:FindFirstChild(string.char(87,97,116,101,114))
local _0xFAE2 = _0xDD7D and _0xDD7D:FindFirstChild(string.char(66,97,114))
local _0x3445 = _0xDD7D and _0xDD7D:FindFirstChild(string.char(70,105,115,104))
if not _0xFAE2 or not _0x3445 then return false end
local _0x3D28 = _0xA911()
if not (_0x3D28 and type(_0x3D28.Holding) ==string.char(102,117,110,99,116,105,111,110)) then
_0xAA8C(string.char(75,111,110,116,114,111,108,32,114,101,101,108,32,40,70,105,115,104,105,110,103,83,121,115,116,101,109,46,85,73,41,32,116,105,100,97,107,32,116,101,114,115,101,100,105,97))
return false
end
local _0x0FB4, _0xC13E, _0x9C38 = false, nil, nil
_0x73F9()
_0x8950.conn = _0xC35F.RenderStepped:Connect(function()
if not _0x1429.enabled then _0x73F9(); return end
if not _0xFAE2.Parent or not _0x3445.Parent then _0x73F9(); return end
local _0xD15D = os.clock()
local _0xE0C4 = _0xFAE2.Position.Y.Offset + _0xFAE2.Size.Y.Offset / 2
local _0x8EA6 = _0xE0C4 - _0x3445.Position.Y.Offset
local _0xAD44 = 0
if _0xC13E and _0x9C38 then
_0xAD44 = math.clamp((_0x8EA6 - _0xC13E) / math.max(_0xD15D - _0x9C38, 0.01), -500, 500)
end
_0xC13E, _0x9C38 = _0x8EA6, _0xD15D
local _0x5961 = (_0x8EA6 + _0xAD44 * 0.15) > 0
if _0x5961 ~= _0x0FB4 then
_0x0FB4 = _0x5961
pcall(function()
if _0x3D28 and type(_0x3D28.Holding) ==string.char(102,117,110,99,116,105,111,110)then _0x3D28.Holding(_0x0FB4) end
end)
end
end)
return true
end
function _0x4339.step()
if not _0x1429.enabled then return false end
local _0xAE39, _0x7EC4, _0xBB8B = _0xBB1A.parts()
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then task.wait(0.5); return true end
if _0xE4EF.needsAttention() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102))
task.wait(0.5); return true
end
local _0x9F05 = _0x430A()
if not _0x9F05 then
_0xAA8C(string.char(70,105,115,104,105,110,103,83,121,115,116,101,109,32,98,101,108,117,109,32,115,105,97,112)); task.wait(1); return true
end
local _0x497B, _0xF61B = _0xBB1A.ensureShift(string.char(70,105,115,104,101,114), function() return _0x1429.enabled end)
if not _0x497B then
_0xAA8C(string.char(67,108,111,99,107,32,105,110,32,70,105,115,104,101,114,32,103,97,103,97,108,58,32).. tostring(_0xF61B)); task.wait(2); return true
end
_0x8950.working = trueif _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) == true then
_0xAA8C(string.char(77,101,110,117,116,117,112,32,115,101,115,105,32,109,97,110,99,105,110,103,32,115,101,98,101,108,117,109,110,121,97))
pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end)
local _0x0AC1 = os.clock() + 3
while _0x1429.enabled and os.clock() < _0x0AC1 do
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) ~= true then break end
task.wait(0.2)
end
endlocal _0x70C7 = _0xBB1A.parts()
if _0x70C7 and _0x70C7:GetAttribute(string.char(70,105,115,104,83,116,97,116,101)) ~= nil then
pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end)
local _0x0AC1 = os.clock() + 3
while _0x1429.enabled and os.clock() < _0x0AC1 do
local _0xAF43 = _0xBB1A.parts()
if not _0xAF43 or _0xAF43:GetAttribute(string.char(70,105,115,104,83,116,97,116,101)) == nil then break end
task.wait(0.2)
end
end_0xAA8C(string.char(77,101,110,99,97,114,105,32,116,105,116,105,107,32,109,97,110,99,105,110,103))
local _0x1332 = (_0x8950.spot and _0x8950.spot.Parent) and _0x8950.spot or _0xCF7C()
if not _0x1332 then
_0xAA8C(string.char(84,105,116,105,107,32,109,97,110,99,105,110,103,32,98,101,108,117,109,32,116,101,114,108,105,104,97,116,44,32,112,105,110,100,97,104,32,107,101,32,97,114,101,97,32,112,105,101,114))
_0xBB1A.invoke(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107),string.char(70,105,115,104,101,114))
task.wait(1.5)
_0x1332 = _0xCF7C()
end
if not _0x1332 then
_0xAA8C(string.char(84,105,100,97,107,32,97,100,97,32,116,105,116,105,107,32,109,97,110,99,105,110,103,32,98,101,98,97,115))
_0x8950.working = false
task.wait(3)
return true
end
_0x8950.spot = _0x1332_0xBB1A.safeGo(_0x1332.Position, 1200)
local _0x35F3 = os.clock() + 6
while _0x1429.enabled and os.clock() < _0x35F3 do
local _0x2997, _0x8772 = _0xBB1A.parts()
if _0x8772 and (_0x8772.Position - _0x1332.Position).Magnitude <= 8 then break end
task.wait(0.15)
endlocal _0x7B3D = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0)
pcall(function() _0x9F05:FireServer(string.char(83,116,97,114,116), _0x1332, false) end)
local _0xDA00 = os.clock() + 10
while _0x1429.enabled and os.clock() < _0xDA00 do
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) == true then break end
task.wait(0.15)
end
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) ~= true then
_0xAA8C(string.char(83,101,114,118,101,114,32,98,101,108,117,109,32,109,101,110,101,114,105,109,97,32,83,116,97,114,116))
_0x8950.working = false
task.wait(1.5)
return true
endlocal _0x25F9, _0x25C5, _0x0B15, _0xC315 = false, false, nil, false
local _0x336B = _0x9F05.OnClientEvent:Connect(function(_0xDAF7, first)
if typeof(_0xDAF7) ~=string.char(115,116,114,105,110,103)then return end
if _0xDAF7 ==string.char(66,105,116,101)and not _0x25F9 then
_0x25F9 = true
pcall(function() _0x9F05:FireServer(string.char(72,111,111,107)) end)
elseif _0xDAF7 ==string.char(70,105,103,104,116)then
_0x0B15 = os.clock()
elseif _0xDAF7 ==string.char(67,97,117,103,104,116)then
_0x25C5 = true
elseif _0xDAF7 ==string.char(76,111,115,116)then
_0xC315 = true
end
end)
_0xAA8C(string.char(67,97,115,116))
pcall(function() _0x9F05:FireServer(string.char(67,97,115,116), 0.08) end)
local _0xB5EA = os.clock() + 45
local _0xD3B5 = false
while _0x1429.enabled and os.clock() < _0xB5EA do
if _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0) > _0x7B3D then break end
if _0xC315 then break end
if _0x0B15 and not _0xD3B5 and not _0x25C5 then
_0xD3B5 = _0x304C()
if not _0xD3B5 and os.clock() - _0x0B15 > 4 then break end
end
task.wait(0.1)
end
pcall(function() _0x336B:Disconnect() end)
_0x73F9()
local _0x25E9 = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0) > _0x7B3D
_0xAA8C(_0x25E9 andstring.char(68,97,112,97,116,32,105,107,97,110)orstring.char(84,105,100,97,107,32,100,97,112,97,116,32,105,107,97,110))
pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end)
local _0xEE1C = os.clock() + 2
while _0x1429.enabled and os.clock() < _0xEE1C do
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) ~= true then break end
task.wait(0.2)
end
_0x8950.working = false
if _0x1429.delay > 0 then task.wait(_0x1429.delay) end
return true
end
function _0x4339.setEnabled(on)
_0x1429.enabled = on and true or false
if not _0x1429.enabled then
_0x73F9()
_0x8950.working = false
local _0x9F05 = _0x430A()
if _0x9F05 then pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end) end
_0xBB1A.clockOut(string.char(70,105,115,104,101,114))
_0xAA8C(string.char(65,117,116,111,32,70,105,115,104,105,110,103,32,79,70,70))
else
_0xAA8C(string.char(65,117,116,111,32,70,105,115,104,105,110,103,32,79,78))
end
end
function _0x4339.cfg() return _0x1429 end
function _0x4339.isWorking() return _0x8950.working end
endlocal _0x560F = {}
do
local _0x336B = nil
local _0xA911 = nil
local _0xBADC = false
local function _0x32B9()
local _0x25E9, _0xA08C = pcall(function()
return _0x29D5.PlayerGui:FindFirstChild(string.char(70,105,115,104,105,110,103,72,85,68))
end)
if not _0x25E9 or not _0xA08C then return nil end
local _0x0849 = _0xA08C:FindFirstChild(string.char(70,105,103,104,116))
local _0xDD7D = _0x0849 and _0x0849:FindFirstChild(string.char(87,97,116,101,114))
local _0xFAE2 = _0xDD7D and _0xDD7D:FindFirstChild(string.char(66,97,114))
local _0x3445 = _0xDD7D and _0xDD7D:FindFirstChild(string.char(70,105,115,104))
return _0xFAE2, _0x3445
end
local function _0xB744()
if _0xBADC then return _0xA911 end
_0xBADC = true
local _0x25E9, _0x94A0 = pcall(function()
local _0x5A8A = _0x7550:FindFirstChild(string.char(70,105,115,104,105,110,103,83,121,115,116,101,109))
local _0x0375 = _0x5A8A and _0x5A8A:FindFirstChild(string.char(85,73))
if not _0x0375 then return nil end
return require(_0x0375)
end)
if _0x25E9 and type(_0x94A0) ==string.char(116,97,98,108,101)then _0xA911 = _0x94A0 end
return _0xA911
end
function _0x560F.start()
if _0x336B then return end
_0x336B = _0xC35F.RenderStepped:Connect(function()
if not _0x76B3.fastReelOn then return end
local _0xFAE2, _0x3445 = _0x32B9()
if not _0xFAE2 or not _0x3445 or not _0xFAE2.Parent or not _0x3445.Parent then return end
local _0xC311 = _0xFAE2.Position.Y.Offset + _0xFAE2.Size.Y.Offset / 2
local _0xD4F1 = _0x3445.Size.Y.Offset / 2
pcall(function()
_0x3445.Position = UDim2.new(
_0x3445.Position.X.Scale, _0x3445.Position.X.Offset,
0, _0xC311 - _0xD4F1)
end)
local _0x3D28 = _0xB744()
if _0x3D28 and type(_0x3D28.Holding) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x3D28.Holding(true) end)
end
end)
end
function _0x560F.stop()
_0x76B3.fastReelOn = false
if _0x336B then
pcall(function() _0x336B:Disconnect() end)
_0x336B = nil
end
local _0x3D28 = _0xB744()
if _0x3D28 and type(_0x3D28.Holding) ==string.char(102,117,110,99,116,105,111,110)then
pcall(function() _0x3D28.Holding(false) end)
end
end
endlocal _0x1E50 = {}
do
local _0xFD3A = {
_0x1F41 = false,fastReel = true,
}
local _0x8950 = { _0x2DF5 = false, _0x1332 = nil }
local function _0xAA8C(_0xADED)
_0x1E50.status = _0xADED
_0x3F6C(string.char(73,78,83,84,70,73,83,72), _0xADED)
if _0x1E50.onStatus then pcall(_0x1E50.onStatus, _0xADED) end
end
_0x1E50.status =string.char(83,105,97,112)local function _0x430A()
return _0xBB1A.remote({string.char(70,105,115,104,105,110,103,83,121,115,116,101,109)},string.char(69,118,101,110,116))
end
local function _0xCF7C()
local _0xC3E3 = workspace:FindFirstChild(string.char(70,105,115,104,105,110,103,83,112,111,116,115))
local _0xAE39, _0x7EC4 = _0xBB1A.parts()
if not _0xC3E3 or not _0x7EC4 then return nil end
local _0xFD61 = game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101))
local _0x9BFE, _0x1F2D = nil, math.huge
for _, _0xADED in ipairs(_0xC3E3:GetChildren()) do
if _0xADED:IsA(string.char(66,97,115,101,80,97,114,116)) and _0xFD61:HasTag(_0xADED,string.char(70,105,115,104,105,110,103,83,112,111,116)) then
local _0x4094 = _0xADED:GetAttribute(string.char(79,119,110,101,114,85,115,101,114,73,100))
local _0xF37C = (type(_0x4094) ~=string.char(110,117,109,98,101,114)or _0x4094 == 0 or _0x4094 == _0x29D5.UserId)
if _0xF37C then
local _0x00A7 = (_0xADED.Position - _0x7EC4.Position).Magnitude
if _0x00A7 < _0x1F2D then _0x1F2D = _0x00A7; _0x9BFE = _0xADED end
end
end
end
return _0x9BFE
endfunction _0x1E50.step()
if not _0xFD3A.enabled then return false end
local _0xAE39, _0x7EC4, _0xBB8B = _0xBB1A.parts()
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then task.wait(0.5); return true end
if _0xE4EF.needsAttention() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102)); task.wait(0.5); return true
end
local _0x9F05 = _0x430A()
if not _0x9F05 then _0xAA8C(string.char(70,105,115,104,105,110,103,83,121,115,116,101,109,32,98,101,108,117,109,32,115,105,97,112)); task.wait(1); return true end
local _0x497B, _0xF61B = _0xBB1A.ensureShift(string.char(70,105,115,104,101,114), function() return _0xFD3A.enabled end)
if not _0x497B then
_0xAA8C(string.char(67,108,111,99,107,32,105,110,32,70,105,115,104,101,114,32,103,97,103,97,108,58,32).. tostring(_0xF61B)); task.wait(2); return true
end
_0x8950.working = truelocal _0xBB1B = (_0x4339.cfg() and _0x4339.cfg().delay or 0)
local _0xD77F = math.max(0.05, _0xBB1B * 0.5)
local _0xABB2 = 2.0
local _0x1332 = (_0x8950.spot and _0x8950.spot.Parent) and _0x8950.spot or _0xCF7C()
if not _0x1332 then
_0xBB1A.invoke(string.char(84,101,108,101,112,111,114,116,84,111,87,111,114,107),string.char(70,105,115,104,101,114))
task.wait(1.2)
_0x1332 = _0xCF7C()
end
if not _0x1332 then
_0xAA8C(string.char(84,105,100,97,107,32,97,100,97,32,116,105,116,105,107,32,109,97,110,99,105,110,103)); _0x8950.working = false; task.wait(2); return true
end
_0x8950.spot = _0x1332
_0xBB1A.safeGo(_0x1332.Position, 1200)if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) == true then
pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end)
task.wait(0.4)
end
local _0x7B3D = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0)local _0x25F9, _0x25C5 = false, false
local _0x336B = _0x9F05.OnClientEvent:Connect(function(_0xDAF7)
if typeof(_0xDAF7) ~=string.char(115,116,114,105,110,103)then return end
if _0xDAF7 ==string.char(66,105,116,101)and not _0x25F9 then
_0x25F9 = true
pcall(function() _0x9F05:FireServer(string.char(72,111,111,107)) end)
elseif _0xDAF7 ==string.char(70,105,103,104,116)thenif _0xFD3A.fastReel then
_0x76B3.fastReelOn = true
_0x560F.start()
end
elseif _0xDAF7 ==string.char(67,97,117,103,104,116)then
_0x25C5 = true
end
end)
pcall(function() _0x9F05:FireServer(string.char(83,116,97,114,116), _0x1332, false) end)
local _0xF6BC = os.clock() + 5
while _0xFD3A.enabled and os.clock() < _0xF6BC do
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) == true then break end
task.wait(0.1)
end
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) == true then
pcall(function() _0x9F05:FireServer(string.char(67,97,115,116), 0.08) end)
_0xAA8C(string.char(73,110,115,116,97,110,116,32,99,97,115,116))local _0x95C1 = os.clock() + 8
while _0xFD3A.enabled and os.clock() < _0x95C1 do
if _0x25F9 then break end
local _0x9D86 = _0xBB1A.parts()
local _0x967F = _0x9D86 and _0x9D86:GetAttribute(string.char(70,105,115,104,83,116,97,116,101))
if _0x967F ==string.char(66,105,116,101)or _0x967F ==string.char(70,105,103,104,116)then
_0x25F9 = true
pcall(function() _0x9F05:FireServer(string.char(72,111,111,107)) end)
break
end
task.wait(0.03)
endlocal _0x0AC1 = os.clock() + 20
while _0xFD3A.enabled and os.clock() < _0x0AC1 do
if _0x25C5 or _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0) > _0x7B3D then break end
task.wait(0.05)
end
end
pcall(function() _0x336B:Disconnect() end)
_0x560F.stop()
local _0x12F6 = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116,84,97,115,107,115), 0) > _0x7B3D
_0xAA8C(_0x12F6 andstring.char(73,107,97,110,32,100,97,112,97,116,32,40,105,110,115,116,97,110,116,41)orstring.char(71,97,103,97,108,44,32,117,108,97,110,103,105))if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) ~= true then
pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end)
local _0xEE1C = os.clock() + 1.2
while _0xFD3A.enabled and os.clock() < _0xEE1C do
if _0x29D5:GetAttribute(string.char(70,105,115,104,105,110,103,65,99,116,105,118,101)) ~= true then break end
task.wait(0.1)
end
task.wait(0.2)
pcall(function() _0x9F05:FireServer(string.char(83,116,97,114,116), _0x1332, false) end)
task.wait(0.35)
end
if _0xBB1B > 0 then task.wait(_0xBB1B * 0.5) end
_0x8950.working = false
return true
end
function _0x1E50.setEnabled(on)
_0xFD3A.enabled = on and true or false
if not _0xFD3A.enabled then
_0x8950.working = false
local _0x9F05 = _0x430A()
if _0x9F05 then pcall(function() _0x9F05:FireServer(string.char(83,116,111,112)) end) end
_0xAA8C(string.char(73,110,115,116,97,110,116,32,70,105,115,104,105,110,103,32,79,70,70))
else
_0xAA8C(string.char(73,110,115,116,97,110,116,32,70,105,115,104,105,110,103,32,79,78))
end
end
function _0x1E50.cfg() return _0xFD3A end
function _0x1E50.isWorking() return _0x8950.working end
endlocal _0xF23A = {}
do
local _0x9260 = {
_0x1F41 = false,
autoSell = true,
fillAll = false,
delay = 0,
}
local _0x8950 = { _0x2DF5 = false, _0x8799 = nil, _0xC507 = 0, unstuck = 0 }
local function _0xAA8C(_0xADED)
_0xF23A.status = _0xADED
_0x3F6C(string.char(80,65,73,78,84), _0xADED)
if _0xF23A.onStatus then pcall(_0xF23A.onStatus, _0xADED) end
end
_0xF23A.status =string.char(83,105,97,112)local function _0xEBBE()
return _0xBB1A.remote({string.char(80,97,105,110,116,105,110,103,83,121,115,116,101,109),string.char(82,101,109,111,116,101,115)},string.char(82,101,113,117,101,115,116))
end
local function _0xCF4D(_0x0C02)
if not (_0x0C02 and _0x0C02:IsA(string.char(77,111,100,101,108))) then return false end
local _0x040E = tostring(_0x0C02:GetAttribute(string.char(73,116,101,109,73,100)) or"")
if _0x040E ==string.char(84,84,95,69,97,115,101,108)then return false end
return string.sub(_0x040E, 1, 10) ==string.char(83,107,105,108,108,69,97,115,101,108)end
local function _0xC941()
local _0x6725 = workspace:FindFirstChild(string.char(80,108,97,121,101,114,66,117,105,108,100,115))
return _0x6725 and _0x6725:FindFirstChild(string.char(80,108,97,121,101,114,95).. tostring(_0x29D5.UserId))
end
local function _0xC580()
local _0xCC7C = _0x7550:FindFirstChild(string.char(76,105,102,101,83,121,115,116,101,109))
local _0x4CED = _0xCC7C and (_0xCC7C:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))
or (_0xCC7C:FindFirstChild(string.char(82,101,109,111,116,101,115)) and _0xCC7C.Remotes:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))))
if not _0x4CED then return false end
pcall(function()
if _0x4CED:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then _0x4CED:InvokeServer() else _0x4CED:FireServer() end
end)
local _0x0AC1 = os.clock() + 8
while os.clock() < _0x0AC1 do
if #_0xF23A.findEasels() > 0 then return true end
task.wait(0.3)
end
return #_0xF23A.findEasels() > 0
end
function _0xF23A.findEasels()
local _0xDA14 = _0xC941()
if not _0xDA14 then return {} end
local _0xAABA = {}
local _0x9903 = {}for _, _0x0C02 in ipairs(_0xDA14:GetDescendants()) do
if _0x0C02:IsA(string.char(77,111,100,101,108)) and not _0x9903[_0x0C02] and _0xCF4D(_0x0C02) then
_0x9903[_0x0C02] = true
_0xAABA[#_0xAABA + 1] = _0x0C02
end
end
if #_0xAABA == 0 then
local _0xFD61 = game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101))
for _, _0x0C02 in ipairs(_0xAABA) do _0x9903[_0x0C02] = true end
for _, _0x114B in ipairs(_0xFD61:GetTagged(string.char(80,97,105,110,116,105,110,103,69,97,115,101,108))) do
if not _0x9903[_0x114B] and _0x114B:IsDescendantOf(_0xDA14) and _0xCF4D(_0x114B) then
_0x9903[_0x114B] = true
_0xAABA[#_0xAABA + 1] = _0x114B
end
end
end
return _0xAABA
endfunction _0xF23A.summary()
local _0x292B = _0xF23A.findEasels()
if #_0x292B == 0 then returnstring.char(69,97,115,101,108,115,58,32,48,32,40,112,101,114,103,105,32,107,101,32,108,111,116,32,114,117,109,97,104,41)end
local _0x6B05, _0xFEDE, _0x0E4F, _0xE221 = 0, 0, 0, 0
for _, _0x114B in ipairs(_0x292B) do
local _0x7DBB = _0x114B:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115))
if type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB >= 1 then
_0x6B05 = _0x6B05 + 1
_0xE221 = _0xE221 + math.floor(_0xBB1A.num(_0x114B:GetAttribute(string.char(69,97,115,101,108,86,97,108,117,101)), 0))
elseif type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB > 0 then
_0xFEDE = _0xFEDE + 1
else
_0x0E4F = _0x0E4F + 1
end
end
local _0x90F7 = { string.format(string.char(69,97,115,101,108,115,58,32,37,100,47,37,100,32,102,105,108,108,101,100), _0x6B05, _0x6B05 + _0xFEDE + _0x0E4F) }
if _0xFEDE > 0 then _0x90F7[#_0x90F7 + 1] = _0xFEDE ..string.char(32,105,110,32,112,114,111,103,114,101,115,115)end
_0x90F7[#_0x90F7 + 1] =string.char(36).. _0xE221 ..string.char(32,114,101,97,100,121)return table.concat(_0x90F7,string.char(32,124,32))
end
local function _0x86F1()
local _0x6B05, _0xFEDE, _0x0E4F = {}, {}, {}
for _, _0x114B in ipairs(_0xF23A.findEasels()) do
local _0x7DBB = _0x114B:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115))
if type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB >= 1 then _0x6B05[#_0x6B05 + 1] = _0x114B
elseif type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB > 0 then _0xFEDE[#_0xFEDE + 1] = _0x114B
else _0x0E4F[#_0x0E4F + 1] = _0x114B end
end
return _0x6B05, _0xFEDE, _0x0E4F
end
local function _0x7E98(easel)
local _0x25E9, _0x7109 = pcall(function() return easel:GetPivot() end)
if not _0x25E9 or typeof(_0x7109) ~=string.char(67,70,114,97,109,101)then return nil end
local _0xD61B = Vector3.new(_0x7109.LookVector.X, 0, _0x7109.LookVector.Z)
_0xD61B = _0xD61B.Magnitude > 0.01 and _0xD61B.Unit or Vector3.new(0, 0, -1)
local _0xD58B = Vector3.new(_0x7109.RightVector.X, 0, _0x7109.RightVector.Z)
_0xD58B = _0xD58B.Magnitude > 0.01 and _0xD58B.Unit or Vector3.new(1, 0, 0)
local _0xB1E1 = Vector3.new(
_0x7109.Position.X + _0xD61B.X * 1.85 + _0xD58B.X * 0.45,
_0x7109.Position.Y + 2.5,
_0x7109.Position.Z + _0xD61B.Z * 1.85 + _0xD58B.Z * 0.45)
return CFrame.lookAt(_0xB1E1, Vector3.new(_0x7109.Position.X, _0xB1E1.Y, _0x7109.Position.Z))
endfunction _0xF23A.sellAllFinished()
local _0x347F = _0xEBBE()
if not _0x347F then return 0 end
local _0x6B05 = select(1, _0x86F1())
if #_0x6B05 == 0 then return 0 end
local _0x9232 = _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), 0)
for _, _0x114B in ipairs(_0x6B05) do
pcall(function() _0x347F:FireServer(_0x114B,string.char(83,101,108,108)) end)
end
local _0x0AC1 = os.clock() + 3
while os.clock() < _0x0AC1 do
local _0x66B7 = 0
for _, _0x114B in ipairs(_0x6B05) do
if _0x114B.Parent and _0xBB1A.num(_0x114B:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115)), 0) >= 1 then
_0x66B7 = _0x66B7 + 1
end
end
if _0x66B7 == 0 then break end
task.wait(0.1)
end
local _0x78CD = _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), _0x9232)
local _0x8C75 = math.max(0, _0x78CD - _0x9232)
_0xAA8C(string.format(string.char(74,117,97,108,32,37,100,32,108,117,107,105,115,97,110,32,40,43,36,37,100,41), #_0x6B05, _0x8C75))
return #_0x6B05, _0x8C75
end
function _0xF23A.step()
if not _0x9260.enabled then return false end
local _0x347F = _0xEBBE()
if not _0x347F then
_0xAA8C(string.char(80,97,105,110,116,105,110,103,83,121,115,116,101,109,32,98,101,108,117,109,32,115,105,97,112)); task.wait(1); return true
end
local _0xAE39, _0x7EC4, _0xBB8B = _0xBB1A.parts()
if not _0x7EC4 or not _0xBB8B or _0xBB8B.Health <= 0 then task.wait(0.5); return true end
if _0xE4EF.needsAttention() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102)); task.wait(0.5); return true
endlocal _0x4AD0 = _0xBB1A.attr(string.char(74,111,98,83,104,105,102,116), nil)
if _0x4AD0 and _0x4AD0 ~=""then
_0xBB1A.clockOut()
task.wait(0.6)
end
local _0x292B = _0xF23A.findEasels()
if #_0x292B == 0 then
if not _0xC580() then
_0xAA8C(string.char(84,105,100,97,107,32,97,100,97,32,101,97,115,101,108,32,100,105,32,108,111,116,32,114,117,109,97,104))
task.wait(2)
return true
end
end
_0x8950.working = true
local _0x6B05, _0xFEDE, _0x0E4F = _0x86F1()local _0xFE6E
for _, _0x114B in ipairs(_0x292B) do
if _0x114B:GetAttribute(string.char(69,97,115,101,108,80,97,105,110,116,101,114)) == _0x29D5.UserId then
local _0x7DBB = _0x114B:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115))
if not (type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB >= 1) then _0xFE6E = _0x114B; break end
end
end
if not _0xFE6E and not _0x9260.fillAll and _0x9260.autoSell and #_0x6B05 > 0 then
_0xFE6E = _0x6B05[1]
end
if not _0xFE6E and #_0xFEDE > 0 then _0xFE6E = _0xFEDE[1] end
if not _0xFE6E and #_0x0E4F > 0 then _0xFE6E = _0x0E4F[1] end
if not _0xFE6E then
if _0x9260.autoSell then_0xF23A.sellAllFinished()
else
_0xAA8C(string.format(string.char(83,101,109,117,97,32,101,97,115,101,108,32,112,101,110,117,104,32,40,37,100,41,32,45,32,105,115,105,32,65,117,116,111,32,83,101,108,108,32,117,110,116,117,107,32,109,101,110,106,117,97,108), #_0x6B05))
end
_0x8950.working = false
task.wait(0.8)
return true
end
local _0x7109 = _0x7E98(_0xFE6E)
if not _0x7109 then _0x8950.working = false; task.wait(0.3); return true endlocal _0x8689 = _0xFE6E:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115))
if not _0x9260.fillAll and type(_0x8689) ==string.char(110,117,109,98,101,114)and _0x8689 >= 1 then
if _0x9260.autoSell then
_0xBB1A.safeGo(_0x7109.Position, 400)
local _0x9232 = _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), 0)
pcall(function() _0x347F:FireServer(_0xFE6E,string.char(83,101,108,108)) end)
local _0x0AC1 = os.clock() + 3
while os.clock() < _0x0AC1 do
if _0xFE6E:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115)) == nil
or _0xBB1A.num(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)), 0) > _0x9232 then break end
task.wait(0.08)
end
_0xAA8C(string.char(76,117,107,105,115,97,110,32,116,101,114,106,117,97,108))
else
_0xAA8C(string.char(76,117,107,105,115,97,110,32,115,101,108,101,115,97,105,32,40,65,117,116,111,32,83,101,108,108,32,79,70,70,41))
task.wait(0.8)
end
_0x8950.working = false
return true
end_0xBB1A.safeGo(_0x7109.Position, 400)
pcall(function() _0x347F:FireServer(_0xFE6E,string.char(80,97,105,110,116)) end)
_0xAA8C(string.char(77,117,108,97,105,32,109,101,108,117,107,105,115))
local _0x8799, _0xC507 = _0x8689, os.clock()
local _0x0AC1 = os.clock() + 60
while _0x9260.enabled and os.clock() < _0x0AC1 do
if _0xE4EF.needsAttention() then break end
local _0x7DBB = _0xFE6E:GetAttribute(string.char(69,97,115,101,108,80,114,111,103,114,101,115,115))
if type(_0x7DBB) ==string.char(110,117,109,98,101,114)and _0x7DBB >= 1 then break end
if type(_0x7DBB) ==string.char(110,117,109,98,101,114)and (_0x8799 == nil or _0x7DBB > _0x8799) then
_0x8799, _0xC507 = _0x7DBB, os.clock()
_0xAA8C(string.format(string.char(77,101,108,117,107,105,115,32,40,37,100,37,37,41), math.floor(_0x7DBB * 100 + 0.5)))
elseif os.clock() - _0xC507 > 8 then_0x8950.unstuck = _0x8950.unstuck + 1
_0xBB1A.safeGo(_0x7109.Position, 400)
pcall(function() _0x347F:FireServer(_0xFE6E,string.char(80,97,105,110,116)) end)
_0xC507 = os.clock()
if _0x8950.unstuck >= 3 then
_0x8950.unstuck = 0
_0xC580()
end
end
task.wait(0.1)
end
_0x8950.working = false
if _0x9260.delay > 0 then task.wait(_0x9260.delay) end
return true
end
function _0xF23A.setEnabled(on)
_0x9260.enabled = on and true or false
if not _0x9260.enabled then
_0x8950.working = false
_0xAA8C(string.char(65,117,116,111,32,80,97,105,110,116,32,79,70,70))
else
_0xAA8C(string.char(65,117,116,111,32,80,97,105,110,116,32,79,78))
end
end
function _0xF23A.cfg() return _0x9260 end
function _0xF23A.isWorking() return _0x8950.working end
endlocal _0xF44A = {}
do
local _0x9F06 = {
_0x1F41 = false,
_0x0EF9 = {},targetLevel = 10,
}
local _0x8DEA = {string.char(67,111,111,107,105,110,103),string.char(67,104,97,114,105,115,109,97),string.char(70,105,116,110,101,115,115),string.char(76,111,103,105,99),string.char(77,117,115,105,99),string.char(80,97,105,110,116,105,110,103)}
local _0xDD4E = {string.char(67,104,97,116),string.char(74,111,107,101),string.char(67,111,109,112,108,105,109,101,110,116),string.char(72,111,98,98,105,101,115),string.char(72,111,119,65,114,101,89,111,117),string.char(72,101,108,108,111)}
local _0x8950 = {
_0x2DF5 = false,
cooldown = {},talkCooldown = {},lotCache = nil,
lotAt = 0,
_0x4DB0 = {},}
local _0x568E = nil
local function _0xAA8C(_0xADED)
_0xF44A.status = _0xADED
_0x3F6C(string.char(83,75,73,76,76,83), _0xADED)
if _0xF44A.onStatus then pcall(_0xF44A.onStatus, _0xADED) end
end
_0xF44A.status =string.char(83,105,97,112)local function _0x272B()
return _0x29D5.Character
end
local function _0xD5E3()
local _0xAE39 = _0x272B()
return _0xAE39 and _0xAE39:FindFirstChild(string.char(72,117,109,97,110,111,105,100,82,111,111,116,80,97,114,116))
end
local function _0xE9F0()
if _0x568E then return _0x568E end
local _0x6CE8 = _0x7550:FindFirstChild(string.char(83,107,105,108,108,83,121,115,116,101,109))
local _0x9DDD = _0x6CE8 and _0x6CE8:FindFirstChild(string.char(83,107,105,108,108,67,111,110,102,105,103))
if not _0x9DDD then return nil end
local _0x25E9, _0x94A0 = pcall(require, _0x9DDD)
if _0x25E9 and type(_0x94A0) ==string.char(116,97,98,108,101)then _0x568E = _0x94A0; return _0x94A0 end
return nil
end
function _0xF44A.skillInfo(_0xDAF7)
local _0x5B71 = tonumber(_0x29D5:GetAttribute(string.char(83,107,105,108,108,76,101,118,101,108,95).. _0xDAF7)) or 1
local _0x3FBE = tonumber(_0x29D5:GetAttribute(string.char(83,107,105,108,108,88,80,95).. _0xDAF7)) or 0
local _0xB6A7 = 100
local _0x9DDD = _0xE9F0()
if _0x9DDD and type(_0x9DDD.XPToNext) ==string.char(102,117,110,99,116,105,111,110)then
local _0x25E9, _0x5006 = pcall(_0x9DDD.XPToNext, math.floor(_0x5B71))
if _0x25E9 and tonumber(_0x5006) and tonumber(_0x5006) > 0 then _0xB6A7 = tonumber(_0x5006) end
end
return math.floor(_0x5B71), _0x3FBE, _0xB6A7
end
function _0xF44A.gainedOf(_0xDAF7) return _0x8950.gained[_0xDAF7] or 0 end
local function _0xCDC2(_0x6DA7)
local _0x5816 = _0x8950.cooldown[_0x6DA7]
return _0x5816 ~= nil and os.clock() < _0x5816
end
local function _0xB7B8(_0x6DA7, sec)
_0x8950.cooldown[_0x6DA7] = os.clock() + (sec or 45)
end
local function _0x2516()
local _0xD15D = os.clock()
for _0x83BF, _0xF8DB in pairs(_0x8950.cooldown) do
if _0xD15D >= _0xF8DB then _0x8950.cooldown[_0x83BF] = nil end
end
for _0x83BF, _0xF8DB in pairs(_0x8950.talkCooldown) do
if _0xD15D >= _0xF8DB then _0x8950.talkCooldown[_0x83BF] = nil end
end
endlocal function _0x90C0(_0xB1E1, reach)
local _0x7EC4 = _0xD5E3()
if not _0x7EC4 then return false end
pcall(function() _0x29D5:RequestStreamAroundAsync(_0xB1E1) end)
task.wait(0.15)
pcall(function()
_0x7EC4.CFrame = CFrame.new(_0xB1E1 + Vector3.new(0, 3, (reach or 4)))
end)
task.wait(0.3)
return true
endlocal function _0x978C()
local _0x6725 = workspace:FindFirstChild(string.char(80,108,97,121,101,114,66,117,105,108,100,115))
if not _0x6725 then return nil end
return _0x6725:FindFirstChild(string.char(80,108,97,121,101,114,95).. tostring(_0x29D5.UserId))
end
local function _0xC580()
local _0xCC7C = _0x7550:FindFirstChild(string.char(76,105,102,101,83,121,115,116,101,109))
if not _0xCC7C then return false end
local _0x4CED = _0xCC7C:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))
if not _0x4CED then
local _0xD30B = _0xCC7C:FindFirstChild(string.char(82,101,109,111,116,101,115))
_0x4CED = _0xD30B and _0xD30B:FindFirstChild(string.char(82,101,116,117,114,110,84,111,67,108,97,105,109,101,100,76,111,116))
end
if not _0x4CED then return false end
pcall(function()
if _0x4CED:IsA(string.char(82,101,109,111,116,101,70,117,110,99,116,105,111,110)) then
_0x4CED:InvokeServer()
else
_0x4CED:FireServer()
end
end)
local _0x0AC1 = os.clock() + 8
while os.clock() < _0x0AC1 do
if _0x978C() then return true end
task.wait(0.4)
end
return _0x978C() ~= nil
end
local function _0xF647(force)
if not force and _0x8950.lotCache and os.clock() - _0x8950.lotAt < 60 then
return _0x8950.lotCache
end
local _0xDA14 = _0x978C()
if not _0xDA14 then return nil end
local _0xAABA = {
cook = {}, gym = {}, music = {}, paint = {},
comp = {}, book = {}, _0x445B = nil, _0xF8C9 = {},
}local _0xAB2F = {}
for _, _0x00A7 in ipairs(_0xDA14:GetDescendants()) do
if _0x00A7:IsA(string.char(77,111,100,101,108)) then
local _0x7253, _0x7DBB = pcall(function() return _0x00A7:GetPivot().Position end)
if _0x7253 and _0x7DBB then
_0xAB2F[#_0xAB2F + 1] = { obj = _0x00A7, _0xB1E1 = _0x7DBB,
_0x6DA7 = tostring(_0x00A7:GetAttribute(string.char(73,116,101,109,73,100)) or _0x00A7.Name):lower(),
_0xD595 = string.lower(_0x00A7.Name) }
end
end
endfor _, _0x0C02 in ipairs(_0xAB2F) do
local _0x6DA7 = _0x0C02.key
if _0x6DA7:find(string.char(99,104,97,105,114), 1, true) or _0x6DA7:find(string.char(115,116,111,111,108), 1, true)
or _0x6DA7:find(string.char(115,101,97,116), 1, true) then
_0xAABA.seats[#_0xAABA.seats + 1] = _0x0C02.pos
end
end
for _, _0x0C02 in ipairs(_0xAB2F) do
local _0x6DA7, _0xD595, _0x00A7, _0xB1E1 = _0x0C02.key, _0x0C02.nm, _0x0C02.obj, _0x0C02.pos
local _0x040E = tostring(_0x00A7)
if _0x00A7:GetAttribute(string.char(66,117,105,108,100,73,100))
and (_0x00A7:GetAttribute(string.char(70,117,110,99,116,105,111,110,97,108,82,101,102,114,105,103,101,114,97,116,111,114)) == true
or _0xD595:find(string.char(102,114,105,100,103,101), 1, true)) then
if not _0xAABA.fridge then
_0xAABA.fridge = { _0x040E = tostring(_0x00A7:GetAttribute(string.char(66,117,105,108,100,73,100))),
_0xB1E1 = _0xB1E1, model = _0x00A7 }
end
end
if _0x6DA7:find(string.char(102,114,105,100,103,101), 1, true) or _0x6DA7:find(string.char(114,97,110,103,101), 1, true)
or _0x6DA7:find(string.char(115,116,111,118,101), 1, true) or _0x6DA7:find(string.char(111,118,101,110), 1, true) then
_0xAABA.cook[#_0xAABA.cook + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
elseif _0x6DA7:find(string.char(103,121,109), 1, true) then
_0xAABA.gym[#_0xAABA.gym + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
elseif _0x6DA7:find(string.char(103,117,105,116,97,114), 1, true) or _0x6DA7:find(string.char(112,105,97,110,111), 1, true)
or _0x6DA7:find(string.char(109,117,115,105,99), 1, true) or _0x6DA7:find(string.char(100,114,117,109), 1, true)
or _0x6DA7:find(string.char(118,105,111,108,105,110), 1, true)
or _0x00A7:GetAttribute(string.char(77,117,115,105,99,80,114,111,112)) == true then
_0xAABA.music[#_0xAABA.music + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
elseif _0x6DA7:find(string.char(101,97,115,101,108), 1, true) then
_0xAABA.paint[#_0xAABA.paint + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
elseif _0x6DA7:find(string.char(99,111,109,112,117,116,101,114), 1, true) thenfor _, sp in ipairs(_0xAABA.seats) do
if (sp - _0xB1E1).Magnitude <= 8 then
_0xAABA.comp[#_0xAABA.comp + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
break
end
end
elseif _0x6DA7:find(string.char(98,111,111,107,99,97,115,101), 1, true) or _0x6DA7:find(string.char(98,111,111,107,115,104,101,108,102), 1, true) then
_0xAABA.book[#_0xAABA.book + 1] = { model = _0x00A7, _0xB1E1 = _0xB1E1, _0x040E = _0x040E }
end
end
_0x8950.lotCache = _0xAABA
_0x8950.lotAt = os.clock()
return _0xAABA
endlocal _0xEC82 = game:GetService(string.char(67,111,108,108,101,99,116,105,111,110,83,101,114,118,105,99,101))
local function _0x3646(prefixes)
local _0xAABA = {}
for _, _0x0C02 in ipairs(_0xEC82:GetTagged(string.char(80,117,98,108,105,99,66,117,105,108,100))) do
if _0x0C02:IsA(string.char(77,111,100,101,108)) then
local _0x6DA7 = tostring(_0x0C02:GetAttribute(string.char(73,116,101,109,73,100)) or _0x0C02.Name):lower()
for _, _0x7DBB in ipairs(prefixes) do
if _0x6DA7:find(_0x7DBB, 1, true) then
local _0x25E9, _0xB1E1 = pcall(function() return _0x0C02:GetPivot().Position end)
if _0x25E9 and _0xB1E1 then
_0xAABA[#_0xAABA + 1] = { model = _0x0C02, _0xB1E1 = _0xB1E1, _0x040E = _0x0C02.Name }
end
break
end
end
end
end
local _0x7EC4 = _0xD5E3()
if _0x7EC4 and #_0xAABA > 1 then
table.sort(_0xAABA, function(_0x8DAB, _0xEBF1)
return (_0x8DAB.pos - _0x7EC4.Position).Magnitude < (_0xEBF1.pos - _0x7EC4.Position).Magnitude
end)
end
return _0xAABA
endlocal function _0x27FF(_0x5ACB, level)
local _0x3F9C = _0xF647(false)
local _0x292B = {}
local _0xFEDD = level >= 7 and 3 or (level >= 4 and 2 or 1)
local function _0xF833(_0x7DB5, _0x4A4D, _0x16A2)
for _, _0xE106 in ipairs(_0x7DB5 or {}) do
local _0xADED = { _0x4A4D = _0x4A4D, model = _0xE106.model, _0xB1E1 = _0xE106.pos }
if _0x16A2 then
for _0x83BF, _0xF8DB in pairs(_0x16A2) do _0xADED[_0x83BF] = _0xF8DB end
end
_0xADED.key = _0x4A4D ..string.char(58).. tostring(_0xE106.id)
_0x292B[#_0x292B + 1] = _0xADED
end
end
local _0x67A9 = ({
Fitness =string.char(82,101,115,101,97,114,99,104,70,105,116,110,101,115,115), Logic =string.char(80,114,111,103,114,97,109),
Music =string.char(82,101,115,101,97,114,99,104,77,117,115,105,99), Painting =string.char(82,101,115,101,97,114,99,104,80,97,105,110,116,105,110,103),
Cooking =string.char(82,101,115,101,97,114,99,104,67,111,111,107,105,110,103),
})[_0x5ACB]
if _0x5ACB ==string.char(70,105,116,110,101,115,115)then
_0xF833(_0x3F9C and _0x3F9C.gym,string.char(103,121,109))
_0xF833(_0x3646({string.char(121,111,103,97,109,97,116),string.char(103,121,109)}),string.char(103,121,109))
if #_0x292B == 0 then_0x292B[#_0x292B + 1] = { _0x4A4D =string.char(103,121,109), _0xB1E1 = Vector3.new(897, 351, 2942),
_0x6DA7 =string.char(103,121,109,58,112,108,97,122,97)}
end
elseif _0x5ACB ==string.char(67,104,97,114,105,115,109,97)then
_0x292B[#_0x292B + 1] = { _0x4A4D =string.char(116,97,108,107), _0x6DA7 =string.char(116,97,108,107,58,116,111,119,110)}
elseif _0x5ACB ==string.char(76,111,103,105,99)then
_0xF833(_0x3F9C and _0x3F9C.comp,string.char(99,111,109,112,117,116,101,114), { _0x67A9 = _0x67A9 })
elseif _0x5ACB ==string.char(77,117,115,105,99)then
_0xF833(_0x3F9C and _0x3F9C.music,string.char(109,117,115,105,99))
_0xF833(_0x3646({string.char(109,117,115,105,99),string.char(112,105,97,110,111),string.char(103,117,105,116,97,114),string.char(100,114,117,109)}),string.char(109,117,115,105,99))
elseif _0x5ACB ==string.char(80,97,105,110,116,105,110,103)then
_0xF833(_0x3F9C and _0x3F9C.paint,string.char(112,97,105,110,116))
_0xF833(_0x3646({string.char(101,97,115,101,108)}),string.char(112,97,105,110,116))
elseif _0x5ACB ==string.char(67,111,111,107,105,110,103)then
local _0x445B = _0x3F9C and _0x3F9C.fridge
if _0x445B then
_0x292B[#_0x292B + 1] = { _0x4A4D =string.char(99,111,111,107), _0xB1E1 = _0x445B.pos,
_0x6DA7 =string.char(99,111,111,107,58).. tostring(_0x445B.id) }
end
endif _0x67A9 and _0x3F9C then
for _, _0xE106 in ipairs(_0x3F9C.book or {}) do
_0x292B[#_0x292B + 1] = {
_0x4A4D =string.char(114,101,97,100), bookId = _0x5ACB ..string.char(95).. tostring(_0xFEDD),
model = _0xE106.model, _0xB1E1 = _0xE106.pos,
_0x6DA7 =string.char(114,101,97,100,58).. _0x5ACB ..string.char(58).. tostring(_0xE106.id),
}
end
end
return _0x292B
end
local function _0x048B(_0x5ACB, level)
for _, _0xADED in ipairs(_0x27FF(_0x5ACB, level)) do
if not _0xCDC2(_0xADED.key) then return _0xADED end
end
return nil
endlocal function _0xBACA(sys)
local _0x413A = _0x7550:FindFirstChild(sys)
local _0xD30B = _0x413A and _0x413A:FindFirstChild(string.char(82,101,109,111,116,101,115))
return _0xD30B and _0xD30B:FindFirstChild(string.char(82,101,113,117,101,115,116)) or nil
end
local function _0xC61A(_0xDAF7)
local _0xCC7C = _0x7550:FindFirstChild(string.char(76,105,102,101,83,121,115,116,101,109))
local _0xD30B = _0xCC7C and _0xCC7C:FindFirstChild(string.char(82,101,109,111,116,101,115))
return _0xD30B and _0xD30B:FindFirstChild(_0xDAF7) or nil
endlocal function _0x2457(_0x230B, _0x5ACB)
if _0x230B.kind ==string.char(103,121,109)then
local _0x5EC9 = _0xBACA(string.char(71,121,109,83,121,115,116,101,109))
if not _0x5EC9 then return false end
_0x5EC9:FireServer(_0x230B.model,string.char(85,115,101))
return true
elseif _0x230B.kind ==string.char(109,117,115,105,99)then
local _0x5EC9 = _0xBACA(string.char(77,117,115,105,99,83,121,115,116,101,109))
if not _0x5EC9 then return false end
_0x5EC9:FireServer(_0x230B.model,string.char(80,108,97,121))
return true
elseif _0x230B.kind ==string.char(112,97,105,110,116)then
local _0x5EC9 = _0xBACA(string.char(80,97,105,110,116,105,110,103,83,121,115,116,101,109))
if not _0x5EC9 then return false end
_0x5EC9:FireServer(_0x230B.model,string.char(80,97,105,110,116))
return true
elseif _0x230B.kind ==string.char(99,111,109,112,117,116,101,114)then
local _0x5EC9 = _0xBACA(string.char(67,111,109,112,117,116,101,114,83,121,115,116,101,109))
if not _0x5EC9 then return false end
_0x5EC9:FireServer(_0x230B.model,string.char(85,115,101), _0x230B.activity orstring.char(80,114,111,103,114,97,109))
return true
elseif _0x230B.kind ==string.char(114,101,97,100)then
local _0x5EC9 = _0xBACA(string.char(82,101,97,100,105,110,103,83,121,115,116,101,109))
if not _0x5EC9 then return false end
_0x5EC9:FireServer(_0x230B.model,string.char(82,101,97,100), _0x230B.bookId)
return true
end
return false
endlocal function _0xFEFC(_0x5ACB, targetLevel)
local _0x12EF, _0x8E91 = _0xF44A.skillInfo(_0x5ACB)
local _0x4DB0 = false
local _0xA12E = nil
local _0x535F = os.clock()
local _0x8CB8 = _0x535F + 26
while _0x9F06.enabled and os.clock() < _0x8CB8 do
if _0xE4EF.isBlocked() then break end
if _0xE4EF.needsAttention() then break end
local _0x5B71, _0x3FBE = _0xF44A.skillInfo(_0x5ACB)
if _0x5B71 > _0x12EF or _0x3FBE > _0x8E91 + 0.05 then
local _0x00A7 = (_0x5B71 > _0x12EF) and (_0x3FBE + 100) or (_0x3FBE - _0x8E91)
if _0x00A7 > 0 then
_0x8950.gained[_0x5ACB] = (_0x8950.gained[_0x5ACB] or 0) + _0x00A7
end
_0x4DB0 = true
_0xA12E = _0xA12E or os.clock()
_0x12EF, _0x8E91 = _0x5B71, _0x3FBE
if _0x5B71 >= targetLevel or _0x5B71 >= 10 then break end
end
if _0xA12E and os.clock() - _0xA12E > 6.5 then break end
task.wait(0.7)
end
return _0x4DB0
endlocal function _0x7A86(targetLevel)
if not _0xC580() then return false end
local _0x3F9C = _0xF647(true)
local _0x445B = _0x3F9C and _0x3F9C.fridge
if not _0x445B then return false end
local _0xFD61 = _0x7550:FindFirstChild(string.char(67,111,111,107,105,110,103,83,121,115,116,101,109))
local _0x347F = _0xFD61 and _0xFD61:FindFirstChild(string.char(82,101,113,117,101,115,116))
if not _0x347F then return false end
local _0x91CA, _0x12F6 = nil, false
local _0x336B = _0x347F.OnClientEvent:Connect(function(data)
if type(data) ==string.char(116,97,98,108,101)and data.Event ==string.char(82,101,99,105,112,101,115)and type(data.Options) ==string.char(116,97,98,108,101)then
for _, _0xB6CF in ipairs(data.Options) do
if type(_0xB6CF) ==string.char(116,97,98,108,101)and _0xB6CF.Available == true and _0xB6CF.Id then
_0x91CA = tostring(_0xB6CF.Id)
break
end
end
_0x12F6 = true
end
end)
_0x90C0(_0x445B.pos, 6)
pcall(function()
_0x347F:FireServer({ Action =string.char(79,112,101,110,82,101,99,105,112,101,115), FridgeId = _0x445B.id })
end)
local _0x0AC1 = os.clock() + 3
while not _0x12F6 and os.clock() < _0x0AC1 do task.wait(0.1) end
pcall(function() _0x336B:Disconnect() end)
if not _0x91CA then
_0xB7B8(string.char(99,111,111,107,58).. tostring(_0x445B.id), 60)
return false
end
local _0x12EF, _0x8E91 = _0xF44A.skillInfo(string.char(67,111,111,107,105,110,103))
pcall(function()
_0x347F:FireServer({ Action =string.char(67,104,111,111,115,101,82,101,99,105,112,101), RecipeId = _0x91CA, FridgeId = _0x445B.id })
end)
local _0x1CB1 = _0xFD61:FindFirstChild(string.char(77,105,110,105,103,97,109,101))
local _0x8FDB = os.clock() + 35
local _0x4DB0 = false
local _0xA12E = nil
while _0x9F06.enabled and os.clock() < _0x8FDB do
if _0xE4EF.isBlocked() then break end
if _0xE4EF.needsAttention() then break end
local _0x5B71, _0x3FBE = _0xF44A.skillInfo(string.char(67,111,111,107,105,110,103))
if _0x5B71 > _0x12EF or _0x3FBE > _0x8E91 + 0.05 then
_0x4DB0 = true
_0xA12E = _0xA12E or os.clock()
_0x12EF, _0x8E91 = _0x5B71, _0x3FBE
if _0x5B71 >= targetLevel or _0x5B71 >= 10 then break end
endif _0x1CB1 then pcall(function() _0x1CB1:FireServer(string.char(65,117,116,111)) end) end
if _0xA12E and os.clock() - _0xA12E > 6.5 then break end
task.wait(0.8)
end
return _0x4DB0
endlocal function _0xDE5C(npcId)
local _0xD15D = os.clock()
if (_0x8950.talkCooldown[string.char(110,112,99,58).. npcId] or 0) > _0xD15D then return nil end
for _, _0xEBC6 in ipairs(_0xDD4E) do
local _0x83BF = npcId ..string.char(58).. _0xEBC6
if (_0x8950.talkCooldown[_0x83BF] or 0) <= _0xD15D then return _0xEBC6 end
end
return nil
end
local function _0xABC8(targetLevel)
local _0x2EC4 = _0xC61A(string.char(82,101,115,105,100,101,110,116,84,97,108,107))
if not _0x2EC4 then return false end
local _0x0431 = {}
local _0x7EC4 = _0xD5E3()
for _, npc in ipairs(_0xEC82:GetTagged(string.char(82,111,98,117,114,98,105,97,82,101,115,105,100,101,110,116))) do
if npc:IsA(string.char(77,111,100,101,108)) then
local _0xD595 = npc.Name
if _0xD595:match(string.char(94,82,101,115,105,100,101,110,116,95)) or _0xD595:match(string.char(94,67,105,116,121,72,97,108,108))
or _0xD595 ==string.char(66,97,109,98,111,111,83,112,97,67,108,101,114,107)then
local _0x25E9, _0xB1E1 = pcall(function() return npc:GetPivot().Position end)
if _0x25E9 and _0xB1E1 then
local _0x00A7 = _0x7EC4 and (_0xB1E1 - _0x7EC4.Position).Magnitude or 999
_0x0431[#_0x0431 + 1] = { model = npc, _0xB1E1 = _0xB1E1, _0x040E = _0xD595, _0xA976 = _0x00A7 }
end
end
end
end
table.sort(_0x0431, function(_0x8DAB, _0xEBF1) return _0x8DAB.dist < _0xEBF1.dist end)
for _, npc in ipairs(_0x0431) do
local _0xEBC6 = _0xDE5C(npc.id)
if _0xEBC6 then
if npc.dist > 18 then _0x90C0(npc.pos, 8) end
local _0x12EF, _0x8E91 = _0xF44A.skillInfo(string.char(67,104,97,114,105,115,109,97))
_0xAA8C(string.char(67,104,97,114,105,115,109,97,58,32,110,103,111,98,114,111,108,32).. npc.id ..string.char(32,40).. _0xEBC6 ..string.char(41))
pcall(function() _0x2EC4:FireServer(npc.model, _0xEBC6) end)
_0x8950.talkCooldown[string.char(110,112,99,58).. npc.id] = os.clock() + 12
_0x8950.talkCooldown[npc.id ..string.char(58).. _0xEBC6] = os.clock() + 46
task.wait(1.3)
local _0x5B71, _0x3FBE = _0xF44A.skillInfo(string.char(67,104,97,114,105,115,109,97))
if _0x5B71 > _0x12EF or _0x3FBE > _0x8E91 + 0.05 then
_0x8950.gained.Charisma = (_0x8950.gained.Charisma or 0)
+ ((_0x5B71 > _0x12EF) and (_0x3FBE + 100 - _0x8E91) or (_0x3FBE - _0x8E91))
return true
end
end
end
return false
endlocal function _0xFC0A()
if type(_0x9F06.focus) ==string.char(116,97,98,108,101)and #_0x9F06.focus > 0 then
local _0xAABA = {}
for _, _0xADED in ipairs(_0x9F06.focus) do
if _0xADED ~=string.char(65,108,108,32,40,76,111,119,101,115,116,32,70,105,114,115,116,41)then _0xAABA[#_0xAABA + 1] = _0xADED end
end
if #_0xAABA > 0 then return _0xAABA end
end
return _0x8DEA
endlocal function _0xA71B(_0xFE6E)
local _0x9BFE, _0xD57D, _0x7C24 = nil, math.huge, math.huge
local _0xF225 = false
for _, _0xADED in ipairs(_0xFC0A()) do
local _0x5B71, _0x3FBE, _0xB6A7 = _0xF44A.skillInfo(_0xADED)
if _0x5B71 < _0xFE6E and _0x5B71 < 10 then
_0xF225 = true
if not _0xCDC2(string.char(110,111,115,114,99,58).. _0xADED) then
local _0x9015 = _0xB6A7 > 0 and (_0x3FBE / _0xB6A7) or 0
if _0x5B71 < _0xD57D or (_0x5B71 == _0xD57D and _0x9015 < _0x7C24) then
_0x9BFE, _0xD57D, _0x7C24 = _0xADED, _0x5B71, _0x9015
end
end
end
end
return _0x9BFE, _0xF225
endfunction _0xF44A.step()
if not _0x9F06.enabled then return false end
if _0xE4EF.isBlocked() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,107,97,114,97,107,116,101,114,32,116,105,100,97,107,32,98,105,115,97,32,98,101,114,103,101,114,97,107))
task.wait(1)
return true
end
if _0xE4EF.needsAttention() then
_0xAA8C(string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102,32,115,101,100,97,110,103,32,98,101,107,101,114,106,97))
task.wait(0.5)
return true
end
_0x2516()
local _0xFE6E = math.clamp(math.floor(_0x9F06.targetLevel or 10), 1, 10)
local _0x5ACB, _0xF225 = _0xA71B(_0xFE6E)
if not _0x5ACB then
if not _0xF225 then
_0xAA8C(string.char(83,101,108,101,115,97,105,58,32,115,101,109,117,97,32,115,107,105,108,108,32,102,111,107,117,115,32,115,117,100,97,104,32,108,101,118,101,108,32).. tostring(_0xFE6E))
_0x9F06.enabled = false
if _0xF44A.onAutoStop then pcall(_0xF44A.onAutoStop) end
return false
end
_0xAA8C(string.char(77,101,110,117,110,103,103,117,32,115,117,109,98,101,114,32,115,107,105,108,108,32,40,99,111,111,108,100,111,119,110,41))
task.wait(3)
return true
end
local _0x230B = _0x048B(_0x5ACB, _0xF44A.skillInfo(_0x5ACB))
if not _0x230B then
_0xB7B8(string.char(110,111,115,114,99,58).. _0x5ACB, 45)
_0xAA8C(string.char(84,105,100,97,107,32,97,100,97,32,115,117,109,98,101,114,32,117,110,116,117,107,32).. _0x5ACB ..string.char(32,40,52,53,115,41))
task.wait(2)
return true
end
_0x8950.working = true
if _0x230B.kind ==string.char(116,97,108,107)then
_0xAA8C(string.char(67,104,97,114,105,115,109,97,58,32,99,97,114,105,32,78,80,67))
_0xABC8(_0xFE6E)
elseif _0x230B.kind ==string.char(99,111,111,107)then
_0xAA8C(string.char(67,111,111,107,105,110,103,58,32,109,97,115,97,107,32,100,105,32,114,117,109,97,104))
_0x7A86(_0xFE6E)
task.wait(0.4)
elseif _0x230B.kind ==string.char(114,101,97,100)and not _0x978C() then _0xC580() end
if _0x230B.pos then _0x90C0(_0x230B.pos, 5) endif _0x230B.kind ==string.char(103,121,109)and not _0x230B.model then
local _0xF151 = _0x3646({string.char(121,111,103,97,109,97,116),string.char(103,121,109)})
if #_0xF151 > 0 then
_0x230B.model, _0x230B.pos = _0xF151[1].model, _0xF151[1].pos
_0x90C0(_0x230B.pos, 4)
end
end
_0xAA8C(string.format(string.char(37,115,58,32,37,115), _0x5ACB, _0x230B.kind))
if not _0x2457(_0x230B, _0x5ACB) then
_0xB7B8(_0x230B.key, 45)
_0x8950.working = false
return true
end
local _0x4DB0 = _0xFEFC(_0x5ACB, _0xFE6E)
if not _0x4DB0 then _0xB7B8(_0x230B.key, 45) end
task.wait(0.4)
end
_0x8950.working = false
return true
end
function _0xF44A.cfg() return _0x9F06 end
function _0xF44A.setEnabled(on)
_0x9F06.enabled = on and true or false
if not _0x9F06.enabled then
_0x8950.working = false
_0xAA8C(string.char(65,117,116,111,32,83,107,105,108,108,32,85,112,32,79,70,70))
else
_0xAA8C(string.char(65,117,116,111,32,83,107,105,108,108,32,85,112,32,79,78,32,40,116,97,114,103,101,116,32,76,118).. tostring(_0x9F06.targetLevel) ..string.char(41))
end
end
_0xF44A.skillNames = _0x8DEA
endlocal _0x6AD3 = {}
do
local _0x2F53 = {
_0x1F41 = false,
url ="",
intervalMin = 60,}
local _0x8950 = { lastSent = 0, thread = nil, lastError = nil }
local _0x36AD = {string.char(67,111,111,107,105,110,103),string.char(67,104,97,114,105,115,109,97),string.char(70,105,116,110,101,115,115),string.char(76,111,103,105,99),string.char(77,117,115,105,99),string.char(80,97,105,110,116,105,110,103)}
local function _0x5E49(_0xF8DB, def)
local _0x5006 = tonumber(_0xF8DB)
if _0x5006 == nil then return def end
return _0x5006
endfunction _0x6AD3.balance()
local _0x25E9, _0xF8DB = pcall(function() return _0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101)) end)
if _0x25E9 and _0xF8DB ~= nil then return _0x5E49(_0xF8DB, 0) end
return 0
endfunction _0x6AD3.level()
for _, _0xDAF7 in ipairs({string.char(80,108,97,121,101,114,76,101,118,101,108),string.char(76,101,118,101,108),string.char(83,105,109,76,101,118,101,108),string.char(72,111,117,115,101,76,101,118,101,108)}) do
local _0x25E9, _0xF8DB = pcall(function() return _0x29D5:GetAttribute(_0xDAF7) end)
if _0x25E9 and _0xF8DB ~= nil then return _0x5E49(_0xF8DB, 0) end
end
local _0x25E9, _0xF8DB = pcall(function()
local _0xCC7C = _0x29D5:FindFirstChild(string.char(108,101,97,100,101,114,115,116,97,116,115))
local _0x5B71 = _0xCC7C and _0xCC7C:FindFirstChild(string.char(76,101,118,101,108))
return _0x5B71 and _0x5B71.Value
end)
if _0x25E9 and _0xF8DB ~= nil then return _0x5E49(_0xF8DB, 0) end
return nil
end
local _0x41CA = {string.char(72,117,110,103,101,114),string.char(69,110,101,114,103,121),string.char(72,121,103,105,101,110,101),string.char(66,108,97,100,100,101,114),string.char(70,117,110),string.char(67,111,109,102,111,114,116)}local function _0x21AF(_0x5006)
local _0x5E49 = math.floor(tonumber(_0x5006) or 0)
local _0xB2EA = _0x5E49 < 0
local _0x624D = tostring(math.abs(_0x5E49))
local _0xAABA = _0x624D
while true do
local _0x76D8
_0xAABA, _0x76D8 = string.gsub(_0xAABA,string.char(94,40,37,100,43,41,40,37,100,37,100,37,100,41),string.char(37,49,46,37,50))
if _0x76D8 == 0 then break end
end
return (_0xB2EA andstring.char(45)or"") .. _0xAABA
end
_0x6AD3.fmt = _0x21AF
local function _0xFF77()
local _0xAABA = {}
for _, _0x5006 in ipairs(_0x41CA) do
local _0xF8DB = tonumber(_0x29D5:GetAttribute(string.char(78,101,101,100,95).. _0x5006)) or 0
_0xAABA[#_0xAABA + 1] = string.format(string.char(37,115,32,42,42,37,100,37,37,42,42), _0x5006, math.floor(_0xF8DB + 0.5))
end
return table.concat(_0xAABA,string.char(32,194,183,32))
end
local function _0xD2E9()
local _0xAABA = {}
for _, _0xADED in ipairs(_0x36AD) do
local _0x5B71 = _0x5E49(_0x29D5:GetAttribute(string.char(83,107,105,108,108,76,101,118,101,108,95).. _0xADED), 1)
_0xAABA[#_0xAABA + 1] = string.format(string.char(37,115,32,42,42,37,100,42,42), _0xADED, math.floor(_0x5B71))
end
return table.concat(_0xAABA,string.char(32,194,183,32))
end
local function _0x456D()
local _0xFA15 = {}
if _0x64C2.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(68,101,108,105,118,101,114,121)end
if _0xD5F1.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(77,97,114,107,101,116)end
if _0x4A1A.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(67,111,111,107)end
if _0x4339.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(70,105,115,104,105,110,103)end
if _0xF23A.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(80,97,105,110,116,105,110,103)end
if _0xF44A.cfg().enabled then _0xFA15[#_0xFA15 + 1] =string.char(83,107,105,108,108,85,112)end
local _0x4AD0 = _0x29D5:GetAttribute(string.char(74,111,98,83,104,105,102,116))
if _0x4AD0 and _0x4AD0 ~=""then _0xFA15[#_0xFA15 + 1] =string.char(115,104,105,102,116,58).. tostring(_0x4AD0) end
if #_0xFA15 == 0 then returnstring.char(105,100,108,101)end
return table.concat(_0xFA15,string.char(44,32))
end
function _0x6AD3.buildPayload()
local _0x20F7 = _0x6AD3.balance()
local _0x5B71 = _0x6AD3.level()
local _0xA8FF = {
{ _0xDAF7 =string.char(85,115,101,114,110,97,109,101), value =string.char(64).. _0x29D5.Name, inline = true },
{ _0xDAF7 =string.char(66,97,108,97,110,99,101), value =string.char(42,42).. _0x21AF(_0x20F7) ..string.char(42,42,32,107,111,105,110), inline = true },
}
if _0x5B71 then
_0xA8FF[#_0xA8FF + 1] = { _0xDAF7 =string.char(80,108,97,121,101,114,32,76,101,118,101,108), value =string.char(42,42).. math.floor(_0x5B71) ..string.char(42,42), inline = true }
end
_0xA8FF[#_0xA8FF + 1] = { _0xDAF7 =string.char(78,101,101,100,115), value = _0xFF77(), inline = false }
_0xA8FF[#_0xA8FF + 1] = { _0xDAF7 =string.char(83,107,105,108,108,115), value = _0xD2E9(), inline = false }
_0xA8FF[#_0xA8FF + 1] = { _0xDAF7 =string.char(65,107,116,105,102), value = _0x456D(), inline = false }
return {
username =string.char(90,72,88,32,82,79,66,85,82,66,73,65),
embeds = {
{
title =string.char(67,85,82,82,69,78,84,32,73,78,70,79,82,77,65,84,73,79,78),
color = 0xF1C40F,_0xA8FF = _0xA8FF,
footer = { text =string.char(90,72,88,32,82,79,66,85,82,66,73,65)},
timestamp = os.date(string.char(33,37,89,45,37,109,45,37,100,84,37,72,58,37,77,58,37,83,90)),
},
},
}
end
function _0x6AD3.send()
if _0x2F53.url ==""or not string.find(_0x2F53.url,string.char(104,116,116,112,115,58,47,47), 1, true) then
_0x8950.lastError =string.char(85,82,76,32,119,101,98,104,111,111,107,32,98,101,108,117,109,32,100,105,105,115,105)return false, _0x8950.lastError
end
local _0xBB02, _0x58AC = pcall(function()
return game:GetService(string.char(72,116,116,112,83,101,114,118,105,99,101)):JSONEncode(_0x6AD3.buildPayload())
end)
if not _0xBB02 then
_0x8950.lastError =string.char(71,97,103,97,108,32,109,101,109,98,117,97,116,32,112,97,121,108,111,97,100)return false, _0x8950.lastError
end
local _0x25E9 = pcall(function()
local _0x347F = (syn and syn.request) or (http and http.request)
or http_request or request
if _0x347F then
_0x347F({
Url = _0x2F53.url,
Method =string.char(80,79,83,84),
Headers = { [string.char(67,111,110,116,101,110,116,45,84,121,112,101)] =string.char(97,112,112,108,105,99,97,116,105,111,110,47,106,115,111,110)},
Body = _0x58AC,
})
else
error(string.char(114,101,113,117,101,115,116,32,116,105,100,97,107,32,116,101,114,115,101,100,105,97,32,100,105,32,101,120,101,99,117,116,111,114,32,105,110,105))
end
end)
_0x8950.lastSent = os.clock()
if _0x25E9 then
_0x8950.lastError = nil
if _0x6AD3.onStatus then pcall(_0x6AD3.onStatus,string.char(87,101,98,104,111,111,107,32,116,101,114,107,105,114,105,109)) end
return true
end
_0x8950.lastError =string.char(71,97,103,97,108,32,109,101,110,103,105,114,105,109,32,40,101,120,101,99,117,116,111,114,32,116,105,100,97,107,32,109,101,110,100,117,107,117,110,103,32,114,101,113,117,101,115,116,41)if _0x6AD3.onStatus then pcall(_0x6AD3.onStatus, _0x8950.lastError) end
return false, _0x8950.lastError
end
local function _0x8703()
if _0x8950.thread then return end
local _0x193C = (_0x8950.gen or 0) + 1
_0x8950.gen = _0x193C
_0x8950.thread = task.spawn(function()
while _0x2F53.enabled and _0x8950.gen == _0x193C dolocal _0x57D9 = math.clamp(_0x5E49(_0x2F53.intervalMin, 60), 1, 720) * 60
local _0x465A = os.clock()
while _0x2F53.enabled and _0x8950.gen == _0x193C and os.clock() - _0x465A < _0x57D9 do
task.wait(1)
end
if not _0x2F53.enabled or _0x8950.gen ~= _0x193C then break end
pcall(_0x6AD3.send)
end
if _0x8950.gen == _0x193C then _0x8950.thread = nil end
end)
end
function _0x6AD3.setEnabled(on)
_0x2F53.enabled = on and true or false
if _0x2F53.enabled then
_0x8703()
if _0x6AD3.onStatus then pcall(_0x6AD3.onStatus, string.format(string.char(87,101,98,104,111,111,107,32,79,78,32,40,116,105,97,112,32,37,100,32,109,101,110,105,116,32,61,32,37,115,41), _0x2F53.intervalMin, _0x6AD3.hourText(_0x2F53.intervalMin))) end
else
_0x8950.gen = (_0x8950.gen or 0) + 1_0x8950.thread = nil
if _0x6AD3.onStatus then pcall(_0x6AD3.onStatus,string.char(87,101,98,104,111,111,107,32,79,70,70)) end
end
endfunction _0x6AD3.restart()
if not _0x2F53.enabled then return end
_0x8950.gen = (_0x8950.gen or 0) + 1
_0x8950.thread = nil
_0x8703()
endfunction _0x6AD3.hourText(minutes)
local _0x0C02 = math.clamp(tonumber(minutes) or 0, 0, 720)
local _0xC5BE = _0x0C02 / 60
local _0xADED
if _0xC5BE == math.floor(_0xC5BE) then
_0xADED = tostring(math.floor(_0xC5BE))
else
_0xADED = string.format(string.char(37,46,50,102), _0xC5BE)
_0xADED = string.gsub(_0xADED,string.char(48,43,36),"")
_0xADED = string.gsub(_0xADED,string.char(37,46,36),"")
_0xADED = string.gsub(_0xADED,string.char(37,46),string.char(44))
end
return _0xADED ..string.char(32,106,97,109)end
function _0x6AD3.cfg() return _0x2F53 end
function _0x6AD3.lastError() return _0x8950.lastError end
endlocal _0x9235 = {}
do
local _0x4798 = { on = false }
local _0xA08C, _0xD5E3, _0x9DEF, _0x8BBA = nil, nil, nil, nil
local _0x996C = {}local function _0xFA7E()
local _0x25E9, _0xC5BE = pcall(function() return gethui() end)
return (_0x25E9 and _0xC5BE) or game:GetService(string.char(67,111,114,101,71,117,105))
end
local function _0xC942(_0x5006)
if _0x6AD3 and _0x6AD3.fmt then return _0x6AD3.fmt(_0x5006) end
return tostring(math.floor(tonumber(_0x5006) or 0))
end
local function _0x2C43()
if _0x6AD3 and type(_0x6AD3.balance) ==string.char(102,117,110,99,116,105,111,110)then
local _0x25E9, _0xF8DB = pcall(_0x6AD3.balance)
if _0x25E9 and _0xF8DB then return _0xF8DB end
end
return tonumber(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101))) or 0
end
local function _0xD229()
if _0x6AD3 and type(_0x6AD3.level) ==string.char(102,117,110,99,116,105,111,110)then
local _0x25E9, _0xF8DB = pcall(_0x6AD3.level)
if _0x25E9 then return _0xF8DB end
end
return nil
end
local function _0x2DCD(_0xCBE3, size, color, bold)
local _0x0C1B = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x0C1B.Size = UDim2.new(1, 0, 0, 0)
_0x0C1B.AutomaticSize = Enum.AutomaticSize.Y
_0x0C1B.BackgroundTransparency = 1
_0x0C1B.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
_0x0C1B.TextSize = size
_0x0C1B.TextColor3 = color or Color3.fromRGB(225, 255, 230)
_0x0C1B.TextXAlignment = Enum.TextXAlignment.Center
_0x0C1B.TextYAlignment = Enum.TextYAlignment.Top
_0x0C1B.TextWrapped = true
_0x0C1B.LayoutOrder = _0xCBE3
_0x0C1B.Text =""_0x0C1B.Parent = _0x8BBA
return _0x0C1B
end
local function _0x6318()
_0xA08C = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0xA08C.Name =string.char(90,72,88,95,65,70,75,95,66,108,97,110,107)_0xA08C.IgnoreGuiInset = true
_0xA08C.ResetOnSpawn = false
_0xA08C.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xA08C.DisplayOrder = -1_0xA08C.Parent = _0xFA7E()_0xD5E3 = Instance.new(string.char(70,114,97,109,101))
_0xD5E3.Name =string.char(66,108,97,110,107)_0xD5E3.Size = UDim2.new(1, 0, 1, 0)
_0xD5E3.Position = UDim2.new(0, 0, 0, 0)
_0xD5E3.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
_0xD5E3.BackgroundTransparency = 0
_0xD5E3.BorderSizePixel = 0
_0xD5E3.ZIndex = 1
_0xD5E3.Parent = _0xA08Clocal _0xD491 = Instance.new(string.char(70,114,97,109,101))
_0xD491.Name =string.char(67,111,108,117,109,110)_0xD491.AnchorPoint = Vector2.new(0.5, 0.5)
_0xD491.Position = UDim2.new(0.5, 0, 0.5, 0)
_0xD491.Size = UDim2.new(0.9, 0, 0.9, 0)
_0xD491.BackgroundTransparency = 1
_0xD491.ZIndex = 2
_0xD491.Parent = _0xD5E3
local _0x0AB3 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x0AB3.FillDirection = Enum.FillDirection.Vertical
_0x0AB3.HorizontalAlignment = Enum.HorizontalAlignment.Center
_0x0AB3.VerticalAlignment = Enum.VerticalAlignment.Center
_0x0AB3.SortOrder = Enum.SortOrder.LayoutOrder
_0x0AB3.Padding = UDim.new(0, 10)
_0x0AB3.Parent = _0xD491_0x9DEF = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x9DEF.Size = UDim2.new(1, 0, 0, 34)
_0x9DEF.BackgroundTransparency = 1
_0x9DEF.Font = Enum.Font.LuckiestGuy
_0x9DEF.TextScaled = true
_0x9DEF.TextColor3 = Color3.fromRGB(225, 255, 230)
_0x9DEF.Text = _0xD527
_0x9DEF.LayoutOrder = 1
_0x9DEF.ZIndex = 2
_0x9DEF.Parent = _0xD491local _0x5BDE = Instance.new(string.char(70,114,97,109,101))
_0x5BDE.Name =string.char(83,101,112,97,114,97,116,111,114)_0x5BDE.Size = UDim2.new(0.7, 0, 0, 2)
_0x5BDE.BackgroundColor3 = Color3.fromRGB(57, 255, 20)
_0x5BDE.BorderSizePixel = 0
_0x5BDE.LayoutOrder = 2
_0x5BDE.ZIndex = 2
_0x5BDE.Parent = _0xD491_0x8BBA = Instance.new(string.char(70,114,97,109,101))
_0x8BBA.Name =string.char(83,116,97,116,115)_0x8BBA.Size = UDim2.new(1, 0, 0, 0)
_0x8BBA.AutomaticSize = Enum.AutomaticSize.Y
_0x8BBA.BackgroundTransparency = 1
_0x8BBA.LayoutOrder = 3
_0x8BBA.ZIndex = 2
_0x8BBA.Parent = _0xD491
local _0x8798 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x8798.FillDirection = Enum.FillDirection.Vertical
_0x8798.HorizontalAlignment = Enum.HorizontalAlignment.Center
_0x8798.SortOrder = Enum.SortOrder.LayoutOrder
_0x8798.Padding = UDim.new(0, 14)_0x8798.Parent = _0x8BBA_0x996C.user = _0x2DCD(1, 20, Color3.fromRGB(57, 255, 20), true)
_0x996C.coin = _0x2DCD(2, 26, Color3.fromRGB(255, 215, 0), true)
_0x996C.level = _0x2DCD(3, 18, nil, false)
_0x996C.skills = _0x2DCD(4, 17, nil, false)
_0x996C.needs = _0x2DCD(5, 17, nil, false)
_0x996C.active = _0x2DCD(6, 18, Color3.fromRGB(160, 255, 180), true)
_0x996C.gain = _0x2DCD(7, 17, Color3.fromRGB(255, 215, 0), true)
end
local function _0x1CC4()
if not _0x4798.on or not _0x8BBA then return end
local _0xC02C, _0xDD56, _0x4CCA = {}, {}, {}
_0x996C.user.Text =string.char(85,83,69,82,32,32,194,183,32,32).. _0x29D5.Name
_0x996C.coin.Text = _0xC942(_0x2C43()) ..string.char(32,67,79,73,78)local _0x5B71 = _0xD229()
_0x996C.level.Text = _0x5B71 and (string.char(76,101,118,101,108,32,32).. math.floor(_0x5B71)) or""for _, _0xADED in ipairs({string.char(67,111,111,107,105,110,103),string.char(67,104,97,114,105,115,109,97),string.char(70,105,116,110,101,115,115),string.char(76,111,103,105,99),string.char(77,117,115,105,99),string.char(80,97,105,110,116,105,110,103)}) do
local _0xF8DB = tonumber(_0x29D5:GetAttribute(string.char(83,107,105,108,108,76,101,118,101,108,95).. _0xADED)) or 1
_0xC02C[#_0xC02C + 1] = _0xADED ..string.char(32).. math.floor(_0xF8DB)
end
_0x996C.skills.Text =string.char(83,75,73,76,76,32,32,32).. table.concat(_0xC02C,string.char(32,32,194,183,32,32))
for _, _0x5006 in ipairs({string.char(72,117,110,103,101,114),string.char(69,110,101,114,103,121),string.char(72,121,103,105,101,110,101),string.char(66,108,97,100,100,101,114),string.char(70,117,110),string.char(67,111,109,102,111,114,116)}) do
local _0xF8DB = tonumber(_0x29D5:GetAttribute(string.char(78,101,101,100,95).. _0x5006)) or 0
_0xDD56[#_0xDD56 + 1] = _0x5006 ..string.char(32).. math.floor(_0xF8DB + 0.5) ..string.char(37)end
_0x996C.needs.Text =string.char(78,69,69,68,32,32,32,32).. table.concat(_0xDD56,string.char(32,32,194,183,32,32))
if _0x64C2.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(68,101,108,105,118,101,114,121)end
if _0xD5F1.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(77,97,114,107,101,116)end
if _0x4A1A.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(67,111,111,107)end
if _0x4339.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(70,105,115,104,105,110,103)end
if _0x1E50.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(73,110,115,116,97,110,116,70,105,115,104)end
if _0xF23A.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(80,97,105,110,116,105,110,103)end
if _0xF44A.cfg().enabled then _0x4CCA[#_0x4CCA + 1] =string.char(83,107,105,108,108,85,112)end
_0x996C.active.Text =string.char(65,75,84,73,70,32,32,32).. (#_0x4CCA > 0 and table.concat(_0x4CCA,string.char(44,32)) orstring.char(105,100,108,101))if _0x996C.gain then
local _0xD4C8 = _0x9235.lastGain()
if _0xD4C8 and _0xD4C8.amount and _0xD4C8.amount > 0 then
_0x996C.gain.Text =string.char(43).. _0xC942(_0xD4C8.amount) ..string.char(32,67,79,73,78,32,32,194,183,32,32).. tostring(_0xD4C8.reason orstring.char(111,116,104,101,114))
else
_0x996C.gain.Text =""end
end
endlocal _0x08C1 = {}
local _0x336B = nil
local function _0x6C9D(_0xD4C8)
if not _0xD4C8:IsA(string.char(83,99,114,101,101,110,71,117,105)) then return false endif _0xD4C8.Name ==string.char(90,72,88,95,65,70,75,95,66,108,97,110,107)or _0xD4C8.Name ==string.char(52,53,53,72,117,98,71,117,105)or _0xD4C8.Name ==string.char(90,72,88,95,70,80,83,95,77,111,110,105,116,111,114)then return false end
return true
end
local function _0x71C9()
_0x08C1 = {}
local function _0x2724(rootNode)
if not rootNode then return end
for _, _0xD4C8 in ipairs(rootNode:GetChildren()) do
if _0x6C9D(_0xD4C8) then
_0x08C1[#_0x08C1 + 1] = { _0xA08C = _0xD4C8, _0xBB14 = _0xD4C8.Enabled }
pcall(function() _0xD4C8.Enabled = false end)
end
end
end
pcall(function() _0x2724(_0x29D5:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))) end)
pcall(function() _0x2724(_0xFA7E()) end)
if _0x336B then pcall(function() _0x336B:Disconnect() end); _0x336B = nil end
local _0xF55B = _0x29D5:FindFirstChild(string.char(80,108,97,121,101,114,71,117,105))
if _0xF55B then
_0x336B = _0xF55B.ChildAdded:Connect(function(_0xD4C8)
if _0x4798.on and _0x6C9D(_0xD4C8) then
pcall(function() _0xD4C8.Enabled = false end)
end
end)
end
end
local function _0xA838()
if _0x336B then pcall(function() _0x336B:Disconnect() end); _0x336B = nil end
for _, _0x26C7 in ipairs(_0x08C1) do
pcall(function()
if _0x26C7.gui and _0x26C7.gui.Parent then
_0x26C7.gui.Enabled = _0x26C7.was ~= false
end
end)
end
_0x08C1 = {}
endlocal _0xC6EB = { amount = 0, reason =string.char(111,116,104,101,114), _0x258F = 0 }
function _0x9235.lastGain() return _0xC6EB endfunction _0x9235.reportGain(amount, reason)
local _0x5006 = tonumber(amount) or 0
if _0x5006 <= 0 then return end
_0xC6EB = {
amount = _0x5006,
reason = tostring(reason orstring.char(111,116,104,101,114)),
_0x258F = os.clock(),
}
end
function _0x9235.setOn(on)
_0x4798.on = on and true or false
if _0x4798.on then
if not _0xA08C or not _0xD5E3 or not _0xD5E3.Parent then pcall(_0x6318) end
if _0xD5E3 then _0xD5E3.Visible = true end
pcall(_0x71C9)
pcall(_0x1CC4)
_0x9235.loop = task.spawn(function()
while _0x4798.on do
pcall(_0x1CC4)
task.wait(1.5)
end
end)
else
if _0xD5E3 then _0xD5E3.Visible = false end
pcall(_0xA838)
end
end
function _0x9235.isOn() return _0x4798.on end
function _0x9235.destroy()
_0x4798.on = false
pcall(_0xA838)
if _0xA08C then pcall(function() _0xA08C:Destroy() end) end
_0xA08C, _0xD5E3, _0x9DEF, _0x8BBA, _0x996C = nil, nil, nil, nil, {}
end
endlocal _0x0B52 = {}
do
local _0xAF1B = {
on = false,
fpsGood = 50,fpsWarn = 25,msGood = 80,msWarn = 160,cpuGood = 55,cpuWarn = 80,smooth = 0.18,window = 0.5,}
local _0xA08C, _0x6D89, _0x4B4F
local _0x8607 = {}
local _0x336B = nil
local _0xE011 = {}local _0x98EB = 60
local _0x5F53 = 40
local _0x10B7 = 45local _0x782B = { ms = -1, _0x155D = -1, fps = -1 }local _0x26F5, _0xE625, _0x1F00 = 1, 1, 1
local _0x9EE9, _0x2830 = 0, 0
local _0x7D39 = Color3.fromRGB(57, 255, 20)
local _0x209A = Color3.fromRGB(255, 214, 64)
local _0xB2C3 = Color3.fromRGB(255, 70, 70)
local _0x5EA0 = Color3.fromRGB(120, 190, 140)
local _0x31E8 = Color3.fromRGB(4, 14, 8)
local function _0xFA7E()
local _0x25E9, _0xC5BE = pcall(function() return gethui() end)
return (_0x25E9 and _0xC5BE) or game:GetService(string.char(67,111,114,101,71,117,105))
endlocal function _0x860A(_0x8950, _0xF8DB, good, warn, higherBetter)
local _0xEBF1 = 0.12
if higherBetter then
if _0x8950 == 1 then
if _0xF8DB < good * (1 - _0xEBF1) then
_0x8950 = (_0xF8DB >= warn * (1 - _0xEBF1)) and 2 or 3
end
elseif _0x8950 == 2 then
if _0xF8DB >= good * (1 + _0xEBF1) then _0x8950 = 1
elseif _0xF8DB < warn * (1 - _0xEBF1) then _0x8950 = 3 end
else
if _0xF8DB >= warn * (1 + _0xEBF1) then
_0x8950 = (_0xF8DB >= good * (1 + _0xEBF1)) and 1 or 2
end
end
else
if _0x8950 == 1 then
if _0xF8DB > good * (1 + _0xEBF1) then
_0x8950 = (_0xF8DB <= warn * (1 + _0xEBF1)) and 2 or 3
end
elseif _0x8950 == 2 then
if _0xF8DB <= good * (1 - _0xEBF1) then _0x8950 = 1
elseif _0xF8DB > warn * (1 + _0xEBF1) then _0x8950 = 3 end
else
if _0xF8DB <= warn * (1 - _0xEBF1) then
_0x8950 = (_0xF8DB <= good * (1 - _0xEBF1)) and 1 or 2
end
end
end
return _0x8950
end
local function _0xBFA5(_0x8950)
if _0x8950 == 1 then return _0x7D39 end
if _0x8950 == 2 then return _0x209A end
return _0xB2C3
endlocal function _0x7419()
local _0xAABA = nil
pcall(function()
local _0xA1D0 = game:GetService(string.char(83,116,97,116,115)).Network
local _0x5038 = _0xA1D0 and _0xA1D0.ServerStatsItem[string.char(68,97,116,97,32,80,105,110,103)]
if _0x5038 then _0xAABA = _0x5038:GetValue() end
end)
return _0xAABA
endlocal function _0x6C2D()
local _0xAABA = nil
pcall(function()
local _0x4F7C = game:GetService(string.char(83,116,97,116,115)):FindFirstChild(string.char(80,101,114,102,111,114,109,97,110,99,101,83,116,97,116,115))
if not _0x4F7C then return end
local _0x1F64 = _0x4F7C:FindFirstChild(string.char(70,114,97,109,101,84,105,109,101))
if not _0x1F64 then return end
local _0x5816 = _0x1F64:GetValue()
if not _0x5816 or _0x5816 <= 0 then return end
local _0x155D = _0x4F7C:FindFirstChild(string.char(82,101,110,100,101,114,67,80,85,70,114,97,109,101,84,105,109,101))
or _0x4F7C:FindFirstChild(string.char(72,101,97,114,116,98,101,97,116,84,105,109,101))
if not _0x155D then return end
local _0xAE39 = _0x155D:GetValue()
if not _0xAE39 then return end
_0xAABA = math.clamp(_0xAE39 / _0x5816 * 100, 0, 100)
end)
return _0xAABA
endlocal function _0x6B5D(_0xCBE3)
local _0x0C1B = Instance.new(string.char(84,101,120,116,76,97,98,101,108))
_0x0C1B.Size = UDim2.new(0, 46, 1, 0)
_0x0C1B.BackgroundTransparency = 1
_0x0C1B.Font = Enum.Font.GothamBold
_0x0C1B.TextSize = 12
_0x0C1B.TextColor3 = _0x5EA0
_0x0C1B.TextXAlignment = Enum.TextXAlignment.Center
_0x0C1B.TextYAlignment = Enum.TextYAlignment.Center
_0x0C1B.LayoutOrder = _0xCBE3
_0x0C1B.Text =""_0x0C1B.Parent = _0x6D89
return _0x0C1B
end
local function _0x6318()
_0xA08C = Instance.new(string.char(83,99,114,101,101,110,71,117,105))
_0xA08C.Name =string.char(90,72,88,95,70,80,83,95,77,111,110,105,116,111,114)_0xA08C.IgnoreGuiInset = true
_0xA08C.ResetOnSpawn = false
_0xA08C.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
_0xA08C.DisplayOrder = 20_0xA08C.Parent = _0xFA7E()
_0x6D89 = Instance.new(string.char(70,114,97,109,101))
_0x6D89.Name =string.char(80,105,108,108)_0x6D89.AnchorPoint = Vector2.new(0.5, 0)
_0x6D89.Position = UDim2.new(0.5, 0, 0, 10)_0x6D89.Size = UDim2.new(0, 154, 0, 26)_0x6D89.BackgroundColor3 = _0x31E8
_0x6D89.BackgroundTransparency = 0.2
_0x6D89.BorderSizePixel = 0
_0x6D89.Active = true
_0x6D89.Parent = _0xA08Clocal _0x3F59 = Instance.new(string.char(85,73,67,111,114,110,101,114))
_0x3F59.CornerRadius = UDim.new(1, 0)
_0x3F59.Parent = _0x6D89
local _0x665D = Instance.new(string.char(85,73,83,116,114,111,107,101))
_0x665D.Color = _0x7D39
_0x665D.Thickness = 1
_0x665D.Transparency = 0.35
_0x665D.Parent = _0x6D89
local _0x2073 = Instance.new(string.char(85,73,80,97,100,100,105,110,103))
_0x2073.PaddingLeft = UDim.new(0, 8)
_0x2073.PaddingRight = UDim.new(0, 8)
_0x2073.Parent = _0x6D89
local _0x0AB3 = Instance.new(string.char(85,73,76,105,115,116,76,97,121,111,117,116))
_0x0AB3.FillDirection = Enum.FillDirection.Horizontal
_0x0AB3.SortOrder = Enum.SortOrder.LayoutOrder
_0x0AB3.VerticalAlignment = Enum.VerticalAlignment.Center
_0x0AB3.HorizontalAlignment = Enum.HorizontalAlignment.Center
_0x0AB3.Padding = UDim.new(0, 0)
_0x0AB3.Parent = _0x6D89
_0x8607.ms = _0x6B5D(1)
_0x8607.cpu = _0x6B5D(2)
_0x8607.fps = _0x6B5D(3)
_0x4B4F = _0x6D89
endlocal _0x6E7B, _0x777B, _0x5AC2 = false, nil, nil
local function _0xA244()
local _0x0FDE = game:GetService(string.char(85,115,101,114,73,110,112,117,116,83,101,114,118,105,99,101))
_0x4B4F.InputBegan:Connect(function(_0xCDAC)
if _0xCDAC.UserInputType == Enum.UserInputType.MouseButton1
or _0xCDAC.UserInputType == Enum.UserInputType.Touch then
_0x6E7B = true
_0x777B = _0xCDAC.Position
_0x5AC2 = _0x6D89.Position
end
end)
_0x0FDE.InputChanged:Connect(function(_0xCDAC)
if not _0x6E7B then return end
if _0xCDAC.UserInputType == Enum.UserInputType.MouseMovement
or _0xCDAC.UserInputType == Enum.UserInputType.Touch then
local _0x00A7 = _0xCDAC.Position - _0x777B
_0x6D89.Position = UDim2.new(
_0x5AC2.X.Scale, _0x5AC2.X.Offset + _0x00A7.X,
_0x5AC2.Y.Scale, _0x5AC2.Y.Offset + _0x00A7.Y)
end
end)
_0x0FDE.InputEnded:Connect(function(_0xCDAC)
if _0xCDAC.UserInputType == Enum.UserInputType.MouseButton1
or _0xCDAC.UserInputType == Enum.UserInputType.Touch then
_0x6E7B = false
end
end)
end
local function _0x4BD9(cell, _0x6DA7, txt)
if _0xE011[_0x6DA7] ~= txt then
_0xE011[_0x6DA7] = txt
cell.Text = txt
end
endlocal function _0xFB11(prev, _0xDCDD, dead)
if prev < 0 then return _0xDCDD end
if math.abs(_0xDCDD - prev) >= dead then return _0xDCDD end
return prev
end
local function _0x535F()
if _0x336B then return end
_0x336B = game:GetService(string.char(82,117,110,83,101,114,118,105,99,101)).Heartbeat:Connect(function(_0xB42F)
_0x9EE9 = _0x9EE9 + _0xB42F
_0x2830 = _0x2830 + 1
if _0x9EE9 < _0xAF1B.window then return endlocal _0x6DA3 = _0x2830 / math.max(_0x9EE9, 0.0001)
_0x9EE9, _0x2830 = 0, 0
local _0x6675 = _0x7419()
local _0x155D = _0x6C2D()
local _0x8DAB = _0xAF1B.smooth
_0x98EB = _0x98EB + (_0x6DA3 - _0x98EB) * _0x8DAB
if _0x6675 then _0x5F53 = _0x5F53 + (_0x6675 - _0x5F53) * _0x8DAB end
if _0x155D then _0x10B7 = _0x10B7 + (_0x155D - _0x10B7) * _0x8DAB endlocal _0xD70C = _0xFB11(_0x782B.ms, math.floor(_0x5F53 + 0.5), 4)
_0x782B.ms = _0xD70C
_0x4BD9(_0x8607.ms,string.char(109,115), _0xD70C ..string.char(32,77,83))
if _0x6675 then
_0x26F5 = _0x860A(_0x26F5, _0x5F53, _0xAF1B.msGood, _0xAF1B.msWarn, false)
_0x8607.ms.TextColor3 = _0xBFA5(_0x26F5)
else
_0x8607.ms.TextColor3 = _0x5EA0
_0x4BD9(_0x8607.ms,string.char(109,115),string.char(45,45,32,77,83))
endif _0x155D then
local _0x85E2 = _0xFB11(_0x782B.cpu, math.floor(_0x10B7 + 0.5), 3)
_0x782B.cpu = _0x85E2
_0x4BD9(_0x8607.cpu,string.char(99,112,117),string.char(67,80,85,32).. _0x85E2)
_0xE625 = _0x860A(_0xE625, _0x10B7, _0xAF1B.cpuGood, _0xAF1B.cpuWarn, false)
_0x8607.cpu.TextColor3 = _0xBFA5(_0xE625)
else
_0x4BD9(_0x8607.cpu,string.char(99,112,117),string.char(67,80,85,32,45,45))
_0x8607.cpu.TextColor3 = _0x5EA0
endlocal _0xDD41 = _0xFB11(_0x782B.fps, math.floor(_0x98EB + 0.5), 2)
_0x782B.fps = _0xDD41
_0x4BD9(_0x8607.fps,string.char(102,112,115), _0xDD41 ..string.char(32,70,80,83))
_0x1F00 = _0x860A(_0x1F00, _0x98EB, _0xAF1B.fpsGood, _0xAF1B.fpsWarn, true)
_0x8607.fps.TextColor3 = _0xBFA5(_0x1F00)
end)
end
local function _0x3339()
if _0x336B then
pcall(function() _0x336B:Disconnect() end)
_0x336B = nil
end
end
function _0x0B52.setOn(on)
on = on and true or false
if on == _0xAF1B.on then return end
_0xAF1B.on = on
_0x76B3.fpsMonitor = on
if on then
if not _0xA08C or not _0xA08C.Parent then
pcall(_0x6318)
pcall(_0xA244)
end
if _0xA08C then _0xA08C.Enabled = true end
pcall(_0x535F)
else
pcall(_0x3339)
if _0xA08C then _0xA08C.Enabled = false end
end
end
function _0x0B52.cfg() return _0xAF1B end
function _0x0B52.isOn() return _0xAF1B.on end
function _0x0B52.destroy()
pcall(_0x3339)
if _0xA08C then pcall(function() _0xA08C:Destroy() end) end
_0xA08C, _0x6D89, _0x4B4F, _0x8607 = nil, nil, nil, {}
end
endlocal _0xAC56 =string.char(104,116,116,112,115,58,47,47,114,97,119,46,103,105,116,104,117,98,117,115,101,114,99,111,110,116,101,110,116,46,99,111,109,47,82,101,108,105,103,105,117,115,45,83,116,97,114,47,77,97,105,110,47,114,101,102,115,47,104,101,97,100,115,47,109,97,105,110,47,117,105,37,50,48,108,105,98,97,114,121,47,97,114,111,100,46,108,117,97,117)local function _0x7945(_0x230B)local function _0xC51A(pat, _0xDB4A)
_0x230B = string.gsub(_0x230B, pat, _0xDB4A, 1)
endlocal function _0x96DF(_0xE96D, _0xDB4A)
local _0xAABA, _0xCDAC = {}, 1
while true do
local _0x8DAB, _0xEBF1 = string.find(_0x230B, _0xE96D, _0xCDAC, true)
if not _0x8DAB then break end
_0xAABA[#_0xAABA + 1] = string.sub(_0x230B, _0xCDAC, _0x8DAB - 1)
_0xAABA[#_0xAABA + 1] = _0xDB4A
_0xCDAC = _0xEBF1 + 1
end
_0xAABA[#_0xAABA + 1] = string.sub(_0x230B, _0xCDAC)
_0x230B = table.concat(_0xAABA)
end
_0xC51A(string.char(87,73,78,95,87,37,115,42,61,37,115,42,50,48,48),string.char(87,73,78,95,87,32,61,32,51,54,56))
_0xC51A(string.char(87,73,78,95,77,73,78,95,87,37,115,42,61,37,115,42,49,54,48),string.char(87,73,78,95,77,73,78,95,87,32,61,32,50,57,52))
_0xC51A(string.char(87,73,78,95,77,65,82,37,115,42,61,37,115,42,49,50),string.char(87,73,78,95,77,65,82,32,61,32,49,56))
_0xC51A(string.char(87,73,78,95,71,65,80,37,115,42,61,37,115,42,56),string.char(87,73,78,95,71,65,80,32,61,32,49,51))
_0xC51A(string.char(87,73,78,95,89,37,115,42,61,37,115,42,56),string.char(87,73,78,95,89,32,61,32,49,51))
_0xC51A(string.char(84,73,84,76,69,95,72,37,115,42,61,37,115,42,51,54),string.char(84,73,84,76,69,95,72,32,61,32,52,56))
_0xC51A(string.char(95,82,79,87,95,80,65,68,37,115,42,61,37,115,42,49,50),string.char(95,82,79,87,95,80,65,68,32,61,32,49,56))
_0xC51A(string.char(95,83,67,82,79,76,76,95,80,65,68,37,115,42,61,37,115,42,53),string.char(95,83,67,82,79,76,76,95,80,65,68,32,61,32,56))
_0xC51A(string.char(95,70,79,76,68,69,82,95,80,65,68,37,115,42,61,37,115,42,52),string.char(95,70,79,76,68,69,82,95,80,65,68,32,61,32,55))
_0xC51A(string.char(114,111,119,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,50,44,32,108,105,110,101,115,32,61,32,52,32,125,32,125),string.char(114,111,119,32,32,32,32,61,32,123,32,123,32,115,105,122,101,32,61,32,49,56,44,32,108,105,110,101,115,32,61,32,52,32,125,32,125))
_0xC51A(string.char(110,111,116,101,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,49,44,32,108,105,110,101,115,32,61,32,52,32,125,32,125),string.char(110,111,116,101,32,32,32,61,32,123,32,123,32,115,105,122,101,32,61,32,49,55,44,32,108,105,110,101,115,32,61,32,52,32,125,32,125))
_0xC51A(string.char(104,101,97,100,101,114,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,48,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125),string.char(104,101,97,100,101,114,32,61,32,123,32,123,32,115,105,122,101,32,61,32,49,53,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125))
_0xC51A(string.char(104,101,97,100,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,48,44,32,108,105,110,101,115,32,61,32,51,32,125,32,125),string.char(104,101,97,100,32,32,32,61,32,123,32,123,32,115,105,122,101,32,61,32,49,53,44,32,108,105,110,101,115,32,61,32,51,32,125,32,125))
_0xC51A(string.char(112,97,116,104,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,48,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125),string.char(112,97,116,104,32,32,32,61,32,123,32,123,32,115,105,122,101,32,61,32,49,53,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125))
_0xC51A(string.char(116,105,116,108,101,37,115,42,61,37,115,42,123,32,123,32,115,105,122,101,32,61,32,49,53,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32,123,32,115,105,122,101,32,61,32,49,52,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32,123,32,115,105,122,101,32,61,32,49,51,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32)..string.char(123,32,115,105,122,101,32,61,32,49,50,44,32,108,105,110,101,115,32,61,32,50,32,125,44,32,123,32,115,105,122,101,32,61,32,49,48,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125),string.char(116,105,116,108,101,32,32,61,32,123,32,123,32,115,105,122,101,32,61,32,50,51,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32,123,32,115,105,122,101,32,61,32,50,50,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32,123,32,115,105,122,101,32,61,32,50,49,44,32,108,105,110,101,115,32,61,32,49,32,125,44,32)..string.char(123,32,115,105,122,101,32,61,32,49,56,44,32,108,105,110,101,115,32,61,32,50,32,125,44,32,123,32,115,105,122,101,32,61,32,49,53,44,32,108,105,110,101,115,32,61,32,50,32,125,32,125))
_0xC51A(string.char(109,97,120,72,37,115,42,61,37,115,42,51,56,48),string.char(109,97,120,72,32,61,32,53,49,51))
_0xC51A(string.char(109,105,110,72,37,115,42,61,37,115,42,55,48),string.char(109,105,110,72,32,61,32,57,53))local _0xCA44 = {
[1] = { {string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,52,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,53,51,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,50,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,53,48,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,52,52,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,54,57,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,48,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,52,55,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,50,52,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,55,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,50,50,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,50,48,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,51,49,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,54,48,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,57,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,53,52,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,56,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,50,56,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,48,44,32,48,44,32,52,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,50,52,44,32,48,44,32,50,52,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,51,55,44,32,48,44,32,51,55,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,51,54,44,32,48,44,32,50,48,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,53,54,44,32,48,44,32,51,49,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,52,52,44,32,48,44,32,50,50,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,54,57,44,32,48,44,32,51,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,50,50,44,32,48,44,32,50,50,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,51,52,44,32,48,44,32,51,52,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,51,50,44,32,48,44,32,49,56,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,53,48,44,32,48,44,32,50,56,41)},{string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,49,50,44,32,48,44,32,49,50,41),string.char(85,68,105,109,50,46,110,101,119,40,48,44,32,49,57,44,32,48,44,32,49,57,41)},{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,45,49,54,44,32,48,44,32,50,50,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,45,50,53,44,32,48,44,32,51,52,41)},
{string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,45,54,48,44,32,48,44,32,50,48,41),string.char(85,68,105,109,50,46,110,101,119,40,49,44,32,45,57,52,44,32,48,44,32,51,49,41)},
},
[2] = { {string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,52,44,32,95,82,79,87,95,80,65,68,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,53,51,44,32,95,82,79,87,95,80,65,68,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,50,44,32,95,82,79,87,95,80,65,68,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,53,48,44,32,95,82,79,87,95,80,65,68,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,48,44,32,49,48,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,52,55,44,32,49,54,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,50,52,44,32,49,48,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,55,44,32,49,54,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,50,50,44,32,49,48,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,52,44,32,49,54,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,50,50,44,32,54,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,52,44,32,57,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,50,48,44,32,54,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,49,44,32,57,41)},
{string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,50,48,44,32,50,41),string.char(95,114,111,119,72,101,105,103,104,116,40,116,104,44,32,51,49,44,32,51,41)},
},
}_0x96DF(string.char(99,108,111,115,101,66,116,110,46,80,111,115,105,116,105,111,110,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,54,44,32,48,46,53,44,32,48,41),string.char(99,108,111,115,101,66,116,110,46,80,111,115,105,116,105,111,110,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,54,44,32,48,46,53,44,32,48,41))
_0x96DF(string.char(99,111,108,66,116,110,46,80,111,115,105,116,105,111,110,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,51,52,44,32,48,46,53,44,32,48,41),string.char(99,111,108,66,116,110,46,80,111,115,105,116,105,111,110,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,52,56,44,32,48,46,53,44,32,48,41))
_0x96DF(string.char(116,105,116,108,101,76,98,108,46,83,105,122,101,32,32,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,40,116,105,116,108,101,84,101,120,116,88,32,43,32,54,52,41,44,32,49,44,32,45,52,41),string.char(116,105,116,108,101,76,98,108,46,83,105,122,101,32,32,32,32,32,32,32,32,32,32,32,32,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,40,116,105,116,108,101,84,101,120,116,88,32,43,32,56,56,41,44,32,49,44,32,45,52,41))
_0x96DF(string.char(95,102,105,116,76,97,98,101,108,40,116,105,116,108,101,76,98,108,44,32,119,32,45,32,40,116,105,116,108,101,84,101,120,116,88,32,43,32,54,52,41,44,32,95,83,84,69,80,83,46,116,105,116,108,101,41),string.char(95,102,105,116,76,97,98,101,108,40,116,105,116,108,101,76,98,108,44,32,119,32,45,32,40,116,105,116,108,101,84,101,120,116,88,32,43,32,56,56,41,44,32,95,83,84,69,80,83,46,116,105,116,108,101,41))local _0x0E0A = 150
local function _0xC0B8()
_0x96DF(string.char(108,111,99,97,108,32,99,111,108,108,97,112,115,101,100,58,32,98,111,111,108,101,97,110,32,61,32,102,97,108,115,101),string.char(108,111,99,97,108,32,99,111,108,108,97,112,115,101,100,58,32,98,111,111,108,101,97,110,32,61,32,102,97,108,115,101,32,108,111,99,97,108,32,90,72,88,95,102,117,108,108,84,105,116,108,101,32,61,32,116,105,116,108,101,76,98,108,46,84,101,120,116,32)..string.char(108,111,99,97,108,32,102,117,110,99,116,105,111,110,32,122,104,120,83,101,116,67,111,108,108,97,112,115,101,100,40,111,110,41,32)..string.char(105,102,32,111,110,32,116,104,101,110,32,116,105,116,108,101,76,98,108,46,84,101,120,116,32,61,32,34,90,72,88,34,32)..string.char(116,105,116,108,101,76,98,108,46,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,40,116,105,116,108,101,84,101,120,116,88,32,43,32,56,56,41,44,32,49,44,32,45,52,41,32)..string.char(116,105,116,108,101,76,98,108,46,84,101,120,116,88,65,108,105,103,110,109,101,110,116,32,61,32,69,110,117,109,46,84,101,120,116,88,65,108,105,103,110,109,101,110,116,46,76,101,102,116,32,101,108,115,101,32)..string.char(116,105,116,108,101,76,98,108,46,84,101,120,116,32,61,32,90,72,88,95,102,117,108,108,84,105,116,108,101,32)..string.char(116,105,116,108,101,76,98,108,46,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,49,44,32,45,40,116,105,116,108,101,84,101,120,116,88,32,43,32,56,56,41,44,32,49,44,32,45,52,41,32)..string.char(116,105,116,108,101,76,98,108,46,84,101,120,116,88,65,108,105,103,110,109,101,110,116,32,61,32,69,110,117,109,46,84,101,120,116,88,65,108,105,103,110,109,101,110,116,46,76,101,102,116,32,101,110,100,32)..string.char(108,111,99,97,108,32,111,107,84,32,61,32,112,99,97,108,108,40,95,102,105,116,76,97,98,101,108,44,32,116,105,116,108,101,76,98,108,44,32)..string.char(40,111,110,32,97,110,100,32).. tostring(_0x0E0A - 40) ..string.char(32,111,114,32,40,119,105,110,68,97,116,97,46,119,32,45,32,40,116,105,116,108,101,84,101,120,116,88,32,43,32,54,52,41,41,41,44,32,95,83,84,69,80,83,46,116,105,116,108,101,41,32)..string.char(101,110,100))
_0x96DF(string.char(99,111,108,73,109,97,103,101,46,73,109,97,103,101,32,61,32,95,105,99,111,110,40,34,112,108,117,115,34,41,32,111,114,32,34,34),string.char(99,111,108,73,109,97,103,101,46,73,109,97,103,101,32,61,32,95,105,99,111,110,40,34,112,108,117,115,34,41,32,111,114,32,34,34,32,122,104,120,83,101,116,67,111,108,108,97,112,115,101,100,40,116,114,117,101,41))
_0x96DF(string.char(99,111,108,73,109,97,103,101,46,73,109,97,103,101,32,61,32,95,105,99,111,110,40,34,109,105,110,117,115,34,41,32,111,114,32,34,34),string.char(99,111,108,73,109,97,103,101,46,73,109,97,103,101,32,61,32,95,105,99,111,110,40,34,109,105,110,117,115,34,41,32,111,114,32,34,34,32,122,104,120,83,101,116,67,111,108,108,97,112,115,101,100,40,102,97,108,115,101,41))_0x96DF(string.char(102,114,97,109,101,46,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,48,44,32,119,44,32,48,44,32,99,111,108,108,97,112,115,101,100,32,97,110,100,32,84,46,84,73,84,76,69,95,72,32,111,114,32,102,105,116,72,101,105,103,104,116,40,41,41),string.char(102,114,97,109,101,46,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,48,44,32,99,111,108,108,97,112,115,101,100,32,97,110,100,32).. tostring(_0x0E0A) ..string.char(32,111,114,32,119,44,32)..string.char(48,44,32,99,111,108,108,97,112,115,101,100,32,97,110,100,32,84,46,84,73,84,76,69,95,72,32,111,114,32,102,105,116,72,101,105,103,104,116,40,41,41))
_0x96DF(string.char(116,119,77,101,100,40,102,114,97,109,101,44,32,123,32,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,48,44,32,119,105,110,68,97,116,97,46,119,44,32,48,44,32,84,46,84,73,84,76,69,95,72,41,32,125,41),string.char(116,119,77,101,100,40,102,114,97,109,101,44,32,123,32,83,105,122,101,32,61,32,85,68,105,109,50,46,110,101,119,40,48,44,32).. tostring(_0x0E0A) ..string.char(44,32,48,44,32,84,46,84,73,84,76,69,95,72,41,32,125,41))
end
local _0x5684 = pcall(_0xC0B8)local _0x472C = {}
for _0x518C = 1, 2 do
_0x472C[_0x518C] = {}
for _0xCDAC, entry in ipairs(_0xCA44[_0x518C]) do
local _0xE96D, _0xDB4A = entry[1], entry[2]
if string.find(_0x230B, _0xE96D, 1, true) then
local _0x7D42 =string.char(64,64,90,72,88,83,90).. _0x518C ..string.char(95).. _0xCDAC ..string.char(64,64)_0x96DF(_0xE96D, _0x7D42)
_0x472C[_0x518C][_0xCDAC] = { _0x7D42 = _0x7D42, _0xDB4A = _0xDB4A }
end
end
endfor _0x518C = 1, 2 do
for _, _0x5816 in pairs(_0x472C[_0x518C]) do
_0x96DF(_0x5816.tok, _0x5816.to)
end
end
return _0x230B
end
local _0xFF6E = game:HttpGet(_0xAC56)
do
local _0x25E9, _0x2E37 = pcall(_0x7945, _0xFF6E)
if _0x25E9 and type(_0x2E37) ==string.char(115,116,114,105,110,103)and #_0x2E37 > 0 then _0xFF6E = _0x2E37 end
end
local _0x8E54 = loadstring(_0xFF6E)()_0x8E54:AddTheme(string.char(78,101,111,110,71,114,101,101,110), {
_0x31E8 = Color3.fromRGB(4, 14, 8),
SURFACE = Color3.fromRGB(8, 30, 16),
SURFACE2 = Color3.fromRGB(14, 52, 28),
BORDER = Color3.fromRGB(30, 120, 60),
ACCENT = Color3.fromRGB(57, 255, 20),
ACCENT_DIM = Color3.fromRGB(28, 140, 20),
TEXT = Color3.fromRGB(225, 255, 230),
TEXT_DIM = Color3.fromRGB(120, 190, 140),
})
_0x8E54:SetTheme(string.char(78,101,111,110,71,114,101,101,110))pcall(function()
local _0x25E9, _0xC5BE = pcall(function() return gethui() end)
local _0xFA7E = (_0x25E9 and _0xC5BE) or game:GetService(string.char(67,111,114,101,71,117,105))
local _0xD4C8 = _0xFA7E:FindFirstChild(string.char(52,53,53,72,117,98,71,117,105))
if _0xD4C8 then _0xD4C8.DisplayOrder = 10 end
end)
local _0xCC09 = _0x8E54:CreateWindow(_0xD527,string.char(99,112,117))local _0xE5E2
local function _0xEE9F(msg)
if _0xE5E2 then _0xE5E2:Set(msg) end
_0x3F6C(string.char(90,72,88), msg)
endlocal _0xAFE9 = {}
local _0x5E7C = false
local function _0x288E(on)
local _0xD0AE = _0x64C2.cfg()
if on then
if _0xD5F1.cfg().enabled then
_0xD0AE.enabled = false
return false,string.char(84,105,100,97,107,32,98,105,115,97,58,32,65,117,116,111,32,77,97,114,107,101,116,32,109,97,115,105,104,32,79,78,46,32,77,97,116,105,107,97,110,32,100,117,108,117,46)end
_0xD0AE.enabled = true
task.spawn(function() pcall(_0x64C2.start) end)
else
_0xD0AE.enabled = false
task.spawn(function() pcall(_0x64C2.stop) end)
end
return true
end
local function _0xF710(on)
local _0x7D40 = _0xD5F1.cfg()
if on then
if _0x64C2.cfg().enabled then
_0x7D40.enabled = false
return false,string.char(84,105,100,97,107,32,98,105,115,97,58,32,65,117,116,111,32,68,101,108,105,118,101,114,121,32,109,97,115,105,104,32,79,78,46,32,77,97,116,105,107,97,110,32,100,117,108,117,46)end
_0x7D40.enabled = true
task.spawn(function() pcall(_0xD5F1.start) end)
else
_0x7D40.enabled = false
task.spawn(function() pcall(_0xD5F1.stop) end)
end
return true
endlocal _0x5210 = {
delivery = { label =string.char(65,117,116,111,32,68,101,108,105,118,101,114,121), get = function() return _0x64C2.cfg() end,
on = _0x288E },
market = { label =string.char(65,117,116,111,32,77,97,114,107,101,116), get = function() return _0xD5F1.cfg() end,
on = _0xF710 },
cook = { label =string.char(65,117,116,111,32,67,111,111,107), get = function() return _0x4A1A.cfg() end,
on = _0x4A1A.setEnabled },
fishing = { label =string.char(65,117,116,111,32,70,105,115,104,105,110,103), get = function() return _0x4339.cfg() end,
on = _0x4339.setEnabled },
instfish = { label =string.char(73,110,115,116,97,110,116,32,70,105,115,104,105,110,103), get = function() return _0x1E50.cfg() end,
on = _0x1E50.setEnabled },
paint = { label =string.char(65,117,116,111,32,80,97,105,110,116,105,110,103), get = function() return _0xF23A.cfg() end,
on = _0xF23A.setEnabled },
_0xC02C = { label =string.char(65,117,116,111,32,83,107,105,108,108,32,85,112), get = function() return _0xF44A.cfg() end,
on = _0xF44A.setEnabled },
}
local function _0x4997()
for _0x6DA7, _0x2607 in pairs(_0x5210) do
if _0x2607.get().enabled then return _0x6DA7 end
end
return nil
endfunction setJobEnabled(_0x6DA7, on)
local _0x2607 = _0x5210[_0x6DA7]
if not _0x2607 then return false,string.char(74,111,98,32,116,105,100,97,107,32,100,105,107,101,110,97,108)end
if not on then
_0x2607.on(false)
return true
end
local _0xDCDD = _0x4997()
if _0xDCDD and _0xDCDD ~= _0x6DA7 then
local _0xFC19 = _0x5210[_0xDCDD]
_0xFC19.on(false)
task.wait(0.4)
end
local _0x25E9, _0xF61B = _0x2607.on(true)
if _0x25E9 == false then return false, _0xF61B end
return true
endlocal _0xBDA2 = _0xCC09:CreateFolder(string.char(65,85,84,79,32,68,69,76,73,86,69,82,89,32,118,54,46,50),string.char(116,114,117,99,107))
local _0xE6A3 = _0xBDA2:Label(string.char(83,105,97,112))
local _0x228A = _0xBDA2:Toggle(string.char(65,107,116,105,102,107,97,110,32,65,117,116,111,32,68,101,108,105,118,101,114,121), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(100,101,108,105,118,101,114,121), on)
if not _0x25E9 then
_0x228A:Set(false)
_0xE6A3:Set(_0xF61B)
_0xEE9F(_0xF61B)
else
_0xEE9F(on andstring.char(65,117,116,111,32,68,101,108,105,118,101,114,121,32,79,78)orstring.char(65,117,116,111,32,68,101,108,105,118,101,114,121,32,79,70,70))
end
end,string.char(112,108,97,121))
_0xBDA2:Section(string.char(80,101,110,97,110,103,97,110,97,110,32,84,105,116,105,107))
local _0xCEEA = _0xBDA2:Toggle(string.char(82,101,116,114,121,32,115,97,97,116,32,98,101,108,117,109,32,116,101,114,98,97,99,97,32,115,97,109,112,97,105), true, function(_0xF8DB)
_0x64C2.cfg().retryOn = _0xF8DB
end,string.char(114,101,100,111))
local _0xC405 = _0xBDA2:Toggle(string.char(83,116,117,99,107,32,100,101,116,101,99,116,111,114), true, function(_0xF8DB)
_0x64C2.cfg().stuckOn = _0xF8DB
end,string.char(97,108,101,114,116,45,116,114,105,97,110,103,108,101))
local _0x317A = _0xBDA2:Slider(string.char(83,116,117,99,107,32,115,101,116,101,108,97,104,32,40,100,101,116,105,107,41), 10, 300, 60, function(_0xF8DB)
_0x64C2.cfg().stuckTimeout = _0xF8DB
end)
_0xBDA2:Section(string.char(74,101,100,97))
local _0x83C8 = _0xBDA2:Slider(string.char(74,101,100,97,32,108,97,110,106,117,116,32,115,101,116,101,108,97,104,32,107,105,114,105,109,32,40,48,46,49,115,41), 0, 100, 0, function(_0xF8DB)
_0x64C2.cfg().postDelay = _0xF8DB / 10
end)
local _0x29E9 = _0xBDA2:Slider(string.char(74,101,100,97,32,97,110,116,97,114,32,114,101,116,114,121,32,40,48,46,48,49,115,41), 0, 500, 0, function(_0xF8DB)
_0x64C2.cfg().retryInterval = _0xF8DB / 100
end)local _0x11F4 = _0xCC09:CreateFolder(string.char(65,85,84,79,32,77,65,82,75,69,84,32,118,53,46,55),string.char(115,104,111,112,112,105,110,103,45,99,97,114,116))
local _0x769D = _0x11F4:Label(string.char(83,105,97,112))
local _0xB794 = _0x11F4:Toggle(string.char(65,107,116,105,102,107,97,110,32,65,117,116,111,32,77,97,114,107,101,116), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(109,97,114,107,101,116), on)
if not _0x25E9 then
_0xB794:Set(false)
_0x769D:Set(_0xF61B)
_0xEE9F(_0xF61B)
else
_0xEE9F(on andstring.char(65,117,116,111,32,77,97,114,107,101,116,32,79,78)orstring.char(65,117,116,111,32,77,97,114,107,101,116,32,79,70,70))
end
end,string.char(112,108,97,121))
_0x11F4:Section(string.char(84,117,103,97,115))
local _0x57BA = _0x11F4:Toggle(string.char(75,101,109,98,97,108,105,107,97,110,32,99,97,114,116), true, function(_0xF8DB)
_0xD5F1.cfg().autoCart = _0xF8DB
end,string.char(115,104,111,112,112,105,110,103,45,98,97,103))
local _0x0464 = _0x11F4:Toggle(string.char(70,108,121,32,87,97,105,116,32,40,116,117,110,103,103,117,32,100,105,32,108,97,110,103,105,116,41), false, function(_0xF8DB)
_0xD5F1.cfg().flyWait = _0xF8DB
if not _0xF8DB then _0xD5F1.leaveSky() end
end,string.char(99,108,111,117,100))
_0x11F4:Section(string.char(74,101,100,97))
local _0x338B = _0x11F4:Slider(string.char(68,101,108,97,121,32,112,101,114,32,116,105,116,105,107,32,40,48,46,49,115,41), 0, 300, 0, function(_0xF8DB)
_0xD5F1.cfg().delayPerSpot = _0xF8DB / 10
end)local _0xE206 = _0xCC09:CreateFolder(string.char(80,76,65,89,69,82,32,118,49,46,53),string.char(117,115,101,114))
local _0x6902 = _0xE206:Label(string.char(83,105,97,112))
_0xE4EF.onStatus = function(_0xADED) _0x6902:Set(_0xADED) end
local _0xD673 = _0xE206:Toggle(string.char(65,117,116,111,32,82,101,99,111,118,101,114), false, function(_0xF8DB)
_0xE4EF.cfg().recoverOn = _0xF8DB
_0xE4EF.toggle()
end,string.char(104,101,97,114,116))
local _0x00B8 = _0xE206:Toggle(string.char(65,110,116,105,45,70,97,105,110,116), false, function(_0xF8DB)
_0xE4EF.cfg().antiFaintOn = _0xF8DB
_0xE4EF.toggle()
end,string.char(109,111,111,110))
local _0x7E25 = _0xE206:Toggle(string.char(84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102), false, function(_0xF8DB)
_0xE4EF.cfg().selfCareOn = _0xF8DB
_0xE4EF.toggle()
end,string.char(104,111,109,101))
_0xE206:Section(string.char(78,101,101,100,32,121,97,110,103,32,100,105,114,97,119,97,116))
local _0x9D7D = {string.char(72,117,110,103,101,114),string.char(69,110,101,114,103,121),string.char(72,121,103,105,101,110,101),string.char(66,108,97,100,100,101,114),string.char(70,117,110),string.char(67,111,109,102,111,114,116)}
local _0x6F98 = {}
for _, _0x5006 in ipairs(_0x9D7D) do
_0x6F98[_0x5006] = _0xE206:Toggle(_0x5006, false, function(_0xF8DB)
_0xE4EF.cfg().needs[_0x5006] = _0xF8DB
end,string.char(99,104,101,99,107))
end
_0xE206:Section(string.char(65,109,98,97,110,103))
local _0x26B5 = _0xE206:Slider(string.char(76,111,119,32,110,101,101,100,32,116,104,114,101,115,104,111,108,100,32,40,37,41), 0, 100, 25, function(_0xF8DB)
_0xE4EF.cfg().lowPct = _0xF8DB
end)
local _0x704C = _0xE206:Slider(string.char(84,97,114,103,101,116,32,110,101,101,100,32,108,101,118,101,108,32,40,37,41), 0, 100, 90, function(_0xF8DB)
_0xE4EF.cfg().targetPct = _0xF8DB
end)
_0xE206:Section(string.char(76,97,105,110,110,121,97))
local _0x0ABE = _0xE206:Toggle(string.char(65,108,108,111,119,32,67,97,115,104,32,70,111,111,100,32,40,98,101,108,105,32,98,97,107,101,114,121,41), false, function(_0xF8DB)
_0xE4EF.cfg().allowCashFood = _0xF8DB
end,string.char(99,111,102,102,101,101))local _0xBC04 = _0xCC09:CreateFolder(string.char(83,75,73,76,76,83,32,118,49,46,49),string.char(103,114,97,100,117,97,116,105,111,110,45,99,97,112))
local _0xB561 = _0xBC04:Label(string.char(83,105,97,112))
_0xF44A.onStatus = function(_0xADED) _0xB561:Set(_0xADED) end
_0xBC04:Section(string.char(67,117,114,114,101,110,116,32,83,107,105,108,108,115))
local _0x3FD5 = {}
for _, _0xDAF7 in ipairs(_0xF44A.skillNames) do
_0x3FD5[_0xDAF7] = _0xBC04:Label(_0xDAF7 ..string.char(58,32,45))
end
local function _0xF718()
for _0xDAF7, _0x3A48 in pairs(_0x3FD5) do
local _0x25E9, _0x5B71, _0x3FBE, _0xB6A7 = pcall(_0xF44A.skillInfo, _0xDAF7)
if _0x25E9 then
local _0x4DB0 = _0xF44A.gainedOf(_0xDAF7)
_0x3A48:Set(string.format(string.char(37,115,32,32,76,118,37,100,32,32,37,46,48,102,47,37,46,48,102,37,115), _0xDAF7, _0x5B71, _0x3FBE, _0xB6A7,
_0x4DB0 > 0 and string.format(string.char(32,32,40,43,37,46,48,102,41), _0x4DB0) or""))
end
end
end
_0xF718()
_0xBC04:Section(string.char(70,111,107,117,115,32,115,107,105,108,108))
local _0x02B0 = _0xF44A.skillNames
local _0xBFE3 = {string.char(65,108,108,32,40,76,111,119,101,115,116,32,70,105,114,115,116,41)}
for _, _0xADED in ipairs(_0x02B0) do _0xBFE3[#_0xBFE3 + 1] = _0xADED end
local _0x3241 = _0xBC04:Dropdown(string.char(83,107,105,108,108,32,102,111,107,117,115,32,40,98,105,115,97,32,112,105,108,105,104,32,98,97,110,121,97,107,41), _0xBFE3,
function(_0x292B)
local _0xABD5 = {}
if type(_0x292B) ==string.char(116,97,98,108,101)then
for _, _0xF8DB in ipairs(_0x292B) do _0xABD5[#_0xABD5 + 1] = _0xF8DB end
elseif type(_0x292B) ==string.char(115,116,114,105,110,103)then
_0xABD5[1] = _0x292B
end
_0xF44A.cfg().focus = _0xABD5
end,string.char(116,97,114,103,101,116), true, #_0xBFE3)
_0x3241:Set({string.char(65,108,108,32,40,76,111,119,101,115,116,32,70,105,114,115,116,41)})
_0xF44A.cfg().focus = {string.char(65,108,108,32,40,76,111,119,101,115,116,32,70,105,114,115,116,41)}
local _0xD98D = _0xBC04:Slider(string.char(84,97,114,103,101,116,32,108,101,118,101,108,32,115,107,105,108,108), 1, 10, 10, function(_0xF8DB)
_0xF44A.cfg().targetLevel = _0xF8DB
end)
_0xF44A.cfg().targetLevel = 10
_0xBC04:Section(string.char(74,97,108,97,110,107,97,110))
local _0x8BCF
_0x8BCF = _0xBC04:Toggle(string.char(65,117,116,111,32,83,107,105,108,108,32,85,112), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(115,107,105,108,108,115), on)
if not _0x25E9 then
_0x8BCF:Set(false)
_0xB561:Set(_0xF61B)
_0xEE9F(_0xF61B)
elseif not on then
_0xB561:Set(string.char(65,117,116,111,32,83,107,105,108,108,32,85,112,32,79,70,70))
end
end,string.char(112,108,97,121))
_0xF44A.onAutoStop = function()
if _0x8BCF then pcall(_0x8BCF.Set, _0x8BCF, false) end
endlocal _0xA02B = _0xCC09:CreateFolder(string.char(65,85,84,79,32,67,79,79,75,32,118,49,46,49),string.char(117,116,101,110,115,105,108,115))
local _0xFDBC = _0xA02B:Label(string.char(83,105,97,112))
_0x4A1A.onStatus = function(_0xADED) _0xFDBC:Set(_0xADED) end
local _0x4324 = _0xA02B:Toggle(string.char(65,107,116,105,102,107,97,110,32,65,117,116,111,32,67,111,111,107), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(99,111,111,107), on)
if not _0x25E9 then
_0x4324:Set(false)
_0xFDBC:Set(_0xF61B)
_0xEE9F(_0xF61B)
end
end,string.char(112,108,97,121))
_0xA02B:Section(string.char(84,117,103,97,115))
local _0xCA60 = _0xA02B:Toggle(string.char(70,108,121,32,87,97,105,116,32,40,116,117,110,103,103,117,32,100,105,32,108,97,110,103,105,116,41), false, function(_0xF8DB)
_0x4A1A.cfg().flyWait = _0xF8DB
if not _0xF8DB then _0x4A1A.unparkSky() end
end,string.char(99,108,111,117,100))
_0xA02B:Section(string.char(74,101,100,97))
local _0xFD51 = _0xA02B:Slider(string.char(74,101,100,97,32,97,110,116,97,114,32,116,117,103,97,115,32,40,48,46,49,115,41), 0, 300, 0, function(_0xF8DB)
_0x4A1A.cfg().delay = _0xF8DB / 10
end)local _0x9F50 = _0xCC09:CreateFolder(string.char(65,85,84,79,32,70,73,83,72,73,78,71,32,118,49,46,52),string.char(119,97,118,101,115))
local _0xE69F = _0x9F50:Label(string.char(83,105,97,112))
_0x4339.onStatus = function(_0xADED) _0xE69F:Set(_0xADED) end
local _0x4874 = _0x9F50:Toggle(string.char(65,107,116,105,102,107,97,110,32,65,117,116,111,32,70,105,115,104,105,110,103), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(102,105,115,104,105,110,103), on)
if not _0x25E9 then
_0x4874:Set(false)
_0xE69F:Set(_0xF61B)
_0xEE9F(_0xF61B)
end
end,string.char(112,108,97,121))
_0x9F50:Section(string.char(74,101,100,97))
local _0xC625 = _0x9F50:Slider(string.char(74,101,100,97,32,97,110,116,97,114,32,99,97,115,116,32,40,48,46,49,115,41), 0, 300, 0, function(_0xF8DB)
_0x4339.cfg().delay = _0xF8DB / 10
end)_0x9F50:Section(string.char(73,110,115,116,97,110,116,32,70,105,115,104,105,110,103,32,91,98,101,116,97,93))
local _0xBDDE = _0x9F50:Toggle(string.char(65,107,116,105,102,107,97,110,32,73,110,115,116,97,110,116,32,70,105,115,104,105,110,103,32,91,98,101,116,97,93), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(105,110,115,116,102,105,115,104), on)
if not _0x25E9 then
_0xBDDE:Set(false)
_0xEE9F(_0xF61B)
end
end,string.char(112,108,97,121))local _0xD367 = _0xCC09:CreateFolder(string.char(65,85,84,79,32,80,65,73,78,84,73,78,71,32,118,49),string.char(112,97,108,101,116,116,101))
local _0x79E3 = _0xD367:Label(string.char(83,105,97,112))
_0xF23A.onStatus = function(_0xADED) _0x79E3:Set(_0xADED) end
_0xD367:Section(string.char(69,97,115,101,108))
local _0xB364 = _0xD367:Label(string.char(69,97,115,101,108,115,58,32,45))
local function _0xE596()
local _0x25E9, _0xADED = pcall(_0xF23A.summary)
if _0x25E9 and _0xADED then _0xB364:Set(_0xADED) end
end
_0xE596()
_0xD367:Section(string.char(84,117,103,97,115))
local _0x10F5 = _0xD367:Toggle(string.char(65,117,116,111,32,80,97,105,110,116), false, function(on)
local _0x25E9, _0xF61B = setJobEnabled(string.char(112,97,105,110,116), on)
if not _0x25E9 then
_0x10F5:Set(false)
_0x79E3:Set(_0xF61B)
_0xEE9F(_0xF61B)
end
end,string.char(112,108,97,121))
local _0xC388 = _0xD367:Toggle(string.char(65,117,116,111,32,83,101,108,108), true, function(_0xF8DB)
_0xF23A.cfg().autoSell = _0xF8DB
end,string.char(100,111,108,108,97,114,45,115,105,103,110))
local _0x6DF8 = _0xD367:Toggle(string.char(70,105,108,108,32,65,108,108,32,69,97,115,101,108,115,32,70,105,114,115,116), false, function(_0xF8DB)
_0xF23A.cfg().fillAll = _0xF8DB
end,string.char(108,97,121,111,117,116,45,103,114,105,100))
local _0x3608 = _0xD367:Slider(string.char(74,101,100,97,32,97,110,116,97,114,32,116,117,103,97,115,32,40,48,46,49,115,41), 0, 300, 0, function(_0xF8DB)
_0xF23A.cfg().delay = _0xF8DB / 10
end)
_0xD367:Button(string.char(83,101,108,108,32,65,108,108,32,70,105,110,105,115,104,101,100,32,78,111,119), function()
local _0x25E9, _0x5006, _0x8C75 = pcall(_0xF23A.sellAllFinished)
if _0x25E9 and _0x5006 and _0x5006 > 0 then
_0x79E3:Set(string.format(string.char(84,101,114,106,117,97,108,32,37,100,32,108,117,107,105,115,97,110,32,40,43,36,37,100,41), _0x5006, _0x8C75 or 0))
else
_0x79E3:Set(string.char(84,105,100,97,107,32,97,100,97,32,108,117,107,105,115,97,110,32,115,101,108,101,115,97,105))
end
_0xE596()
end,string.char(115,104,111,112,112,105,110,103,45,99,97,114,116))local _0x76CA = _0xCC09:CreateFolder(string.char(87,69,66,72,79,79,75),string.char(109,101,115,115,97,103,101,45,99,105,114,99,108,101))
local _0x721C = _0x76CA:Label(string.char(83,105,97,112))
_0x6AD3.onStatus = function(_0xADED) _0x721C:Set(_0xADED) end
local _0x5920 = _0x76CA:InputRow(string.char(85,82,76,32,119,101,98,104,111,111,107,32,68,105,115,99,111,114,100),string.char(83,105,109,112,97,110,32,85,82,76), function(text)
_0x6AD3.cfg().url = tostring(text or"")
_0x721C:Set(#_0x6AD3.cfg().url > 0 andstring.char(85,82,76,32,100,105,115,105,109,112,97,110)orstring.char(85,82,76,32,107,111,115,111,110,103))
end)pcall(function()
if _0x5920 and _0x5920.Box then
_0x5920.Box.FocusLost:Connect(function()
_0x6AD3.cfg().url = tostring(_0x5920:Get() or"")
end)
end
end)
_0x5920:Set(_0x6AD3.cfg().url)
local _0x2068 = _0x76CA:Toggle(string.char(65,107,116,105,102,107,97,110,32,87,101,98,104,111,111,107), false, function(on)
_0x6AD3.setEnabled(on)
end,string.char(115,101,110,100))
local _0x44A2
local _0xFC66 = _0x76CA:Slider(string.char(73,110,116,101,114,118,97,108,32,107,105,114,105,109,32,40,109,101,110,105,116,41), 1, 720, 60, function(_0xF8DB)
_0x6AD3.cfg().intervalMin = _0xF8DB
if _0x44A2 then _0x44A2:Set(string.char(91).. _0x6AD3.hourText(_0xF8DB) ..string.char(93)) end
_0x6AD3.restart()
end)_0x44A2 = _0x76CA:Label(string.char(91,49,32,106,97,109,93))
_0x44A2:Set(string.char(91).. _0x6AD3.hourText(_0xFC66:Get()) ..string.char(93))
_0x76CA:Button(string.char(84,101,115,116,32,87,101,98,104,111,111,107,32,78,111,119), function()
local _0x25E9, _0x461A = _0x6AD3.send()
_0x721C:Set(_0x25E9 andstring.char(87,101,98,104,111,111,107,32,116,101,115,116,32,116,101,114,107,105,114,105,109)or (string.char(71,97,103,97,108,58,32).. tostring(_0x461A)))
end,string.char(115,101,110,100))local _0x1D60 = _0xCC09:CreateFolder(string.char(77,73,83,67,32,118,49,46,56),string.char(115,101,116,116,105,110,103,115))
local _0x0B89 = _0x1D60:Label(string.char(83,105,97,112))
_0xE5E2 = _0x1D60:Label("")
_0x1D60:ThemePicker(string.char(84,101,109,97,32,85,73),string.char(112,97,108,101,116,116,101))local _0xA053 = _0x1D60:Toggle(string.char(70,80,83,32,66,111,111,115,116,32,40,116,101,114,109,97,115,117,107,32,116,101,114,114,97,105,110,41), false, function(on)
if on then
task.spawn(function()
_0x1B16.run(function(_0xADED) _0x0B89:Set(_0xADED) end)
end)
else
_0x1B16.stop()
_0x0B89:Set(string.char(70,80,83,32,66,111,111,115,116,32,79,70,70))
end
end,string.char(103,97,117,103,101))
local _0xD87A = _0x1D60:Toggle(string.char(65,110,116,105,45,65,70,75), false, function(on)
_0x90A7.setOn(on)
_0x0B89:Set(on andstring.char(65,110,116,105,45,65,70,75,32,79,78)orstring.char(65,110,116,105,45,65,70,75,32,79,70,70))
end,string.char(99,108,111,99,107))
local _0xB36F = _0x1D60:Toggle(string.char(65,70,75,32,77,111,100,101,32,40,108,97,121,97,114,32,104,105,116,97,109,32,43,32,105,110,102,111,41), false, function(on)
_0x9235.setOn(on)
_0x0B89:Set(on andstring.char(65,70,75,32,77,111,100,101,32,79,78,32,40,112,97,110,101,108,32,85,73,32,116,101,116,97,112,32,100,105,32,97,116,97,115,41)orstring.char(65,70,75,32,77,111,100,101,32,79,70,70))
end,string.char(109,111,110,105,116,111,114))
local _0x8981 = _0x1D60:Toggle(string.char(67,97,109,32,76,111,99,107,32,40,107,97,109,101,114,97,32,100,105,97,109,32,100,105,32,108,97,110,103,105,116,41), false, function(on)
_0x77CC.setOn(on)
_0x0B89:Set(on andstring.char(67,97,109,32,76,111,99,107,32,79,78)orstring.char(67,97,109,32,76,111,99,107,32,79,70,70))
end,string.char(99,97,109,101,114,97))local _0xE07B = _0x1D60:Toggle(string.char(65,110,116,105,32,76,97,103,32,40,98,108,111,107,32,116,101,107,115,116,117,114,47,109,101,115,104,47,115,111,117,110,100,41), false, function(on)
_0x13DA.setOn(on, function(_0xADED) _0x0B89:Set(_0xADED) end)
end,string.char(122,97,112))
local _0x2D74 = _0x1D60:Toggle(string.char(65,110,116,105,32,76,97,103,58,32,97,110,105,109,97,115,105,32,106,117,103,97), false, function(on)
_0x13DA.setAnim(on)
end,string.char(97,99,116,105,118,105,116,121))local _0x3856 = _0x1D60:Toggle(string.char(70,80,83,32,77,111,110,105,116,111,114,32,40,107,97,112,115,117,108,32,110,101,111,110,41), false, function(on)
_0x0B52.setOn(on)
_0x0B89:Set(on andstring.char(70,80,83,32,77,111,110,105,116,111,114,32,79,78)orstring.char(70,80,83,32,77,111,110,105,116,111,114,32,79,70,70))
end,string.char(97,99,116,105,118,105,116,121))local _0x66A0 = _0x1D60:Dropdown(string.char(77,111,100,101,32,103,101,114,97,107), {string.char(73,78,83,84,65,78,84),string.char(84,87,69,69,78)}, function(_0xF8DB)
_0x76B3.mode = (_0xF8DB ==string.char(84,87,69,69,78)) andstring.char(116,119,101,101,110)orstring.char(105,110,115,116,97,110,116)end,string.char(109,111,118,101))
_0x66A0:Set(_0x76B3.mode ==string.char(116,119,101,101,110)andstring.char(84,87,69,69,78)orstring.char(73,78,83,84,65,78,84))
local _0x1AC0 = _0x1D60:Slider(string.char(84,119,101,101,110,32,115,112,101,101,100), 30, 5000, _0x76B3.speed, function(_0xF8DB)
_0x76B3.speed = _0xF8DB
end)local _0xC6F5 = _0xCC09:CreateFolder(string.char(67,79,78,70,73,71),string.char(115,97,118,101))
local _0xF4BC = _0xC6F5:Label(string.char(83,105,97,112))
local _0x583D = _0x8E54:CreateConfig(string.char(90,72,88,95,82,111,98,117,114,98,105,97),string.char(100,101,102,97,117,108,116))_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,111,110), _0x228A, false)
_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,114,101,116,114,121), _0xCEEA, true)
_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,115,116,117,99,107), _0xC405, true)
_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,115,116,117,99,107,95,116), _0x317A, 60)
_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,112,111,115,116), _0x83C8, 0)
_0x583D:Register(string.char(100,101,108,105,118,101,114,121,95,114,101,116,114,121,95,105), _0x29E9, 0)_0x583D:Register(string.char(109,97,114,107,101,116,95,111,110), _0xB794, false)
_0x583D:Register(string.char(109,97,114,107,101,116,95,99,97,114,116), _0x57BA, true)
_0x583D:Register(string.char(109,97,114,107,101,116,95,102,108,121), _0x0464, false)
_0x583D:Register(string.char(109,97,114,107,101,116,95,100,101,108,97,121), _0x338B, 0)_0x583D:Register(string.char(112,108,97,121,101,114,95,114,101,99,111,118,101,114), _0xD673, false)
_0x583D:Register(string.char(112,108,97,121,101,114,95,97,110,116,105,102,97,105,110,116), _0x00B8, false)
_0x583D:Register(string.char(112,108,97,121,101,114,95,115,101,108,102,99,97,114,101), _0x7E25, false)
_0x583D:Register(string.char(112,108,97,121,101,114,95,108,111,119), _0x26B5, 25)
_0x583D:Register(string.char(112,108,97,121,101,114,95,116,97,114,103,101,116), _0x704C, 90)
_0x583D:Register(string.char(112,108,97,121,101,114,95,99,97,115,104,102,111,111,100), _0x0ABE, false)
for _, _0x5006 in ipairs(_0x9D7D) do
_0x583D:Register(string.char(112,108,97,121,101,114,95,110,101,101,100,95).. _0x5006, _0x6F98[_0x5006], false)
end_0x583D:Register(string.char(115,107,105,108,108,115,95,111,110), _0x8BCF, false)
_0x583D:Register(string.char(115,107,105,108,108,115,95,102,111,99,117,115), _0x3241, {string.char(65,108,108,32,40,76,111,119,101,115,116,32,70,105,114,115,116,41)})
_0x583D:Register(string.char(115,107,105,108,108,115,95,116,97,114,103,101,116), _0xD98D, 10)_0x583D:Register(string.char(109,105,115,99,95,98,111,111,115,116), _0xA053, false)
_0x583D:Register(string.char(109,105,115,99,95,97,102,107), _0xD87A, false)
_0x583D:Register(string.char(109,105,115,99,95,97,102,107,109,111,100,101), _0xB36F, false)
_0x583D:Register(string.char(105,110,115,116,102,105,115,104,95,111,110), _0xBDDE, false)
_0x583D:Register(string.char(109,105,115,99,95,99,97,109), _0x8981, false)
_0x583D:Register(string.char(109,105,115,99,95,97,110,116,105,108,97,103), _0xE07B, false)
_0x583D:Register(string.char(109,105,115,99,95,97,110,116,105,97,110,105,109), _0x2D74, false)
_0x583D:Register(string.char(109,105,115,99,95,102,112,115,109,111,110), _0x3856, false)
_0x583D:Register(string.char(109,105,115,99,95,109,111,100,101), _0x66A0,string.char(73,78,83,84,65,78,84))
_0x583D:Register(string.char(109,105,115,99,95,115,112,101,101,100), _0x1AC0, 200)_0x583D:Register(string.char(99,111,111,107,95,111,110), _0x4324, false)
_0x583D:Register(string.char(99,111,111,107,95,102,108,121), _0xCA60, false)
_0x583D:Register(string.char(99,111,111,107,95,100,101,108,97,121), _0xFD51, 0)
_0x583D:Register(string.char(102,105,115,104,105,110,103,95,111,110), _0x4874, false)
_0x583D:Register(string.char(102,105,115,104,105,110,103,95,100,101,108,97,121), _0xC625, 0)
_0x583D:Register(string.char(112,97,105,110,116,95,111,110), _0x10F5, false)
_0x583D:Register(string.char(112,97,105,110,116,95,115,101,108,108), _0xC388, true)
_0x583D:Register(string.char(112,97,105,110,116,95,102,105,108,108,97,108,108), _0x6DF8, false)
_0x583D:Register(string.char(112,97,105,110,116,95,100,101,108,97,121), _0x3608, 0)_0x583D:Register(string.char(119,101,98,104,111,111,107,95,111,110), _0x2068, false)
_0x583D:Register(string.char(119,101,98,104,111,111,107,95,117,114,108), _0x5920,"")
_0x583D:Register(string.char(119,101,98,104,111,111,107,95,105,110,116,101,114,118,97,108,95,109,105,110), _0xFC66, 60)local function _0x8334()
local _0xD0AE = _0x64C2.cfg()
_0xD0AE.retryOn = _0xCEEA:Get()
_0xD0AE.stuckOn = _0xC405:Get()
_0xD0AE.stuckTimeout = _0x317A:Get()
_0xD0AE.postDelay = _0x83C8:Get() / 10
_0xD0AE.retryInterval = _0x29E9:Get() / 100
end
local function _0xC40E()
local _0x7D40 = _0xD5F1.cfg()
_0x7D40.autoCart = _0x57BA:Get()
_0x7D40.flyWait = _0x0464:Get()
if not _0x7D40.flyWait then pcall(_0xD5F1.leaveSky) end
_0x7D40.delayPerSpot = _0x338B:Get() / 10
end
local function _0x4E8B()
local _0x82A0 = _0xE4EF.cfg()
_0x82A0.selfCareOn = _0x7E25:Get()
_0x82A0.antiFaintOn = _0x00B8:Get()
_0x82A0.recoverOn = _0xD673:Get()
_0x82A0.allowCashFood = _0x0ABE:Get()
_0x82A0.lowPct = _0x26B5:Get()
_0x82A0.targetPct = _0x704C:Get()
for _, _0x5006 in ipairs(_0x9D7D) do
_0x82A0.needs[_0x5006] = _0x6F98[_0x5006]:Get()
end
_0xE4EF.toggle()
end
local function _0x05EA()
local _0x63F8 = _0xF44A.cfg()
local _0x0EF9 = _0x3241:Get()
if type(_0x0EF9) ==string.char(115,116,114,105,110,103)then _0x0EF9 = { _0x0EF9 } end
if type(_0x0EF9) ~=string.char(116,97,98,108,101)then _0x0EF9 = {} end
_0x63F8.focus = _0x0EF9
_0x63F8.targetLevel = _0xD98D:Get()
_0xF44A.setEnabled(_0x8BCF:Get() and true or false)
_0xF718()
end
local function _0x2844()
_0x76B3.speed = _0x1AC0:Get()
_0x76B3.mode = (_0x66A0:Get() ==string.char(84,87,69,69,78)) andstring.char(116,119,101,101,110)orstring.char(105,110,115,116,97,110,116)_0x77CC.setOn(_0x8981:Get())
_0x90A7.setOn(_0xD87A:Get())
_0x9235.setOn(_0xB36F:Get())_0x13DA.setAnim(_0x2D74:Get())
_0x13DA.setOn(_0xE07B:Get(), function(_0xADED) _0x0B89:Set(_0xADED) end)
_0x0B52.setOn(_0x3856:Get())
end
local function _0x1C4B()
local _0x9A06 = _0x4A1A.cfg()
_0x9A06.flyWait = _0xCA60:Get()
_0x9A06.delay = _0xFD51:Get() / 10
local _0xD200 = _0x4339.cfg()
_0xD200.delay = _0xC625:Get() / 10
local _0x9260 = _0xF23A.cfg()
_0x9260.autoSell = _0xC388:Get()
_0x9260.fillAll = _0x6DF8:Get()
_0x9260.delay = _0x3608:Get() / 10
_0xE596()
end
local function _0x8FD7()
local _0x396C = _0x6AD3.cfg()
_0x396C.url = tostring(_0x5920:Get() or"")
_0x396C.intervalMin = _0xFC66:Get()
_0x44A2:Set(string.char(91).. _0x6AD3.hourText(_0x396C.intervalMin) ..string.char(93))
_0x6AD3.setEnabled(_0x2068:Get() and true or false)
endlocal function _0x4925()
local _0xCBE3 = {
{string.char(100,101,108,105,118,101,114,121), _0x228A, _0x288E },
{string.char(109,97,114,107,101,116), _0xB794, _0xF710 },
{string.char(99,111,111,107), _0x4324, function(_0xF8DB) return setJobEnabled(string.char(99,111,111,107), _0xF8DB) end },
{string.char(102,105,115,104,105,110,103), _0x4874, function(_0xF8DB) return setJobEnabled(string.char(102,105,115,104,105,110,103), _0xF8DB) end },
{string.char(105,110,115,116,102,105,115,104), _0xBDDE, function(_0xF8DB) return setJobEnabled(string.char(105,110,115,116,102,105,115,104), _0xF8DB) end },
{string.char(112,97,105,110,116), _0x10F5, function(_0xF8DB) return setJobEnabled(string.char(112,97,105,110,116), _0xF8DB) end },
{string.char(115,107,105,108,108,115), _0x8BCF, function(_0xF8DB) return setJobEnabled(string.char(115,107,105,108,108,115), _0xF8DB) end },
}
local _0x4065 = false
for _, ent in ipairs(_0xCBE3) do
local _0xE019 = ent[2]
local _0xB9EF = ent[3]
if _0xE019:Get() and not _0x4065 then
if not _0xB9EF(true) then _0xE019:Set(false) end
_0x4065 = true
elseif _0xE019:Get() then
_0xE019:Set(false)_0xB9EF(false)
else
_0xB9EF(false)
end
end
endlocal function _0xD29F()
if _0xA053:Get() then
task.spawn(function()
_0x1B16.run(function(_0xADED) _0x0B89:Set(_0xADED) end)
end)
else
_0x1B16.stop()
_0x0B89:Set(string.char(70,80,83,32,66,111,111,115,116,32,79,70,70))
end
end
local function _0x7BF4()
pcall(_0x8334)
pcall(_0xC40E)
pcall(_0x4E8B)
pcall(_0x05EA)
pcall(_0x2844)
pcall(_0x1C4B)
pcall(_0x8FD7)
pcall(_0x4925)
pcall(_0xD29F)
endlocal _0xFB73 = _0xC6F5:InputRow(string.char(78,97,109,97,32,99,111,110,102,105,103,32,98,97,114,117),string.char(66,117,97,116,32,47,32,83,105,109,112,97,110), function(text)
local _0x25E9, _0x9E9B = _0x583D:SaveAs(text)
if _0x25E9 then _0xF4BC:Set(string.char(84,101,114,115,105,109,112,97,110,58,32).. tostring(_0x9E9B))
else _0xF4BC:Set(string.char(71,97,103,97,108,58,32).. tostring(_0x9E9B)) end
end)
local _0x7A05
_0x7A05 = _0xC6F5:ConfigList(string.char(68,97,102,116,97,114,32,99,111,110,102,105,103), _0x583D:List(), {
onSelect = function() end,
onRename = function(old, new) return _0x583D:Rename(old, new) end,
onDelete = function(_0xDAF7) return _0x583D:Delete(_0xDAF7) end,
onRefresh = function() return _0x583D:Refresh() end,
},string.char(102,111,108,100,101,114))
_0xC6F5:Button(string.char(76,111,97,100,32,99,111,110,102,105,103,32,116,101,114,112,105,108,105,104), function()
local _0xABD5 = _0x7A05:Get()
if not _0xABD5 then _0xF4BC:Set(string.char(80,105,108,105,104,32,99,111,110,102,105,103,32,100,117,108,117,32,100,105,32,100,97,102,116,97,114)); return end
local _0x25E9, _0x9E9B = _0x583D:LoadFrom(_0xABD5)
if _0x25E9 then
_0x7BF4()
_0xF4BC:Set(string.char(68,105,109,117,97,116,58,32).. tostring(_0x9E9B))
else
_0xF4BC:Set(string.char(71,97,103,97,108,32,108,111,97,100,58,32).. tostring(_0x9E9B))
end
end,string.char(100,111,119,110,108,111,97,100))
_0xC6F5:Button(string.char(79,118,101,114,119,114,105,116,101,32,47,32,83,97,118,101,32,107,101,32,116,101,114,112,105,108,105,104), function()
local _0xABD5 = _0x7A05:Get()
if not _0xABD5 then _0xF4BC:Set(string.char(80,105,108,105,104,32,99,111,110,102,105,103,32,100,117,108,117,32,100,105,32,100,97,102,116,97,114)); return end
local _0x25E9, _0x9E9B = _0x583D:SaveAs(_0xABD5)
if _0x25E9 then _0xF4BC:Set(string.char(68,105,116,105,109,112,97,58,32).. tostring(_0x9E9B))
else _0xF4BC:Set(string.char(71,97,103,97,108,58,32).. tostring(_0x9E9B)) end
end,string.char(115,97,118,101))
_0xC6F5:Button(string.char(68,101,108,101,116,101,32,99,111,110,102,105,103,32,116,101,114,112,105,108,105,104), function()
local _0xABD5 = _0x7A05:Get()
if not _0xABD5 then _0xF4BC:Set(string.char(80,105,108,105,104,32,99,111,110,102,105,103,32,100,117,108,117,32,100,105,32,100,97,102,116,97,114)); return end
local _0x25E9, _0x461A = _0x583D:Delete(_0xABD5)
if _0x25E9 then
_0x7A05:SetItems(_0x583D:List())
_0xF4BC:Set(string.char(68,105,104,97,112,117,115,58,32).. tostring(_0xABD5))
else
_0xF4BC:Set(string.char(71,97,103,97,108,32,104,97,112,117,115,58,32).. tostring(_0x461A))
end
end,string.char(116,114,97,115,104,45,50))
_0xC6F5:Button(string.char(82,101,102,114,101,115,104,32,100,97,102,116,97,114,32,99,111,110,102,105,103), function()
_0x7A05:SetItems(_0x583D:Refresh())
_0xF4BC:Set(string.char(68,97,102,116,97,114,32,100,105,45,114,101,102,114,101,115,104))
end,string.char(114,101,102,114,101,115,104,45,99,119))
local _0xF44C = _0xC6F5:Button(string.char(83,101,116,32,65,117,116,111,32,76,111,97,100,32,40,112,97,107,97,105,32,116,101,114,112,105,108,105,104,41), function()
local _0xABD5 = _0x7A05:Get()
if not _0xABD5 then _0xF4BC:Set(string.char(80,105,108,105,104,32,99,111,110,102,105,103,32,100,117,108,117,32,100,105,32,100,97,102,116,97,114)); return end
_0x583D:SetCurrent(_0xABD5)
local _0x25E9, _0x461A = _0x583D:SetAutoLoad(true)
if _0x25E9 then _0xF4BC:Set(string.char(65,117,116,111,32,108,111,97,100,32,79,78,58,32).. tostring(_0xABD5))
else _0xF4BC:Set(string.char(71,97,103,97,108,58,32).. tostring(_0x461A)) end
end,string.char(115,97,118,101))
_0xC6F5:Button(string.char(82,101,109,111,118,101,32,65,117,116,111,32,76,111,97,100), function()
local _0x25E9, _0x461A = _0x583D:SetAutoLoad(false)
if _0x25E9 then _0xF4BC:Set(string.char(65,117,116,111,32,108,111,97,100,32,79,70,70))
else _0xF4BC:Set(string.char(71,97,103,97,108,58,32).. tostring(_0x461A)) end
end,string.char(114,101,102,114,101,115,104,45,99,119))pcall(function()
_0x583D:Load()
_0x7BF4()
end)
_0x8E54:Start()local _0xA206, _0x68CB, _0x7622, _0x6D11 ="","","",""_0xBE14(function()
task.spawn(function()
while true do
local _0x25E9, _0x461A = pcall(function()local _0xB6A7 = _0xE4EF.needsAttention()
if _0xB6A7 and not _0x5E7C then_0xAFE9 = {}
for _0x6DA7, _0x2607 in pairs(_0x5210) do
if _0x2607.get().enabled then
_0xAFE9[#_0xAFE9 + 1] = _0x6DA7
end
end
if #_0xAFE9 > 0 then
for _, _0x6DA7 in ipairs(_0xAFE9) do
local _0x2607 = _0x5210[_0x6DA7]
if _0x2607 then pcall(_0x2607.on, false) end
end
_0x3F6C(string.char(90,72,88),string.char(74,111,98,32,100,105,116,97,104,97,110,58,32,80,108,97,121,101,114,32,98,101,107,101,114,106,97,32,40).. table.concat(_0xAFE9,string.char(44,32)) ..string.char(41))
end
_0x5E7C = true
endif _0xB6A7 or _0x5E7C then
pcall(_0xE4EF.step)
task.wait(0.1)
endif _0x5E7C and not _0xE4EF.needsAttention() then
for _, _0x6DA7 in ipairs(_0xAFE9) do
local _0x2607 = _0x5210[_0x6DA7]
if _0x2607 then pcall(_0x2607.on, true) end
end
if #_0xAFE9 > 0 then
_0x3F6C(string.char(90,72,88),string.char(74,111,98,32,100,105,108,97,110,106,117,116,107,97,110,32,115,101,116,101,108,97,104,32,80,108,97,121,101,114,32,115,101,108,101,115,97,105))
end
_0xAFE9 = {}
_0x5E7C = false
end
local _0x2DF5 = _0x5E7C or _0xE4EF.isWorking()if _0x64C2.cfg().enabled and not _0x2DF5 then
_0x64C2.step()
local _0xADED = _0x64C2.status or""if _0xADED ~= _0xA206 then
_0xA206 = _0xADED
_0xE6A3:Set(_0xADED)
end
endif _0xD5F1.cfg().enabled and not _0x2DF5 then
_0xD5F1.step()
local _0xADED = _0xD5F1.status or""local _0x20A0 = _0xD5F1.waterPct and _0xD5F1.waterPct() or nil
if _0x20A0 then _0xADED = _0xADED ..string.char(32,124,32,97,105,114,32).. _0x20A0 ..string.char(37)end
if _0xADED ~= _0x68CB then
_0x68CB = _0xADED
_0x769D:Set(_0xADED)
end
endif not _0x2DF5 and not _0xE4EF.isWorking() thenlocal _0xEF4E, _0x17D1 = pcall(function()
if _0x4A1A.cfg().enabled then
_0x4A1A.step()
elseif _0x4339.cfg().enabled then
_0x4339.step()
elseif _0x1E50.cfg().enabled then
_0x1E50.step()
elseif _0xF23A.cfg().enabled then
_0xF23A.step()
end
end)
if not _0xEF4E then
_0x3F6C(string.char(90,72,88),string.char(106,111,98,32,101,114,114,111,114,58,32).. tostring(_0x17D1))
local _0xC3C3 = _0x4A1A.cfg().enabled and _0x4A1A
or _0x4339.cfg().enabled and _0x4339
or _0xF23A.cfg().enabled and _0xF23A
if _0xC3C3 then _0xC3C3.status =string.char(69,82,82,79,82,58,32).. tostring(_0x17D1) end
task.wait(0.5)
end
endif _0xF44A.cfg().enabled then
local _0x94E7 = _0x64C2.cfg().enabled or _0xD5F1.cfg().enabled
or _0x4A1A.cfg().enabled
or _0x4339.cfg().enabled or _0x1E50.cfg().enabled
or _0xF23A.cfg().enabled
if _0xE4EF.isWorking() or _0xE4EF.needsAttention() then
_0xF44A.status =string.char(68,105,116,97,104,97,110,58,32,84,97,107,101,32,67,97,114,101,32,111,102,32,77,121,115,101,108,102,32,115,101,100,97,110,103,32,98,101,107,101,114,106,97)elseif _0x94E7 or _0x2DF5 then
_0xF44A.status =string.char(68,105,116,97,104,97,110,58,32,106,111,98,32,115,101,100,97,110,103,32,106,97,108,97,110,32,40,109,97,116,105,107,97,110,32,106,111,98,32,100,117,108,117,41)else
_0xF44A.step()
end
end
local _0x4541 = _0xF44A.status or""if _0x4541 ~= _0x6D11 then
_0x6D11 = _0x4541
_0xB561:Set(_0x4541)
endlocal _0x4F7C = _0xE4EF.status or""if _0x4F7C ~= _0x7622 then
_0x7622 = _0x4F7C
_0x6902:Set(_0x4F7C)
end
task.wait(0.05)
end)
if not _0x25E9 then
_0x3F6C(string.char(90,72,88),string.char(108,111,111,112,58,32).. tostring(_0x461A))
task.wait(0.5)
end
end
end)
end,string.char(109,97,105,110,32,108,111,111,112))_0xBE14(function()
task.spawn(function()
while true do
task.wait(5)
pcall(_0xF718)
pcall(_0xE596)
end
end)
end,string.char(108,97,98,101,108,32,114,101,102,114,101,115,104))_0xBE14(function()
task.spawn(function()
while true do
task.wait(1)
local _0xD0AE = _0x64C2.cfg()
if _0xD0AE.enabled and _0xD0AE.stuckOn and _0x64C2.isRunning() and not _0xE4EF.isWorking() then
if tick() - _0x64C2.lastProgress() > _0xD0AE.stuckTimeout then
_0x3F6C(string.char(68,69,76,73,86,69,82,89),string.char(83,84,85,67,75,32).. tostring(_0xD0AE.stuckTimeout) ..string.char(115,32,45,32,117,108,97,110,103,32,115,104,105,102,116))
pcall(_0x64C2.stop)
task.wait(2)
if _0xD0AE.enabled then pcall(_0x64C2.start) end
end
end
end
end)
end,string.char(108,111,111,112,32,115,116,117,99,107))_0xBE14(function()
if not _0x1E36 then
_0x3F6C(string.char(90,72,88),string.char(69,99,111,110,111,109,121,69,118,101,110,116,32,116,105,100,97,107,32,100,105,116,101,109,117,107,97,110,32,40,105,110,102,111,32,43,99,111,105,110,32,112,97,107,97,105,32,115,101,108,105,115,105,104,32,115,97,108,100,111,41))task.spawn(function()
local _0xE0F0 = tonumber(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101))) or 0
while true do
task.wait(1)
local _0xD15D = tonumber(_0x29D5:GetAttribute(string.char(69,99,111,110,111,109,121,66,97,108,97,110,99,101))) or _0xE0F0
if _0xD15D > _0xE0F0 then
pcall(_0x9235.reportGain, _0xD15D - _0xE0F0,string.char(111,116,104,101,114))
end
_0xE0F0 = _0xD15D
end
end)
return
end
_0x1E36.OnClientEvent:Connect(function(data)
pcall(function()
if type(data) ~=string.char(116,97,98,108,101)then return end
if data.Type ~=string.char(66,97,108,97,110,99,101)then return end
local _0x2E21 = tonumber(data.Delta) or 0
if _0x2E21 <= 0 then return end
local _0xFF81 = {
JobEarnings =string.char(106,111,98,32,116,97,115,107),
Task =string.char(106,111,98,32,116,97,115,107),
Salary =string.char(115,97,108,97,114,121),
Shop =string.char(115,104,111,112),
Tip =string.char(116,105,112),
Sell =string.char(115,101,108,108),
LevelUp =string.char(108,101,118,101,108,32,117,112),
Quest =string.char(113,117,101,115,116),
Daily =string.char(100,97,105,108,121),
Gift =string.char(103,105,102,116),
Refund =string.char(114,101,102,117,110,100),
}
local _0x7406 = tostring(data.Reason orstring.char(111,116,104,101,114))
_0x9235.reportGain(_0x2E21, _0xFF81[_0x7406] or _0x7406)
end)
end)
_0x3F6C(string.char(90,72,88),string.char(69,99,111,110,111,109,121,69,118,101,110,116,32,116,101,114,112,97,115,97,110,103,32,40,105,110,102,111,32,43,99,111,105,110,32,97,107,116,105,102,41))
end,string.char(101,99,111,110,111,109,121,32,101,118,101,110,116))
_0xBE14(function()
if not _0xB494 then
_0x3F6C(string.char(90,72,88),string.char(74,111,98,69,118,101,110,116,32,116,105,100,97,107,32,100,105,116,101,109,117,107,97,110))
return
end
_0xB494.OnClientEvent:Connect(function(data)
pcall(function() _0x64C2.onEvent(data) end)
pcall(function() _0xD5F1.onEvent(data) end)
end)
end,string.char(74,111,98,69,118,101,110,116,32,104,117,98))
_0x3F6C(string.char(90,72,88),string.char(90,72,88,32,82,79,66,85,82,66,73,65,32,118,50,46,53,49,32,115,105,97,112,32,45,32,68,101,108,105,118,101,114,121,32,118,54,46,50,32,43,32,77,97,114,107,101,116,32,118,53,46,55,32,43,32,80,108,97,121,101,114,32,118,49,46,53,32,43,32,83,107,105,108,108,115,32,118,49,46,49,32,43,32,67,111,111,107,47,70,105,115,104,105,110,103,47,80,97,105,110,116,105,110,103,32,43,32,87,101,98,104,111,111,107,32,43,32,65,70,75,32,43,32,65,110,116,105,76,97,103,32,43,32,70,112,115,77,111,110))
