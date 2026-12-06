
local function ragebot_select_priority_impl(
    neutralCapture1,
    neutralCapture2,
    neutralCapture3,
    neutralCapture4,
    neutralCapture5,
    neutralCapture6,
    neutralCapture7,
    neutralCapture8
)
    local priorityList = neutralCapture1.list
    if not priorityList then
        neutralCapture2(getfenv().priority)
        return
    end

    local selectedTarget
    local selectedData
    local selectedPosition
    local selectedDirection
    local selectedFlag
    local selectedPlayer

    local function considerPriority(player, playerData)
        local candidateTarget, candidateFlag, candidateData, candidatePosition, candidateDirection =
            neutralCapture3(player, playerData)
        if not candidateTarget or candidateFlag then
            return
        end

        selectedTarget = candidateTarget
        selectedFlag = candidateFlag
        selectedData = candidateData
        selectedPosition = candidatePosition
        selectedDirection = candidateDirection
        selectedPlayer = player
        return true
    end

    if getfenv().ragebot_priority then
        local voidedPlayers = neutralCapture4["voided players"]
        if voidedPlayers then
            for player, playerData in priorityList do
                if player ~= neutralCapture5 and not playerData._is_ally then
                    local character = neutralCapture6[player]
                    if character then
                        local rootPart = character.HumanoidRootPart
                        if rootPart and 1000000 < rootPart.Position.Magnitude then
                            neutralCapture7.utility:add_ragebot_priority(player)
                        end
                    end
                end
            end
        end

        for player in neutralCapture8 do
            local playerData = priorityList[player]
            if playerData and considerPriority(player, playerData) then
                break
            end
        end
    end

    if not selectedTarget then
        for player, playerData in priorityList do
            if considerPriority(player, playerData) then
                break
            end
        end
    end

    return selectedTarget, selectedFlag, selectedData, selectedPosition, selectedDirection, selectedPlayer
end


local function ragebot_initialize(
    context,
    httpService,
    characterWaitTimeout,
    runService,
    localPlayer,
    resolvePath,
    replicatedStorage,
    vector3New,
    neutralDependency8,
    neutralDependency9,
    neutralDependency10,
    neutralDependency11,
    neutralDependency12,
    neutralDependency13,
    neutralDependency14,
    neutralDependency15,
    neutralDependency16,
    neutralDependency17,
    neutralDependency18,
    neutralDependency19,
    neutralDependency20,
    neutralDependency21,
    neutralDependency22,
    neutralDependency23,
    neutralDependency24,
    neutralDependency25,
    neutralDependency26,
    neutralDependency27,
    neutralDependency28,
    neutralDependency29,
    ...
)
    local clientValue
    local clientPosition
    local serverValue
    local humanoidRootPart
    local ragebotActive
    local currentCharacter

    local function ragebot_reset_target_state()
        ragebotActive = nil
        clientValue = nil
        clientPosition = nil
        serverValue = nil
    end

    local function ragebot_get_client()
        return clientValue
    end

    local function ragebot_get_server()
        return serverValue
    end

    context.desync.get_client = ragebot_get_client
    context.desync.get_server = ragebot_get_server

    local renderBindingGuid = httpService:GenerateGUID()
    local snapshotP556Capture5 = renderBindingGuid
    local function ragebot_bind_character_render_step(character)
        local nextHumanoidRootPart = character:WaitForChild("HumanoidRootPart", characterWaitTimeout)
        currentCharacter = character
        humanoidRootPart = nextHumanoidRootPart
        pcall(runService.UnbindFromRenderStep, runService, snapshotP556Capture5)
        runService:BindToRenderStep(snapshotP556Capture5, Enum.RenderPriority.Camera.Value - 1, function()
            if clientValue then
                humanoidRootPart.CFrame = clientValue
            end
        end)
    end
    localPlayer.CharacterAdded:Connect(ragebot_bind_character_render_step)

    local snapshotP557Capture3 = renderBindingGuid
    local function ragebot_unbind_removed_character(character)
        if character ~= currentCharacter then
            return
        end
        pcall(runService.UnbindFromRenderStep, runService, snapshotP557Capture3)
        humanoidRootPart = nil
        clientValue = nil
        serverValue = nil
        clientPosition = nil
    end
    localPlayer.CharacterRemoving:Connect(ragebot_unbind_removed_character)
    if localPlayer.Character then
        task.spawn(ragebot_bind_character_render_step, localPlayer.Character)
    end

    local renderStepped = runService.RenderStepped
    local function ragebot_store_target_part(targetPart)
        clientValue = targetPart
        clientPosition = targetPart.Position
        serverValue = nil
    end
    local function ragebot_store_value3(neutralValue1)
        serverValue = neutralValue1
    end

    local function ragebot_is_active()
        return ragebotActive
    end
    context.utility.is_ragebot = ragebot_is_active

    local ragebotEnabled = Toggles.ragebot_enabled.Value
    local ragebotKeybind = Options.ragebot_keybind
    local function ragebot_store_value11(neutralValue1)
        ragebotEnabled = neutralValue1
    end
    Toggles.ragebot_enabled:OnChanged(ragebot_store_value11)
    local snapshotP562Capture2 = ragebotKeybind
    local function ragebot_read_state_if_enabled()
        if not ragebotEnabled then
            return ragebotEnabled
        end
        local neutralResult1 = snapshotP562Capture2:GetState()
        return neutralResult1
    end

    local duelCache = context.duel_cache
    local useItemRemote = cloneref(resolvePath(
        replicatedStorage,
        "Remotes",
        "Replication",
        "Fighter",
        "UseItem"
    ))

    local unitDirections = {}
    for x = -1, 1, 0.1 do
        for y = -1, 1, 0.1 do
            for z = -1, 1, 0.1 do
                if x ~= 0 or y ~= 0 or z ~= 0 then
                    table.insert(unitDirections, vector3New(x, y, z).Unit)
                end
            end
        end
    end

    local snapshotP550Capture3 = unitDirections
    local function ragebot_compute_map_positions(matchData)
        local map = matchData.Map
        if not map then
            return
        end
        local model = map.Model
        if not model then
            return
        end
        local spawns = model:FindFirstChild("Spawns")
        local barriersFolder = model:FindFirstChild("Barriers")
        if not spawns or not barriersFolder then
            return
        end
        local origin = neutralDependency8
        local spawnCount = 0
        for _, spawnPart in spawns:GetDescendants() do
            if spawnPart:IsA("BasePart") then
                spawnCount += 1
                origin += spawnPart.Position
            end
        end
        if spawnCount > 0 then
            origin /= spawnCount
        else
            if not clientPosition then
                return
            end
            origin = clientPosition
        end
        local barriers = barriersFolder:GetChildren()
        if #barriers == 0 then
            return
        end
        local candidatePositions = {}
        for _, direction in snapshotP550Capture3 do
            local activeBarriers = table.clone(barriers)
            local raycastParameters = RaycastParams.new()
            raycastParameters.FilterDescendantsInstances = activeBarriers
            raycastParameters.FilterType = Enum.RaycastFilterType.Whitelist
            raycastParameters.BruteForceAllSlow = true
            local scaledDirection = direction * 500
            local currentHit = workspace:Raycast(origin, scaledDirection, raycastParameters)
            while true do
                raycastParameters.FilterDescendantsInstances = activeBarriers
                local castOrigin
                if currentHit then
                    castOrigin = currentHit.Position
                else
                    castOrigin = origin + scaledDirection
                end
                local nextHit = workspace:Raycast(castOrigin, origin - castOrigin, raycastParameters)
                if nextHit then
                    currentHit = nextHit
                    table.remove(activeBarriers, table.find(activeBarriers, currentHit.Instance))
                else
                    if currentHit then
                        table.insert(candidatePositions, currentHit.Position - direction * 10)
                    end
                    break
                end
            end
        end
        return candidatePositions, origin
    end
    local attackCache = {}
    local selectedAttackResolver
    local snapshotP558Capture1 = duelCache
    local snapshotP558Capture3 = attackCache
    local function ragebot_resolve_current_attack()
        local currentDuel = snapshotP558Capture1.current
        if not currentDuel then
            return
        end
        local attackRecord = snapshotP558Capture3[currentDuel]
        if not attackRecord then
            local mapPositions = ragebot_compute_map_positions(currentDuel)
            if not mapPositions or #mapPositions == 0 then
                return
            end
            snapshotP558Capture3[currentDuel] = { mapPositions, #mapPositions }
            return selectedAttackResolver()
        end
        return neutralDependency9(attackRecord[1][neutralDependency10(1, attackRecord[2])])
    end

    local constants = require(resolvePath(replicatedStorage, "Modules", "CONSTANTS"))
    if constants.IS_PRIVATE_SERVER or game.PlaceId ~= 17625359962 then
        local function ragebot_random_unit_offset()
            return neutralDependency9(Random.new():NextUnitVector() * 2147483647)
        end
        selectedAttackResolver = ragebot_random_unit_offset
    else
        selectedAttackResolver = ragebot_resolve_current_attack
    end

    local voidSpamDelay = 0.05
    local voidSpamValue = Toggles.ragebot_void_spam.Value
    local voidSpamHideValue = Options.ragebot_void_spam_hide.Value
    local voidSpamAttackOffset = Options.ragebot_void_spam_attack.Value
    local voidSpamLastTick = tick()
    local voidSpamFlip = false
    local function ragebot_store_value20(neutralValue1)
        voidSpamValue = neutralValue1
        voidSpamFlip = false
        voidSpamLastTick = tick() + (voidSpamAttackOffset or 0.1)
    end
    Toggles.ragebot_void_spam:OnChanged(ragebot_store_value20)
    local function ragebot_store_value21(neutralValue1)
        voidSpamHideValue = neutralValue1
    end
    Options.ragebot_void_spam_hide:OnChanged(ragebot_store_value21)
    local snapshotP564Capture2 = voidSpamDelay
    local function ragebot_store_offset_value22(neutralValue1)
        voidSpamAttackOffset = neutralValue1 + snapshotP564Capture2 * 2
    end
    Options.ragebot_void_spam_attack:OnChanged(ragebot_store_offset_value22)

    local function ragebot_advance_worker_window()
        if not voidSpamValue then
            voidSpamFlip = false
            return false
        end
        local currentTick = tick()
        if currentTick < voidSpamLastTick then
            return voidSpamFlip
        end
        voidSpamFlip = not voidSpamFlip
        if voidSpamFlip then
            voidSpamLastTick = currentTick + (voidSpamHideValue or 0.25)
        else
            voidSpamLastTick = currentTick + (voidSpamAttackOffset or 0.1)
        end
        return voidSpamFlip
    end

    local knifeLastTarget
    local knifeAttackReadyAt = 0
    local workerInterval = 0.5
    local snapshotP566Capture2 = ragebot_store_value3
    local snapshotP566Capture6 = workerInterval
    local snapshotP566Capture10 = useItemRemote
    local snapshotP566Capture15 = voidSpamDelay
    local function ragebot_backstab_target(item, targetPart, neutralValue3, targetEntity, deltaTime, targetName)
        if neutralDependency11.EquippedItem ~= item then
            task.spawn(neutralDependency11.EquipItem, neutralDependency11, item.Data.ItemIndex)
            snapshotP566Capture2(selectedAttackResolver())
            return "void..."
        end
        if not targetPart then
            snapshotP566Capture2(selectedAttackResolver())
            return "void..."
        end
        local currentTime = tick()
        if targetPart ~= knifeLastTarget and knifeAttackReadyAt < currentTime then
            knifeLastTarget = targetPart
            knifeAttackReadyAt = currentTime + snapshotP566Capture6
        end
        local targetPosition = targetPart.Position
        local aimTransform
        local hasShield, shieldSide = neutralDependency12(targetEntity, "Riot Shield")
        if hasShield then
            local shieldOffset = shieldSide and 5 or -5
            aimTransform = neutralDependency9(targetPosition) * targetEntity:GetRotationCFrame() * neutralDependency9(0, 0, shieldOffset)
        else
            aimTransform = neutralDependency9(targetPosition) + Random.new():NextUnitVector() * 5
        end
        local encodedAimPosition = neutralDependency9(aimTransform.Position, targetPosition)
        local attackTransform = targetPart.CFrame * neutralDependency9(0, 0, 3)
        if knifeAttackReadyAt < currentTime then
            item._heavy_attack_num = item._heavy_attack_num % #item.ViewModel:GetAnimationKeys("HeavyAttack") + 1
            local attackAnimation = "HeavyAttack" .. item._heavy_attack_num
            local encodedPosition = {
                ["\0"] = neutralDependency15(attackTransform),
                ["\1"] = neutralDependency15(attackTransform + Vector3.one * 0.01),
                ["\2"] = targetPart,
                ["\3"] = neutralDependency15(neutralDependency9(neutralDependency10() * 0.1, neutralDependency10() * 0.1, neutralDependency10() * 0.1)),
            }
            local encodedArguments = {
                ["\1"] = encodedPosition,
                ["\2"] = neutralDependency14:ToEnum(attackAnimation),
            }
            neutralDependency13(snapshotP566Capture10, item:Get("ObjectID"), neutralDependency14:ToEnum("StartAiming"), encodedArguments, nil)
            knifeAttackReadyAt = tick() + item.Info.HeavyAttackCooldown * 0.75
            snapshotP566Capture2(selectedAttackResolver())
            return "backstabbing " .. targetName .. "..."
        end
        if knifeAttackReadyAt < currentTime + neutralDependency16(deltaTime, snapshotP566Capture15) then
            snapshotP566Capture2(encodedAimPosition * neutralDependency17(0, neutralDependency10() / 10, 0))
            neutralDependency18(attackTransform, true)
            return "backstabbing " .. targetName .. "..."
        end
        snapshotP566Capture2(selectedAttackResolver())
        return "stabbing " .. targetName .. " in " .. string.format("%.2f", knifeAttackReadyAt - tick() - snapshotP566Capture15) .. "... (void)"
    end
    local attackWorker = ragebot_backstab_target

    local targetWorker
    local attackTimestamp = tick()
    local reloadTimestamp = tick()
    local snapshotP567Capture1 = ragebot_store_value3
    local snapshotP567Capture4 = voidSpamDelay
    local function ragebot_update_timed_value22()
        snapshotP567Capture1(selectedAttackResolver())
        attackTimestamp = tick() + snapshotP567Capture4
    end
    local snapshotP568Capture2 = ragebot_update_timed_value22
    local snapshotP568Capture6 = ragebot_store_value3
    local snapshotP568Capture10 = useItemRemote
    local function ragebot_fire_weapon_at_target(item, targetPart, neutralValue3, targetEntity, neutralValue5, targetName)
        if neutralDependency11.EquippedItem ~= item then
            task.spawn(neutralDependency11.EquipItem, neutralDependency11, item.Data.ItemIndex)
            snapshotP568Capture2()
            return "void..."
        end
        if not targetPart then
            snapshotP568Capture2()
            return "void..."
        end
        if ragebot_advance_worker_window() then
            snapshotP568Capture2()
            return "void spamming..."
        end
        local currentTime = tick()
        local targetPosition = targetPart.Position
        local aimTransform
        local hasShield, shieldSide = neutralDependency12(targetEntity, "Riot Shield")
        if hasShield then
            local shieldOffset = shieldSide and 3 or -3
            aimTransform = neutralDependency9(targetPosition) * targetEntity:GetRotationCFrame() * neutralDependency9(0, 0, shieldOffset)
        else
            aimTransform = neutralDependency9(targetPosition) + Random.new():NextUnitVector() * 3
        end
        local encodedAimPosition = neutralDependency9(aimTransform.Position, targetPosition)
        snapshotP568Capture6(encodedAimPosition)
        if currentTime >= attackTimestamp and currentTime >= reloadTimestamp then
            item._attack_num = item._attack_num % #item.ViewModel:GetAnimationKeys("Attack") + 1
            local attackAnimation = "Attack" .. item._attack_num
            reloadTimestamp = currentTime + 1 / 60
            local encodedPosition = {
                ["\0"] = neutralDependency15(encodedAimPosition),
                ["\1"] = neutralDependency15(encodedAimPosition + Vector3.one * 0.01),
                ["\2"] = targetPart,
                ["\3"] = neutralDependency15((neutralDependency9(neutralDependency10() * 0.1, neutralDependency10() * 0.1, neutralDependency10() * 0.1))),
            }
            local encodedArguments = {
                ["\1"] = encodedPosition,
                ["\2"] = neutralDependency14:ToEnum(attackAnimation),
            }
            neutralDependency13(snapshotP568Capture10, item:Get("ObjectID"), neutralDependency14:ToEnum("StartShooting"), encodedArguments, nil)
        end
        return "attacking " .. targetName .. "..."
    end
    targetWorker = ragebot_fire_weapon_at_target

    local snapshotP569Capture2 = useItemRemote
    local function ragebot_forward_reload_payload(item)
        local reloadResults = { item:StartReloading() }
        table.remove(reloadResults, 1)
        local reloadAction = table.remove(reloadResults, 1)
        local encodedArguments = {}
        for byteValue, argumentValue in pairs(reloadResults) do
            encodedArguments[utf8.char(byteValue)] = argumentValue
        end
        neutralDependency13(snapshotP569Capture2, item:Get("ObjectID"), neutralDependency14:ToEnum(reloadAction), encodedArguments, nil)
    end
    local reloadPayload = ragebot_forward_reload_payload
    local function ragebot_has_no_ammunition(weaponState)
        local neutralAmmo1 = weaponState.Data.Ammo
        if not neutralAmmo1 then
            neutralAmmo1 = 0
        end
        if 0 < neutralAmmo1 then
            return true
        end
        local neutralReserve1 = weaponState.Data.AmmoReserve
        if not neutralReserve1 then
            neutralReserve1 = 0
        end
        if neutralReserve1 ~= 0 then
            return
        end
        return nil, true
    end
    local ammunitionCheck = ragebot_has_no_ammunition

    local upperOffset = vector3New(0, 1.75, 0)
    local lowerOffset = vector3New(0, 0.25, 0)
    local swapWeaponsWhenEmpty
    local preferProjectileWeapon
    local shootAttempts
    local usesPrimaryWeapon

    local function ragebot_store_weapon_preferences(preferenceTable)
        swapWeaponsWhenEmpty = preferenceTable["swap weapons when empty"]
        preferProjectileWeapon = preferenceTable["prefer projectile weapon"]
    end
    Options.ragebot_settings:OnChanged(ragebot_store_weapon_preferences)

    local function ragebot_update_weapon_state()
        usesPrimaryWeapon = Options.ragebot_weapon.Value == "primary"
    end
    Options.ragebot_weapon:OnChanged(ragebot_update_weapon_state)

    local function ragebot_store_value29(neutralValue1)
        shootAttempts = neutralValue1
    end
    Options.ragebot_shoot_attempts:OnChanged(ragebot_store_value29)

    local lastPhysicsUpdate = tick()
    local terrain = workspace.Terrain
    local snapshotP574Capture2 = voidSpamDelay
    local snapshotP574Capture3 = ragebot_store_value3
    local snapshotP574Capture8 = terrain
    local function ragebot_update_physics_state(neutralValue1)
        lastPhysicsUpdate = tick() + snapshotP574Capture2
        local neutralValue2 = neutralValue1
        if not neutralValue2 then
            neutralValue2 = selectedAttackResolver()
        end
        snapshotP574Capture3(neutralValue2)
        neutralDependency19(8)
        neutralDependency20(humanoidRootPart, "PhysicsRepRootPart", snapshotP574Capture8)
    end
    local physicsUpdater = ragebot_update_physics_state
    local lastHeartbeatUpdate = tick()

    local snapshotP575Capture2 = ammunitionCheck
    local snapshotP575Capture4 = physicsUpdater
    local snapshotP575Capture7 = reloadPayload
    local snapshotP575Capture12 = lowerOffset
    local snapshotP575Capture13 = upperOffset
    local snapshotP575Capture14 = terrain
    local snapshotP575Capture19 = ragebot_store_value3
    local snapshotP575Capture26 = useItemRemote
    local function ragebot_run_weapon_attack(weaponItems, targetPart, neutralValue3, targetEntity, neutralValue5, targetName, blockedTarget, duelStatus)
        local candidates = {}
        local firstIndex = usesPrimaryWeapon and 1 or #weaponItems
        local lastIndex = usesPrimaryWeapon and #weaponItems or 1
        local indexStep = usesPrimaryWeapon and 1 or -1
        for index = firstIndex, lastIndex, indexStep do
            local item = weaponItems[index]
            local hasAmmo, noReserve = snapshotP575Capture2(item)
            if hasAmmo or not noReserve then
                table.insert(candidates, { item, hasAmmo, noReserve })
            end
        end
        local selectedItem
        local hasAmmo
        local noReserve
        for _, candidate in candidates do
            selectedItem = candidate[1]
            hasAmmo = candidate[2]
            noReserve = candidate[3]
            if hasAmmo or swapWeaponsWhenEmpty then
                break
            end
        end
        if not selectedItem then
            snapshotP575Capture4()
            return "no usable item(s)... (void)"
        end
        if neutralDependency11.EquippedItem ~= selectedItem then
            task.spawn(neutralDependency11.EquipItem, neutralDependency11, selectedItem.Data.ItemIndex)
            snapshotP575Capture4()
            return "void..."
        end
        if selectedItem.Info.ReloadType == "Segmented" then
            local reloadThreads = selectedItem._reload_threads
            local reloadThread = reloadThreads[#reloadThreads]
            if reloadThread and coroutine.status(reloadThread) ~= "dead" then
                snapshotP575Capture4()
                return "reloading..."
            end
        end
        local currentTime = tick()
        if hasAmmo or not context.picked_up_drop then
            if currentTime < selectedItem._reload_cooldown then
                snapshotP575Capture4()
                return "reloading..."
            end
        end
        if duelStatus ~= "RoundStarted" then
            snapshotP575Capture4()
            return "void..."
        end
        if not hasAmmo and not noReserve then
            snapshotP575Capture7(selectedItem)
            snapshotP575Capture4()
            return "reloading..."
        end
        if not targetPart or blockedTarget then
            snapshotP575Capture4()
            return "void..."
        end
        if ragebot_advance_worker_window() then
            snapshotP575Capture4()
            return "void spamming..."
        end
        local targetPosition = targetPart.Position
        local hasShield, shieldSide = neutralDependency12(targetEntity, "Riot Shield")
        local aimPosition
        if hasShield then
            local shieldOffset = shieldSide and 2 or -2
            aimPosition = (neutralDependency9(targetPosition) * targetEntity:GetRotationCFrame() * neutralDependency9(0, 0, shieldOffset)).Position
        else
            aimPosition = targetPosition + vector3New(0, 3, 0)
        end
        local aimOffset = neutralDependency11:IsCrouching() and snapshotP575Capture12 or snapshotP575Capture13
        local encodedAimPosition = neutralDependency9(aimPosition + aimOffset, targetPosition)
        local rotatedTransform = neutralDependency9(aimPosition) * neutralDependency17(neutralDependency21(90), 0, 0)
        neutralDependency19(8)
        snapshotP575Capture19(rotatedTransform)
        neutralDependency20(humanoidRootPart, "PhysicsRepRootPart", snapshotP575Capture14)
        if currentTime >= lastPhysicsUpdate and currentTime >= lastHeartbeatUpdate then
            lastHeartbeatUpdate = currentTime + 1 / 120
            for _ = 1, shootAttempts do
                local encodedPosition = {
                    ["\0"] = neutralDependency15(encodedAimPosition),
                    ["\1"] = neutralDependency15(encodedAimPosition),
                    ["\2"] = targetPart,
                    ["\3"] = neutralDependency15(neutralDependency9(neutralDependency10() * 0.1, neutralDependency10() * 0.1, neutralDependency10() * 0.1)),
                }
                local encodedArguments = {
                    ["\1"] = encodedPosition,
                    ["\2"] = true,
                }
                if selectedItem.Name == "Revolver" then
                    encodedArguments["\3"] = true
                end
                neutralDependency13(snapshotP575Capture26, selectedItem:Get("ObjectID"), neutralDependency14:ToEnum("StartShooting"), encodedArguments, nil)
            end
        end
        return "killing " .. targetName .. "..."
    end
    local ragebotWorker = ragebot_run_weapon_attack

    local characters = context.characters
    local snapshotP576Capture2 = characters
    local function ragebot_resolve_enemy_target(player, playerData)
        if player == localPlayer or playerData._is_ally then
            return
        end
        local neutralCharacter1 = snapshotP576Capture2[player]
        if not neutralCharacter1 then
            return
        end
        local neutralHumanoid1 = neutralCharacter1.Humanoid
        if not neutralHumanoid1 or not (0 < neutralHumanoid1.Health) then
            return
        end
        local neutralHitbox1 = neutralCharacter1.HitboxHead
        if not neutralHitbox1 then
            return
        end
        local neutralFighter1 = playerData.ClientFighter
        if not neutralFighter1 then
            return
        end
        local neutralRejected1 = neutralDependency22(neutralFighter1)
        if neutralRejected1 then
            return
        end
        local neutralResult1 = neutralDependency23(neutralFighter1)
        return neutralHitbox1, neutralResult1, neutralCharacter1, neutralFighter1, player.Name
    end
    local resolveEnemyTarget = ragebot_resolve_enemy_target
    local priorityList = {}
    local priorityNotifications
    local prioritySettings

    local function ragebot_set_priority(newPriority)
        getfenv().ragebot_priority = newPriority
    end
    Toggles.ragebot_priority:OnChanged(ragebot_set_priority)

    local function ragebot_store_value27(neutralValue1)
        priorityNotifications = neutralValue1
    end
    Toggles.ragebot_priority_notification:OnChanged(ragebot_store_value27)
    local function ragebot_store_value29_alternate(neutralValue1)
        prioritySettings = neutralValue1
    end
    Options.ragebot_priority_settings:OnChanged(ragebot_store_value29_alternate)
    local snapshotP580Capture2 = priorityList
    local function ragebot_add_priority(neutralValue1, priorityObject)
        if priorityObject == localPlayer then
            return
        end
        if snapshotP580Capture2[priorityObject] then
            return
        end
        snapshotP580Capture2[priorityObject] = true
        priorityObject.AncestryChanged:Once(function()
            snapshotP580Capture2[priorityObject] = nil
        end)
        if priorityNotifications then
            context.events.safe_call:Fire(function()
                Library:Notify("added " .. priorityObject.Name .. " to ragebot priority")
            end)
        end
    end
    context.utility.add_ragebot_priority = ragebot_add_priority

    local snapshotP581DuelCache = duelCache
    local snapshotP581Resolver = resolveEnemyTarget
    local snapshotP581Characters = characters
    local snapshotP581PriorityList = priorityList
    local function ragebot_select_priority(...)
        return ragebot_select_priority_impl(
            snapshotP581DuelCache,
            neutralDependency24,
            snapshotP581Resolver,
            prioritySettings,
            localPlayer,
            snapshotP581Characters,
            context,
            snapshotP581PriorityList,
            ...
        )
    end

    local ragebotMode = Options.ragebot_mode.Value
    local function ragebot_store_value24(neutralValue1)
        ragebotMode = neutralValue1
    end
    Options.ragebot_mode:OnChanged(ragebot_store_value24)

    local indicatorToggle = Toggles.indicator_ragebot
    local indicatorStyle = Options.indicator_ragebot_style
    local indicatorColors = context.misc.indicator_colors
    local tableInsert = table.insert
    local snapshotP583Capture4 = tableInsert
    local snapshotP583Capture8 = duelCache
    local snapshotP583Capture10 = indicatorToggle
    local snapshotP583Capture11 = indicatorStyle
    local function ragebot_void_spam_status(status)
        if voidSpamValue then
            return ""
        end
        return status
    end
    local medkitStage
    local medkitStageAt = 0
    local medkitReturnSlot
    local medkitHealthAtUse
    local medkitAttempts = 0
    local medkitHidden = false
    local medkitVoidCFrame
    local function ragebot_option_element(container, flag)
        if type(container) ~= "table" then
            return nil
        end
        local ok, element = pcall(function()
            return container[flag]
        end)
        if ok then
            return element
        end
        return rawget(container, flag)
    end
    local function ragebot_medkit_threshold()
        local toggle = ragebot_option_element(Toggles, "ragebot_medkit_hide")
        if not toggle or not toggle.Value then
            medkitStage = nil
            return nil
        end
        if not voidSpamValue then
            return nil
        end
        local healthSlider = ragebot_option_element(Options, "ragebot_medkit_hide_health")
        local threshold = 35
        if healthSlider and type(healthSlider.Value) == "number" then
            threshold = healthSlider.Value
        end
        return threshold
    end
    local function ragebot_find_medkit()
        local items = neutralDependency11 and neutralDependency11.Items
        if type(items) ~= "table" then
            return nil
        end
        for _, candidate in ipairs(items) do
            local name = candidate.Name
            if type(name) == "string" and name:lower():find("medkit", 1, true) then
                return candidate
            end
        end
    end
    local function ragebot_medkit_cooldown(item)
        local cooldownUntil = item._use_cooldown
        if type(cooldownUntil) ~= "number" then
            return 0
        end
        return math.max(cooldownUntil - tick(), 0)
    end
    local function ragebot_medkit_health()
        local fighter = neutralDependency11
        if type(fighter) == "table" then
            local okHealth, health = pcall(fighter.GetHealth, fighter)
            local okMax, maxHealth = pcall(fighter.GetMaxHealth, fighter)
            if okHealth and okMax and type(health) == "number" and type(maxHealth) == "number" and maxHealth > 0 then
                return health, maxHealth
            end
        end
        local character = currentCharacter or localPlayer.Character
        local humanoid = character and character:FindFirstChildOfClass("Humanoid")
        if humanoid and humanoid.MaxHealth > 0 then
            return humanoid.Health, humanoid.MaxHealth
        end
        return nil, nil
    end
    local function ragebot_use_medkit(item, methodName, actionName)
        local method = item[methodName]
        if type(method) == "function" then
            pcall(method, item)
        end
        if not useItemRemote or not neutralDependency14 then
            return false
        end
        local ok = pcall(function()
            neutralDependency13(useItemRemote, item:Get("ObjectID"), neutralDependency14:ToEnum(actionName), {}, nil)
        end)
        return ok
    end
    local function ragebot_medkit_hide(deltaTime)
        local threshold = ragebot_medkit_threshold()
        if not threshold then
            return nil
        end
        local health, maxHealth = ragebot_medkit_health()
        if not health or not maxHealth then
            medkitStage = nil
            return nil
        end
        local percent = health / maxHealth * 100
        local medkit = ragebot_find_medkit()
        local function ensureHidden()
            if not medkitHidden then
                medkitHidden = true
                medkitVoidCFrame = selectedAttackResolver()
                ragebot_store_value3(medkitVoidCFrame)
            end
        end
        local function hideNow()
            medkitVoidCFrame = selectedAttackResolver()
            ragebot_store_value3(medkitVoidCFrame)
        end
        local function finishMedkit(endText)
            medkitStage = nil
            medkitHealthAtUse = nil
            medkitAttempts = 0
            medkitHidden = false
            medkitVoidCFrame = nil
            local returnSlot = medkitReturnSlot
            medkitReturnSlot = nil
            ragebot_store_value3(nil)
            if type(returnSlot) == "number" then
                task.spawn(neutralDependency11.EquipItem, neutralDependency11, returnSlot)
            end
            return ragebot_void_spam_status(endText)
        end
        local function healthPercent()
            return string.format("%d%%", math.floor(percent + 0.5))
        end
        if medkitStage == "healing" then
            if medkitVoidCFrame then
                ragebot_store_value3(medkitVoidCFrame)
            end
            local healed = health >= maxHealth - 0.5 or (medkitHealthAtUse and health > medkitHealthAtUse + 0.5)
            if healed then
                return finishMedkit("healed " .. healthPercent())
            end
            if tick() - medkitStageAt > 8.5 then
                medkitAttempts = (medkitAttempts or 0) + 1
                if medkitAttempts >= 4 then
                    return finishMedkit("medkit failed")
                end
                medkitStage = "ready"
                ensureHidden()
                medkitStageAt = tick()
            end
            return ragebot_void_spam_status("medkit healing " .. healthPercent())
        end
        if health > threshold then
            medkitStage = nil
            medkitAttempts = 0
            return nil
        end
        if not medkit then
            hideNow()
            return ragebot_void_spam_status("no medkit")
        end
        local cooldown = ragebot_medkit_cooldown(medkit)
        if cooldown > 0 then
            hideNow()
            return ragebot_void_spam_status("waiting for medkit cooldown " .. string.format("%ds", math.ceil(cooldown)))
        end
        if medkitStage ~= "ready" then
            hideNow()
        end
        local equipped = neutralDependency11.EquippedItem
        if equipped ~= medkit then
            if not medkitReturnSlot and equipped and equipped.Data then
                medkitReturnSlot = equipped.Data.ItemIndex
            end
            if medkitStage ~= "equipping" or tick() - medkitStageAt > 1.5 then
                medkitStage = "equipping"
                medkitStageAt = tick()
                task.spawn(neutralDependency11.EquipItem, neutralDependency11, medkit.Data.ItemIndex)
            end
            return ragebot_void_spam_status("equipping medkit")
        end
        if medkitStage ~= "ready" then
            medkitStage = "ready"
            medkitStageAt = tick()
            return ragebot_void_spam_status("medkit ready")
        end
        local okEquip, isEquipping = pcall(function()
            return medkit:IsEquipping()
        end)
        if (okEquip and isEquipping) or tick() - medkitStageAt < 0.6 then
            return ragebot_void_spam_status("medkit ready")
        end
        medkitHealthAtUse = health
        local useMethod = "StartShooting"
        local useAction = "StartShooting"
        if (medkitAttempts or 0) >= 2 then
            useMethod = "StartAiming"
            useAction = "StartAiming"
        end
        medkitStage = "healing"
        medkitStageAt = tick()
        ragebot_use_medkit(medkit, useMethod, useAction)
        return ragebot_void_spam_status("using medkit")
    end

        local function ragebot_execute_attack_cycle(deltaTime)
        ragebotActive = true
        local items = neutralDependency11.Items
        local isKnifeMode = ragebotMode == "knife"
        local isMeleeMode = ragebotMode == "melee"
        local hasGun = false
        local hasKnife = false
        local hasMelee = false
        local selectedItem = nil
        local gunItems = {}
        for _, item in items do
            if item.Info.Type == "Gun" then
                snapshotP583Capture4(gunItems, item)
                hasGun = true
            elseif isKnifeMode and item.Name == "Knife" then
                hasKnife = true
                selectedItem = item
                break
            elseif isMeleeMode and item.Info.Type == "Melee" then
                hasMelee = true
                selectedItem = item
                break
            end
        end
        local worker = nil
        local workerArgument = nil
        if hasKnife then
            worker = attackWorker
            workerArgument = selectedItem
        elseif hasMelee then
            worker = targetWorker
            workerArgument = selectedItem
        elseif hasGun then
            worker = ragebotWorker
            workerArgument = gunItems
        end
        local neutralValue1, neutralValue2, neutralValue3, neutralValue4, neutralValue5, neutralValue6 = nil, nil, nil, nil, nil, nil
        local status = ragebot_medkit_hide(deltaTime)
        if not status then
        if worker then
            local currentDuel = snapshotP583Capture8.current
            local duelData = currentDuel and currentDuel.Data
            local duelStatus = duelData and duelData.Status
            if duelStatus == "RoundStarted" then
                neutralValue1, neutralValue2, neutralValue3, neutralValue4, neutralValue5, neutralValue6 = ragebot_select_priority()
            end
            status = worker(workerArgument, neutralValue1, neutralValue3, neutralValue4, deltaTime, neutralValue5, neutralValue2, duelStatus)
        else
            status = "invalid weapons for ragebot"
        end
        end
        local message = ""
        if snapshotP583Capture10.Value then
            local displayOptions = snapshotP583Capture11.Value
            local separator = ""
            if displayOptions.text then
                message = neutralDependency25("ragebot text", "ragebot")
                separator = neutralDependency25("ragebot text", ": ")
            end
            if displayOptions.status then
                message ..= separator .. neutralDependency25("ragebot status", status or "?")
            end
            if message ~= "" then
                message ..= "\n"
            end
        end
        neutralDependency26(neutralDependency27, neutralValue3 and neutralValue3.character, neutralValue1, nil, false, message, neutralValue4, neutralValue6, "ragebot")
        return true
    end
    local indicatorWorker = ragebot_execute_attack_cycle
    tableInsert(indicatorColors, indicatorWorker)

    local antiAimCallbacks = {}
    local snapshotP584Capture1 = antiAimCallbacks
    local function ragebot_append_value12(neutralValue1)
        table.insert(snapshotP584Capture1, neutralValue1)
    end
    local appendAntiAimCallback = ragebot_append_value12
    local antiAimFloorHide
    local antiAimFloorHideKeybind = Options.anti_aim_floor_hide_keybind
    local function ragebot_store_value14(neutralValue1)
        antiAimFloorHide = neutralValue1
    end
    Toggles.anti_aim_floor_hide:OnChanged(ragebot_store_value14)

    local floorHideOffset = vector3New(0, 5, 0)
    local snapshotP586Capture2 = antiAimFloorHideKeybind
    local snapshotP586Capture6 = floorHideOffset
    local function ragebot_update_scaled_value3()
        if not antiAimFloorHide then
            return
        end
        local neutralEnabled1 = snapshotP586Capture2:GetState()
        if not neutralEnabled1 then
            return
        end
        local neutralScale1 = neutralDependency9(clientPosition - snapshotP586Capture6)
        local neutralVector1 = neutralDependency21(90)
        local neutralScale2 = neutralDependency17(neutralVector1, 0, 0)
        serverValue = neutralScale1 * neutralScale2
    end
    appendAntiAimCallback(ragebot_update_scaled_value3)

    local unusedRenderWait = renderStepped.Wait
    local instanceIndex = neutralDependency28(Instance.new("Part")).__index
    local snapshotP587Capture3 = ragebot_reset_target_state
    local snapshotP587Capture4 = ragebot_store_target_part
    local snapshotP587Capture5 = instanceIndex
    local snapshotP587Capture10 = antiAimCallbacks
    local function ragebot_frame_step(deltaTime)
        if not humanoidRootPart then
            return snapshotP587Capture3()
        end
        local neutralReady1 = neutralDependency29()
        if not neutralReady1 then
            return snapshotP587Capture3()
        end
        snapshotP587Capture4(snapshotP587Capture5(humanoidRootPart, "CFrame"))
        local neutralUpdate1 = ragebot_read_state_if_enabled()
        if neutralUpdate1 then
            indicatorWorker(deltaTime)
        elseif ragebotActive then
            ragebotActive = nil
        end
        if not serverValue then
            for _, neutralCallback1 in snapshotP587Capture10 do
                local neutralStop1 = neutralCallback1()
                if neutralStop1 then
                    break
                end
            end
        end
        if serverValue then
            humanoidRootPart.CFrame = serverValue
        else
            clientValue = nil
            clientPosition = nil
        end
    end
    runService.Heartbeat:Connect(ragebot_frame_step)
end


local function ragebot_create_event_interceptor(
    damageNumberEvent,
    neutralTransform1,
    initialSuppressDamageHandler,
    neutralTrackedEntity1,
    playersService,
    isPriorityEnabled,
    prioritySettings,
    context,
    itemEnum,
    initialDecodeItem,
    originalHandler
)
    local suppressDamageHandler = initialSuppressDamageHandler
    local decodeItem = initialDecodeItem

    local function ragebot_intercept_event(originalSelf, eventName, ...)
        if eventName == "DamageNumberEffect" then
            local effectTarget, effectValue, effectMetadata = ...
            damageNumberEvent:Fire(
                effectTarget,
                neutralTransform1(effectValue),
                effectMetadata
            )
            if suppressDamageHandler then
                return
            end
        elseif eventName == "EntityChanged" then
            local changedEntity, entityRecord = ...
            if changedEntity == neutralTrackedEntity1 and type(entityRecord) == "table" then
                local character = entityRecord["\002"]
                if character then
                    character = character.Parent
                end
                local player
                if character then
                    player = playersService:GetPlayerFromCharacter(character)
                end
                if player and isPriorityEnabled() and prioritySettings.Value.attackers then
                    context.utility:add_ragebot_priority(player)
                end
            end
        elseif eventName == "ItemAdded" then
            local item = ...
            local data = item[itemEnum:ToEnum("Data")]
            local objectId = data[itemEnum:ToEnum("ObjectID")]
            if objectId then
                context.misc.skin_cache[objectId] = decodeItem(item)
            end
        end
        return originalHandler(originalSelf, eventName, ...)
    end

    return ragebot_intercept_event
end

local function triggerbot_initialize(capturedValue343_1, capturedValue343_2, capturedValue343_3, capturedValue343_4, capturedValue343_5, capturedValue343_6, capturedValue343_7, capturedValue343_8, capturedValue343_9, capturedValue343_10, capturedValue343_11, capturedValue343_12, capturedValue343_13, capturedValue343_14, capturedValue343_15, capturedValue343_16, ...)
    local localSlot343_1, localSlot343_2, localSlot343_15, localSlot343_16, localSlot343_17, localSlot343_19, localSlot343_20, localSlot343_21, localSlot343_22, localSlot343_23, localSlot343_24, localSlot343_25, localSlot343_26
    local sharedSlot343_3 = {}
    local sharedSlot343_4 = {}
    local sharedSlot343_5 = {}
    local sharedSlot343_6 = {}
    local sharedSlot343_7 = {}
    local sharedSlot343_8 = {}
    local sharedSlot343_9 = {}
    local sharedSlot343_10 = {}
    local sharedSlot343_11 = {}
    local sharedSlot343_12 = {}
    local sharedSlot343_13 = {}
    local sharedSlot343_14 = {}
    local sharedSlot343_18 = {}
    localSlot343_1 = getfenv().require
    localSlot343_2 = capturedValue343_1
    sharedSlot343_3.current = capturedValue343_2
    sharedSlot343_4.current = "ClientReplicatedClasses"
    sharedSlot343_5.current = "ClientFighter"
    sharedSlot343_6.current = "ClientItem"
    localSlot343_1 = localSlot343_1(localSlot343_2(sharedSlot343_3.current, sharedSlot343_4.current, sharedSlot343_5.current, sharedSlot343_6.current))
    localSlot343_1 = localSlot343_1.Input
    localSlot343_2 = getfenv().Options
    localSlot343_2 = localSlot343_2.triggerbot_keybind
    sharedSlot343_3.current = getfenv().Options
    sharedSlot343_3.current = sharedSlot343_3.current.triggerbot_shoot_delay
    sharedSlot343_3.current = sharedSlot343_3.current.Value
    sharedSlot343_3.current = sharedSlot343_3.current / 1000
    sharedSlot343_4.current = getfenv().Options
    sharedSlot343_4.current = sharedSlot343_4.current.triggerbot_reaction_time
    sharedSlot343_4.current = sharedSlot343_4.current.Value
    sharedSlot343_4.current = sharedSlot343_4.current / 1000
    sharedSlot343_5.current = getfenv().Options
    sharedSlot343_5.current = sharedSlot343_5.current.triggerbot_reaction_time_offset
    sharedSlot343_5.current = sharedSlot343_5.current.Value
    sharedSlot343_5.current = sharedSlot343_5.current / 1000
    sharedSlot343_6.current = getfenv().Options
    sharedSlot343_6.current = sharedSlot343_6.current.triggerbot_forget_time
    sharedSlot343_6.current = sharedSlot343_6.current.Value
    sharedSlot343_7.current = getfenv().Options
    sharedSlot343_7.current = sharedSlot343_7.current.triggerbot_settings
    sharedSlot343_7.current = sharedSlot343_7.current.Value
    sharedSlot343_8.current = nil
    sharedSlot343_9.current = nil
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_max_distance
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell89_1)
            return function(localSlot676_1)
                capturedCell89_1.current = localSlot676_1
                return
            end
        end)(sharedSlot343_9)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_shoot_delay
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell106_1)
            return function(localSlot677_1)
                local localSlot677_2
                localSlot677_2 = localSlot677_1 / 1000
                capturedCell106_1.current = localSlot677_2
                return
            end
        end)(sharedSlot343_3)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_reaction_time
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell208_1)
            return function(localSlot682_1)
                local localSlot682_2
                localSlot682_2 = localSlot682_1 / 1000
                capturedCell208_1.current = localSlot682_2
                return
            end
        end)(sharedSlot343_4)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_reaction_time_offset
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell85_1)
            return function(localSlot675_1)
                local localSlot675_2
                localSlot675_2 = localSlot675_1 / 1000
                capturedCell85_1.current = localSlot675_2
                return
            end
        end)(sharedSlot343_5)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_forget_time
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell111_1)
            return function(localSlot678_1)
                capturedCell111_1.current = localSlot678_1
                return
            end
        end)(sharedSlot343_6)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_settings
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell117_1)
            return function(localSlot679_1)
                capturedCell117_1.current = localSlot679_1
                return
            end
        end)(sharedSlot343_7)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = getfenv().Options
    sharedSlot343_10.current = sharedSlot343_10.current.triggerbot_part_blacklist
    sharedSlot343_11.current = sharedSlot343_10.current
    sharedSlot343_10.current = sharedSlot343_10.current.OnChanged
    do
        sharedSlot343_12.current = (function(capturedCell198_1)
            return function(localSlot681_1)
                capturedCell198_1.current = localSlot681_1
                return
            end
        end)(sharedSlot343_8)
    end
    sharedSlot343_10.current(sharedSlot343_11.current, sharedSlot343_12.current)
    sharedSlot343_10.current = 0
    sharedSlot343_11.current = 0
    sharedSlot343_12.current = 0
    sharedSlot343_13.current = 0
    sharedSlot343_14.current = nil
    do
        localSlot343_15 = (function(capturedCell1, capturedCell2, capturedCell3)
            return function(localSlot680_1)
                local localSlot680_2, localSlot680_3, localSlot680_4, localSlot680_5
                localSlot680_2 = capturedCell2.current
                localSlot680_2 = localSlot680_1 + localSlot680_2
                localSlot680_3 = capturedValue343_3
                localSlot680_4 = capturedCell3.current
                localSlot680_4 = -localSlot680_4
                localSlot680_5 = capturedCell3.current
                localSlot680_3 = localSlot680_3(localSlot680_4, localSlot680_5)
                localSlot680_2 = localSlot680_2 + localSlot680_3
                capturedCell1.current = localSlot680_2
                return
            end
        end)(sharedSlot343_12, sharedSlot343_4, sharedSlot343_5)
    end
    localSlot343_16 = capturedValue343_4.duel_cache
    localSlot343_17 = {}
    localSlot343_17.HitboxBody = true
    localSlot343_17.HitboxHead = true
    localSlot343_17.PhysicalHitboxHead = true
    localSlot343_17.HitboxBodySmall = true
    localSlot343_17.HitboxHeadSmall = true
    localSlot343_17.FakeMass = true
    sharedSlot343_18.current = nil
    localSlot343_19 = getfenv().Options
    localSlot343_19 = localSlot343_19.triggerbot_scoped
    localSlot343_20 = localSlot343_19
    localSlot343_19 = localSlot343_19.OnChanged
    do
        localSlot343_21 = (function(capturedCell39_1)
            return function(localSlot674_1)
                capturedCell39_1.current = localSlot674_1
                return
            end
        end)(sharedSlot343_18)
    end
    localSlot343_19(localSlot343_20, localSlot343_21)
    localSlot343_19 = getfenv().RaycastParams
    localSlot343_19 = localSlot343_19.new
    localSlot343_20 = capturedValue343_4.utility
    localSlot343_21 = localSlot343_20
    localSlot343_20 = localSlot343_20.bind_connection
    localSlot343_22 = getfenv().Toggles
    localSlot343_22 = localSlot343_22.triggerbot_enabled
    localSlot343_23 = capturedValue343_5.Heartbeat
    localSlot343_24 = capturedValue343_6
    do
        localSlot343_25 = (function(capturedValue1, capturedCell1, capturedCell2, capturedValue2, capturedValue3, capturedCell3, capturedValue4, capturedCell4, capturedValue5, capturedCell5, capturedCell6, capturedCell7, capturedCell8, capturedCell9, capturedCell10, capturedCell11, capturedValue6)
            return function(...)
                local localSlot673_0, localSlot673_1, localSlot673_2, localSlot673_3, localSlot673_4, localSlot673_5, localSlot673_6, localSlot673_7, localSlot673_8, localSlot673_9, localSlot673_10, localSlot673_11, localSlot673_12, localSlot673_13, localSlot673_14, localSlot673_15, localSlot673_16
                localSlot673_0 = nil
                localSlot673_1 = capturedValue343_7
                localSlot673_1 = localSlot673_1()
                if not localSlot673_1 then
                    return
                else
                    localSlot673_1 = capturedValue1
                    localSlot673_2 = localSlot673_1
                    localSlot673_1 = localSlot673_1.GetState
                    localSlot673_1 = localSlot673_1(localSlot673_2)
                    if localSlot673_1 then
                        localSlot673_1 = getfenv().tick
                        localSlot673_1 = localSlot673_1()
                        localSlot673_2 = capturedCell1.current
                        if localSlot673_1 < localSlot673_2 then
                            return
                        else
                            localSlot673_3 = capturedCell2.current
                            if not (localSlot673_1 < localSlot673_3) then
                                localSlot673_2 = capturedValue2.list
                                if localSlot673_2 then
                                    localSlot673_3 = localSlot673_1 + 0.016666666666666666
                                    capturedCell1.current = localSlot673_3
                                    localSlot673_3 = capturedValue343_8.EquippedItem
                                    if not localSlot673_3 then
                                        return capturedValue3(localSlot673_1)
                                    else
                                        localSlot673_4 = localSlot673_3.Info
                                        localSlot673_4 = localSlot673_4.Type
                                        if localSlot673_4 == "Gun" then
                                            localSlot673_4 = localSlot673_3.Name
                                            localSlot673_4 = capturedCell3.current[localSlot673_4]
                                            if not localSlot673_4 then
                                                localSlot673_4 = capturedValue343_9.CFrame
                                                localSlot673_5 = capturedValue4
                                                localSlot673_5 = localSlot673_5()
                                                localSlot673_5.CollisionGroup = ""
                                                localSlot673_6 = table.create(2)
                                                localSlot673_7 = capturedValue343_10.viewmodels
                                                localSlot673_8 = capturedValue343_11.Character
                                                localSlot673_6[1], localSlot673_6[2] = localSlot673_7, localSlot673_8
                                                localSlot673_5.FilterDescendantsInstances = localSlot673_6
                                                localSlot673_6 = nil
                                                localSlot673_7 = localSlot673_4.Position
                                                localSlot673_8 = localSlot673_4.LookVector
                                                localSlot673_9 = capturedCell4.current
                                                localSlot673_8 = localSlot673_8 * localSlot673_9
                                                local neutralLoop673_66Exit = 0
