            Callback = function(sevenxV)
                local sevenxMap = { ["primary"] = "Primary", ["secondary"] = "Secondary", ["melee"] = "Melee" }
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "weaponSlot", sevenxMap[sevenxV] or "Melee") end
            end,
        })

        sevenxHvhCfgBox:AddDropdown("sevenx_hvh_wswitch", {
            Text = "weapon switch",
            Values = { "off", "auto cycle", "on empty" },
            Default = "off",
            Callback = function(sevenxV)
                local sevenxMap = { ["off"] = "off", ["auto cycle"] = "cycle", ["on empty"] = "on empty" }
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "wswitch", sevenxMap[sevenxV] or "off") end
            end,
        })

        sevenxHvhCfgBox:AddSlider("sevenx_hvh_wswitch_iv", {
            Text = "switch interval",
            Default = 2,
            Min = 0.5,
            Max = 5,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "wswitchIv", sevenxV) end
            end,
        })

        sevenxHvhCfgBox:AddDropdown("sevenx_hvh_firerate", {
            Text = "fire rate",
            Values = { "0.0005", "0.005", "0.05", "0.2" },
            Default = "0.0005",
            Callback = function(sevenxV)
                local sevenxIdx = { ["0.0005"] = 1, ["0.005"] = 2, ["0.05"] = 3, ["0.2"] = 4 }
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "fireRateIdx", sevenxIdx[sevenxV] or 1) end
            end,
        })

        sevenxHvhCfgBox:AddDropdown("sevenx_hvh_range", {
            Text = "distance",
            Values = { "150", "300", "500", "1000" },
            Default = "500",
            Callback = function(sevenxV)
                local sevenxIdx = { ["150"] = 1, ["300"] = 2, ["500"] = 3, ["1000"] = 4 }
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "rangeIdx", sevenxIdx[sevenxV] or 3) end
            end,
        })

        sevenxHvhCfgBox:AddToggle("sevenx_hvh_desync", {
            Text = "desync",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "desync", sevenxV) end
            end,
        })

        sevenxHvhCfgBox:AddToggle("sevenx_hvh_underground", {
            Text = "underground",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_CFG end
                if sevenxFn then pcall(sevenxFn, "underground", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] hvh rage settings group error: " .. tostring(sevenxErr))
    end
end


do
    local sevenxMainTab = sharedSlot1_90.current.main

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxExpBox = sevenxMainTab:AddRightGroupbox("exploits 2")

        sevenxExpBox:AddToggle("sevenx_uexp_melee", {
            Text = "melee cooldown",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_UEEXP_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_UEEXP_SET end
                if sevenxFn then pcall(sevenxFn, "melee", sevenxV) end
            end,
        })

        sevenxExpBox:AddSlider("sevenx_uexp_melee_value", {
            Text = "melee cooldown",
            Default = 35,
            Min = 0,
            Max = 100,
            Suffix = "%",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_UEEXP_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_UEEXP_CFG end
                if sevenxFn then pcall(sevenxFn, "melee", sevenxV) end
            end,
        })

        sevenxExpBox:AddToggle("sevenx_uexp_dash", {
            Text = "dash cooldown",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_UEEXP_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_UEEXP_SET end
                if sevenxFn then pcall(sevenxFn, "dash", sevenxV) end
            end,
        })

        sevenxExpBox:AddSlider("sevenx_uexp_dash_value", {
            Text = "dash cooldown",
            Default = 35,
            Min = 0,
            Max = 100,
            Suffix = "%",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_UEEXP_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_UEEXP_CFG end
                if sevenxFn then pcall(sevenxFn, "dash", sevenxV) end
            end,
        })

        sevenxExpBox:AddToggle("sevenx_uexp_reload", {
            Text = "faster reload",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_UEEXP_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_UEEXP_SET end
                if sevenxFn then pcall(sevenxFn, "reload", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] exploits 2 group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxMedkitBox = sevenxMainTab:AddRightGroupbox("medkit")

        sevenxMedkitBox:AddToggle("ragebot_medkit_hide", {
            Text = "medkit hide",
            Default = false,
        })

        sevenxMedkitBox:AddSlider("ragebot_medkit_hide_health", {
            Text = "health",
            Default = 60,
            Min = 1,
            Max = 150,
            Suffix = "hp",
            Rounding = 0,
            Compact = true,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] medkit group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxNebulaBox = sevenxMainTab:AddLeftGroupbox("nebula counter")

        sevenxNebulaBox:AddToggle("sevenx_nebula_on", {
            Text = "counter",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_SET end
                if sevenxFn then pcall(sevenxFn, "on", sevenxV) end
            end,
        })

        sevenxNebulaBox:AddDropdown("sevenx_nebula_mode", {
            Text = "mode",
            Values = { "ue counter", "kicia counter", "solix counter" },
            Default = "ue counter",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_MODE

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_MODE end
                if sevenxFn then pcall(sevenxFn, sevenxV) end
            end,
        })

        sevenxNebulaBox:AddToggle("sevenx_nebula_hud", {
            Text = "hud",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_SET end
                if sevenxFn then pcall(sevenxFn, "hud", sevenxV) end
            end,
        })

        sevenxNebulaBox:AddToggle("sevenx_nebula_legits", {
            Text = "target legits",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_SET end
                if sevenxFn then pcall(sevenxFn, "legits", sevenxV) end
            end,
        })

        sevenxNebulaBox:AddToggle("sevenx_nebula_bots", {
            Text = "target bots",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_SET end
                if sevenxFn then pcall(sevenxFn, "bots", sevenxV) end
            end,
        })

        sevenxNebulaBox:AddSlider("sevenx_nebula_maxlegits", {
            Text = "max legits",
            Default = 1,
            Min = 1,
            Max = 16,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "maxLegits", sevenxV) end
            end,
        })

        sevenxNebulaBox:AddSlider("sevenx_nebula_legitdelay", {
            Text = "legit delay",
            Default = 3,
            Min = 0,
            Max = 30,
            Suffix = "s",
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "legitDelay", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] nebula counter group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxNebulaUeBox = sevenxMainTab:AddLeftGroupbox("nebula ue")

        sevenxNebulaUeBox:AddSlider("sevenx_nebula_voidspeed", {
            Text = "void speed",
            Default = 3000,
            Min = 500,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "voidSpeed", sevenxV) end
            end,
        })

        sevenxNebulaUeBox:AddSlider("sevenx_nebula_stay", {
            Text = "stay",
            Default = 35,
            Min = 5,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "stay", sevenxV) end
            end,
        })

        sevenxNebulaUeBox:AddSlider("sevenx_nebula_gap", {
            Text = "gap",
            Default = 50,
            Min = 5,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "gap", sevenxV) end
            end,
        })

        sevenxNebulaUeBox:AddSlider("sevenx_nebula_lead", {
            Text = "lead",
            Default = 6,
            Min = 0,
            Max = 30,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "lead", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] nebula ue group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxNebulaKiciaBox = sevenxMainTab:AddLeftGroupbox("nebula kicia")

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_cycle", {
            Text = "cycle",
            Default = 50,
            Min = 10,
            Max = 500,
            Suffix = "ms",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "cycleMs", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_fly", {
            Text = "fly window",
            Default = 25,
            Min = 5,
            Max = 480,
            Suffix = "ms",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "flyMs", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_boost", {
            Text = "boost",
            Default = 100000,
            Min = 10000,
            Max = 500000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "boost", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_boostms", {
            Text = "boost rate",
            Default = 600,
            Min = 100,
            Max = 3000,
            Suffix = "ms",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "boostMs", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_flyspeed", {
            Text = "fly speed",
            Default = 15000,
            Min = 1000,
            Max = 60000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "flySpeed", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_zigamp", {
            Text = "zigzag amp",
            Default = 400,
            Min = 0,
            Max = 2000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "zigAmp", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_zigfreq", {
            Text = "zigzag freq",
            Default = 8,
            Min = 1,
            Max = 40,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "zigFreq", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_depth", {
            Text = "depth",
            Default = 6,
            Min = 1,
            Max = 30,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "depth", sevenxV) end
            end,
        })

        sevenxNebulaKiciaBox:AddSlider("sevenx_nebula_radius", {
            Text = "radius",
            Default = 30,
            Min = 5,
            Max = 120,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_NEBULA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_NEBULA_CFG end
                if sevenxFn then pcall(sevenxFn, "radius", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] nebula kicia group error: " .. tostring(sevenxErr))
    end
end


do
    local sevenxVisualsTab = sharedSlot1_90.current.visuals

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxKillBox = sevenxVisualsTab:AddRightGroupbox("kill sound")

        sevenxKillBox:AddToggle("sevenx_killsound_change", {
            Text = "change sound",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KILLSOUND_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KILLSOUND_SET end
                if sevenxFn then pcall(sevenxFn, "enabled", sevenxV) end
            end,
        })

        local sevenxKillMode = sevenxKillBox:AddDropdown("sevenx_killsound_value", {
            Text = "sound",
            Values = { "disable", "custom" },
            Default = "custom",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KILLSOUND_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KILLSOUND_SET end
                if sevenxFn then pcall(sevenxFn, "enabled", sevenxV == "custom") end
            end,
        })

        sevenxKillBox:AddInput("sevenx_killsound_custom", {
            Text = "custom sound",
            Default = "103966419660274",
            Clear = false,
            Numeric = true,
            Tooltip = "get the id from the url in roblox marketplace",
            Placeholder = "id... (ex: 4049646104)",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KILLSOUND_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KILLSOUND_SET end
                if sevenxFn then pcall(sevenxFn, "id", sevenxV) end
            end,
        })

        sevenxKillBox:AddSlider("sevenx_killsound_speed", {
            Text = "speed",
            Default = 1,
            Min = 0.2,
            Max = 5,
            Suffix = "x",
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KILLSOUND_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KILLSOUND_SET end
                if sevenxFn then pcall(sevenxFn, "speed", sevenxV) end
            end,
        })

        sevenxKillBox:AddSlider("sevenx_killsound_volume", {
            Text = "volume",
            Default = 1,
            Min = 0,
            Max = 2,
            Suffix = "db",
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KILLSOUND_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KILLSOUND_SET end
                if sevenxFn then pcall(sevenxFn, "volume", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] kill sound group error: " .. tostring(sevenxErr))
    end
end


do
    local sevenxMiscTab = sharedSlot1_90.current.misc

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxYabuBox = sevenxMiscTab:AddLeftGroupbox("yabu unlock")

        sevenxYabuBox:AddToggle("sevenx_yabu_all", {
            Text = "unlock all",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_YABU_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_YABU_SET end
                if sevenxFn then pcall(sevenxFn, "all", sevenxV) end
            end,
        })

        sevenxYabuBox:AddToggle("sevenx_yabu_weapons", {
            Text = "unlock weapons",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_YABU_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_YABU_SET end
                if sevenxFn then pcall(sevenxFn, "weapons", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] yabu unlock group error: " .. tostring(sevenxErr))
    end
end

print("[7X.win] UI groups built")

        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "ragebot_void_spam"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "void spam"
        sharedSlot1_97.current.Default = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Toggles
        sharedSlot1_99.current = sharedSlot1_99.current.ragebot_void_spam
        localSlot1_100 = true
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "ragebot_void_spam_hide"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "hide"
        sharedSlot1_98.current.Default = 0.25
        sharedSlot1_98.current.Min = 0.01
        sharedSlot1_98.current.Max = 1
        sharedSlot1_98.current.Suffix = "s"
        sharedSlot1_98.current.Rounding = 2
        sharedSlot1_98.current.Tooltip = "how long it stays in void for"
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_97.current = "ragebot_void_spam_attack"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "attack"
        sharedSlot1_98.current.Default = 0.1
        sharedSlot1_98.current.Min = 0.01
        sharedSlot1_98.current.Max = 1
        sharedSlot1_98.current.Suffix = "s"
        sharedSlot1_98.current.Tooltip = "the amount of time attacking before hiding again"
        sharedSlot1_98.current.Rounding = 2
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = ("ragebot_shoot_attempts")
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "shoot attempts"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 1
        sharedSlot1_97.current.Max = 2
        sharedSlot1_97.current.Suffix = "x"
        sharedSlot1_97.current.Tooltip = "how many times it will try to fire your weapon"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "ragebot_mode"
        sharedSlot1_97.current = ({})
        sharedSlot1_97.current.Text = "attack mode"
        sharedSlot1_98.current = table.create(3)
        sharedSlot1_99.current = "gun"
        localSlot1_100 = "knife"
        sharedSlot1_101.current = "melee"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Tooltip = "how the ragebot fights, defaulting to gun if not possible"
        sharedSlot1_97.current.Default = "gun"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "ragebot_weapon"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "preferred weapon"
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "primary"
        localSlot1_100 = "secondary"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Tooltip = "which weapon the ragebot will use first"
        sharedSlot1_97.current.Default = "primary"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "ragebot_settings"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "settings"
        sharedSlot1_98.current = table.create(1)
        sharedSlot1_99.current = "swap weapons when empty"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Multi = true
        sharedSlot1_97.current.AllowNull = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "priority"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "ragebot_priority"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "auto prioritize"
        sharedSlot1_97.current.Tooltip = "prioritizes players for ragebot"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "ragebot_priority_notification"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Default = true
        sharedSlot1_97.current.Text = "send notification"
        sharedSlot1_97.current.Tooltip = "sends a notification when a player is added to the priority"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "ragebot_priority_settings"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "auto priority settings"
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "attackers"
        localSlot1_100 = "voided players"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Multi = true
        sharedSlot1_97.current.Tooltip = "set how auto priority will target"
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "attackers"
        localSlot1_100 = "voided players"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_92.current = sharedSlot1_90.current.world
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_93.current = getfenv().game
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.GetService
        sharedSlot1_95.current = "Lighting"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_94.current = getfenv().Instance
        sharedSlot1_94.current = sharedSlot1_94.current.new
        sharedSlot1_95.current = "ColorCorrectionEffect"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_95.current = getfenv().protectinstance
        if not (sharedSlot1_95.current) then
          do
              sharedSlot1_95.current = function(...)
                  return
              end
          end
        end
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current(sharedSlot1_96.current)
        sharedSlot1_94.current.Parent = sharedSlot1_93.current
        do
            sharedSlot1_95.current = (function(factoryCapture16274Snapshot1)
                return function()
                            factoryCapture16274Snapshot1.Enabled = Toggles.color_correction_enabled.Value
                            if (not factoryCapture16274Snapshot1.Enabled) then
                                return
                            end
                            factoryCapture16274Snapshot1.TintColor = Options.color_correction_tint.Value
                            factoryCapture16274Snapshot1.Saturation = Options.color_correction_saturation.Value
                            factoryCapture16274Snapshot1.Contrast = Options.color_correction_contrast.Value
                            factoryCapture16274Snapshot1.Brightness = Options.color_correction_brightness.Value
                        end
            end)(sharedSlot1_94.current)
        end
        sharedSlot1_97.current = sharedSlot1_92.current
        sharedSlot1_96.current = sharedSlot1_92.current.AddTab
        sharedSlot1_98.current = "color correction"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddToggle
        sharedSlot1_99.current = "color_correction_enabled"
        localSlot1_100 = {}
        localSlot1_100.Text = "enabled"
        localSlot1_100.Default = false
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.AddColorPicker
        sharedSlot1_99.current = "color_correction_tint"
        localSlot1_100 = {}
        sharedSlot1_101.current = getfenv().Color3
        sharedSlot1_101.current = sharedSlot1_101.current.new
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        sharedSlot1_104.current = 1
        sharedSlot1_101.current = sharedSlot1_101.current(sharedSlot1_102.current, sharedSlot1_103.current, sharedSlot1_104.current)
        localSlot1_100.Default = sharedSlot1_101.current
        localSlot1_100.Title = "tint color"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_99.current = "color_correction_saturation"
        localSlot1_100 = {}
        localSlot1_100.Text = "saturation"
        localSlot1_100.Default = 0
        localSlot1_100.Min = -10
        localSlot1_100.Max = 10
        localSlot1_100.Suffix = ""
        localSlot1_100.Rounding = 1
        localSlot1_100.Compact = true
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_99.current = "color_correction_contrast"
        localSlot1_100 = {}
        localSlot1_100.Text = "contrast"
        localSlot1_100.Default = 0
        localSlot1_100.Min = -10
        localSlot1_100.Max = 10
        localSlot1_100.Suffix = ""
        localSlot1_100.Rounding = 1
        localSlot1_100.Compact = true
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_99.current = "color_correction_brightness"
        localSlot1_100 = {}
        localSlot1_100.Text = "brightness"
        localSlot1_100.Default = 0
        localSlot1_100.Min = -1
        localSlot1_100.Max = 1
        localSlot1_100.Suffix = ""
        localSlot1_100.Rounding = 2
        localSlot1_100.Compact = true
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_97.current = getfenv().Toggles
        sharedSlot1_97.current = sharedSlot1_97.current.color_correction_enabled
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.color_correction_tint
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = (sharedSlot1_95.current)
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.color_correction_saturation
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.color_correction_contrast
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.color_correction_brightness
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_93.current = getfenv().Instance
        sharedSlot1_93.current = sharedSlot1_93.current.new
        sharedSlot1_94.current = "Atmosphere"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_94.current = getfenv().protectinstance
        if not (sharedSlot1_94.current) then
          do
              sharedSlot1_94.current = function(...)
                  return
              end
          end
        end
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current(sharedSlot1_95.current)
        do
            sharedSlot1_94.current = (function(factoryCapture18459Snapshot1)
                return function()
                            factoryCapture18459Snapshot1.Parent = Toggles.atmosphere_enabled.Value and game:GetService('Lighting') or nil
                            if (not factoryCapture18459Snapshot1.Parent) then
                                return
                            end
                            factoryCapture18459Snapshot1.Color = Options.atmosphere_color.Value
                            factoryCapture18459Snapshot1.Decay = Options.atmosphere_decay.Value
                            factoryCapture18459Snapshot1.Glare = Options.atmosphere_glare.Value
                            factoryCapture18459Snapshot1.Haze = Options.atmosphere_haze.Value
                            factoryCapture18459Snapshot1.Density = Options.atmosphere_density.Value
                            factoryCapture18459Snapshot1.Offset = Options.atmosphere_offset.Value
                        end
            end)(sharedSlot1_93.current)
        end
        sharedSlot1_96.current = sharedSlot1_92.current
        sharedSlot1_95.current = sharedSlot1_92.current.AddTab
        sharedSlot1_97.current = "atmosphere"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "atmosphere_enabled"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "enabled"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "atmosphere_color"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "tint color"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "atmosphere_decay"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "decay color"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "atmosphere_glare"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "glare"
        sharedSlot1_99.current.Default = 1.5
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Suffix = ""
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_98.current = "atmosphere_haze"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "haze"
        sharedSlot1_99.current.Default = 10
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Suffix = ""
        sharedSlot1_99.current[("Rounding")] = (1)
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "atmosphere_offset"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "offset"
        sharedSlot1_99.current.Default = 0.4
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 1
        sharedSlot1_99.current.Suffix = ""
        sharedSlot1_99.current.Rounding = 2
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_98.current = "atmosphere_density"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "density"
        sharedSlot1_99.current.Default = 0.5
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 1
        sharedSlot1_99.current.Suffix = ""
        sharedSlot1_99.current.Rounding = 2
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_96.current = getfenv().Toggles
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_enabled
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_color
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_decay
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_glare
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_haze
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_offset
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().Options
        sharedSlot1_96.current = sharedSlot1_96.current.atmosphere_density
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.OnChanged
        sharedSlot1_98.current = sharedSlot1_94.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.world
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = ("skybox")
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "skybox_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "skybox_value"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "selected"
        sharedSlot1_98.current = {}
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Tooltip = "visible only during day"
        sharedSlot1_97.current.Default = "?"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "skybox_disable"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "disable"
        sharedSlot1_98.current = table.create(3)
        sharedSlot1_99.current = "sun"
        localSlot1_100 = "moon"
        sharedSlot1_101.current = "stars"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.AllowNull = true
        sharedSlot1_97.current.Multi = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "weather"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "weather_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "weather_color_1"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = sharedSlot1_98.current.new
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "start"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "weather_color_2"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = sharedSlot1_98.current.new
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "middle"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "weather_color_3"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = sharedSlot1_98.current.new
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "end"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "weather_value"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "selected"
        sharedSlot1_98.current = {}
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Default = "?"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "weather_rate_multiplier"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "rate"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 0.1
        sharedSlot1_97.current.Max = 10
        sharedSlot1_97.current.Rounding = 1
        sharedSlot1_97.current.Suffix = "x"
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_96.current = "weather_lifetime_multiplier"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "lifetime"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 1
        sharedSlot1_97.current.Max = 100
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Suffix = "%"
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "weather_timescale_multiplier"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "timescale"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 0.05
        sharedSlot1_97.current.Max = 1
        sharedSlot1_97.current.Rounding = 2
        sharedSlot1_97.current.Suffix = "x"
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_93.current = {}
        sharedSlot1_93.current.Rain = "rbxassetid://9112858162"
        sharedSlot1_93.current["Heavy Rain"] = "rbxassetid://9064263922"
        sharedSlot1_93.current["Light Rain And Thunder"] = "rbxassetid://9120018695"
        sharedSlot1_93.current["Forest Rain Night"] = "rbxassetid://5356133579"
        sharedSlot1_93.current["Windy Day"] = "rbxassetid://159798309"
        sharedSlot1_93.current.City = "rbxassetid://238385471"
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddTab
        sharedSlot1_96.current = "ambience"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "ambience_enabled"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "enabled"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = {}
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_97.current = nil
        sharedSlot1_98.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_97.current = controlFlow1_iteratorValue2
            sharedSlot1_98.current = controlFlow1_iteratorValue3
            sharedSlot1_98.current = getfenv().table
            sharedSlot1_98.current = sharedSlot1_98.current.insert
            sharedSlot1_99.current = sharedSlot1_95.current
            localSlot1_100 = sharedSlot1_97.current
            sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext20117 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext20117.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext20117.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext20117.cursor
        sharedSlot1_96.current = getfenv().table
        sharedSlot1_96.current = sharedSlot1_96.current.sort
        sharedSlot1_97.current = sharedSlot1_95.current
        do
            sharedSlot1_98.current = function(localSlot439_1, localSlot439_2)
                local localSlot439_3, localSlot439_4
                localSlot439_3 = #localSlot439_1
                localSlot439_4 = #localSlot439_2
                localSlot439_3 = localSlot439_3 < localSlot439_4
                return localSlot439_3
            end
        end
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_97.current = sharedSlot1_94.current
        sharedSlot1_96.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_98.current = "ambience_value"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "selected"
        sharedSlot1_99.current.Values = sharedSlot1_95.current
        sharedSlot1_99.current.Default = "Heavy Rain"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_94.current
        sharedSlot1_96.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_98.current = "ambience_volume"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "volume"
        sharedSlot1_99.current.Default = 0.5
        sharedSlot1_99.current.Min = 0.1
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Suffix = "db"
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_96.current = localSlot1_72
        sharedSlot1_97.current = "Sound"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().game
        localSlot1_100 = sharedSlot1_99.current
        sharedSlot1_99.current = sharedSlot1_99.current.GetService
        sharedSlot1_101.current = "SoundService"
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current.Parent = sharedSlot1_99.current
        sharedSlot1_98.current.Looped = true
        sharedSlot1_98.current.Volume = 0.5
        sharedSlot1_99.current = sharedSlot1_93.current["Heavy Rain"]
        sharedSlot1_98.current.SoundId = sharedSlot1_99.current
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_97.current = ((table.create)((3)))
        sharedSlot1_98.current = getfenv().Toggles
        sharedSlot1_98.current = sharedSlot1_98.current.ambience_enabled
        sharedSlot1_99.current = getfenv().Options
        sharedSlot1_99.current = sharedSlot1_99.current.ambience_volume
        localSlot1_100 = getfenv().Options
        localSlot1_100 = localSlot1_100.ambience_value
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_97.current[3] = localSlot1_100
        sharedSlot1_98.current = nil
        sharedSlot1_99.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_98.current = controlFlow1_iteratorValue2
            sharedSlot1_99.current = controlFlow1_iteratorValue3
            sharedSlot1_101.current = sharedSlot1_99.current
            localSlot1_100 = sharedSlot1_99.current.OnChanged
            do
                sharedSlot1_102.current = (function(capturedValue1, capturedValue2)
                    return function(...)
                        local localSlot364_1, localSlot364_2
                        localSlot364_1 = capturedValue1.SoundId
                        localSlot364_2 = getfenv().Options
                        localSlot364_2 = localSlot364_2.ambience_value
                        localSlot364_2 = localSlot364_2.Value
                        localSlot364_2 = capturedValue2[localSlot364_2]
                        if not (localSlot364_1 == localSlot364_2) then
                          capturedValue1.TimePosition = 0
                        end
                        localSlot364_1 = getfenv().Toggles
                        localSlot364_1 = localSlot364_1.ambience_enabled
                        localSlot364_1 = localSlot364_1.Value
                        capturedValue1.Playing = localSlot364_1
                        localSlot364_1 = getfenv().Options
                        localSlot364_1 = localSlot364_1.ambience_volume
                        localSlot364_1 = localSlot364_1.Value
                        capturedValue1.Volume = localSlot364_1
                        localSlot364_1 = getfenv().Options
                        localSlot364_1 = localSlot364_1.ambience_value
                        localSlot364_1 = localSlot364_1.Value
                        localSlot364_1 = capturedValue2[localSlot364_1]
                        capturedValue1.SoundId = localSlot364_1
                        return
                    end
                end)(sharedSlot1_96.current, sharedSlot1_93.current)
            end
            localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext10967 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext10967.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext10967.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext10967.cursor
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.world
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_93.current = localSlot1_72
        sharedSlot1_94.current = "BloomEffect"
        sharedSlot1_95.current = {}
        sharedSlot1_96.current = getfenv().game
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.GetService
        sharedSlot1_98.current = "Lighting"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current.Parent = sharedSlot1_96.current
        sharedSlot1_95.current.Enabled = false
        sharedSlot1_95.current.Intensity = 0.6
        sharedSlot1_95.current.Size = 26
        sharedSlot1_95.current.Threshold = 0.4
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_94.current = getfenv().protectinstance
        if not (sharedSlot1_94.current) then
          do
              sharedSlot1_94.current = function(...)
                  return
              end
          end
        end
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddTab
        sharedSlot1_96.current = "bloom"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "bloom_enabled"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "enable"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "bloom_intensity"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current[("Text")] = ("intensity")
        sharedSlot1_99.current = getfenv().tonumber
        localSlot1_100 = getfenv().string
        localSlot1_100 = localSlot1_100.format
        sharedSlot1_101.current = "%.2f"
        sharedSlot1_102.current = sharedSlot1_93.current.Intensity
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current))
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 10
        sharedSlot1_98.current.Suffix = ""
        sharedSlot1_98.current.Rounding = 1
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "bloom_size"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "size"
        sharedSlot1_99.current = sharedSlot1_93.current.Size
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = ""
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "bloom_threshold"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "threshold"
        sharedSlot1_99.current = getfenv().tonumber
        localSlot1_100 = getfenv().string
        localSlot1_100 = localSlot1_100.format
        sharedSlot1_101.current = "%.2f"
        sharedSlot1_102.current = sharedSlot1_93.current.Threshold
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current))
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Min = 0.1
        sharedSlot1_98.current.Max = 1
        sharedSlot1_98.current.Suffix = ""
        sharedSlot1_98.current.Rounding = 2
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = ({})
        sharedSlot1_96.current = sharedSlot1_93.current.Intensity
        sharedSlot1_95.current.Intensity = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_93.current.Threshold
        sharedSlot1_95.current.Threshold = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_93.current.Size
        sharedSlot1_95.current.Size = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_93.current.Enabled
        sharedSlot1_95.current.Enabled = sharedSlot1_96.current
        do
            sharedSlot1_96.current = (function(capturedValue1, capturedValue2)
                return function()
                    local bloomEnabled = Toggles.bloom_enabled.Value
                    if (bloomEnabled) then
                        capturedValue1.Enabled = true
                        capturedValue1.Size = Options.bloom_size.Value
                        capturedValue1.Intensity = Options.bloom_intensity.Value
                        capturedValue1.Threshold = Options.bloom_threshold.Value
                    else
                        for propertyName, defaultValue in capturedValue2 do
                            capturedValue1[propertyName] = defaultValue
                        end
                    end
                end
            end)(sharedSlot1_93.current, sharedSlot1_95.current)
        end
        sharedSlot1_97.current = getfenv().Toggles
        sharedSlot1_97.current = sharedSlot1_97.current.bloom_enabled
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.bloom_intensity
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.bloom_size
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.bloom_threshold
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_93.current = getfenv().game
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.GetService
        sharedSlot1_95.current = "Lighting"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.FindFirstChild
        sharedSlot1_95.current = "SunRays"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        if not (sharedSlot1_93.current) then
          sharedSlot1_93.current = getfenv().Instance
          sharedSlot1_93.current = sharedSlot1_93.current.new
          sharedSlot1_94.current = "SunRaysEffect"
          sharedSlot1_95.current = getfenv().game
          sharedSlot1_96.current = sharedSlot1_95.current
          sharedSlot1_95.current = sharedSlot1_95.current.GetService
          sharedSlot1_97.current = "Lighting"
          sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current))
        end
        sharedSlot1_94.current = getfenv().protectinstance
        if not (sharedSlot1_94.current) then
          do
              sharedSlot1_94.current = function(...)
                  return
              end
          end
        end
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddTab
        sharedSlot1_96.current = "sun rays"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "sunrays_enabled"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "override"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "sunrays_intensity"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "intensity"
        sharedSlot1_99.current = getfenv().tonumber
        localSlot1_100 = getfenv().string
        localSlot1_100 = localSlot1_100.format
        sharedSlot1_101.current = ("%.2f")
        sharedSlot1_102.current = sharedSlot1_93.current.Intensity
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current))
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 1
        sharedSlot1_98.current.Suffix = ""
        sharedSlot1_98.current.Rounding = 2
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_97.current = "sunrays_spread"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "spread"
        sharedSlot1_99.current = sharedSlot1_93.current.Spread
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 1
        sharedSlot1_98.current[("Suffix")] = ("")
        sharedSlot1_98.current.Rounding = 2
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = {}
        sharedSlot1_96.current = sharedSlot1_93.current.Intensity
        sharedSlot1_95.current.Intensity = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_93.current.Spread
        sharedSlot1_95.current.Spread = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_93.current.Enabled
        sharedSlot1_95.current.Enabled = sharedSlot1_96.current
        do
            sharedSlot1_96.current = (function(capturedValue1, capturedValue2)
                return function()
                    local sunraysEnabled = Toggles.sunrays_enabled.Value
                    if (sunraysEnabled) then
                        capturedValue1.Enabled = true
                        capturedValue1.Spread = Options.sunrays_spread.Value
                        capturedValue1.Intensity = Options.sunrays_intensity.Value
                    else
                        for propertyName, defaultValue in capturedValue2 do
                            capturedValue1[propertyName] = defaultValue
                        end
                    end
                end
            end)(sharedSlot1_93.current, sharedSlot1_95.current)
        end
        sharedSlot1_97.current = getfenv().Toggles
        sharedSlot1_97.current = sharedSlot1_97.current.sunrays_enabled
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.sunrays_intensity
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = getfenv().Options
        sharedSlot1_97.current = sharedSlot1_97.current.sunrays_spread
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        sharedSlot1_99.current = sharedSlot1_96.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.world
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightGroupbox
        sharedSlot1_94.current = "camera"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "camera_anti_flashbang"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "anti flashbang"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_93.current = 80
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_96.current = "camera_fov_changer"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "fov changer"
        sharedSlot1_97.current.Default = false
        do
            sharedSlot1_98.current = (function(capturedValue1, capturedValue2)
                return function(localSlot326_1)
                    local localSlot326_2
                    localSlot326_2 = localSlot326_1
                    if not (not localSlot326_2) then
                      localSlot326_2 = getfenv().Options
                      localSlot326_2 = localSlot326_2.camera_fov_changer_amount
                      localSlot326_2 = localSlot326_2.Value
                    end
                    if not (localSlot326_2) then
                      localSlot326_2 = capturedValue2
                    end
                    capturedValue1.FieldOfView = localSlot326_2
                    return
                end
            end)(sharedSlot1_47.current, sharedSlot1_93.current)
        end
        sharedSlot1_97.current.Callback = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_96.current = "camera_fov_changer_amount"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "fov"
        sharedSlot1_98.current = getfenv().math
        sharedSlot1_98.current = sharedSlot1_98.current.round
        sharedSlot1_99.current = sharedSlot1_47.current.FieldOfView
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Min = 5
        sharedSlot1_97.current.Max = 120
        sharedSlot1_97.current.Suffix = ""
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        do
            sharedSlot1_98.current = (function(capturedValue11149_1)
                return function(localSlot273_1)
                    local localSlot273_2
                    localSlot273_2 = getfenv().Toggles
                    localSlot273_2 = localSlot273_2.camera_fov_changer
                    localSlot273_2 = localSlot273_2.Value
                    if not (not localSlot273_2) then
                      capturedValue11149_1.FieldOfView = localSlot273_1
                    end
                    return
                end
            end)(sharedSlot1_47.current)
        end
        sharedSlot1_97.current.Callback = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_96.current = "camera_aspect_ratio"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "aspect ratio"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_96.current = "camera_aspect_ratio_x"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "ratio x"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 0.01
        sharedSlot1_97.current.Max = 1
        sharedSlot1_97.current.Suffix = ""
        sharedSlot1_97.current.Rounding = 2
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_96.current = "camera_aspect_ratio_y"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "ratio y"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 0.01
        sharedSlot1_97.current.Max = 1
        sharedSlot1_97.current.Suffix = ""
        sharedSlot1_97.current.Rounding = 2
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = localSlot1_72
        sharedSlot1_95.current = "BlurEffect"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = getfenv().game
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.GetService
        sharedSlot1_99.current = "Lighting"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_96.current[("Parent")] = (sharedSlot1_97.current)
        sharedSlot1_96.current.Enabled = true
        sharedSlot1_96.current.Size = 0
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_92.current
        sharedSlot1_95.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_97.current = "camera_blur"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "blur"
        sharedSlot1_98.current.Default = 0
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 10
        sharedSlot1_98.current.Suffix = "x"
        sharedSlot1_98.current.Rounding = 1
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.OnChanged
        do
            sharedSlot1_97.current = (function(capturedValue12657_1)
                return function(localSlot307_1)
                    capturedValue12657_1.Size = localSlot307_1
                    return
                end
            end)(sharedSlot1_94.current)
        end
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        sharedSlot1_92.current = getfenv().game
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.GetService
        sharedSlot1_94.current = "Lighting"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_93.current = table.create(10)
        sharedSlot1_94.current = "Ambient"
        sharedSlot1_95.current = "ColorShift_Bottom"
        sharedSlot1_96.current = "ColorShift_Top"
        sharedSlot1_97.current = "FogColor"
        sharedSlot1_98.current = "FogEnd"
        sharedSlot1_99.current = "FogStart"
        localSlot1_100 = "ExposureCompensation"
        sharedSlot1_101.current = "Brightness"
        sharedSlot1_102.current = "ClockTime"
        sharedSlot1_103.current = "GlobalShadows"
        sharedSlot1_93.current[1] = sharedSlot1_94.current
        sharedSlot1_93.current[2] = sharedSlot1_95.current
        sharedSlot1_93.current[3] = sharedSlot1_96.current
        sharedSlot1_93.current[4] = sharedSlot1_97.current
        sharedSlot1_93.current[5] = sharedSlot1_98.current
        sharedSlot1_93.current[6] = sharedSlot1_99.current
        sharedSlot1_93.current[7] = localSlot1_100
        sharedSlot1_93.current[8] = sharedSlot1_101.current
        sharedSlot1_93.current[9] = sharedSlot1_102.current
        sharedSlot1_93.current[10] = sharedSlot1_103.current
        sharedSlot1_94.current = {}
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.min = 0
        sharedSlot1_95.current.max = 10000
        sharedSlot1_95.current.rounding = 0
        sharedSlot1_95.current.suffix = "studs"
        sharedSlot1_94.current.FogEnd = sharedSlot1_95.current
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.min = 0
        sharedSlot1_95.current.max = 1000
        sharedSlot1_95.current.rounding = 0
        sharedSlot1_95.current.suffix = "studs"
        sharedSlot1_94.current.FogStart = sharedSlot1_95.current
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.min = -5
        sharedSlot1_95.current.max = 5
        sharedSlot1_95.current.rounding = 1
        sharedSlot1_95.current.suffix = ""
        sharedSlot1_94.current.ExposureCompensation = sharedSlot1_95.current
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.min = 0
        sharedSlot1_95.current.max = 10
        sharedSlot1_95.current.rounding = 1
        sharedSlot1_95.current.suffix = ""
        sharedSlot1_94.current.Brightness = sharedSlot1_95.current
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.min = 0
