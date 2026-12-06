            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "BaseX", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_basey", {
            Text = "基礎 Y",
            Default = 0,
            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "BaseY", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_basez", {
            Text = "基礎 Z",
            Default = 0,
            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "BaseZ", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_voidymin", {
            Text = "Y 下限",
            Default = -50000,
            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "VoidYMin", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_voidymax", {
            Text = "Y 上限",
            Default = 50000,
            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "VoidYMax", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_radius", {
            Text = "半徑 (B)",
            Default = 200,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "Radius", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("環繞")

        sevenxVBox:AddToggle("kh_og_orbittoggle", {
            Text = "啟用環繞",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "OG", sevenxV) end
            end,
        }):AddKeyPicker("kh_og_orbittoggle_key", {
            Default = "G",
            Mode = "Toggle",
            Text = "啟用環繞",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_og_orbitmode", {
            Text = "模式",
            Values = { "Circle", "Figure 8", "Ellipse", "Spiral In", "Spiral Out", "Bounce", "Lemniscate", "Infinity", "RandomOrbit" },
            Default = "Circle",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitMode", sevenxV) end
            end,
        })
        sevenxVBox:AddDropdown("kh_og_orbittarget", {
            Text = "目標",
            Values = { "Closest", "Random", "Weakest", "Strongest" },
            Default = "Closest",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddDropdown("kh_og_orbitaxis", {
            Text = "軸向",
            Values = { "XZ", "XY", "YZ" },
            Default = "XZ",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitAxis", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitspeed", {
            Text = "速度 (度/秒)",
            Default = 90,
            Min = 5,
            Max = 720,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitdist", {
            Text = "半徑",
            Default = 8,
            Min = 1,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitheight", {
            Text = "高度偏移",
            Default = 0,
            Min = -200,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitHeight", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitlerp", {
            Text = "平滑",
            Default = 30,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitLerp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitoffx", {
            Text = "X 偏移",
            Default = 0,
            Min = -100,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitOffX", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitoffz", {
            Text = "Z 偏移",
            Default = 0,
            Min = -100,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitOffZ", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_og_orbitreverse", {
            Text = "反轉",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitReverse", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_og_orbitrandrad", {
            Text = "隨機半徑",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitRandRad", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitrandmin", {
            Text = "最小隨機半徑",
            Default = 5,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitRandMin", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_og_orbitrandmax", {
            Text = "最大隨機半徑",
            Default = 20,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "OG", "OrbitRandMax", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("預測 V2")

        sevenxVBox:AddToggle("kh_pg_predtoggle", {
            Text = "啟用預測 V2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "PG", sevenxV) end
            end,
        }):AddKeyPicker("kh_pg_predtoggle_key", {
            Default = "P",
            Mode = "Toggle",
            Text = "啟用預測 V2",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddSlider("kh_pg_predradius", {
            Text = "危險半徑",
            Default = 120,
            Min = 5,
            Max = 5000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_preddodge", {
            Text = "閃避距離",
            Default = 80,
            Min = 5,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredDodge", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predcooldown", {
            Text = "冷卻 (毫秒)",
            Default = 30,
            Min = 10,
            Max = 2000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredCooldown", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predthreshold", {
            Text = "速度門檻",
            Default = 300,
            Min = 100,
            Max = 5000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredThreshold", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predmult", {
            Text = "預測倍率",
            Default = 1,
            Min = 0,
            Max = 10,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredMult", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predleadtime", {
            Text = "提前量 (x0.01秒)",
            Default = 22,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredLeadTime", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predshootdot", {
            Text = "瞄準門檻 (%)",
            Default = 80,
            Min = 50,
            Max = 99,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredShootDot", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predshootdist", {
            Text = "開火閃避距離",
            Default = 100,
            Min = 10,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredShootDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predbulletspd", {
            Text = "敵人子彈速度",
            Default = 200,
            Min = 50,
            Max = 5000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredBulletSpd", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predreacttime", {
            Text = "反應時間 (x0.01秒)",
            Default = 6,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredReactTime", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predshootdetect", {
            Text = "偵測敵人開火",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredShootDetect", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predraycast", {
            Text = "射線火線",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredRaycast", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predmultipoint", {
            Text = "多點閃避",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredMultiPoint", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predbackstep", {
            Text = "後撤閃避",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredBackstep", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predreactionladder", {
            Text = "反應階梯",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredReactionLadder", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predthreatscore", {
            Text = "威脅評分",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredThreatScore", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predpredictiveaim", {
            Text = "預測瞄準",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredPredictiveAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predpredictivelead", {
            Text = "預測瞄準提前量 (x0.01秒)",
            Default = 25,
            Min = 1,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredPredictiveLead", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predanimdetect", {
            Text = "動畫偵測",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredAnimDetect", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predinfiniterange", {
            Text = "無限射程預測",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredInfiniteRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_prednotifyanywhere", {
            Text = "任意距離皆通知",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredNotifyAnywhere", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predrivalsmode", {
            Text = "Rivals 模式 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredRivalsMode", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predrivalshitbox", {
            Text = "Rivals 判定箱擴展",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredRivalsHitbox", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predrivalshitboxsize", {
            Text = "Rivals 判定箱大小",
            Default = 150,
            Min = 10,
            Max = 2000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredRivalsHitboxSize", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_prednoclip", {
            Text = "閃避時穿牆",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredNoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predmassless", {
            Text = "無質量角色",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredMassless", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predautoshoot", {
            Text = "閃避後自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predbypassanticheat", {
            Text = "繞過反作弊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredBypassAnticheat", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predantikick", {
            Text = "反踢出 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredAntiKick", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_prednetworkown", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredNetworkOwn", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predvelzero", {
            Text = "歸零速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predautoaim", {
            Text = "自動瞄準目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredAutoAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predaimstrength", {
            Text = "瞄準強度 (參考)",
            Default = 1,
            Min = 0.1,
            Max = 3,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredAimStrength", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predfasttp", {
            Text = "快速傳送",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predfasttpcount", {
            Text = "快速傳送次數",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predfasttpinterval", {
            Text = "快速傳送間隔 (秒)",
            Default = 0.001,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredFastTpInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predsticktotarget", {
            Text = "黏住目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredStickToTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_pg_predstickoffset", {
            Text = "懸浮偏移",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredStickOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predphasethrough", {
            Text = "穿牆相位",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredPhaseThrough", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_pg_predignorecollide", {
            Text = "忽略碰撞",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG", "PredIgnoreCollide", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddRightGroupbox("反誘餌 V2")

        sevenxVBox:AddToggle("kh_ab_antibaittoggle", {
            Text = "啟用反誘餌 V2",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "PG2", sevenxV) end
            end,
        }):AddKeyPicker("kh_ab_antibaittoggle_key", {
            Default = "H",
            Mode = "Toggle",
            Text = "啟用反誘餌 V2",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_ab_antibaitdodgemode", {
            Text = "閃避模式",
            Values = { "Perpendicular", "Away", "Random" },
            Default = "Perpendicular",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitDodgeMode", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitbaitenabled", {
            Text = "誘騙敵人開火",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitBaitEnabled", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaithookactivate", {
            Text = "鉤爪工具啟動",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitHookActivate", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitvel", {
            Text = "速度突增偵測",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitVel", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitflicker", {
            Text = "閃爍偵測",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitFlicker", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitnotify", {
            Text = "閃避時通知",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitNotify", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitnotifylabel", {
            Text = "確認誘餌成功時通知",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitNotifyLabel", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitshoot", {
            Text = "開火時閃避",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitgunpredict", {
            Text = "持槍預測閃避",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitGunPredict", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitstall", {
            Text = "誘餌拖延",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitStall", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitinfiniterange", {
            Text = "無限射程反誘餌",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitInfiniteRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitrivalsmode", {
            Text = "Rivals 模式 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitRivalsMode", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitnoclip", {
            Text = "閃避時穿牆",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitNoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitmassless", {
            Text = "無質量角色",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitMassless", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitvelzero", {
            Text = "閃避時速度歸零",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitnetworkown", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitNetworkOwn", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitbypassanticheat", {
            Text = "繞過反作弊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitBypassAnticheat", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitantikick", {
            Text = "反踢出 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitAntiKick", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitfasttp", {
            Text = "快速傳送",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitfasttpcount", {
            Text = "快速傳送次數",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitfasttpinterval", {
            Text = "快速傳送間隔 (秒)",
            Default = 0.001,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitFastTpInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitsticktotarget", {
            Text = "黏住目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitStickToTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitstickoffset", {
            Text = "懸浮偏移",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitStickOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitphasethrough", {
            Text = "穿牆相位",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitPhaseThrough", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitignorecollide", {
            Text = "忽略碰撞",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitIgnoreCollide", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitautoaim", {
            Text = "自動瞄準目標",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitAutoAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitaimstrength", {
            Text = "瞄準強度 (參考)",
            Default = 1,
            Min = 0.1,
            Max = 3,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitAimStrength", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaitautoshoot", {
            Text = "自動射擊",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitautoshootrange", {
            Text = "自動射擊範圍",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitAutoShootRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaituniversalaim", {
            Text = "通用瞄準",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitUniversalAim", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaituniversalanimation", {
            Text = "通用動畫",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitUniversalAnimation", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_ab_antibaituniversalvelocity", {
            Text = "通用速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitUniversalVelocity", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitinfiniteradius", {
            Text = "無限半徑 (stud)",
            Default = 50000,
            Min = 100,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitInfiniteRadius", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitreactionwindow", {
            Text = "誘餌反應窗口 (毫秒)",
            Default = 180,
            Min = 30,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitReactionWindow", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitstalltime", {
            Text = "停滯時間 (毫秒)",
            Default = 80,
            Min = 20,
            Max = 300,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitStallTime", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitfakelock", {
            Text = "偽造鎖定時間 (毫秒)",
            Default = 60,
            Min = 20,
            Max = 200,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitFakeLock", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitgundot", {
            Text = "持槍瞄準門檻 (%)",
            Default = 80,
            Min = 50,
            Max = 99,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitGunDot", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitgundodge", {
            Text = "持槍閃避距離",
            Default = 100,
            Min = 10,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitGunDodge", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitguncd", {
            Text = "持槍閃避冷卻 (毫秒)",
            Default = 20,
            Min = 10,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitGunCD", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitgunlead", {
            Text = "持槍提前量 (x0.01秒)",
            Default = 18,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitGunLead", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitvelthresh", {
            Text = "速度門檻",
            Default = 200,
            Min = 100,
            Max = 2000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitVelThresh", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitdodgedist", {
            Text = "閃避距離",
            Default = 100,
            Min = 5,
            Max = 500,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitDodgeDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitcooldown", {
            Text = "冷卻 (x0.1秒)",
            Default = 2,
            Min = 1,
            Max = 20,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitCooldown", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaittpcount", {
            Text = "確認所需最少傳送次數",
            Default = 2,
            Min = 2,
            Max = 10,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitwindow", {
            Text = "閃爍窗口 (x0.1秒)",
            Default = 3,
            Min = 1,
            Max = 20,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitWindow", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaittpdist", {
            Text = "TP 差值 (stud)",
            Default = 10,
            Min = 5,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitTpDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_ab_antibaitrescan", {
            Text = "重新掃描間隔 (秒)",
            Default = 2,
            Min = 1,
            Max = 60,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "PG2", "AntiBaitRescan", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("反瞄準")

        sevenxVBox:AddToggle("kh_aa_aatoggle", {
            Text = "啟用反瞄準",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "AG", sevenxV) end
            end,
        }):AddKeyPicker("kh_aa_aatoggle_key", {
            Default = "J",
            Mode = "Toggle",
            Text = "啟用反瞄準",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_aa_aamode", {
            Text = "模式",
            Values = { "Spin", "Jitter", "Static", "Up", "Down", "Side", "RandomSpin", "Custom" },
            Default = "RandomSpin",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aaspeed", {
            Text = "速度 (度/秒)",
            Default = 5000,
            Min = 100,
            Max = 5000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aapitchangle", {
            Text = "俯仰角度",
            Default = 45,
            Min = 0,
            Max = 90,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaPitchAngle", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aayawangle", {
            Text = "偏航角度",
            Default = 45,
            Min = 0,
            Max = 180,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaYawAngle", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aastaticyaw", {
            Text = "靜態偏航",
            Default = 90,
            Min = -180,
            Max = 180,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaStaticYaw", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aastaticpitch", {
            Text = "靜態俯仰",
            Default = 0,
            Min = -90,
            Max = 90,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaStaticPitch", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aacustomyaw", {
            Text = "自訂偏航",
            Default = 180,
            Min = -180,
            Max = 180,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaCustomYaw", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aacustompitch", {
            Text = "自訂音調",
            Default = 0,
            Min = -90,
            Max = 90,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaCustomPitch", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aarandomspeed", {
            Text = "隨機化速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaRandomSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aajitterpitch", {
            Text = "俯仰抖動",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaJitterPitch", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aajitteryaw", {
            Text = "偏航抖動",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaJitterYaw", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aafakeangle", {
            Text = "偽造角度",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaFakeAngle", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aafakeyaw", {
            Text = "偽造偏航偏移",
            Default = 45,
            Min = -180,
            Max = 180,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaFakeYaw", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aafakepitch", {
            Text = "偽造俯仰偏移",
            Default = 0,
            Min = -90,
            Max = 90,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaFakePitch", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamicrojitter", {
            Text = "微抖動",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaMicroJitter", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aamicrojitteramp", {
            Text = "微抖動幅度",
            Default = 5,
            Min = 0,
            Max = 45,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaMicroJitterAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aamicrojitterspd", {
            Text = "微抖動速度",
            Default = 30,
            Min = 1,
            Max = 120,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaMicroJitterSpd", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aadesyncmode", {
            Text = "不同步模式",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaDesyncMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aadesyncoffset", {
            Text = "不同步偏航偏移",
            Default = 180,
            Min = 0,
            Max = 360,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaDesyncOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aarollenabled", {
            Text = "翻滾軸旋轉",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaRollEnabled", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aarollspeed", {
            Text = "翻滾速度 (度/秒)",
            Default = 360,
            Min = 10,
            Max = 720,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaRollSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aabreathe", {
            Text = "呼吸效果",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaBreathe", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aabreatheamp", {
            Text = "呼吸幅度",
            Default = 3,
            Min = 0,
            Max = 30,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaBreatheAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aabreathespeed", {
            Text = "呼吸速度",
            Default = 1,
            Min = 0.1,
            Max = 10,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaBreatheSpeed", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aarandomflip", {
            Text = "隨機翻轉",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaRandomFlip", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aaflipchance", {
            Text = "翻轉機率 (%)",
            Default = 5,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG", "AaFlipChance", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddRightGroupbox("反瞄準實用選項")

        sevenxVBox:AddToggle("kh_aa_aaenhancedmode", {
            Text = "增強模式",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaEnhancedMode", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamultiaxisspin", {
            Text = "多軸旋轉",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisSpin", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamultiaxisx", {
            Text = "多軸 X",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisX", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamultiaxisy", {
            Text = "多軸 Y",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisY", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamultiaxisz", {
            Text = "多軸 Z",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisZ", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aamultiaxisspeedx", {
            Text = "多軸 X 速度",
            Default = 3600,
            Min = 100,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisSpeedX", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aamultiaxisspeedy", {
            Text = "多軸 Y 速度",
            Default = 5400,
            Min = 100,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisSpeedY", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aamultiaxisspeedz", {
            Text = "多軸 Z 速度",
            Default = 2700,
            Min = 100,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMultiAxisSpeedZ", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aachaosmode", {
            Text = "混亂模式",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaChaosMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aachaosinterval", {
            Text = "混亂間隔 (秒)",
            Default = 0.05,
            Min = 0.01,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaChaosInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aachaosmaxangle", {
            Text = "混亂最大角度",
            Default = 180,
            Min = 10,
            Max = 360,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaChaosMaxAngle", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aalookatrandom", {
            Text = "注視隨機方向",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaLookAtRandom", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aalookatrandominterval", {
            Text = "注視間隔 (秒)",
            Default = 0.1,
            Min = 0.01,
            Max = 1,
            Rounding = 2,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaLookAtRandomInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aanoclip", {
            Text = "穿牆",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaNoClip", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aamassless", {
            Text = "無質量角色",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaMassless", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaantifling", {
            Text = "反擊飛保護",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAntiFling", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aavelzero", {
            Text = "歸零速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaVelZero", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aanetworkown", {
            Text = "網路所有權修正",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaNetworkOwn", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaphasethrough", {
            Text = "穿牆相位",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaPhaseThrough", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaignorecollide", {
            Text = "忽略碰撞",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaIgnoreCollide", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aabypassanticheat", {
            Text = "繞過反作弊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaBypassAnticheat", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaantikick", {
            Text = "反踢出 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAntiKick", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aafasttp", {
            Text = "快速傳送 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaFastTp", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aafasttpcount", {
            Text = "快速傳送次數 (參考)",
            Default = 20,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaFastTpCount", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aafasttpinterval", {
            Text = "快速傳送間隔 (秒) (參考)",
            Default = 0.001,
            Min = 0.001,
            Max = 0.1,
            Rounding = 3,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaFastTpInterval", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aasticktotarget", {
            Text = "黏住目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaStickToTarget", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aastickoffset", {
            Text = "懸浮偏移 (參考)",
            Default = 2,
            Min = 0,
            Max = 20,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaStickOffset", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaautoaim", {
            Text = "自動瞄準目標 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAutoAim", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aaaimstrength", {
            Text = "瞄準強度 (參考)",
            Default = 1,
            Min = 0.1,
            Max = 3,
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAimStrength", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aaautoshoot", {
            Text = "自動射擊 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAutoShoot", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_aa_aaautoshootrange", {
            Text = "自動射擊範圍 (參考)",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaAutoShootRange", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_aa_aainfiniterange", {
            Text = "無限射程 (參考)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "AG2", "AaInfiniteRange", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("瞬移核心")

        sevenxVBox:AddToggle("kh_tl_transloctoggle", {
            Text = "啟用瞬移",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "TL", sevenxV) end
            end,
        }):AddKeyPicker("kh_tl_transloctoggle_key", {
            Default = "T",
            Mode = "Toggle",
            Text = "啟用瞬移",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_tl_translocmode", {
            Text = "偏移模式",
            Values = { "Ahead", "Behind", "Perpendicular", "Above", "Below", "AboveBelow", "MirrorX", "MirrorZ", "Diagonal", "ScreenEdge", "Orbit", "ZoneEscape" },
            Default = "Ahead",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocMode", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocfreq", {
            Text = "頻率 (Hz)",
            Default = 512,
            Min = 1,
            Max = 10000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocFreq", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocdist", {
            Text = "偏移距離",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocDist", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocoffy", {
            Text = "Y 偏移",
            Default = 0,
            Min = -50000,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocOffY", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_transloclayers", {
            Text = "偽造圖層",
            Default = 10,
            Min = 1,
            Max = 50,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocLayers", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocsnapback", {
            Text = "回彈 (PreRender)",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocSnapBack", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocfakevel", {
            Text = "偽造速度",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocFakeVel", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocfakevelmag", {
            Text = "偽造速度大小",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocFakeVelMag", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocjitter", {
            Text = "抖動",
            Default = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocJitter", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocjitteramp", {
            Text = "抖動幅度",
            Default = 50000,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocJitterAmp", sevenxV) end
            end,
        })
        sevenxVBox:AddToggle("kh_tl_translocrandfreq", {
            Text = "隨機頻率",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "TL", "TranslocRandFreq", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_tl_translocfreqmin", {
            Text = "頻率下限",
            Default = 50,
            Min = 1,
