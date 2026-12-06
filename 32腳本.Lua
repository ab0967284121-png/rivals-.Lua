            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocFreqMin", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocfreqmax", {
            Text = "頻率上限",
            Default = 500,
            Min = 1,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocFreqMax", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocburst", {
            Text = "連發模式",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocBurst", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocburstcount", {
            Text = "連發次數",
            Default = 10,
            Min = 2,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocBurstCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocburstinterval", {
            Text = "連發間隔 (毫秒)",
            Default = 1,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocBurstInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocrivalsmode", {
            Text = "Rivals 模式",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocRivalsMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocrivalsfreq", {
            Text = "Rivals 頻率",
            Default = 2048,
            Min = 1,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocRivalsFreq", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocrivalsdist", {
            Text = "Rivals 距離",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocRivalsDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocrivalslayers", {
            Text = "Rivals 圖層",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocRivalsLayers", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddRightGroupbox("模式與目標鎖定")

        sevenxVBox:AddToggle("kh_tl_translocspinfake", {
            Text = "旋轉偽造",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocSpinFake", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocspinspeed", {
            Text = "旋轉偽造速度",
            Default = 720,
            Min = 1,
            Max = 3600,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocSpinSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocmirrorx", {
            Text = "鏡像 X",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocMirrorX", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocmirrorz", {
            Text = "鏡像 Z",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocMirrorZ", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocwave", {
            Text = "波浪樣式",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocWave", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocwavefreq", {
            Text = "波浪頻率",
            Default = 2,
            Min = 0.1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocWaveFreq", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocwaveamp", {
            Text = "波浪幅度",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocWaveAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocpingpong", {
            Text = "乒乓",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPingPong", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocpingpongdist", {
            Text = "乒乓距離",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPingPongDist", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_transloccascade", {
            Text = "階梯偏移",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocCascade", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_transloccascadestep", {
            Text = "階梯間距",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocCascadeStep", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocpulse", {
            Text = "脈衝",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPulse", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocpulseamp", {
            Text = "脈衝幅度",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPulseAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocpulsespeed", {
            Text = "脈衝速度",
            Default = 1,
            Min = 0.1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPulseSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocdiagonal", {
            Text = "對角線",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocDiagonal", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocdiagangle", {
            Text = "對角角度",
            Default = 45,
            Min = 0,
            Max = 360,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG
           Text = "脈衝速度",
            Default = 1,
            Min = 0.1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocPulseSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocdiagonal", {
            Text = "對角線",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocDiagonal", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocdiagangle", {
            Text = "對角角度",
            Default = 45,
            Min = 0,
            Max = 360,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocDiagAngle", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocaltvert", {
            Text = "交替垂直",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAltVert", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocaltvertamp", {
            Text = "交替垂直幅度",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAltVertAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocorbitfake", {
            Text = "環繞偽造",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocOrbitFake", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocorbitspeed", {
            Text = "環繞速度",
            Default = 90,
            Min = 1,
            Max = 1000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocOrbitSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocorbitradius", {
            Text = "環繞半徑",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocOrbitRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocscreenedge", {
            Text = "畫面邊緣",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocScreenEdge", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_transloczoneescape", {
            Text = "區域逃脫",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocZoneEscape", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_transloczoneescrad", {
            Text = "區域逃脫半徑",
            Default = 200,
            Min = 1,
            Max = 5000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocZoneEscRad", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocautododge", {
            Text = "自動閃避",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAutoDodge", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocautododgerad", {
            Text = "自動閃避半徑",
            Default = 60,
            Min = 5,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAutoDodgeRad", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocsticktarget", {
            Text = "黏住目標",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocStickTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocstickoff", {
            Text = "懸浮偏移",
            Default = 2,
            Min = 0,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocStickOff", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocfasttp", {
            Text = "快速傳送",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocfasttpcount", {
            Text = "快速傳送次數",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocnoclip", {
            Text = "穿牆與無質量",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocNoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocvelzero", {
            Text = "吸附時速度歸零",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocnetowner", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocNetOwner", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocautoshoot", {
            Text = "自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocautoaim", {
            Text = "自動瞄準",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL2", "TranslocAutoAim", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("投石索繞過 V2")

        sevenxVBox:AddToggle("kh_sb_slingtoggle", {
            Text = "啟用投石索繞過 V2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "SBL", sevenxV) end
            end,
        }):AddKeyPicker("kh_sb_slingtoggle_key", {
            Default = "Y",
            Mode = "Toggle",
            Text = "啟用投石索繞過 V2",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_sb_slingmode", {
            Text = "模式",
            Values = { "Follow", "Stalk", "Hover", "FastTp", "TargetStick", "OrbitTarget", "RandomAroundTarget" },
            Default = "Follow",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingMode", sevenxV) end
            end,
        })
        sevenxVBox:AddDropdown("kh_sb_slingtargetmode", {
            Text = "目標",
            Values = { "Closest", "Random", "Weakest", "Strongest" },
            Default = "Closest",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingTargetMode", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpmode", {
            Text = "無 TP 模式 (反修補)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingnotprange", {
            Text = "無 TP 射程",
            Default = 50000,
            Min = 100,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpRange", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingnotphitboxsize", {
            Text = "無 TP 判定箱大小",
            Default = 2000,
            Min = 10,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpHitboxSize", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpautoshoot", {
            Text = "無 TP 自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpaimassist", {
            Text = "無 TP 自瞄輔助",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpAimAssist", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpnetworkowner", {
            Text = "無 TP 網路所有權",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpNetworkOwner", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpsilentaim", {
            Text = "無 TP 靜默瞄準",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpSilentAim", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotporiginspoof", {
            Text = "無 TP 原點偽造 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpOriginSpoof", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpraycastpatch", {
            Text = "無 TP 射線檢測修補",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpRaycastPatch", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingnotpweaponrange", {
            Text = "無 TP 武器射程",
            Default = 50000,
            Min = 100,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpWeaponRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotppingcomp", {
            Text = "無 TP 延遲補償",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpPingComp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotptargetlock", {
            Text = "無 TP 目標鎖定",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpTargetLock", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpshotredirect", {
            Text = "無 TP 射擊重定向",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpShotRedirect", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotplookvector", {
            Text = "無 TP 視線向量",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpLookVector", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingnotpspread", {
            Text = "無 TP 擴散 (參考)",
            Default = 0,
            Min = 0,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpSpread", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingnotprecoil", {
            Text = "無 TP 後座力 (參考)",
            Default = 0,
            Min = 0,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpRecoil", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpvelocitycomp", {
            Text = "無 TP 速度補償",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpVelocityComp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpgravitycomp", {
            Text = "無 TP 重力補償",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpGravityComp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpinfiniterange", {
            Text = "無 TP 無限射程",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpInfiniteRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpinstanthit", {
            Text = "無 TP 立即命中 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpInstantHit", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotphitscanoverride", {
            Text = "無 TP 即中覆蓋",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpHitscanOverride", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpwallbang", {
            Text = "無 TP 穿牆射擊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpWallBang", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpprojectilefollow", {
            Text = "無 TP 投射物跟隨 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpProjectileFollow", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingnotpspoofself", {
            Text = "無 TP 偽造自身 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingNoTpSpoofSelf", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slinghideavatar", {
            Text = "隱藏頭像",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHideAvatar", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingautoshoot", {
            Text = "自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingusetargetvel", {
            Text = "使用目標速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingUseTargetVel", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingstickheight", {
            Text = "懸浮高度",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingStickHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingattackrange", {
            Text = "攻擊範圍",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingAttackRange", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingshotcd", {
            Text = "開火冷卻 (秒)",
            Default = 0.01,
            Min = 0.01,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingShotCD", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingorbitradius", {
            Text = "環繞半徑",
            Default = 5,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingOrbitRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingorbitspeed", {
            Text = "環繞速度",
            Default = 200,
            Min = 1,
            Max = 1000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingOrbitSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingorbitheight", {
            Text = "環繞高度",
            Default = 0,
            Min = -20,
            Max = 20,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingOrbitHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingrandradius", {
            Text = "於半徑內隨機",
            Default = 8,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingRandRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingfollowpredict", {
            Text = "預測目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFollowPredict", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfollowlead", {
            Text = "跟隨提前量 (x0.01秒)",
            Default = 15,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFollowLead", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfollowlerp", {
            Text = "跟隨平滑",
            Default = 50,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFollowLerp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfollowdist", {
            Text = "跟隨距離",
            Default = 2,
            Min = 0,
            Max = 30,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFollowDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfollowheight", {
            Text = "跟隨高度",
            Default = 2,
            Min = -10,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFollowHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingstalkbehind", {
            Text = "跟蹤於背後",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingStalkBehind", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingstalkdist", {
            Text = "跟蹤距離",
            Default = 6,
            Min = 1,
            Max = 30,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingStalkDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingstalkheight", {
            Text = "跟蹤高度",
            Default = 3,
            Min = -10,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingStalkHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slinghoverheight", {
            Text = "懸浮高度",
            Default = 8,
            Min = 0,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHoverHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slinghoverbob", {
            Text = "懸浮起伏",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHoverBob", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slinghoverbobamp", {
            Text = "懸浮起伏幅度",
            Default = 1,
            Min = 0,
            Max = 10,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHoverBobAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slinghoverbobspeed", {
            Text = "懸浮起伏速度",
            Default = 2,
            Min = 0.1,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHoverBobSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slinghidetransparency", {
            Text = "隱藏透明度",
            Default = 1,
            Min = 0,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHideTransparency", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slinghideaccessories", {
            Text = "隱藏配件",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingHideAccessories", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfasttpspeed", {
            Text = "TP 間隔 (秒)",
            Default = 0.005,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfasttpoffset", {
            Text = "位置偏移",
            Default = 1.5,
            Min = 0,
            Max = 10,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfasttpjitter", {
            Text = "抖動量",
            Default = 1,
            Min = 0,
            Max = 10,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpJitter", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingfasttpmulti", {
            Text = "每幀多次傳送",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpMulti", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingfasttpcount", {
            Text = "多次傳送次數",
            Default = 5,
            Min = 1,
            Max = 20,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingfasttppen", {
            Text = "穿透 (回彈)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpPen", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_sb_slingfasttprandang", {
            Text = "隨機角度偏移",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingFastTpRandAng", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_sb_slingrushcd", {
            Text = "衝刺冷卻 (毫秒)",
            Default = 10,
            Min = 1,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "SBL", "SlingRushCD", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("Riot 無敵")

        sevenxVBox:AddToggle("kh_rg_riotgodmodetoggle", {
            Text = "啟用 Riot 無敵",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "RG", sevenxV) end
            end,
        }):AddKeyPicker("kh_rg_riotgodmodetoggle_key", {
            Default = "U",
            Mode = "Toggle",
            Text = "啟用 Riot 無敵",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddSlider("kh_rg_rgspeed", {
            Text = "傳送延遲 (秒)",
            Default = 0.03,
            Min = 0.01,
            Max = 0.5,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgminjump", {
            Text = "最小跳躍範圍",
            Default = 10,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMinJump", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgmaxjump", {
            Text = "最大跳躍範圍",
            Default = 200,
            Min = 10,
            Max = 2000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMaxJump", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgevaderange", {
            Text = "迴避觸發",
            Default = 30,
            Min = 0,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGEvadeRange", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgbulletdodge", {
            Text = "子彈閃避距離",
            Default = 40,
            Min = 5,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGBulletDodge", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgheightvar", {
            Text = "高度變化",
            Default = 10,
            Min = 0,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGHeightVar", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgspinspeed", {
            Text = "旋轉速度 (度/秒)",
            Default = 180,
            Min = 0,
            Max = 720,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGSpinSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddDropdown("kh_rg_rgspinaxis", {
            Text = "旋轉軸",
            Values = { "X", "Y", "Z" },
            Default = "Y",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGSpinAxis", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgrandaxis", {
            Text = "隨機旋轉軸",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGRandAxis", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgavoidbullet", {
            Text = "躲避子彈",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAvoidBullet", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rggroundsnap", {
            Text = "地面貼合",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGGroundSnap", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgmultitp", {
            Text = "多次傳送",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMultiTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgmultitpcount", {
            Text = "多次傳送次數",
            Default = 3,
            Min = 2,
            Max = 10,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMultiTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgmultitpdelay", {
            Text = "多次傳送延遲 (毫秒)",
            Default = 10,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMultiTpDelay", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgphasemode", {
            Text = "相位模式",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGPhaseMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgphaseinterval", {
            Text = "相位間隔 (毫秒)",
            Default = 20,
            Min = 5,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGPhaseInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgautoshoot", {
            Text = "自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgattackrange", {
            Text = "攻擊範圍",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAttackRange", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgshootcooldown", {
            Text = "射擊冷卻 (秒)",
            Default = 0.01,
            Min = 0.01,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGShootCooldown", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgnoclip", {
            Text = "穿牆",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGNoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgmassless", {
            Text = "無質量角色",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGMassless", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgantifling", {
            Text = "反擊飛保護",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAntiFling", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgvelzero", {
            Text = "歸零速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgnetworkown", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGNetworkOwn", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgphasethrough", {
            Text = "穿牆相位",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGPhaseThrough", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgignorecollide", {
            Text = "忽略碰撞",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGIgnoreCollide", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgautoshootaccurate", {
            Text = "精準自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAutoShootAccurate", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgbypassanticheat", {
            Text = "繞過反作弊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGBypassAnticheat", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgantikick", {
            Text = "反踢出 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAntiKick", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgfasttp", {
            Text = "快速傳送 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgfasttpcount", {
            Text = "快速傳送次數 (參考)",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgfasttpinterval", {
            Text = "快速傳送間隔 (秒) (參考)",
            Default = 0.001,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGFastTpInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgsticktotarget", {
            Text = "黏住目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGStickToTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgstickoffset", {
            Text = "懸浮偏移 (參考)",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGStickOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rgautoaim", {
            Text = "自動瞄準目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAutoAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_rg_rgaimstrength", {
            Text = "瞄準強度 (參考)",
            Default = 1,
            Min = 0.1,
            Max = 3,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGAimStrength", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_rg_rginfiniterange", {
            Text = "無限射程 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RG", "RGInfiniteRange", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddRightGroupbox("Riot 濫用者")

        sevenxVBox:AddToggle("kh_ra_riotabusertoggle", {
            Text = "啟用 Riot 濫用者",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "RA", sevenxV) end
            end,
        }):AddKeyPicker("kh_ra_riotabusertoggle_key", {
            Default = "R",
            Mode = "Toggle",
            Text = "啟用 Riot 濫用者",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_ra_ramode", {
            Text = "模式",
            Values = { "Stick", "Bounce", "Orbit", "Phase" },
            Default = "Stick",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raheight", {
            Text = "高度偏移",
            Default = 3,
            Min = -50,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raforward", {
            Text = "前方偏移",
            Default = 0,
            Min = -50,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAForward", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raright", {
            Text = "右方偏移",
            Default = 0,
            Min = -50,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RARight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_radown", {
            Text = "下方偏移",
            Default = 0,
            Min = 0,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RADown", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rabounceh", {
            Text = "彈跳高度",
            Default = 5,
            Min = 1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RABounceH", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rabouncespd", {
            Text = "彈跳速度",
            Default = 8,
            Min = 1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RABounceSpd", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raorbradius", {
            Text = "環繞半徑",
            Default = 5,
            Min = 1,
            Max = 50,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAOrbRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raorbspeed", {
            Text = "環繞速度",
            Default = 200,
            Min = 10,
            Max = 1000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAOrbSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raorbheight", {
            Text = "環繞高度",
            Default = 2,
            Min = -20,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAOrbHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raphaseoff", {
            Text = "相位偏移",
            Default = 3,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAPhaseOff", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rarandoffamp", {
            Text = "隨機偏移幅度",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RARandOffAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raattackrange", {
            Text = "攻擊範圍",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAttackRange", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rashootcd", {
            Text = "射擊冷卻 (秒)",
            Default = 0.01,
            Min = 0.01,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAShootCD", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raspinspeed", {
            Text = "旋轉速度 (度/秒)",
            Default = 360,
            Min = 10,
            Max = 720,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RASpinSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raautoshoot", {
            Text = "自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raspinontarget", {
            Text = "於目標上旋轉",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RASpinOnTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_ramultitarget", {
            Text = "多目標",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAMultiTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rarandoffset", {
            Text = "隨機偏移",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RARandOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rapredict", {
            Text = "預測目標",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAPredict", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raforceface", {
            Text = "強制面向目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAForceFace", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_ranoclip", {
            Text = "穿牆",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RANoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_ramassless", {
            Text = "無質量角色",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAMassless", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raantifling", {
            Text = "反擊飛保護",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAntiFling", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_ravelzero", {
            Text = "歸零速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_ranetworkown", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RANetworkOwn", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raphasethrough", {
            Text = "穿牆相位",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAPhaseThrough", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raignorecollide", {
            Text = "忽略碰撞",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAIgnoreCollide", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raautoshootaccurate", {
            Text = "精準自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAutoShootAccurate", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rabypassanticheat", {
            Text = "繞過反作弊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RABypassAnticheat", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raantikick", {
            Text = "反踢出 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAntiKick", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rafasttp", {
            Text = "快速傳送 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rafasttpcount", {
            Text = "快速傳送次數 (參考)",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rafasttpinterval", {
            Text = "快速傳送間隔 (秒) (參考)",
            Default = 0.001,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAFastTpInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rasticktotarget", {
            Text = "黏住目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAStickToTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_rastickoffset", {
            Text = "懸浮偏移 (參考)",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAStickOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_raautoaim", {
            Text = "自動瞄準目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAutoAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ra_raaimstrength", {
            Text = "瞄準強度 (參考)",
            Default = 1,
            Min = 0.1,
            Max = 3,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAAimStrength", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ra_rainfiniterange", {
            Text = "無限射程 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "RA", "RAInfiniteRange", sevenxV) end
            end,
        })
    end)

end

print("[7X.win] building UI groups...")

do
    local sevenxRageTab = sharedSlot1_90.current.rage

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxDunDiBox = sevenxRageTab:AddLeftGroupbox("dun di")

        sevenxDunDiBox:AddToggle("sevenx_dundi", {
            Text = "dun di",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_DUNDI_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_DUNDI_SET end
                if sevenxFn then pcall(sevenxFn, sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] dun di group error: " .. tostring(sevenxErr))
    end
    local sevenxOk, sevenxErr = pcall(function()
        local sevenxGodBox = sevenxRageTab:AddLeftGroupbox("god mode")

        sevenxGodBox:AddToggle("sevenx_god", {
            Text = "god mode",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_GOD_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_GOD_SET end
                if sevenxFn then pcall(sevenxFn, sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] god mode group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxHvhBox = sevenxRageTab:AddLeftGroupbox("hvh rage")

        sevenxHvhBox:AddToggle("sevenx_hvh_gun", {
            Text = "fast fire 2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "gun", sevenxV) end
            end,
        })

        sevenxHvhBox:AddToggle("sevenx_hvh_melee", {
            Text = "fast melee 2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "melee", sevenxV) end
            end,
        })

        sevenxHvhBox:AddToggle("sevenx_hvh_orbit", {
            Text = "orbit",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "orbit", sevenxV) end
            end,
        })

        sevenxHvhBox:AddToggle("sevenx_hvh_void", {
            Text = "void spam 2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "void", sevenxV) end
            end,
        })

        sevenxHvhBox:AddToggle("sevenx_hvh_tp", {
            Text = "tp to enemy",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "tp", sevenxV) end
            end,
        })

        sevenxHvhBox:AddToggle("sevenx_hvh_rage", {
            Text = "ragebot 2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_HVH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_HVH_SET end
                if sevenxFn then pcall(sevenxFn, "rage", sevenxV) end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] hvh rage group error: " .. tostring(sevenxErr))
    end

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxHvhCfgBox = sevenxRageTab:AddRightGroupbox("hvh rage settings")

        sevenxHvhCfgBox:AddDropdown("sevenx_hvh_weapon", {
            Text = "weapon",
            Values = { "primary", "secondary", "melee" },
            Default = "melee",
