                            Min = -10,
                            Max = 10,
                            Rounding = 1,
                        }):AddSlider("Saturation", {
                            Text = "Saturation",
                            Default = 0,
                            Min = -10,
                            Max = 10,
                            Rounding = 1,
                        })
                        backgroundTab:AddSlider("Brightness", {
                            Text = "Brightness",
                            Default = 0,
                            Min = -1,
                            Max = 1,
                            Rounding = 1,
                        })
                        themeManager:LoadDefault()
                        local updateTheme = function()
                            themeManager:ThemeUpdate()
                        end
                        optionsTable.BackgroundColor:OnChanged(updateTheme)
                        optionsTable.MainColor:OnChanged(updateTheme)
                        optionsTable.AccentColor:OnChanged(updateTheme)
                        optionsTable[outlineColorOptionId]:OnChanged(updateTheme)
                        optionsTable.FontColor:OnChanged(updateTheme)
                        optionsTable.RiskColor:OnChanged(updateTheme)
                        optionsTable.ItemType:OnChanged(updateTheme)
                        optionsTable.SwordColor:OnChanged(updateTheme)
                        optionsTable.SwordTransparency:OnChanged(updateTheme)
                        optionsTable.SwordReflectance:OnChanged(updateTheme)
                        optionsTable.SwordSpeed:OnChanged(updateTheme)
                        optionsTable.SwordMaterial:OnChanged(updateTheme)
                        optionsTable.BlurSize:OnChanged(updateTheme)
                        optionsTable.Contrast:OnChanged(updateTheme)
                        optionsTable.Saturation:OnChanged(updateTheme)
                        optionsTable.Brightness:OnChanged(updateTheme)
                        optionsTable.BackColor:OnChanged(updateTheme)
                        optionsTable.BackTransparency:OnChanged(updateTheme)
                    end
                    saveManagerDestination.BuildConfigSection = function(saveManager, tab)
                        assert(saveManager.Library, "Must set SaveManager.Library")
                        local configurationGroup = tab:AddRightGroupbox("Configuration")
                        configurationGroup:AddInput("SaveManager_ConfigName", {
                            Text = "Config name",
                        })
                        configurationGroup:AddDropdown("SaveManager_ConfigList", {
                            Text = "Config list",
                            Values = saveManager:RefreshConfigList(),
                            AllowNull = true,
                        })
                        configurationGroup:AddButton("Create config", function()
                            local configName = optionsTable.SaveManager_ConfigName.Value
                            if configName:gsub(" ", "") == "" then
                                saveManager.Library:Notify("Invalid config name (empty)", 2)
                                return
                            end
                            local saveSucceeded, saveError = saveManager:Save(configName)
                            if not saveSucceeded then
                                saveManager.Library:Notify("Failed to save config: " .. saveError)
                                return
                            end
                            saveManager.Library:Notify(string.format("Created config %q", configName))
                            optionsTable.SaveManager_ConfigList:SetValues(saveManager:RefreshConfigList())
                            optionsTable.SaveManager_ConfigList:SetValue(nil)
                        end):AddButton("Load config", function()
                            local configName = optionsTable.SaveManager_ConfigList.Value
                            local loadSucceeded, loadError = saveManager:Load(configName)
                            if not loadSucceeded then
                                saveManager.Library:Notify("Failed to load config: " .. loadError)
                                return
                            end
                            saveManager.Library:Notify(string.format("Loaded config %q", configName))
                        end)
                        configurationGroup:AddButton({
                            Text = "Overwrite config",
                            DoubleClick = true,
                            Func = function()
                                local configName = optionsTable.SaveManager_ConfigList.Value
                                local saveSucceeded, saveError = saveManager:Save(configName)
                                if not saveSucceeded then
                                    saveManager.Library:Notify("Failed to overwrite config: " .. saveError)
                                    return
                                end
                                saveManager.Library:Notify(string.format("Overwrote config %q", configName))
                            end,
                        }):AddButton({
                            Text = "Delete config",
                            DoubleClick = true,
                            Func = function()
                                local configName = optionsTable.SaveManager_ConfigList.Value
                                local deleteSucceeded, deleteError = saveManager:Delete(configName)
                                if not deleteSucceeded then
                                    saveManager.Library:Notify("Failed to delete config: " .. deleteError)
                                    return
                                end
                                saveManager.Library:Notify(string.format("Deleted config %q", configName))
                                optionsTable.SaveManager_ConfigList:SetValues(saveManager:RefreshConfigList())
                                optionsTable.SaveManager_ConfigList:SetValue(nil)
                            end,
                        })
                        configurationGroup:AddButton("Refresh list", function()
                            optionsTable.SaveManager_ConfigList:SetValues(saveManager:RefreshConfigList())
                            optionsTable.SaveManager_ConfigList:SetValue(nil)
                        end)
                        configurationGroup:AddButton("Set autoload", function()
                            local configName = optionsTable.SaveManager_ConfigList.Value
                            if not configName then
                                return
                            end
                            writefile(saveManager.Folder .. "/settings/autoload.txt", configName)
                            saveManagerDestination.AutoloadLabel:SetText(
                                "Current autoload config: " .. configName
                            )
                            saveManager.Library:Notify(string.format(
                                "Set %q to auto load",
                                configName
                            ))
                        end):AddButton("Remove autoload", function()
                            local selectedConfigName = optionsTable.SaveManager_ConfigList.Value
                            local autoloadPath = saveManager.Folder .. "/settings/autoload.txt"
                            if isfile(autoloadPath) then
                                delfile(autoloadPath)
                            end
                            saveManagerDestination.AutoloadLabel:SetText("Current autoload config: none")
                            saveManager.Library:Notify("removed autoload")
                        end)
                        saveManagerDestination.AutoloadLabel = configurationGroup:AddLabel(
                            "Current autoload config: none",
                            true
                        )
                        local autoloadPath = saveManager.Folder .. "/settings/autoload.txt"
                        if isfile(autoloadPath) then
                            saveManagerDestination.AutoloadLabel:SetText(
                                "Current autoload config: " .. readfile(autoloadPath)
                            )
                        end
                        configurationGroup:AddDivider()
                        configurationGroup:AddInput("SaveManager_ConfigTextInput", {
                            Placeholder = "Paste config here...",
                            Text = "Import from clipboard",
                            Default = "",
                            Callback = function(encodedConfig)
                                if encodedConfig == "" then
                                    return
                                end
                                optionsTable.SaveManager_ConfigTextInput:SetValue("")
                                local decodeSucceeded, decodedConfig = pcall(function()
                                    return httpService:JSONDecode(base64.decode(encodedConfig))
                                end)
                                if not decodeSucceeded then
                                    decodeSucceeded, decodedConfig = pcall(function()
                                        return httpService:JSONDecode(encodedConfig)
                                    end)
                                end
                                if not decodeSucceeded or type(decodedConfig) ~= "table" or not decodedConfig.objects then
                                    saveManager.Library:Notify(
                                        "Failed to load paste config, did you copy it properly?"
                                    )
                                    return
                                end
                                local loadSucceeded, loadError = saveManager:Load(decodedConfig)
                                if not loadSucceeded then
                                    saveManager.Library:Notify("Failed to load config: " .. loadError)
                                    return
                                end
                                saveManager.Library:Notify("Loaded copied config!")
                            end,
                        })
                        configurationGroup:AddButton("Copy config to clipboard", function()
                            local configName = optionsTable.SaveManager_ConfigList.Value
                            local saveSucceeded, serializedConfig = saveManager:Save(configName, true)
                            if not saveSucceeded then
                                saveManager.Library:Notify("Failed to copy config: " .. serializedConfig)
                                return
                            end
                            setclipboard(base64.encode(serializedConfig))
                            saveManager.Library:Notify(string.format("copied config %q", configName))
                        end)
                        saveManager:SetIgnoreIndexes({
                            "SaveManager_ConfigList",
                            "SaveManager_ConfigName",
                            "SaveManager_ConfigTextInput",
                        })
                    end
                    return
                end
            end)(sharedSlot1_91.current, sharedSlot1_7, sharedSlot1_90.current, sharedSlot1_92.current)
        end
        sharedSlot1_93.current()
        sharedSlot1_89, sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101 = { current = sharedSlot1_89.current }, { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }
        sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115 = { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }
        sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127 = { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }
        sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139 = { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }
        sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_89.current = getfenv().Library
        sharedSlot1_90.current = sharedSlot1_89.current
        sharedSlot1_89.current = sharedSlot1_89.current.CreateWindow
        sharedSlot1_91.current = {}
        sharedSlot1_91.current.Title = "7X.win"
        sharedSlot1_91.current.Version = "Rivals"
        sharedSlot1_91.current.Center = true
        sharedSlot1_92.current = getfenv().SILENT
        sharedSlot1_92.current = not sharedSlot1_92.current
        sharedSlot1_91.current.AutoShow = sharedSlot1_92.current
        sharedSlot1_91.current.TabPadding = 1
        sharedSlot1_91.current.DontFade = true
        sharedSlot1_91.current.MenuFadeTime = 0.2
        sharedSlot1_92.current = getfenv().UDim2
        sharedSlot1_92.current = sharedSlot1_92.current.fromOffset
        sharedSlot1_93.current = 550
        sharedSlot1_94.current = 650
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_91.current.Size = sharedSlot1_92.current
        sharedSlot1_89.current = sharedSlot1_89.current(sharedSlot1_90.current, sharedSlot1_91.current)
        sharedSlot1_90.current = {}
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "main"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.main = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "world"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.world = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "esp"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.esp = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "visuals"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.visuals = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "character"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.character = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "rage"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.rage = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "misc"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.misc = sharedSlot1_91.current
        sharedSlot1_92.current = sharedSlot1_89.current
        sharedSlot1_91.current = sharedSlot1_89.current.AddTab
        sharedSlot1_93.current = "settings"
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
        sharedSlot1_90.current.settings = sharedSlot1_91.current
do
    local sevenxWindow = sharedSlot1_90.current
    local sevenxDefaultLang = "中文"
    do
        local sevenxOk, sevenxContent = pcall(function()
            if isfile and readfile then
                if isfile("7XwinLang.txt") then
                    return readfile("7XwinLang.txt")
                end
            end
            return nil
        end)
        if sevenxOk and type(sevenxContent) == "string" and sevenxContent:gsub("%s+", "") == "en" then
            sevenxDefaultLang = "English"
        end
    end
    pcall(function()
        local sevenxBox = sevenxWindow.settings:AddLeftTabbox()
        local sevenxLangTab = sevenxBox:AddTab("language")
        sevenxLangTab:AddDropdown("sevenx_language", {
            Text = "language",
            Values = { "中文", "English" },
            Default = sevenxDefaultLang,
            Callback = function(sevenxValue)
                local sevenxHandler = getfenv().SEVENX_SET_LANG
                if not sevenxHandler and getgenv then sevenxHandler = getgenv().SEVENX_SET_LANG end
                if sevenxHandler then
                    sevenxHandler(sevenxValue == "English" and "en" or "zh")
                end
            end,
        })
    end)

    pcall(function()
        local sevenxMusicBox = sevenxWindow.misc:AddLeftGroupbox("music player")

        sevenxMusicBox:AddToggle("sevenx_music_player", {
            Text = "music player",
            Default = false,
            Callback = function(sevenxV)
                if not sevenxV then return end
                local sevenxLaunch = getfenv().SEVENX_MUSIC_LAUNCH
                if not sevenxLaunch and getgenv then sevenxLaunch = getgenv().SEVENX_MUSIC_LAUNCH end
                if sevenxLaunch then
                    local sevenxMOk, sevenxMErr = pcall(sevenxLaunch)
                    if not sevenxMOk then
                        warn("[7Xwin] music player failed: " .. tostring(sevenxMErr))
                    end
                end
            end,
        })
    end)
end

        do
            sharedSlot1_91.current = function(localSlot59_1, localSlot59_2, localSlot59_3)
                local localSlot59_4, localSlot59_5, localSlot59_6, localSlot59_7, localSlot59_8, localSlot59_9, localSlot59_10
                localSlot59_5 = localSlot59_1
                localSlot59_4 = localSlot59_1.AddDependencyBox
                localSlot59_4 = localSlot59_4(localSlot59_5)
                localSlot59_6 = localSlot59_4
                localSlot59_5 = localSlot59_4.AddToggle
                localSlot59_7 = "INVISIBLE_IGNORE_ME_THANKS"
                localSlot59_8 = {}
                localSlot59_8.Text = ""
                localSlot59_8.Default = false
                localSlot59_5(localSlot59_6, localSlot59_7, localSlot59_8)
                localSlot59_6 = localSlot59_4
                localSlot59_5 = localSlot59_4.AddInput
                localSlot59_7 = localSlot59_2
                localSlot59_8 = {}
                localSlot59_8.Text = ""
                localSlot59_9 = localSlot59_3
                if not (localSlot59_9) then
                  localSlot59_9 = "[]"
                end
                localSlot59_8.Default = localSlot59_9
                localSlot59_8.Clear = false
                localSlot59_8.Numeric = false
                localSlot59_8.Finished = false
                localSlot59_5(localSlot59_6, localSlot59_7, localSlot59_8)
                localSlot59_6 = localSlot59_4
                localSlot59_5 = localSlot59_4.SetupDependencies
                localSlot59_7 = table.create(1)
                localSlot59_8 = table.create(2)
                localSlot59_9 = getfenv().Toggles
                localSlot59_9 = localSlot59_9.INVISIBLE_IGNORE_ME_THANKS
                localSlot59_10 = false
                localSlot59_8[1] = localSlot59_9
                localSlot59_8[2] = localSlot59_10
                localSlot59_7[1] = localSlot59_8
                localSlot59_5(localSlot59_6, localSlot59_7)
                localSlot59_5 = getfenv().Toggles
                localSlot59_5 = localSlot59_5.INVISIBLE_IGNORE_ME_THANKS
                localSlot59_6 = localSlot59_5
                localSlot59_5 = localSlot59_5.SetValue
                localSlot59_7 = true
                localSlot59_5(localSlot59_6, localSlot59_7)
                return
            end
        end
        sharedSlot1_92.current = sharedSlot1_90.current.main
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "silent aim"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "silent_toggle"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddKeyPicker
        sharedSlot1_96.current = "silent_keybind"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.NoUI = false
        sharedSlot1_97.current.Text = "silent aim"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "silent_manipulation"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "manipulation"
        sharedSlot1_97.current.Tooltip = "silent aim must be enabled, overrides closest part"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "silent_closest_part"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "closest part"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = ("silent_visualize")
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "visualize"
        sharedSlot1_97.current.Default = true
        sharedSlot1_97.current.Tooltip = "if enabled, redirects bullets visually"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Toggles
        sharedSlot1_99.current = sharedSlot1_99.current.silent_toggle
        localSlot1_100 = true
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "silent_showfov"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "show fov"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "silent_color1"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current[("Title")] = ("color start")
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "silent_color2"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Title = "color middle"
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "silent_color3"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Title = "color end"
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDependencyBox
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "silent_fov_outline"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "outline"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_outline_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color start"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_outline_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color middle"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_outline_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color end"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "silent_fov_fill"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "fill"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_fill_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current[("Default")] = (localSlot1_100)
        sharedSlot1_99.current.Title = "color start"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_fill_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = (0)
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color middle"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "silent_fill_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color end"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "silent_fov_lerp"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "lerp"
        sharedSlot1_99.current.Default = 1
        sharedSlot1_99.current.Min = 0.01
        sharedSlot1_99.current.Max = 1
        sharedSlot1_99.current.Suffix = "x"
        sharedSlot1_99.current.Rounding = 2
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "silent_fov_moving"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "moving rotation"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "silent_fov_rotation"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "rotation"
        sharedSlot1_99.current.Default = 0
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 360
        sharedSlot1_99.current.Increment = 5
        sharedSlot1_99.current.Suffix = "°"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_98.current = "silent_fov_rotation_speed"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "speed"
        sharedSlot1_99.current.Tooltip = "only if moving rotation is on"
        sharedSlot1_99.current.Default = 1
        sharedSlot1_99.current.Min = 0.1
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Suffix = "rps"
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "silent_fov_settings"
        sharedSlot1_99.current = {}
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "position on target"
        sharedSlot1_102.current = "position on barrel"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.Text = "fov settings"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.SetupDependencies
        sharedSlot1_98.current = table.create(1)
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = getfenv().Toggles
        localSlot1_100 = localSlot1_100.silent_showfov
        sharedSlot1_101.current = true
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "silent_radius"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "radius"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 0
        sharedSlot1_97.current.Max = 1000
        sharedSlot1_97.current.Increment = 5
        sharedSlot1_97.current.Suffix = "px"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "silent_hitchance"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "hit chance"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 1
        sharedSlot1_97.current.Max = 100
        sharedSlot1_97.current.Suffix = "%"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "aimbot"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "aimbot_toggle"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddKeyPicker
        sharedSlot1_96.current = "aimbot_keybind"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.NoUI = false
        sharedSlot1_97.current.Text = "aimbot"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "aimbot_closest_part"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "closest part"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "aimbot_match_axis"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "closest position"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "aimbot_delay_position"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "delay position"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Toggles
        sharedSlot1_99.current = sharedSlot1_99.current.aimbot_delay_position
        localSlot1_100 = true
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "aimbot_delay_smooth_x"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "x smooth"
        sharedSlot1_98.current.Default = 100
        sharedSlot1_98.current.Min = 1
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = "%"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_97.current = "aimbot_delay_smooth_y"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "y smooth"
        sharedSlot1_98.current.Default = 100
        sharedSlot1_98.current.Min = 1
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = "%"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "aimbot_delay_smooth_jump"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "jump smoothing"
        sharedSlot1_98.current.Tooltip = "assuming they are jumping, overrides y smooth"
        sharedSlot1_98.current.Default = 100
        sharedSlot1_98.current.Min = 1
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = "%"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Toggles
        sharedSlot1_99.current = sharedSlot1_99.current.aimbot_toggle
        localSlot1_100 = true
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "aimbot_showfov"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "show fov"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "aimbot_color1"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Title = "color start"
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "aimbot_color2"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Title = "color middle"
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddColorPicker
        sharedSlot1_97.current = "aimbot_color3"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = getfenv().Color3
        sharedSlot1_99.current = sharedSlot1_99.current.new
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current.Default = sharedSlot1_99.current
        sharedSlot1_98.current.Title = "color end"
        sharedSlot1_98.current.Transparency = 0
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDependencyBox
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "aimbot_fov_outline"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "outline"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_outline_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color start"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_outline_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color middle"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_outline_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color end"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "aimbot_fov_fill"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "fill"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_fill_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color start"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_fill_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = (getfenv()[("Color3")])
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color middle"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "aimbot_fill_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 0
        sharedSlot1_102.current = 0
        sharedSlot1_103.current = 0
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "color end"
        sharedSlot1_99.current.Transparency = 0.7
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "aimbot_fov_lerp"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "lerp"
        sharedSlot1_99.current.Default = 1
        sharedSlot1_99.current.Min = 0.01
        sharedSlot1_99.current.Max = 1
        sharedSlot1_99.current.Suffix = "x"
        sharedSlot1_99.current.Rounding = 2
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "aimbot_fov_moving"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "moving rotation"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "aimbot_fov_rotation"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "rotation"
        sharedSlot1_99.current.Default = 0
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 360
        sharedSlot1_99.current.Increment = 5
        sharedSlot1_99.current.Suffix = "°"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_98.current = "aimbot_fov_rotation_speed"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "speed"
        sharedSlot1_99.current.Tooltip = "only if moving rotation is on"
        sharedSlot1_99.current.Default = 1
        sharedSlot1_99.current.Min = 0.1
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Suffix = "rps"
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "aimbot_fov_settings"
        sharedSlot1_99.current = {}
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "position on target"
        sharedSlot1_102.current = "position on barrel"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.Text = "fov settings"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.SetupDependencies
        sharedSlot1_98.current = table.create(1)
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = getfenv().Toggles
        localSlot1_100 = localSlot1_100.aimbot_showfov
        sharedSlot1_101.current = true
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "aimbot_radius"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "radius"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 0
        sharedSlot1_97.current.Max = 1000
        sharedSlot1_97.current.Increment = 5
        sharedSlot1_97.current.Suffix = "px"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "aimbot_smoothing"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "smoothing"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 1
        sharedSlot1_97.current.Max = 100
        sharedSlot1_97.current.Suffix = "%"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_93.current = sharedSlot1_90.current.main
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddRightTabbox
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddTab
        sharedSlot1_96.current = "triggerbot"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "triggerbot_enabled"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "enabled"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddKeyPicker
        sharedSlot1_97.current = "triggerbot_keybind"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current[("NoUI")] = (false)
        sharedSlot1_98.current.Text = "triggerbot"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDependencyBox
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.SetupDependencies
        sharedSlot1_98.current = ((table.create)((1)))
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = getfenv().Toggles
        localSlot1_100 = localSlot1_100.triggerbot_enabled
        sharedSlot1_101.current = true
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "triggerbot_reaction_time"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "reaction time"
        sharedSlot1_99.current.Default = 100
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Increment = 5
        sharedSlot1_99.current.Max = 300
        sharedSlot1_99.current.Suffix = "ms"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "triggerbot_reaction_time_offset"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "reaction time offset"
        sharedSlot1_99.current.Tooltip = "the range used to generate a random reaction time offset"
        sharedSlot1_99.current.Default = 0
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Increment = 5
        sharedSlot1_99.current.Max = 100
        sharedSlot1_99.current.Suffix = "ms"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "triggerbot_forget_time"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current[("Text")] = ("forget time")
        sharedSlot1_99.current.Default = 0.5
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 10
        sharedSlot1_99.current.Suffix = "s"
        sharedSlot1_99.current.Tooltip = "time it takes to use reaction time assuming you had a target"
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "triggerbot_shoot_delay"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "shoot delay"
        sharedSlot1_99.current.Default = 0
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 300
        sharedSlot1_99.current.Suffix = "ms"
        sharedSlot1_99.current.Tooltip = "the delay between each shot"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "triggerbot_max_distance"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "max distance"
        sharedSlot1_99.current.Default = 100
        sharedSlot1_99.current.Min = 25
        sharedSlot1_99.current.Max = 500
        sharedSlot1_99.current.Increment = 5
        sharedSlot1_99.current.Suffix = "s"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "triggerbot_part_blacklist"
        sharedSlot1_99.current = {}
        localSlot1_100 = table.create(16)
        sharedSlot1_101.current = "Head"
        sharedSlot1_102.current = "HumanoidRootPart"
        sharedSlot1_103.current = "UpperTorso"
        sharedSlot1_104.current = "LowerTorso"
        localSlot1_105 = "LeftFoot"
        localSlot1_106 = "LeftLowerLeg"
        sharedSlot1_107.current = "LeftUpperLeg"
        sharedSlot1_108.current = "RightFoot"
        sharedSlot1_109.current = "RightLowerLeg"
        sharedSlot1_110.current = "RightUpperLeg"
        sharedSlot1_111.current = "LeftHand"
        sharedSlot1_112.current = "LeftLowerArm"
        sharedSlot1_113.current = "LeftUpperArm"
        sharedSlot1_114.current = "RightHand"
        sharedSlot1_115.current = "RightLowerArm"
        sharedSlot1_116.current = "RightUpperArm"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        localSlot1_100[3] = sharedSlot1_103.current
        localSlot1_100[4] = sharedSlot1_104.current
        localSlot1_100[5] = localSlot1_105
        localSlot1_100[6] = localSlot1_106
        localSlot1_100[7] = sharedSlot1_107.current
        localSlot1_100[8] = sharedSlot1_108.current
        localSlot1_100[9] = sharedSlot1_109.current
        localSlot1_100[10] = sharedSlot1_110.current
        localSlot1_100[11] = sharedSlot1_111.current
        localSlot1_100[12] = sharedSlot1_112.current
        localSlot1_100[13] = sharedSlot1_113.current
        localSlot1_100[14] = sharedSlot1_114.current
        localSlot1_100[15] = sharedSlot1_115.current
        localSlot1_100[16] = sharedSlot1_116.current
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.Text = "part blacklist"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "triggerbot_settings"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "settings"
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "no delay between targets"
        sharedSlot1_102.current = "anti katana"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        localSlot1_100 = table.create(1)
        sharedSlot1_101.current = "anti katana"
        localSlot1_100[1] = sharedSlot1_101.current
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "triggerbot_scoped"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "check scoped if"
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "Sniper"
        sharedSlot1_102.current = "Crossbow"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "Sniper"
        sharedSlot1_102.current = "Crossbow"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_92.current = sharedSlot1_90.current.main
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftGroupbox
        sharedSlot1_94.current = "targeting"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "targeting_visibleonly"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "visible only"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "targeting_ignore_protected"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "ignore protected"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDependencyBox
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.SetupDependencies
        sharedSlot1_96.current = table.create(1)
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = getfenv().Toggles
        sharedSlot1_98.current = sharedSlot1_98.current.targeting_ignore_protected
        sharedSlot1_99.current = true
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "targeting_ignore_protected_settings"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "ignore if"
        sharedSlot1_97.current.Multi = true
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "blocked by riot shield"
        localSlot1_100 = "katana deflecting"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_98.current = table.create(1)
        sharedSlot1_99.current = "katana deflecting"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "targeting_disableflash"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "disable on flash"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "targeting_limitdistance"
        sharedSlot1_96.current = ({})
        sharedSlot1_96.current.Text = "limit distance"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDependencyBox
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "targeting_maxdistance"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "max distance"
        sharedSlot1_97.current.Default = 250
        sharedSlot1_97.current.Min = 25
        sharedSlot1_97.current.Max = 250
        sharedSlot1_97.current.Suffix = "s"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.SetupDependencies
        sharedSlot1_96.current = table.create(1)
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = getfenv().Toggles
        sharedSlot1_98.current = sharedSlot1_98.current.targeting_limitdistance
        sharedSlot1_99.current = true
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "targeting_reactiontime"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "reaction time"
        sharedSlot1_96.current.Default = 0
        sharedSlot1_96.current.Min = 0
        sharedSlot1_96.current.Max = 300
        sharedSlot1_96.current.Suffix = "ms"
        sharedSlot1_96.current.Rounding = 0
        sharedSlot1_96.current.Increment = 5
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "targeting_forgettime"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "forget time"
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Min = 0
        sharedSlot1_96.current.Max = 10
        sharedSlot1_96.current.Suffix = "s"
        sharedSlot1_96.current.Rounding = 1
        sharedSlot1_96.current.Compact = true
        sharedSlot1_96.current.Tooltip = "time it takes to use reaction time assuming you had a target"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDropdown
        sharedSlot1_95.current = "targeting_part"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = table.create(16)
        sharedSlot1_98.current = "Head"
        sharedSlot1_99.current = "HumanoidRootPart"
        localSlot1_100 = "UpperTorso"
        sharedSlot1_101.current = "LowerTorso"
        sharedSlot1_102.current = "LeftFoot"
        sharedSlot1_103.current = ("LeftLowerLeg")
        sharedSlot1_104.current = "LeftUpperLeg"
        localSlot1_105 = "RightFoot"
        localSlot1_106 = "RightLowerLeg"
        sharedSlot1_107.current = "RightUpperLeg"
        sharedSlot1_108.current = "LeftHand"
        sharedSlot1_109.current = "LeftLowerArm"
        sharedSlot1_110.current = "LeftUpperArm"
        sharedSlot1_111.current = "RightHand"
        sharedSlot1_112.current = "RightLowerArm"
        sharedSlot1_113.current = "RightUpperArm"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_97.current[3] = localSlot1_100
        sharedSlot1_97.current[4] = sharedSlot1_101.current
        sharedSlot1_97.current[5] = sharedSlot1_102.current
        sharedSlot1_97.current[6] = sharedSlot1_103.current
        sharedSlot1_97.current[7] = sharedSlot1_104.current
        sharedSlot1_97.current[8] = localSlot1_105
        sharedSlot1_97.current[9] = localSlot1_106
        sharedSlot1_97.current[10] = sharedSlot1_107.current
        sharedSlot1_97.current[11] = sharedSlot1_108.current
        sharedSlot1_97.current[12] = sharedSlot1_109.current
        sharedSlot1_97.current[13] = sharedSlot1_110.current
        sharedSlot1_97.current[14] = sharedSlot1_111.current
        sharedSlot1_97.current[15] = sharedSlot1_112.current
        sharedSlot1_97.current[16] = sharedSlot1_113.current
        sharedSlot1_96.current.Values = sharedSlot1_97.current
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Multi = false
        sharedSlot1_96.current.Text = "target part"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDropdown
        sharedSlot1_95.current = "targeting_closest_part_blacklist"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = table.create(16)
        sharedSlot1_98.current = "Head"
        sharedSlot1_99.current = "HumanoidRootPart"
        localSlot1_100 = "UpperTorso"
        sharedSlot1_101.current = "LowerTorso"
        sharedSlot1_102.current = "LeftFoot"
        sharedSlot1_103.current = "LeftLowerLeg"
        sharedSlot1_104.current = "LeftUpperLeg"
        localSlot1_105 = "RightFoot"
        localSlot1_106 = "RightLowerLeg"
        sharedSlot1_107.current = "RightUpperLeg"
        sharedSlot1_108.current = "LeftHand"
        sharedSlot1_109.current = "LeftLowerArm"
        sharedSlot1_110.current = "LeftUpperArm"
        sharedSlot1_111.current = "RightHand"
        sharedSlot1_112.current = "RightLowerArm"
        sharedSlot1_113.current = "RightUpperArm"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_97.current[3] = localSlot1_100
        sharedSlot1_97.current[4] = sharedSlot1_101.current
        sharedSlot1_97.current[5] = sharedSlot1_102.current
        sharedSlot1_97.current[6] = sharedSlot1_103.current
        sharedSlot1_97.current[7] = sharedSlot1_104.current
        sharedSlot1_97.current[8] = localSlot1_105
        sharedSlot1_97.current[9] = localSlot1_106
        sharedSlot1_97.current[10] = sharedSlot1_107.current
        sharedSlot1_97.current[11] = sharedSlot1_108.current
        sharedSlot1_97.current[12] = sharedSlot1_109.current
        sharedSlot1_97.current[13] = sharedSlot1_110.current
        sharedSlot1_97.current[14] = sharedSlot1_111.current
        sharedSlot1_97.current[15] = sharedSlot1_112.current
        sharedSlot1_97.current[16] = sharedSlot1_113.current
        sharedSlot1_96.current.Values = sharedSlot1_97.current
        sharedSlot1_97.current = table.create(6)
        sharedSlot1_98.current = "LeftHand"
        sharedSlot1_99.current = "LeftLowerArm"
        localSlot1_100 = "LeftUpperArm"
        sharedSlot1_101.current = "RightHand"
        sharedSlot1_102.current = "RightLowerArm"
        sharedSlot1_103.current = "RightUpperArm"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_97.current[3] = localSlot1_100
        sharedSlot1_97.current[4] = sharedSlot1_101.current
        sharedSlot1_97.current[5] = sharedSlot1_102.current
        sharedSlot1_97.current[6] = sharedSlot1_103.current
        sharedSlot1_96.current.Default = sharedSlot1_97.current
        sharedSlot1_96.current.AllowNull = true
        sharedSlot1_96.current.Multi = true
        sharedSlot1_96.current.Text = "closest part blacklist"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.main
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "weapons"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "exploits_no_spread"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "no spread"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "exploits_full_auto"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "full auto"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "exploits_always_backstab"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "always backstab"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "exploits_grenade_settings"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "grenade options"
        sharedSlot1_98.current = table.create(3)
        sharedSlot1_99.current = ("explode on impact")
        localSlot1_100 = "explode on throw"
        sharedSlot1_101.current = "remove fuse"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Multi = true
        sharedSlot1_97.current.AllowNull = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = ("exploits_firerate")
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "firerate"
        sharedSlot1_97.current.Default = 100
        sharedSlot1_97.current.Min = 10
        sharedSlot1_97.current.Max = 100
        sharedSlot1_97.current.Suffix = "%"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_92.current = sharedSlot1_90.current.rage
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "ragebot"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "ragebot_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddKeyPicker
        sharedSlot1_96.current = "ragebot_keybind"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.NoUI = false
        sharedSlot1_97.current.Text = "ragebot"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
do
    local sevenxRageTab = sharedSlot1_90.current.rage

    pcall(function()
        local sevenxRiotBox = sevenxRageTab:AddRightGroupbox("auto backstab")

        sevenxRiotBox:AddToggle("sevenx_bw_riot", {
            Text = "auto backstab",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_RIOT

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_RIOT end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        }):AddKeyPicker("sevenx_bw_riot_key", {
            Default = "B",
            Mode = "Toggle",
            Text = "auto backstab",
            SyncToggleState = true,
            NoUI = false,
        })

        sevenxRiotBox:AddSlider("sevenx_bw_riot_behind", {
            Text = "backstab distance",
            Default = 10,
            Min = 0,
            Max = 50,
            Suffix = " st",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_RIOT_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_RIOT_CFG end
                if sevenxFn then sevenxFn("BEHIND", sevenxV) end
            end,
        })

        sevenxRiotBox:AddSlider("sevenx_bw_riot_height", {
            Text = "backstab height",
            Default = 0,
            Min = 0,
            Max = 20,
            Suffix = " st",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_RIOT_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_RIOT_CFG end
                if sevenxFn then sevenxFn("HEIGHT", sevenxV) end
            end,
        })

        sevenxRiotBox:AddSlider("sevenx_bw_riot_rate", {
            Text = "target update rate",
            Default = 0.5,
            Min = 0.1,
            Max = 5,
            Suffix = "s",
            Rounding = 1,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_RIOT_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_RIOT_CFG end
                if sevenxFn then sevenxFn("RATE", sevenxV) end
            end,
        })
    end)

    pcall(function()
        local sevenxAABox = sevenxRageTab:AddRightGroupbox("anti aim")

        sevenxAABox:AddToggle("sevenx_bw_aa", {
            Text = "enable anti aim",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_AA

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_AA end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })

        sevenxAABox:AddDropdown("sevenx_bw_aa_pitch", {
            Text = "anti aim pitch",
            Values = { "None", "Flip", "Up", "Down" },
            Default = "None",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_AA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_AA_CFG end
                if sevenxFn then sevenxFn("PITCH", sevenxV) end
            end,
        })

        sevenxAABox:AddSlider("sevenx_bw_aa_rotate", {
            Text = "anti aim rotate",
            Default = 45,
            Min = 0,
            Max = 360,
            Suffix = " deg",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_AA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_AA_CFG end
                if sevenxFn then sevenxFn("ROTATE", sevenxV) end
            end,
        })

        sevenxAABox:AddDropdown("sevenx_bw_aa_type", {
            Text = "anti aim type",
            Values = { "None", "Pixelated", "Jitter", "Sway", "Inverter", "Spin" },
            Default = "None",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_AA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_AA_CFG end
                if sevenxFn then sevenxFn("TYPE", sevenxV) end
            end,
        })

        sevenxAABox:AddSlider("sevenx_bw_aa_speed", {
            Text = "anti aim speed",
            Default = 1500,
            Min = 0,
            Max = 20000,
            Suffix = " hz",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_BW_AA_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_BW_AA_CFG end
                if sevenxFn then sevenxFn("SPEED", sevenxV) end
            end,
        })
    end)
end
do
    local sevenxVisualsTab = sharedSlot1_90.current.visuals

    pcall(function()
        local sevenxAngelBox = sevenxVisualsTab:AddLeftGroupbox("angel halo")

        sevenxAngelBox:AddToggle("sevenx_angel_halo", {
            Text = "angel halo",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_ANGEL_HALO

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_ANGEL_HALO end
                if sevenxFn then pcall(sevenxFn, "halo", sevenxV) end
            end,
        })

        local sevenxHaloPickOk, sevenxHaloPickErr = pcall(function()
            sevenxAngelBox:AddLabel("halo color"):AddColorPicker("sevenx_angel_color", {
                Title = "halo color",
                Default = Color3.fromRGB(133, 220, 255),
                Callback = function(sevenxC)
                    local sevenxFn = getfenv().SEVENX_ANGEL_COLOR

                    if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_ANGEL_COLOR end
                    if sevenxFn then pcall(sevenxFn, sevenxC, "halo") end
                end,
            })
        end)
        if not sevenxHaloPickOk then
            warn("[7Xwin] angel halo color picker: " .. tostring(sevenxHaloPickErr))
        end

        sevenxAngelBox:AddToggle("sevenx_angel_wings", {
            Text = "angel wings",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_ANGEL_HALO

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_ANGEL_HALO end
                if sevenxFn then pcall(sevenxFn, "wings", sevenxV) end
            end,
        })

        local sevenxWingsPickOk, sevenxWingsPickErr = pcall(function()
            sevenxAngelBox:AddLabel("wings color"):AddColorPicker("sevenx_angel_wings_color", {
                Title = "wings color",
                Default = Color3.fromRGB(133, 220, 255),
                Callback = function(sevenxC)
                    local sevenxFn = getfenv().SEVENX_ANGEL_COLOR

                    if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_ANGEL_COLOR end
                    if sevenxFn then pcall(sevenxFn, sevenxC, "wings") end
                end,
            })
        end)
        if not sevenxWingsPickOk then
            warn("[7Xwin] angel wings color picker: " .. tostring(sevenxWingsPickErr))
        end
    end)
end

do
    local sevenxVisualsTab = sharedSlot1_90.current.visuals

    local sevenxOk, sevenxErr = pcall(function()
        local sevenxAvatarBox = sevenxVisualsTab:AddLeftGroupbox("custom avatar")

        sevenxAvatarBox:AddInput("sevenx_avatar_target", {
            Text = "username / user id",
            Default = "ddotav1",
            Clear = false,
            Numeric = false,
            Finished = false,
            Tooltip = "enter a roblox username or user id",
            Placeholder = "username or id...",
        })

        sevenxAvatarBox:AddButton({
            Text = "apply avatar",
            Func = function()
                local sevenxOpts = getfenv().Options
                if not sevenxOpts and getgenv then sevenxOpts = getgenv().Options end
                local sevenxTarget = nil
                if sevenxOpts and sevenxOpts.sevenx_avatar_target and type(sevenxOpts.sevenx_avatar_target.Value) == "string" then
                    sevenxTarget = sevenxOpts.sevenx_avatar_target.Value
                end
                if not sevenxTarget or sevenxTarget == "" then
                    sevenxTarget = "ddotav1"
                end
                local sevenxFn = getfenv().SEVENX_AVATAR_SET
                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_AVATAR_SET end
                if sevenxFn then
                    pcall(sevenxFn, sevenxTarget)
                end
            end,
        })
    end)
    if not sevenxOk then
        warn("[7Xwin] custom avatar group error: " .. tostring(sevenxErr))
    end
end

do
    local sevenxRageTab = sharedSlot1_90.current.rage

    pcall(function()
        local sevenxVBox = sevenxRageTab:AddLeftGroupbox("虛空控制")

        sevenxVBox:AddToggle("kh_vg_voidtoggle", {
            Text = "啟用虛空",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_SET

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_SET end
                if sevenxFn then pcall(sevenxFn, "VG", sevenxV) end
            end,
        }):AddKeyPicker("kh_vg_voidtoggle_key", {
            Default = "V",
            Mode = "Toggle",
            Text = "啟用虛空",
            SyncToggleState = true,
            NoUI = false,
        })
        sevenxVBox:AddDropdown("kh_vg_voidmethod", {
            Text = "方式",
            Values = { "Drift", "Chaos", "Loop", "Spiral", "Quantum", "TP Everywhere", "OrbitTarget" },
            Default = "Quantum",
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "VoidMethod", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_speed", {
            Text = "速度 (B/s)",
            Default = 1,
            Min = 1,
            Max = 50000,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "Speed", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_chaos", {
            Text = "混亂度 (%)",
            Default = 98,
            Min = 1,
            Max = 100,
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_KH_CFG

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_KH_CFG end
                if sevenxFn then pcall(sevenxFn, "VG", "Chaos", sevenxV) end
            end,
        })
        sevenxVBox:AddSlider("kh_vg_basex", {
            Text = "基礎 X",
            Default = 0,
