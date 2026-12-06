
    duelEnemy = function(player)
        return sevenxHvhDuelEnemy(player)
    end,
    updateKatana = function()
        sevenxHvhUpdateKatanaUsers()
        return sevenxHvhKatanaState
    end,
    isKnifeTarget = function(player)
        return sevenxHvhIsKnifeCached(player)
    end,
    effects = function(item)
        sevenxHvhPlayAttackEffects(item)
    end,
    useItemRemote = function()
        return sevenxHvhUseItemRemote()
    end,
    slotIndex = SEVENX_HVH_SLOT_INDEX,
}

local function sevenxRegisterHvh(env)
    env.SEVENX_HVH_API = SEVENX_HVH_API_TABLE
    env.SEVENX_HVH_SET = function(kind, on)
        if kind == "gun" then
            sevenxHvhState.gun = on and true or false
            sevenxHvhSetStats("gun", sevenxHvhState.gun)
        elseif kind == "melee" then
            sevenxHvhState.melee = on and true or false
            sevenxHvhSetStats("melee", sevenxHvhState.melee)
        elseif kind == "orbit" then
            sevenxHvhSetOrbit(on)
        elseif kind == "void" then
            sevenxHvhSetVoid(on)
        elseif kind == "tp" then
            sevenxHvhSetTp(on)
        elseif kind == "rage" then
            sevenxHvhSetRage(on)
        end
    end
    env.SEVENX_HVH_CFG = function(key, value)
        sevenxHvhState.settings[key] = value
        if key == "wswitch" then
            sevenxHvhSwitchAt = 0
            sevenxHvhEmptySince = nil
        end
        sevenxHvhUndergroundSync()
    end
end
sevenxRegisterHvh(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterHvh(sevenxG) end
    end
end)
end

do
local sevenxUeExp = { melee = false, meleePct = 35, dash = false, dashPct = 35, reload = false, controller = nil, conn = nil, meleeBase = {}, dashBase = {} }

local function sevenxUeExpController()
    if sevenxUeExp.controller then return sevenxUeExp.controller end
    local ok, ctrl = pcall(function()
        local player = game:GetService("Players").LocalPlayer
        if not player then return nil end
        local playerScripts = player:FindFirstChild("PlayerScripts")
        local controllers = playerScripts and playerScripts:FindFirstChild("Controllers")
        local module = controllers and controllers:FindFirstChild("FighterController")
        if not module and playerScripts then
            module = playerScripts:FindFirstChild("FighterController", true)
        end
        if not module then
            local modules = game:GetService("ReplicatedStorage"):FindFirstChild("Modules")
            module = modules and modules:FindFirstChild("FighterController")
        end
        if not module then return nil end
        local loaded = require(module)
        if type(loaded) == "table" then return loaded end
        return nil
    end)
    if ok and type(ctrl) == "table" then
        sevenxUeExp.controller = ctrl
        return ctrl
    end
    return nil
end

task.spawn(function()
    while true do
        task.wait(0.1)
        if sevenxUeExp.melee or sevenxUeExp.dash then
            pcall(function()
                local ctrl = sevenxUeExpController()
                local fighter = ctrl and ctrl.LocalFighter
                local items = fighter and fighter.Items
                if type(items) == "table" then
                    local meleeScale = math.min((tonumber(sevenxUeExp.meleePct) or 35) / 100, 1)
                    local dashScale = math.min((tonumber(sevenxUeExp.dashPct) or 35) / 100, 1)
                    for _, item in ipairs(items) do
                        local info = item.Info
                        if type(info) == "table" then
                            if (info.Type == "Melee" or item.Name == "Knife") and type(info.AttackCooldown) == "number" then
                                if sevenxUeExp.meleeBase[item] == nil then
                                    sevenxUeExp.meleeBase[item] = info.AttackCooldown
                                end
                                info.AttackCooldown = sevenxUeExp.melee and sevenxUeExp.meleeBase[item] * meleeScale or sevenxUeExp.meleeBase[item]
                            end
                            if type(info.DashCooldown) == "number" then
                                if sevenxUeExp.dashBase[item] == nil then
                                    sevenxUeExp.dashBase[item] = info.DashCooldown
                                end
                                info.DashCooldown = sevenxUeExp.dash and sevenxUeExp.dashBase[item] * dashScale or sevenxUeExp.dashBase[item]
                            end
                        end
                    end
                end
            end)
        end
    end
end)

local function sevenxUeExpReloadTick()
    if not sevenxUeExp.reload then return end
    pcall(function()
        local ctrl = sevenxUeExpController()
        if not ctrl then return end
        local now = tick()
        if now < (sevenxUeExp.guard or 0) then return end
        local fighter = ctrl.LocalFighter
        local item = fighter and fighter.EquippedItem
        if not item then return end
        local cooldown = item._reload_cooldown
        if not cooldown or now >= cooldown then return end
        local maxAmmo = item.Info and item.Info.MaxAmmo
        local ammoOk, ammo = pcall(item.Get, item, "Ammo")
        if not ammoOk then
            ammo = item.Data and item.Data.Ammo
        end
        if not maxAmmo or not ammo or ammo < maxAmmo then return end
        sevenxUeExp.guard = now + 0.05
        item._reload_cooldown = 0
        local slot = item.Data and item.Data.ItemIndex
        if slot ~= 1 and slot ~= 2 then return end
        pcall(fighter.EquipItem, fighter, slot == 1 and 2 or 1)
        pcall(fighter.EquipItem, fighter, slot)
    end)
end

local function sevenxUeExpEnsureReloadConn()
    if sevenxUeExp.conn then return end
    pcall(function()
        sevenxUeExp.conn = RunService.Heartbeat:Connect(sevenxUeExpReloadTick)
    end)
end

local function sevenxRegisterUeExp(env)
    env.SEVENX_UEEXP_SET = function(kind, on)
        if kind == "melee" then
            sevenxUeExp.melee = on and true or false
        elseif kind == "dash" then
            sevenxUeExp.dash = on and true or false
        elseif kind == "reload" then
            sevenxUeExp.reload = on and true or false
            if sevenxUeExp.reload then
                sevenxUeExpEnsureReloadConn()
            end
        end
    end
    env.SEVENX_UEEXP_CFG = function(kind, value)
        if kind == "melee" then
            sevenxUeExp.meleePct = tonumber(value) or 35
        elseif kind == "dash" then
            sevenxUeExp.dashPct = tonumber(value) or 35
        end
    end
end
sevenxRegisterUeExp(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterUeExp(sevenxG) end
    end
end)
end

do
local sevenxNebula = {
    on = false, mode = "ue counter", hud = true, running = false, conn = nil,
    legits = true, bots = true, maxLegits = 1, legitDelay = 3, voidSpeed = 3000,
    stay = 35, gap = 50, lead = 6,
    cycleMs = 50, flyMs = 25, boost = 100000, boostMs = 600, flySpeed = 15000,
    zigAmp = 400, zigFreq = 8, depth = 6, radius = 30,
    status = "off", hudGui = nil, hudLabel = nil, lastHud = 0,
    kicia = { t0 = 0, boostAt = 0, fly = nil, stop = nil, stopIdx = -1, spawn = nil, list = {}, last = nil },
    ue = { legit = { last = 0, inPos = false }, bot = { last = 0, inPos = false }, voidState = 2, voidT = 0, lastRandTp = 0, armT = 0 },
    tracker = {}, lastTrack = 0,
}

local function sevenxNebulaRoot()
    local char = LocalPlayer.Character
    if not char then return nil end
    local ok, root, hum = pcall(function()
        return char:FindFirstChild("HumanoidRootPart"), char:FindFirstChildOfClass("Humanoid")
    end)
    if ok and root and hum then return root, hum, char end
    return nil
end

local function sevenxNebulaVoidCFrame()
    return CFrame.new(math.random(-2500, 2500), -100000000, math.random(-2500, 2500)) * CFrame.Angles(-math.pi / 2, 0, 0)
end

local function sevenxNebulaSendVoid(root)
    root.CFrame = sevenxNebulaVoidCFrame()
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
end

local function sevenxNebulaUnderMap(pos)
    local ok, hit = pcall(function()
        return workspace:Raycast(pos + Vector3.new(0, 50, 0), Vector3.new(0, -500, 0))
    end)
    if not ok or not hit then return true end
    return hit.Position.Y < pos.Y - 20
end

local function sevenxNebulaFloorY(root)
    local ok, hit = pcall(function()
        return workspace:Raycast(root.Position + Vector3.new(0, 200, 0), Vector3.new(0, -5000, 0))
    end)
    if ok and hit then return hit.Position.Y end
    return root.Position.Y - 1000
end

local function sevenxNebulaSetStatus(text)
    sevenxNebula.status = text
end

local function sevenxNebulaRageOn()
    local rageOn = false
    pcall(function()
        local t = getfenv().Toggles
        if not t and getgenv then t = getgenv().Toggles end
        local a = t and t.ragebot_enabled
        local c = t and t.sevenx_hvh_rage
        rageOn = (a and a.Value == true) or (c and c.Value == true)
    end)
    return rageOn
end

local function sevenxNebulaTrackBots(now)
    if now - sevenxNebula.lastTrack < 0.1 then return end
    sevenxNebula.lastTrack = now
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if root and hum and hum.Health > 0 then
                local rec = sevenxNebula.tracker[player]
                if not rec then
                    rec = { pos = root.Position, t = now, flagged = 0 }
                    sevenxNebula.tracker[player] = rec
                else
                    local dist = (root.Position - rec.pos).Magnitude
                    local dt = math.max(now - rec.t, 0.016)
                    local speed = dist / dt
                    if dist > 60 or speed > 120 then
                        rec.flagged = now + 15
                    end
                    rec.pos = root.Position
                    rec.t = now
                end
            end
        end
    end
end

local function sevenxNebulaFindLegit(root)
    local best, bestDist = nil, math.huge
    local count = 0
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            local tRoot = char and char:FindFirstChild("HumanoidRootPart")
            if hum and tRoot and hum.Health > 0 then
                local rec = sevenxNebula.tracker[player]
                local isBot = rec and rec.flagged > tick()
                if not isBot then
                    count = count + 1
                    local d = (tRoot.Position - root.Position).Magnitude
                    if d < bestDist then
                        best, bestDist = player, d
                    end
                end
            end
        end
    end
    return best, count
end

local function sevenxNebulaFindBot()
    for _, player in ipairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local char = player.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                local rec = sevenxNebula.tracker[player]
                if rec and rec.flagged > tick() then
                    return player
                end
            end
        end
    end
    return nil
end

local function sevenxNebulaHud()
    if not sevenxNebula.hud then
        if sevenxNebula.hudGui then
            pcall(function() sevenxNebula.hudGui:Destroy() end)
            sevenxNebula.hudGui = nil
            sevenxNebula.hudLabel = nil
        end
        return
    end
    if not sevenxNebula.hudGui then
        pcall(function()
            local gui = Instance.new("ScreenGui")
            gui.Name = "SevenXNebulaHud"
            gui.ResetOnSpawn = false
            gui.DisplayOrder = 9990
            gui.Parent = game:GetService("CoreGui")
            local label = Instance.new("TextLabel")
            label.Size = UDim2.new(0, 340, 0, 22)
            label.Position = UDim2.new(0.5, -170, 0.12, 0)
            label.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
            label.BackgroundTransparency = 0.25
            label.TextColor3 = Color3.fromRGB(240, 240, 240)
            label.Font = Enum.Font.GothamBold
            label.TextSize = 13
            label.TextStrokeTransparency = 0.8
            label.Text = ""
            label.Parent = gui
            local corner = Instance.new("UICorner")
            corner.CornerRadius = UDim.new(0, 6)
            corner.Parent = label
            sevenxNebula.hudGui = gui
            sevenxNebula.hudLabel = label
        end)
    end
end

local function sevenxNebulaHudTitle()
    local tag = (sevenxNebula.mode == "kicia counter" and "KICIA") or (sevenxNebula.mode == "solix counter" and "SOLIX") or "UE"
    return "NEBULA COUNTER [" .. tag .. "]"
end

local function sevenxNebulaCycleTimes()
    local cycle = math.max(tonumber(sevenxNebula.cycleMs) or 50, 5) / 1000
    local flyWindow = math.min((tonumber(sevenxNebula.flyMs) or 25) / 1000, cycle * 0.95)
    return cycle, flyWindow
end

local function sevenxNebulaBuildSpawnList(spawn)
    local k = sevenxNebula.kicia
    k.spawn = spawn
    k.list = {}
    local params = RaycastParams.new()
    local depth = tonumber(sevenxNebula.depth) or 6
    local radius = tonumber(sevenxNebula.radius) or 30
    for _ = 1, 60 do
        if #k.list >= 16 then break end
        local angle = math.random() * math.pi * 2
        local dist = 4 + math.random() * math.max(radius - 4, 1)
        local origin = spawn + Vector3.new(math.cos(angle) * dist, 8, math.sin(angle) * dist)
        local ok, hit = pcall(function()
            return workspace:Raycast(origin, Vector3.new(0, -30, 0), params)
        end)
        if ok and hit and hit.Normal.Y > 0.7 then
            local spot = hit.Position - Vector3.new(0, depth, 0)
            k.list[#k.list + 1] = spot
        end
    end
end

local function sevenxNebulaResolveStop(mode, spawn)
    local depth = tonumber(sevenxNebula.depth) or 6
    local fallback = spawn - Vector3.new(0, depth, 0)
    if mode ~= "solix counter" then return fallback end
    local k = sevenxNebula.kicia
    if k.spawn ~= spawn then
        sevenxNebulaBuildSpawnList(spawn)
    end
    local n = #k.list
    if n == 0 then return fallback end
    local idx = math.random(1, n)
    if n > 1 and idx == k.last then
        idx = idx % n + 1
    end
    k.last = idx
    return k.list[idx]
end

local function sevenxNebulaKiciaStep(mode, root, dt, now)
    local k = sevenxNebula.kicia
    local t = now - k.t0
    local cycle, flyWindow = sevenxNebulaCycleTimes()
    local flying = (t % cycle) < flyWindow
    if now >= k.boostAt then
        if flying then
            k.fly = k.fly + Vector3.new(0, tonumber(sevenxNebula.boost) or 100000, 0)
        end
        k.boostAt = now + (tonumber(sevenxNebula.boostMs) or 600) / 1000
    end
    if not flying then
        local idx = math.floor(t / cycle)
        if idx ~= k.stopIdx or not k.stop then
            k.stopIdx = idx
            k.stop = sevenxNebulaResolveStop(mode, k.spawn or root.Position)
        end
        root.CFrame = CFrame.new(k.stop) * CFrame.Angles(math.pi / 2, 0, 0)
    else
        local zig = math.cos(t * (tonumber(sevenxNebula.zigFreq) or 8)) * (tonumber(sevenxNebula.zigAmp) or 400) * dt
        k.fly = k.fly + Vector3.new(zig, (tonumber(sevenxNebula.flySpeed) or 15000) * dt, 0)
        root.CFrame = CFrame.new(k.fly) * CFrame.Angles(-math.pi / 2, 0, 0)
    end
    root.AssemblyLinearVelocity = Vector3.zero
    root.AssemblyAngularVelocity = Vector3.zero
    sevenxNebulaSetStatus(flying and "flying" or "parked")
end

local function sevenxNebulaUeStep(root, hum, now, target, isLegit)
    pcall(function()
        hum.PlatformStand = true
        hum.WalkSpeed = 0
    end)
    if target then
        local tRoot = target.Character and target.Character:FindFirstChild("HumanoidRootPart")
        if tRoot then
            local slot = isLegit and sevenxNebula.ue.legit or sevenxNebula.ue.bot
            local stay = (tonumber(sevenxNebula.stay) or 35) / 100
            local gap = (tonumber(sevenxNebula.gap) or 50) / 100
            local lead = tonumber(sevenxNebula.lead) or 6
            if not slot.inPos then
                if now - slot.last >= gap then
                    slot.inPos, slot.last = true, now
                end
            elseif now - slot.last >= stay then
                sevenxNebulaSendVoid(root)
                slot.inPos, slot.last = false, now
            end
            if slot.inPos then
                local pos = tRoot.Position
                local vel = tRoot.AssemblyLinearVelocity
                if vel.Magnitude > 0.5 then
                    pos = pos + vel.Unit * lead
                end
                if sevenxNebulaUnderMap(pos) then
                    sevenxNebulaSendVoid(root)
                    sevenxNebulaSetStatus("target went under the map")
                    return
                end
                pcall(function()
                    root.CFrame = CFrame.new(pos + Vector3.new(0, 0, 1), pos + tRoot.CFrame.LookVector) * CFrame.Angles(-math.pi / 2, 0, 0)
                    root.AssemblyLinearVelocity = Vector3.zero
                end)
                sevenxNebulaSetStatus("on " .. string.sub(target.Name, 1, 14))
                return
            end
            sevenxNebulaSendVoid(root)
            sevenxNebulaSetStatus("waiting on " .. string.sub(target.Name, 1, 14))
            return
        end
    end
    local elapsed = now - sevenxNebula.ue.voidT
    if sevenxNebula.ue.voidState == 1 then
        if elapsed >= 15 then
            sevenxNebula.ue.voidState, sevenxNebula.ue.voidT = 2, now
        else
            pcall(function()
                root.AssemblyLinearVelocity = Vector3.new(0, tonumber(sevenxNebula.voidSpeed) or 3000, 0)
            end)
            if now - sevenxNebula.ue.lastRandTp >= 10 then
                sevenxNebula.ue.lastRandTp = now
                sevenxNebulaSendVoid(root)
            end
        end
    else
        local y = root.Position.Y
        local floorY = sevenxNebulaFloorY(root)
        pcall(function()
            root.CFrame = CFrame.new(root.Position.X, y - (y - floorY) * 0.5, root.Position.Z) * CFrame.Angles(-math.pi / 2, 0, 0)
        end)
        sevenxNebula.ue.voidState, sevenxNebula.ue.voidT, sevenxNebula.ue.lastRandTp = 1, now, now
    end
    sevenxNebulaSetStatus("in the void")
end

local function sevenxNebulaTick(dt)
    if not sevenxNebula.on then return end
    local now = tick()
    if sevenxNebulaRageOn() then
        sevenxNebulaSetStatus("paused - ragebot is on")
    elseif sevenxNebula.mode == "kicia counter" or sevenxNebula.mode == "solix counter" then
        local root = sevenxNebulaRoot()
        if root then
            sevenxNebulaKiciaStep(sevenxNebula.mode, root, dt, now)
        else
            sevenxNebulaSetStatus("no character")
        end
    else
        local root, hum = sevenxNebulaRoot()
        if root then
            sevenxNebulaTrackBots(now)
            local target, isLegit = nil, false
            local delay = tonumber(sevenxNebula.legitDelay) or 3
            local armed = delay <= 0 or now - sevenxNebula.ue.armT >= delay
            if sevenxNebula.legits and armed then
                local legit, count = sevenxNebulaFindLegit(root)
                if legit then
                    target, isLegit = legit, true
                elseif count > math.floor(tonumber(sevenxNebula.maxLegits) or 1) then
                    sevenxNebulaSetStatus(string.format("%d legits, over the cap", count))
                end
            end
            if not target and sevenxNebula.bots then
                target = sevenxNebulaFindBot()
            end
            sevenxNebulaUeStep(root, hum, now, target, isLegit)
            if not armed and sevenxNebula.status == "in the void" then
                sevenxNebulaSetStatus(string.format("legits arm in %.1fs", delay - (now - sevenxNebula.ue.armT)))
            end
            if #Players:GetPlayers() <= 1 then
                sevenxNebulaSetStatus("nobody in the server")
            end
        else
            sevenxNebulaSetStatus("no character")
        end
    end
    if now - sevenxNebula.lastHud >= 0.15 then
        sevenxNebula.lastHud = now
        sevenxNebulaHud()
        if sevenxNebula.hudLabel then
            pcall(function()
                local text = sevenxNebulaHudTitle() .. " - " .. sevenxNebula.status
                if sevenxNebula.hudLabel.Text ~= text then
                    sevenxNebula.hudLabel.Text = text
                end
            end)
        end
    end
end

local function sevenxNebulaStop()
    if sevenxNebula.conn then
        pcall(function() sevenxNebula.conn:Disconnect() end)
        sevenxNebula.conn = nil
    end
    sevenxNebula.running = false
    pcall(function()
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then
            hum.PlatformStand = false
        end
    end)
    if sevenxNebula.hudGui then
        pcall(function() sevenxNebula.hudGui:Destroy() end)
        sevenxNebula.hudGui = nil
        sevenxNebula.hudLabel = nil
    end
end

local function sevenxNebulaStart()
    if sevenxNebula.running then return end
    sevenxNebula.running = true
    local now = tick()
    sevenxNebula.ue.armT = now
    local root = sevenxNebulaRoot()
    if root then
        local k = sevenxNebula.kicia
        k.t0 = now
        k.boostAt = now
        k.spawn = root.Position
        k.fly = root.Position
        k.stop, k.stopIdx = nil, -1
    end
    sevenxNebula.conn = RunService.Heartbeat:Connect(function(dt)
        pcall(sevenxNebulaTick, dt)
    end)
end

local function sevenxRegisterNebula(env)
    env.SEVENX_NEBULA_SET = function(kind, on)
        if kind == "on" then
            sevenxNebula.on = on and true or false
            if sevenxNebula.on then
                sevenxNebulaStart()
            else
                sevenxNebulaStop()
                sevenxNebulaSetStatus("off")
            end
        elseif kind == "hud" then
            sevenxNebula.hud = on and true or false
            if not sevenxNebula.hud and sevenxNebula.hudGui then
                pcall(function() sevenxNebula.hudGui:Destroy() end)
                sevenxNebula.hudGui = nil
                sevenxNebula.hudLabel = nil
            end
        elseif kind == "legits" then
            sevenxNebula.legits = on and true or false
        elseif kind == "bots" then
            sevenxNebula.bots = on and true or false
        end
    end
    env.SEVENX_NEBULA_MODE = function(mode)
        if sevenxNebula.mode ~= mode then
            sevenxNebula.mode = mode
            if sevenxNebula.running then
                sevenxNebulaStop()
                sevenxNebulaStart()
            end
        end
    end
    env.SEVENX_NEBULA_CFG = function(key, value)
        if sevenxNebula[key] ~= nil then
            sevenxNebula[key] = tonumber(value) or sevenxNebula[key]
        end
    end
end
sevenxRegisterNebula(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterNebula(sevenxG) end
    end
end)
end

do
local sevenxYabu = { all = false, weapons = false, ctrl = nil, maskTarget = nil, inner = nil, addedConn = nil }

local function sevenxYabuController()
    if sevenxYabu.ctrl then return sevenxYabu.ctrl end
    local ok, ctrl = pcall(function()
        local player = game:GetService("Players").LocalPlayer
        if not player then return nil end
        local ps = player:FindFirstChild("PlayerScripts") or player:WaitForChild("PlayerScripts", 5)
        local ctrls = ps and (ps:FindFirstChild("Controllers") or ps:WaitForChild("Controllers", 5))
        local module = ctrls and ctrls:FindFirstChild("PlayerDataController")
        if not module then return nil end
        local loaded = require(module)
        if type(loaded) == "table" and type(loaded.Get) == "function" then return loaded end
        return nil
    end)
    if ok and type(ctrl) == "table" then
        sevenxYabu.ctrl = ctrl
        return ctrl
    end
    return nil
end

local function sevenxYabuCosmetics(real)
    local out = {}
    if type(real) == "table" then
        for k, v in pairs(real) do
            out[k] = v
        end
    end
    pcall(function()
        local clib = require(game:GetService("ReplicatedStorage").Modules.CosmeticLibrary)
        for name in pairs(clib.Cosmetics or {}) do
            out[name] = true
        end
    end)
    return out
end

local function sevenxYabuWeapons(real)
    local out = {}
    if type(real) == "table" then
        for k, v in pairs(real) do
            out[k] = v
        end
    end
    pcall(function()
        local ilib = require(game:GetService("ReplicatedStorage").Modules.ItemLibrary)
        for name, info in pairs(ilib.Items or {}) do
            if not out[name] and type(info) == "table" and info.Class then
                out[name] = { Name = name, Owned = true, Class = info.Class, Unlocked = true, Level = 1, XP = 0, IsFavorited = false }
            end
        end
    end)
    return out
end

local function sevenxYabuRemove()
    local target, inner = sevenxYabu.maskTarget, sevenxYabu.inner
    sevenxYabu.maskTarget, sevenxYabu.inner = nil, nil
    if target and inner then
        pcall(function() rawset(target, "Data", inner) end)
        pcall(function()
            target:GetDataChangedSignal("CosmeticInventory"):Fire(target:Get("CosmeticInventory"), "CosmeticInventory")
            target:GetDataChangedSignal("WeaponInventory"):Fire(target:Get("WeaponInventory"), "WeaponInventory")
        end)
    end
end

local function sevenxYabuInstall()
    local ctrl = sevenxYabuController()
    if not ctrl then return false, "PlayerDataController not found" end
    local current = ctrl.CurrentData
    if not current then return false, "player data still loading" end
    if sevenxYabu.maskTarget == current then return true end
    sevenxYabuRemove()
    local inner = rawget(current, "Data")
    if type(inner) ~= "table" then return false, "CurrentData.Data not ready" end
    local proxy = setmetatable({}, {
        __index = function(_, key)
            local v = inner[key]
            if key == "CosmeticInventory" and sevenxYabu.all then
                return sevenxYabuCosmetics(v)
            elseif key == "WeaponInventory" and sevenxYabu.weapons then
                return sevenxYabuWeapons(v)
            end
            return v
        end,
        __newindex = function(_, key, value)
            inner[key] = value
        end,
    })
    rawset(current, "Data", proxy)
    sevenxYabu.maskTarget, sevenxYabu.inner = current, inner
    pcall(function()
        current:GetDataChangedSignal("CosmeticInventory"):Fire(current:Get("CosmeticInventory"), "CosmeticInventory")
        current:GetDataChangedSignal("WeaponInventory"):Fire(current:Get("WeaponInventory"), "WeaponInventory")
    end)
    if not sevenxYabu.addedConn and ctrl.PlayerDataAdded then
        sevenxYabu.addedConn = ctrl.PlayerDataAdded:Connect(function()
            sevenxYabu.maskTarget = nil
            sevenxYabu.inner = nil
            if sevenxYabu.all or sevenxYabu.weapons then
                task.defer(function()
                    pcall(sevenxYabuInstall)
                end)
            end
        end)
    end
    return true
end

local function sevenxRegisterYabu(env)
    env.SEVENX_YABU_SET = function(kind, on)
        if kind == "all" then
            sevenxYabu.all = on and true or false
        elseif kind == "weapons" then
            sevenxYabu.weapons = on and true or false
        end
        if sevenxYabu.all or sevenxYabu.weapons then
            local ok, why = sevenxYabuInstall()
            if not ok and on then
                warn("[7Xwin] yabu unlock: " .. tostring(why))
            end
        else
            sevenxYabuRemove()
            if sevenxYabu.addedConn then
                pcall(function() sevenxYabu.addedConn:Disconnect() end)
                sevenxYabu.addedConn = nil
            end
        end
    end
end
sevenxRegisterYabu(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterYabu(sevenxG) end
    end
end)
end

do
local sevenxKillSound = { enabled = false, id = "103966419660274", speed = 1, volume = 1, sound = nil, conns = {} }

local function sevenxKillSoundPlay()
    if not sevenxKillSound.enabled then return end
    pcall(function()
        local id = sevenxKillSound.id
        if (not id or id == "") and getfenv().Options then
            local opt = getfenv().Options.sevenx_killsound_custom
            if opt and type(opt.Value) == "string" then
                id = opt.Value
            end
        end
        if not id or id == "" then return end
        local sound = sevenxKillSound.sound
        if not sound or not sound.Parent then
            sound = Instance.new("Sound")
            sound.Name = "SevenXKillSound"
            sound.Parent = game:GetService("SoundService")
            sevenxKillSound.sound = sound
        end
        sound.SoundId = "rbxassetid://" .. tostring(id)
        sound.PlaybackSpeed = tonumber(sevenxKillSound.speed) or 1
        sound.Volume = tonumber(sevenxKillSound.volume) or 1
        sound.TimePosition = 0
        sound:Play()
    end)
end

local function sevenxKillSoundWatch(player)
    if player == LocalPlayer then return end
    local function onChar(char)
        local hum = char:WaitForChild("Humanoid", 10)
        if hum then
            local conn = hum.Died:Connect(sevenxKillSoundPlay)
            table.insert(sevenxKillSound.conns, conn)
        end
    end
    if player.Character then
        task.spawn(onChar, player.Character)
    end
    table.insert(sevenxKillSound.conns, player.CharacterAdded:Connect(onChar))
end

local function sevenxRegisterKillSound(env)
    env.SEVENX_KILLSOUND_SET = function(kind, value)
        if kind == "enabled" then
            sevenxKillSound.enabled = value and true or false
            if sevenxKillSound.enabled then
                for _, player in ipairs(Players:GetPlayers()) do
                    sevenxKillSoundWatch(player)
                end
                table.insert(sevenxKillSound.conns, Players.PlayerAdded:Connect(sevenxKillSoundWatch))
            else
                for _, conn in ipairs(sevenxKillSound.conns) do
                    pcall(function() conn:Disconnect() end)
                end
                sevenxKillSound.conns = {}
                if sevenxKillSound.sound then
                    pcall(function() sevenxKillSound.sound:Destroy() end)
                    sevenxKillSound.sound = nil
                end
            end
        elseif kind == "id" then
            sevenxKillSound.id = tostring(value or "")
        elseif kind == "speed" then
            sevenxKillSound.speed = tonumber(value) or 1
        elseif kind == "volume" then
            sevenxKillSound.volume = tonumber(value) or 1
        end
    end
end
sevenxRegisterKillSound(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterKillSound(sevenxG) end
    end
end)
end

do
    local sevenxAvatar = { target = "ddotav1" }

    local function sevenxAvatarAttach(accessory, char)
        local handle = accessory:FindFirstChild("Handle")
        if not handle or not handle:IsA("BasePart") then return end

        handle.CanCollide = false
        handle.Massless = true

        local accAttach = handle:FindFirstChildWhichIsA("Attachment")
        if accAttach then
            for _, obj in ipairs(char:GetDescendants()) do
                if obj:IsA("Attachment") and obj.Name == accAttach.Name and obj.Parent and obj.Parent:IsA("BasePart") then
                    handle.CFrame = obj.Parent.CFrame * obj.CFrame * accAttach.CFrame:Inverse()
                    local weld = Instance.new("WeldConstraint")
                    weld.Part0 = obj.Parent
                    weld.Part1 = handle
                    weld.Parent = handle
                    accessory.Parent = char
                    return
                end
            end
        end

        local head = char:FindFirstChild("Head")
        if head and head:IsA("BasePart") then
            handle.CFrame = head.CFrame * CFrame.new(0, 0.5, 0)
            local weld = Instance.new("WeldConstraint")
            weld.Part0 = head
            weld.Part1 = handle
            weld.Parent = handle
            accessory.Parent = char
        end
    end

    local function sevenxAvatarApply(target)
        local clean = string.gsub(tostring(target or ""), "%s+", "")
        clean = string.gsub(clean, "^@", "")
        if clean == "" then return false end

        local userId = tonumber(clean)
        if not userId then
            userId = Players:GetUserIdFromNameAsync(clean)
        end

        local char = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local appearance = Players:GetCharacterAppearanceAsync(userId)

        for _, item in ipairs(char:GetChildren()) do
            if item:IsA("Accessory") or item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then
                item:Destroy()
            end
        end

        for _, item in ipairs(appearance:GetChildren()) do
            if item:IsA("Shirt") or item:IsA("Pants") or item:IsA("ShirtGraphic") or item:IsA("BodyColors") then
                item:Clone().Parent = char
            elseif item:IsA("Accessory") then
                sevenxAvatarAttach(item:Clone(), char)
            end
        end

        local head = char:FindFirstChild("Head")
        local targetHead = appearance:FindFirstChild("Head")

        if head then
            for _, child in ipairs(head:GetChildren()) do
                if child:IsA("Decal") or child:IsA("FaceControls") then
                    child:Destroy()
                end
            end

            if targetHead then
                if targetHead:IsA("MeshPart") and head:IsA("MeshPart") then
                    head.MeshId = targetHead.MeshId
                    head.TextureID = targetHead.TextureID
                end

                for _, child in ipairs(targetHead:GetChildren()) do
                    if child:IsA("Decal") or child:IsA("FaceControls") or child:IsA("SpecialMesh") then
                        local cloned = child:Clone()
                        if cloned:IsA("Decal") then
                            cloned.Name = "face"
                        end
                        cloned.Parent = head
                    end
                end
            end

            if not head:FindFirstChildWhichIsA("Decal") then
                local targetFace = appearance:FindFirstChildWhichIsA("Decal", true)
                if targetFace then
                    local newFace = targetFace:Clone()
                    newFace.Name = "face"
                    newFace.Parent = head
                end
            end
        end

        appearance:Destroy()
        return true
    end

    local function sevenxAvatarRun(target)
        task.spawn(function()
            local ok, err = pcall(sevenxAvatarApply, target)
            if not ok then
                warn("[7Xwin] avatar apply failed: " .. tostring(err))
            end
        end)
    end

    local function sevenxAvatarWatch(char)
        task.delay(1, function()
            if LocalPlayer.Character ~= char then return end
            sevenxAvatarRun(sevenxAvatar.target)
        end)
    end

    local function sevenxRegisterAvatar(env)
        env.SEVENX_AVATAR_SET = function(target)
            local clean = string.gsub(tostring(target or ""), "%s+", "")
            clean = string.gsub(clean, "^@", "")
            if clean == "" then return end
            sevenxAvatar.target = clean
            sevenxAvatarRun(clean)
        end
        env.SEVENX_AVATAR_GET = function()
            return sevenxAvatar.target
        end
    end
    sevenxRegisterAvatar(getfenv())
    pcall(function()
        if getgenv then
            local sevenxG = getgenv()
            if sevenxG then sevenxRegisterAvatar(sevenxG) end
        end
    end)

    LocalPlayer.CharacterAdded:Connect(sevenxAvatarWatch)
    if LocalPlayer.Character then
        sevenxAvatarWatch(LocalPlayer.Character)
    end
end

do
    local sevenxGod = { active = false, root = nil, original = nil, voidPos = nil, conn = nil, bound = false }
    local SEVENX_GOD_RENDER = "SevenXGodVoidRender"
    local SEVENX_GOD_CONFLICTS = { "movement_fly", "movement_mobile_fly", "anti_aim_floor_hide", "sevenx_dundi", "sevenx_hvh_underground", "sevenx_hvh_rage" }
    local sevenxGodSaved = nil

    local function sevenxGodGetToggle(id)
        local ok, t = pcall(function()
            local tg = getfenv().Toggles
            if not tg and getgenv then tg = getgenv().Toggles end
            return tg and tg[id] or nil
        end)
        if ok then return t end
        return nil
    end

    local function sevenxGodDisableConflicts()
        sevenxGodSaved = {}
        for _, id in ipairs(SEVENX_GOD_CONFLICTS) do
            local t = sevenxGodGetToggle(id)
            if t and type(t.SetValue) == "function" then
                sevenxGodSaved[id] = t.Value == true
                if t.Value == true then
                    pcall(function() t:SetValue(false) end)
                end
            end
        end
    end

    local function sevenxGodRestoreConflicts()
        if not sevenxGodSaved then return end
        local saved = sevenxGodSaved
        sevenxGodSaved = nil
        for _, id in ipairs(SEVENX_GOD_CONFLICTS) do
            local prior = saved[id]
            local t = sevenxGodGetToggle(id)
            if prior ~= nil and t and type(t.SetValue) == "function" then
                pcall(function() t:SetValue(prior) end)
            end
        end
    end

    local function sevenxGodRestore()
        if sevenxGod.root and sevenxGod.original and sevenxGod.voidPos and sevenxGod.root.Parent then
            pcall(function()
                if (sevenxGod.root.Position - sevenxGod.voidPos).Magnitude < 10000 then
                    sevenxGod.root.CFrame = sevenxGod.original
                end
            end)
        end
        sevenxGod.original = nil
        sevenxGod.voidPos = nil
    end

    local function sevenxGodStop()
        sevenxGod.active = false
        if sevenxGod.conn then
            sevenxGod.conn:Disconnect()
            sevenxGod.conn = nil
        end
        if sevenxGod.bound then
            sevenxGod.bound = false
            pcall(function() RunService:UnbindFromRenderStep(SEVENX_GOD_RENDER) end)
        end
        sevenxGodRestore()
        sevenxGod.root = nil
    end

    local function sevenxGodSet(value)
        sevenxGodStop()
        if value ~= true then
            sevenxGodRestoreConflicts()
            return
        end
        sevenxGodDisableConflicts()
        sevenxGod.active = true
        sevenxGod.bound = true
        RunService:BindToRenderStep(SEVENX_GOD_RENDER, Enum.RenderPriority.Camera.Value - 2, sevenxGodRestore)
        sevenxGod.conn = RunService.Heartbeat:Connect(function()
            if not sevenxGod.active then return end
            local character = LocalPlayer.Character
            local current = character and character:FindFirstChild("HumanoidRootPart")
            if not current then
                sevenxGodRestore()
                sevenxGod.root = nil
                return
            end
            if current ~= sevenxGod.root then
                sevenxGodRestore()
                sevenxGod.root = current
            end
            if sevenxGod.original ~= nil then sevenxGodRestore() end
            if sevenxGod.voidPos ~= nil then return end
            local cf = current.CFrame
            sevenxGod.original = cf
            local angle = math.random() * math.pi * 2
            local dist = 100000000 + math.random() * 50000000
            local pos = cf.Position + Vector3.new(math.cos(angle) * dist, 0, math.sin(angle) * dist)
            local axis = math.random(1, 3)
            if axis == 1 then
                pos = Vector3.new(1073741824, pos.Y, pos.Z)
            elseif axis == 2 then
                pos = Vector3.new(pos.X, 1073741824, pos.Z)
            else
                pos = Vector3.new(pos.X, pos.Y, 1073741824)
            end
            sevenxGod.voidPos = pos
            pcall(function() current.CFrame = cf - cf.Position + pos end)
        end)
    end

    local function sevenxRegisterGod(env)
        env.SEVENX_GOD_SET = function(value)
            pcall(sevenxGodSet, value == true)
        end
    end
    sevenxRegisterGod(getfenv())
    pcall(function()
        if getgenv then
            local sevenxG = getgenv()
            if sevenxG then sevenxRegisterGod(sevenxG) end
        end
    end)
end

do
    local sevenxMFly = { active = false, conn = nil, vel = nil, gyro = nil, root = nil, hum = nil, platStand = nil, charConn = nil }
    local sevenxMFlyControls = nil
    local sevenxMFlyUIS = game:GetService("UserInputService")
    local SEVENX_MFLY_VEL_NAME = "SevenXMobileFlyVelocity"
    local SEVENX_MFLY_GYRO_NAME = "SevenXMobileFlyGyro"
    local SEVENX_MFLY_ZERO = Vector3.zero
    local SEVENX_MFLY_UP = Vector3.new(0, 1, 0)

    local function sevenxMFlyGetToggle(id)
        local ok, t = pcall(function()
            local tg = getfenv().Toggles
            if not tg and getgenv then tg = getgenv().Toggles end
            return tg and tg[id] or nil
        end)
        if ok then return t end
        return nil
    end

    local function sevenxMFlySpeedOption()
        local ok, opt = pcall(function()
            local o = getfenv().Options
            if not o and getgenv then o = getgenv().Options end
            return o and o.movement_flyvalue or nil
        end)
        if ok then return opt end
        return nil
    end

    local function sevenxMFlyStop()
        if sevenxMFly.conn then
            sevenxMFly.conn:Disconnect()
            sevenxMFly.conn = nil
        end
        if sevenxMFly.vel then
            pcall(function() sevenxMFly.vel:Destroy() end)
            sevenxMFly.vel = nil
        end
        if sevenxMFly.gyro then
            pcall(function() sevenxMFly.gyro:Destroy() end)
            sevenxMFly.gyro = nil
        end
        if sevenxMFly.hum and sevenxMFly.hum.Parent and sevenxMFly.platStand ~= nil then
            pcall(function() sevenxMFly.hum.PlatformStand = sevenxMFly.platStand end)
        end
        sevenxMFly.hum = nil
        sevenxMFly.root = nil
        sevenxMFly.platStand = nil
    end

    local function sevenxMFlyStart()
        sevenxMFlyStop()
        if not sevenxMFly.active then return end
        local character = LocalPlayer.Character
        if not character then return end
        local root = character:FindFirstChild("HumanoidRootPart")
        local hum = character:FindFirstChildOfClass("Humanoid")
        if not root or not hum then return end
        if not sevenxMFlyControls then
            pcall(function()
                local ps = LocalPlayer:WaitForChild("PlayerScripts")
                sevenxMFlyControls = require(ps:WaitForChild("PlayerModule")):GetControls()
            end)
        end
        sevenxMFly.root = root
        sevenxMFly.hum = hum
        sevenxMFly.platStand = hum.PlatformStand
        local vel = Instance.new("BodyVelocity")
        vel.Name = SEVENX_MFLY_VEL_NAME
        vel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
        vel.Velocity = SEVENX_MFLY_ZERO
        vel.Parent = root
        sevenxMFly.vel = vel
        local gyro = Instance.new("BodyGyro")
        gyro.Name = SEVENX_MFLY_GYRO_NAME
        gyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
        gyro.P = 90000
        gyro.CFrame = root.CFrame
        gyro.Parent = root
        sevenxMFly.gyro = gyro
        hum.PlatformStand = true
        sevenxMFly.conn = RunService.RenderStepped:Connect(function()
            if not sevenxMFly.active or not sevenxMFly.root or not sevenxMFly.root.Parent then return end
            local cam = workspace.CurrentCamera
            if not cam then return end
            local vec = SEVENX_MFLY_ZERO
            if sevenxMFlyControls then
                local ok, v = pcall(function() return sevenxMFlyControls:GetMoveVector() end)
                if ok and v then
                    vec = cam.CFrame.LookVector * -v.Z + cam.CFrame.RightVector * v.X
                end
            end
            local typing = sevenxMFlyUIS:GetFocusedTextBox() ~= nil
            if sevenxMFly.hum.Jump or (not typing and sevenxMFlyUIS:IsKeyDown(Enum.KeyCode.Space)) then
                vec += SEVENX_MFLY_UP
            end
            if not typing and sevenxMFlyUIS:IsKeyDown(Enum.KeyCode.LeftShift) then
                vec -= SEVENX_MFLY_UP
            end
            local speed = 50
            local speedOption = sevenxMFlySpeedOption()
            if type(speedOption) == "table" then speed = tonumber(speedOption.Value) or speed end
            sevenxMFly.vel.Velocity = vec.Magnitude > 0 and vec.Unit * speed or SEVENX_MFLY_ZERO
            sevenxMFly.gyro.CFrame = cam.CFrame
        end)
    end

    local function sevenxMFlySet(value)
        value = value == true
        if sevenxMFly.active == value then return end
        sevenxMFly.active = value
        if sevenxMFly.active then
            local flyToggle = sevenxMFlyGetToggle("movement_fly")
            if flyToggle and flyToggle.Value and type(flyToggle.SetValue) == "function" then
                pcall(function() flyToggle:SetValue(false) end)
            end
            sevenxMFlyStart()
        else
            sevenxMFlyStop()
        end
    end

    sevenxMFly.charConn = LocalPlayer.CharacterAdded:Connect(function()
        sevenxMFlyStop()
        if sevenxMFly.active then
            task.defer(function()
                task.wait(0.2)
                if sevenxMFly.active then sevenxMFlyStart() end
            end)
        end
    end)

    local function sevenxRegisterMFly(env)
        env.SEVENX_MOBILEFLY_SET = function(value)
            pcall(sevenxMFlySet, value)
        end
    end
    sevenxRegisterMFly(getfenv())
    pcall(function()
        if getgenv then
            local sevenxG = getgenv()
            if sevenxG then sevenxRegisterMFly(sevenxG) end
        end
    end)
end
print("[7X.win] engines ready")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "7XWinUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = true

local sevenxParentHost = nil
pcall(function()
    if gethui then sevenxParentHost = gethui() end
end)
if not sevenxParentHost then
    sevenxParentHost = LocalPlayer:WaitForChild("PlayerGui")
end
ScreenGui.Parent = sevenxParentHost

local PANEL_W = 190
local PANEL_H = 78

local function clampPos(x, y)
    local camera = workspace.CurrentCamera
    local vw = camera and camera.ViewportSize.X or 1920
    local vh = camera and camera.ViewportSize.Y or 1080
    local minX = 40 - PANEL_W
    local maxX = vw - 40
    if x < minX then x = minX elseif x > maxX then x = maxX end
    if y < 0 then y = 0 elseif y > vh - 40 then y = vh - 40 end
    return x, y
end

local Panel = Instance.new("Frame")
Panel.Name = "Main"
Panel.Active = true
Panel.Size = UDim2.fromOffset(PANEL_W, PANEL_H)
Panel.Position = UDim2.new(1, -202, 0, 15)
Panel.BackgroundColor3 = T.Background
Panel.BorderSizePixel = 0
Panel.Parent = ScreenGui

if isfile and isfile(POS_FILE) then
    local savedPos = readfile(POS_FILE)
    local px, py = savedPos:match("^(-?%d+),(-?%d+)$")
    if px and py then
        local cx, cy = clampPos(tonumber(px), tonumber(py))
        Panel.Position = UDim2.fromOffset(cx, cy)
    end
end

local PanelCorner = Instance.new("UICorner")
PanelCorner.CornerRadius = UDim.new(0, 8)
PanelCorner.Parent = Panel

local PanelStroke = Instance.new("UIStroke")
PanelStroke.Color = T.Outline
PanelStroke.Thickness = 1
PanelStroke.Transparency = 0.2
PanelStroke.Parent = Panel

local PanelGradient = Instance.new("UIGradient")
PanelGradient.Rotation = 90
PanelGradient.Color = ColorSequence.new(T.GradientTop, T.GradientBottom)
PanelGradient.Parent = Panel

local Title = Instance.new("TextLabel")
Title.Name = "Title"
Title.Size = UDim2.new(1, -20, 0, 34)
Title.Position = UDim2.fromOffset(10, 0)
Title.BackgroundTransparency = 1
Title.Text = "7X.win"
Title.Font = T.FontBold
Title.TextSize = 15
Title.TextColor3 = T.Text
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Panel

local function createGrip(yPos)
    local Grip = Instance.new("Frame")
    Grip.Size = UDim2.fromOffset(20, 2)
    Grip.Position = UDim2.new(0.5, -10, 0, yPos)
    Grip.BackgroundColor3 = T.Outline
    Grip.BackgroundTransparency = 0.25
    Grip.BorderSizePixel = 0
    Grip.ZIndex = 2
    Grip.Parent = Panel
    local GripCorner = Instance.new("UICorner")
    GripCorner.CornerRadius = UDim.new(1, 0)
    GripCorner.Parent = Grip
    return Grip
end

local GripA = createGrip(13)
local GripB = createGrip(19)

local DragZone = Instance.new("Frame")
DragZone.Name = "DragZone"
DragZone.Size = UDim2.new(1, -70, 0, 34)
DragZone.Position = UDim2.fromOffset(0, 0)
DragZone.BackgroundTransparency = 1
DragZone.Active = true
DragZone.ZIndex = 5
DragZone.Parent = Panel

local SettingsBtn = Instance.new("TextButton")
SettingsBtn.Name = "Settings"
SettingsBtn.Size = UDim2.fromOffset(56, 22)
SettingsBtn.Position = UDim2.new(1, -62, 0, 6)
SettingsBtn.BackgroundColor3 = T.Background
SettingsBtn.BorderSizePixel = 0
SettingsBtn.AutoButtonColor = false
SettingsBtn.Text = tr("settings")
SettingsBtn.Font = T.FontBold
SettingsBtn.TextSize = 11
SettingsBtn.TextColor3 = T.TextDim
SettingsBtn.Parent = Panel

local SettingsCorner = Instance.new("UICorner")
SettingsCorner.CornerRadius = UDim.new(0, 6)
SettingsCorner.Parent = SettingsBtn

local SettingsStroke = Instance.new("UIStroke")
SettingsStroke.Color = T.Outline
SettingsStroke.Thickness = 1
SettingsStroke.Transparency = 0.2
SettingsStroke.Parent = SettingsBtn

local SettingsGradient = Instance.new("UIGradient")
SettingsGradient.Rotation = 90
SettingsGradient.Color = ColorSequence.new(T.GradientTop, T.GradientBottom)
SettingsGradient.Parent = SettingsBtn

local function createButton(text, yPos)
    local Container = Instance.new("Frame")
    Container.Size = UDim2.fromOffset(166, 32)
    Container.Position = UDim2.fromOffset(12, yPos)
    Container.BackgroundColor3 = T.Background
    Container.BorderSizePixel = 0
    Container.Parent = Panel

    local UICorner = Instance.new("UICorner")
    UICorner.CornerRadius = UDim.new(0, 6)
    UICorner.Parent = Container

    local UIStroke = Instance.new("UIStroke")
    UIStroke.Color = T.Outline
    UIStroke.Thickness = 1
    UIStroke.Transparency = 0.2
    UIStroke.Parent = Container

    local UIGradient = Instance.new("UIGradient")
    UIGradient.Rotation = 90
    UIGradient.Color = ColorSequence.new(T.GradientTop, T.GradientBottom)
    UIGradient.Parent = Container

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.fromScale(1, 1)
    Button.BackgroundTransparency = 1
    Button.Text = ""
    Button.AutoButtonColor = false
    Button.Parent = Container

    local Dot = Instance.new("Frame")
    Dot.Size = UDim2.fromOffset(8, 8)
    Dot.Position = UDim2.new(0, 12, 0.5, -4)
    Dot.BackgroundColor3 = T.TextDim
    Dot.BorderSizePixel = 0
    Dot.Parent = Container

    local DotCorner = Instance.new("UICorner")
    DotCorner.CornerRadius = UDim.new(1, 0)
    DotCorner.Parent = Dot

    local DotStroke = Instance.new("UIStroke")
    DotStroke.Color = T.Outline
    DotStroke.Thickness = 1
    DotStroke.Transparency = 0.5
    DotStroke.Parent = Dot

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1, -30, 1, 0)
    Label.Position = UDim2.fromOffset(26, 0)
    Label.BackgroundTransparency = 1
    Label.Text = text
    Label.Font = T.FontBold
    Label.TextSize = 11
    Label.TextColor3 = T.TextDim
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Container

    return Button, Label, Dot, DotStroke, UIStroke
end

local AlBtn, AlLabel, AlDot, AlDotStroke, AlStroke = createButton(tr("autoLoad"), 40)

local SettingsPanel = Instance.new("Frame")
SettingsPanel.Name = "SettingsPanel"
SettingsPanel.Size = UDim2.fromOffset(190, 68)
SettingsPanel.Position = UDim2.new(0, 0, 1, 8)
SettingsPanel.BackgroundColor3 = T.Background
SettingsPanel.BorderSizePixel = 0
SettingsPanel.Visible = false
SettingsPanel.ZIndex = 3
SettingsPanel.Parent = Panel

local SettingsPanelCorner = Instance.new("UICorner")
SettingsPanelCorner.CornerRadius = UDim.new(0, 8)
SettingsPanelCorner.Parent = SettingsPanel

local SettingsPanelStroke = Instance.new("UIStroke")
SettingsPanelStroke.Color = T.Outline
SettingsPanelStroke.Thickness = 1
SettingsPanelStroke.Transparency = 0.2
SettingsPanelStroke.Parent = SettingsPanel

local SettingsPanelGradient = Instance.new("UIGradient")
SettingsPanelGradient.Rotation = 90
SettingsPanelGradient.Color = ColorSequence.new(T.GradientTop, T.GradientBottom)
SettingsPanelGradient.Parent = SettingsPanel

local LangLabel = Instance.new("TextLabel")
LangLabel.Name = "LangLabel"
LangLabel.Size = UDim2.new(1, -24, 0, 16)
LangLabel.Position = UDim2.fromOffset(12, 10)
LangLabel.BackgroundTransparency = 1
LangLabel.Text = tr("language")
LangLabel.Font = T.FontBold
LangLabel.TextSize = 11
LangLabel.TextColor3 = T.TextDim
LangLabel.TextXAlignment = Enum.TextXAlignment.Left
LangLabel.Parent = SettingsPanel

local function createLangButton(text, xPos)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.fromOffset(83, 24)
    Button.Position = UDim2.fromOffset(xPos, 34)
    Button.BackgroundColor3 = T.Background
    Button.BorderSizePixel = 0
    Button.AutoButtonColor = false
    Button.Text = text
    Button.Font = T.FontBold
    Button.TextSize = 11
    Button.TextColor3 = T.TextDim
    Button.ZIndex = 4
    Button.Parent = SettingsPanel

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 6)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = T.Outline
    Stroke.Thickness = 1
    Stroke.Transparency = 0.2
    Stroke.Parent = Button

    local Gradient = Instance.new("UIGradient")
    Gradient.Rotation = 90
    Gradient.Color = ColorSequence.new(T.GradientTop, T.GradientBottom)
    Gradient.Parent = Button

    return Button, Stroke
end

local ZhBtn, ZhStroke = createLangButton("中文", 12)
local EnBtn, EnStroke = createLangButton("English", 101)

local function updateLangButtons()
    TweenService:Create(ZhStroke, TweenInfo.new(0.2), {Color = lang == "zh" and T.Accent or T.Outline}):Play()
    TweenService:Create(ZhBtn, TweenInfo.new(0.2), {TextColor3 = lang == "zh" and T.Text or T.TextDim}):Play()
    TweenService:Create(EnStroke, TweenInfo.new(0.2), {Color = lang == "en" and T.Accent or T.Outline}):Play()
    TweenService:Create(EnBtn, TweenInfo.new(0.2), {TextColor3 = lang == "en" and T.Text or T.TextDim}):Play()
end

local function updateAlUI()
    local targetColor = isEnabled and T.Accent or T.Outline
    local targetTextColor = isEnabled and T.Text or T.TextDim

    TweenService:Create(AlStroke, TweenInfo.new(0.2), {Color = targetColor}):Play()
    TweenService:Create(AlLabel, TweenInfo.new(0.2), {TextColor3 = targetTextColor}):Play()
    TweenService:Create(AlDot, TweenInfo.new(0.2), {BackgroundColor3 = isEnabled and T.Accent or T.TextDim}):Play()
    TweenService:Create(AlDotStroke, TweenInfo.new(0.2), {Color = isEnabled and T.AccentGlow or T.Outline}):Play()
end

local function refreshTexts()
    AlLabel.Text = tr("autoLoad")
    SettingsBtn.Text = tr("settings")
    LangLabel.Text = tr("language")
    updateLangButtons()
end

local function collectHubGuis()
    local guis = {}
    local hosts = {}
    pcall(function()
        if gethui then
            local h = gethui()
            if h then table.insert(hosts, h) end
        end
    end)
    local pg = LocalPlayer:FindFirstChildOfClass("PlayerGui")
    if pg then table.insert(hosts, pg) end
    pcall(function()
        local cg = game:GetService("CoreGui")
        if cg then table.insert(hosts, cg) end
    end)
    for _, host in ipairs(hosts) do
        pcall(function()
            for _, ch in ipairs(host:GetChildren()) do
                if ch:IsA("ScreenGui") and ch.Name ~= "7XWinUI" and ch.ResetOnSpawn == false then
                    table.insert(guis, ch)
                end
            end
        end)
    end
    return guis
end

local function translateText(s, dict)
    if type(s) ~= "string" or #s == 0 then return nil end
    local hit = dict[s]
    if hit then return hit end
    local pre, rest = s:match("^(%[[^%]]*%]%s*)(.+)$")
    if pre then
        hit = dict[rest]
        if hit then return pre .. hit end
        return nil
    end
    local body, suf = s:match("^(.-)(%s*%[[^%]]*%])$")
    if body and #body > 0 then
        hit = dict[body]
        if hit then return hit .. suf end
    end
    return nil
end

local function applyHubText(el, dict)
    local t = el.Text
    if type(t) ~= "string" then return end
    local nt = translateText(t, dict)
    if nt and nt ~= t then
        el.Text = nt
    end
end

local function applyHubLanguage()
    local dict = (lang == "zh") and HUB_ZH or HUB_EN
    local guis = collectHubGuis()
    for _, gui in ipairs(guis) do
        for _, el in ipairs(gui:GetDescendants()) do
            if el:IsA("TextLabel") or el:IsA("TextButton") then
                applyHubText(el, dict)
            elseif el:IsA("TextBox") then
                applyHubText(el, dict)
                local ph = el.PlaceholderText
                local nph = translateText(ph, dict)
                if nph and nph ~= ph then
                    el.PlaceholderText = nph
                end
            end
        end
    end
end

local function syncHubLangDropdown()
    local ok, opts = pcall(function()
        if getgenv then return getgenv().Options end
        return nil
    end)
    if not ok or type(opts) ~= "table" then return end
    local dd = opts["sevenx_language"]
    if type(dd) ~= "table" then return end
    local want = (lang == "en") and "English" or "中文"
    if dd.Value ~= want then
        pcall(function()
            dd:SetValue(want)
        end)
    end
end

local function setLanguage(newLang)
    if newLang ~= "zh" and newLang ~= "en" then return end
    if lang == newLang then return end
    lang = newLang
    saveLang()
    refreshTexts()
    pcall(applyHubLanguage)
end

getfenv().SEVENX_SET_LANG = setLanguage
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxG.SEVENX_SET_LANG = setLanguage end
    end
end)

AlBtn.MouseButton1Click:Connect(function()
    isEnabled = not isEnabled
    saveState()
    updateAlUI()
    if isEnabled then
        queueScript()
        print("[AutoLoad] Enabled")
    else
        print("[AutoLoad] Disabled")
    end
end)

AlBtn.MouseEnter:Connect(function()
    TweenService:Create(AlStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
    TweenService:Create(AlLabel, TweenInfo.new(0.15), {TextColor3 = Color3.new(1, 1, 1)}):Play()
end)

AlBtn.MouseLeave:Connect(function()
    TweenService:Create(AlStroke, TweenInfo.new(0.15), {Transparency = 0.2}):Play()
    TweenService:Create(AlLabel, TweenInfo.new(0.15), {TextColor3 = isEnabled and T.Text or T.TextDim}):Play()
end)

local settingsOpen = false

SettingsBtn.MouseButton1Click:Connect(function()
    settingsOpen = not settingsOpen
    SettingsPanel.Visible = settingsOpen
    TweenService:Create(SettingsStroke, TweenInfo.new(0.2), {Color = settingsOpen and T.Accent or T.Outline}):Play()
    TweenService:Create(SettingsBtn, TweenInfo.new(0.2), {TextColor3 = settingsOpen and T.Text or T.TextDim}):Play()
end)


SettingsBtn.MouseEnter:Connect(function()
    TweenService:Create(SettingsStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
    TweenService:Create(SettingsBtn, TweenInfo.new(0.15), {TextColor3 = Color3.new(1, 1, 1)}):Play()
end)

SettingsBtn.MouseLeave:Connect(function()
    TweenService:Create(SettingsStroke, TweenInfo.new(0.15), {Transparency = 0.2}):Play()
    TweenService:Create(SettingsBtn, TweenInfo.new(0.15), {TextColor3 = settingsOpen and T.Text or T.TextDim}):Play()
end)

ZhBtn.MouseButton1Click:Connect(function()
    setLanguage("zh")
end)

EnBtn.MouseButton1Click:Connect(function()
    setLanguage("en")
end)

ZhBtn.MouseEnter:Connect(function()
    TweenService:Create(ZhStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
end)

ZhBtn.MouseLeave:Connect(function()
    TweenService:Create(ZhStroke, TweenInfo.new(0.15), {Transparency = 0.2}):Play()
end)

EnBtn.MouseEnter:Connect(function()
    TweenService:Create(EnStroke, TweenInfo.new(0.15), {Transparency = 0}):Play()
end)

EnBtn.MouseLeave:Connect(function()
    TweenService:Create(EnStroke, TweenInfo.new(0.15), {Transparency = 0.2}):Play()
end)

local dragging = false
local dragStartInput = nil
local dragStartPos = nil

DragZone.MouseEnter:Connect(function()
    TweenService:Create(GripA, TweenInfo.new(0.15), {BackgroundColor3 = T.TextDim, BackgroundTransparency = 0}):Play()
    TweenService:Create(GripB, TweenInfo.new(0.15), {BackgroundColor3 = T.TextDim, BackgroundTransparency = 0}):Play()
end)

DragZone.MouseLeave:Connect(function()
    TweenService:Create(GripA, TweenInfo.new(0.15), {BackgroundColor3 = T.Outline, BackgroundTransparency = 0.25}):Play()
    TweenService:Create(GripB, TweenInfo.new(0.15), {BackgroundColor3 = T.Outline, BackgroundTransparency = 0.25}):Play()
end)

DragZone.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStartInput = input.Position
        local abs = Panel.AbsolutePosition
        dragStartPos = Vector2.new(abs.X, abs.Y)
        Panel.Position = UDim2.fromOffset(abs.X, abs.Y)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local dx = input.Position.X - dragStartInput.X
        local dy = input.Position.Y - dragStartInput.Y
        local nx, ny = clampPos(dragStartPos.X + dx, dragStartPos.Y + dy)
        Panel.Position = UDim2.fromOffset(nx, ny)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        dragging = false
        local abs = Panel.AbsolutePosition
        if writefile then
            writefile(POS_FILE, tostring(math.floor(abs.X + 0.5)) .. "," .. tostring(math.floor(abs.Y + 0.5)))
        end
    end
end)

task.spawn(function()
    local fast = 30
    while true do
        task.wait(fast > 0 and 0.4 or 1.2)
        fast = fast - 1
        pcall(function()
            applyHubLanguage()
            syncHubLangDropdown()
        end)
    end
end)

updateAlUI()
updateLangButtons()

if isEnabled then
    queueScript()
end

LocalPlayer.OnTeleport:Connect(function(state)
    if state == Enum.TeleportState.Started or state == Enum.TeleportState.InProgress then
        if isEnabled then queueScript() end
    end
end)

task.spawn(function()
    while true do
        task.wait(10)
        if isEnabled then queueScript() end
    end
end)

print("[7X.win] initialized")

    end)
    if not sevenxUiOk then
        warn("[7X.win] UI section error: " .. tostring(sevenxUiErr))
    end
end)

local function fallbackBase64Decode(encoded)
    local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
    local lookup = {}

    for index = 1, #alphabet do
        lookup[string.byte(alphabet, index)] = index - 1
    end

    local clean = string.gsub(encoded, "%s", "")
    local padding = clean:sub(-2) == "==" and 2 or (clean:sub(-1) == "=" and 1 or 0)
    local outputLength = math.floor(#clean / 4) * 3 - padding
    local output = buffer.create(outputLength)
    local outputOffset = 0

    for inputOffset = 1, #clean, 4 do
        local first = lookup[string.byte(clean, inputOffset)]
        local second = lookup[string.byte(clean, inputOffset + 1)]
        local thirdByte = string.byte(clean, inputOffset + 2)
        local fourthByte = string.byte(clean, inputOffset + 3)
        local third = thirdByte == 61 and 0 or lookup[thirdByte]
        local fourth = fourthByte == 61 and 0 or lookup[fourthByte]

        assert(first and second and third and fourth, "invalid base64 data")

        local packed = first * 0x40000 + second * 0x1000 + third * 0x40 + fourth
        if outputOffset < outputLength then
            buffer.writeu8(output, outputOffset, bit32.rshift(packed, 16))
            outputOffset += 1
        end
        if outputOffset < outputLength then
            buffer.writeu8(output, outputOffset, bit32.band(bit32.rshift(packed, 8), 0xff))
            outputOffset += 1
        end
        if outputOffset < outputLength then
            buffer.writeu8(output, outputOffset, bit32.band(packed, 0xff))
            outputOffset += 1
        end
    end

    return buffer.tostring(output)
end

local base64_decode = existingBase64Decode or fallbackBase64Decode

local function resolveGuiHost()
    local players = game:GetService("Players")
    local localPlayer = players.LocalPlayer
    if not localPlayer then
        local waited = 0
        repeat
            task.wait(0.1)
            waited += 0.1
        until players.LocalPlayer or waited >= 5
        localPlayer = players.LocalPlayer
    end
    if localPlayer then
        local playerGui = localPlayer:FindFirstChildOfClass("PlayerGui")
        if not playerGui then
            playerGui = localPlayer:WaitForChild("PlayerGui", 5)
        end
        if playerGui then
            return playerGui
        end
    end
    local hasCoreGui, coreGui = pcall(function()
        return game:GetService("CoreGui")
    end)
    if hasCoreGui then
        return coreGui
    end
    return nil
end

getfenv().UE_GUI_HOST = resolveGuiHost
