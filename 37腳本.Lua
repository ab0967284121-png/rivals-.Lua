                    localSlot268_4 = localSlot268_4.target_hit_notify_text
                    localSlot268_4 = localSlot268_4.Value
                    localSlot268_2(localSlot268_3, localSlot268_4)
                    localSlot268_2 = getfenv().Options
                    localSlot268_2 = localSlot268_2.target_hit_notify_text
                    localSlot268_3 = localSlot268_2
                    localSlot268_2 = localSlot268_2.SetValues
                    localSlot268_4 = getfenv().Options
                    localSlot268_4 = localSlot268_4.target_hit_notify_text
                    localSlot268_4 = localSlot268_4.Values
                    localSlot268_2(localSlot268_3, localSlot268_4)
                    return
                  else
                    return
                  end
                else
                  return
                end
            end
        end
        sharedSlot1_97.current.Callback = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddLabel
        sharedSlot1_96.current = "ALL FORMATTING:"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddLabel
        sharedSlot1_96.current = "<b>{NAME}</b>, <b>{DMG}</b>, <b>{PART}</b>, <b>{WEAPON}</b>"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.settings
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        do
            sharedSlot1_93.current = function(...)
                local localSlot339_1, localSlot339_2, localSlot339_3, localSlot339_4, localSlot339_5, localSlot339_6
                local controlFlow339_nestedLoopContexts = {}
                local controlFlow339_loopStep, controlFlow339_loopLimit, controlFlow339_loopCursor, controlFlow339_iteratorValue1, controlFlow339_iteratorValue2, controlFlow339_iteratorValue3
                localSlot339_1 = getfenv().Options
                localSlot339_2 = nil
                localSlot339_3 = nil
                controlFlow339_nestedLoopContexts[#controlFlow339_nestedLoopContexts + 1] = { step = controlFlow339_loopStep, limit = controlFlow339_loopLimit, cursor = controlFlow339_loopCursor }
                controlFlow339_loopCursor = standardCoroutine.wrap(function()
                    for iteratorKey, iteratorValue in localSlot339_1, localSlot339_2, localSlot339_3 do
                        standardCoroutine.yield(true, iteratorKey, iteratorValue)
                    end
                end)
                while true do
                  controlFlow339_iteratorValue1, controlFlow339_iteratorValue2, controlFlow339_iteratorValue3 = controlFlow339_loopCursor()
                  if controlFlow339_iteratorValue1 ~= nil then
                    localSlot339_2 = controlFlow339_iteratorValue2
                    localSlot339_3 = controlFlow339_iteratorValue3
                    localSlot339_4 = localSlot339_3.Type
                    if not (localSlot339_4 ~= "KeyPicker") then
                      localSlot339_4 = getfenv().pcall
                      localSlot339_5 = localSlot339_3.Update
                      localSlot339_6 = localSlot339_3
                      localSlot339_4(localSlot339_5, localSlot339_6)
                    end
                    continue
                  else
                    break
                  end
                end
                local controlFlow339_priorLoopContext50 = standardTable.remove(controlFlow339_nestedLoopContexts)
                controlFlow339_loopStep = controlFlow339_priorLoopContext50.step
                controlFlow339_loopLimit = controlFlow339_priorLoopContext50.limit
                controlFlow339_loopCursor = controlFlow339_priorLoopContext50.cursor
                return
            end
        end
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddTab
        sharedSlot1_96.current = "Menu"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddLabel
        sharedSlot1_97.current = "Menu bind"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddKeyPicker
        sharedSlot1_97.current = ("MenuKeybind")
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Default = "RightShift"
        sharedSlot1_98.current.NoUI = true
        sharedSlot1_98.current.Text = "Menu keybind"
        sharedSlot1_99.current = table.create(1)
        localSlot1_100 = "Toggle"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_98.current.Modes = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "KeybindMenu"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "Keybind Menu"
        sharedSlot1_98.current.Default = true
        sharedSlot1_98.current.Tooltip = "Shows Keybinds"
        do
            sharedSlot1_99.current = (function(capturedValue19003_1)
                return function(localSlot423_1)
                    local localSlot423_2
                    localSlot423_2 = getfenv().Library
                    localSlot423_2.KeypickerListVisible = localSlot423_1
                    localSlot423_2 = capturedValue19003_1
                    localSlot423_2()
                    return
                end
            end)(sharedSlot1_93.current)
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "KeybindMenuTransparency"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "Menu Transparency"
        sharedSlot1_98.current.Default = 100
        sharedSlot1_98.current.Min = 0
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = "%"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        do
            sharedSlot1_99.current = function(localSlot309_1)
                local localSlot309_2, localSlot309_3
                localSlot309_2 = localSlot309_1 / 100
                localSlot309_1 = 1 - localSlot309_2
                localSlot309_2 = getfenv().Library
                localSlot309_2 = localSlot309_2.KeybindFrame
                localSlot309_3 = getfenv().Library
                localSlot309_3 = localSlot309_3.KeybindFrame
                localSlot309_3 = localSlot309_3.Frame
                localSlot309_2.Transparency = localSlot309_1
                localSlot309_3.Transparency = localSlot309_1
                return
            end
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "KeybindMenuValue"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(3)
        localSlot1_100 = "Active"
        sharedSlot1_101.current = "Toggled"
        sharedSlot1_102.current = "All"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_99.current[3] = sharedSlot1_102.current
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = 2
        sharedSlot1_98.current.Multi = false
        sharedSlot1_98.current.Text = "Keybind Menu Mode"
        do
            sharedSlot1_99.current = (function(capturedValue9094_1)
                return function(localSlot231_1)
                    local localSlot231_2
                    localSlot231_2 = getfenv().Library
                    localSlot231_2.KeypickerListMode = localSlot231_1
                    localSlot231_2 = capturedValue9094_1
                    localSlot231_2()
                    return
                end
            end)(sharedSlot1_93.current)
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_94.current = getfenv().Library
        sharedSlot1_94.current = sharedSlot1_94.current.NotificationArea
        sharedSlot1_95.current = getfenv().Library
        sharedSlot1_95.current = sharedSlot1_95.current.NotificationAreaHolder
        if not (sharedSlot1_95.current) then
          sharedSlot1_95.current = getfenv().Library
          sharedSlot1_95.current = sharedSlot1_95.current.NotificationArea
        end
        sharedSlot1_97.current = sharedSlot1_92.current
        sharedSlot1_96.current = sharedSlot1_92.current.AddTab
        sharedSlot1_98.current = "Notifications"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddToggle
        sharedSlot1_99.current = "NotificationClips"
        localSlot1_100 = {}
        localSlot1_100.Text = "Clip Descendants"
        localSlot1_100.Default = true
        localSlot1_100.Tooltip = "if enabled, will hide notifications past a certain point"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        do
            sharedSlot1_99.current = (function(capturedValue1, capturedValue2)
                return function(localSlot239_1)
                    local localSlot239_2
                    localSlot239_2 = capturedValue1
                    if not (localSlot239_2) then
                      localSlot239_2 = capturedValue2
                    end
                    localSlot239_2.ClipsDescendants = localSlot239_1
                    return
                end
            end)(sharedSlot1_95.current, sharedSlot1_94.current)
        end
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDependencyBox
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current)
        sharedSlot1_99.current = sharedSlot1_97.current
        sharedSlot1_98.current = sharedSlot1_97.current.SetupDependencies
        localSlot1_100 = table.create(1)
        sharedSlot1_101.current = table.create(2)
        sharedSlot1_102.current = getfenv().Toggles
        sharedSlot1_102.current = sharedSlot1_102.current.NotificationClips
        sharedSlot1_103.current = true
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        localSlot1_100[1] = sharedSlot1_101.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_99.current = sharedSlot1_97.current
        sharedSlot1_98.current = sharedSlot1_97.current.AddSlider
        localSlot1_100 = "NotificationClipsDistance"
        sharedSlot1_101.current = {}
        sharedSlot1_101.current.Text = "Clip Past Distance"
        sharedSlot1_101.current.Default = 200
        sharedSlot1_101.current.Min = 100
        sharedSlot1_101.current.Max = 1000
        sharedSlot1_101.current.Suffix = "px"
        sharedSlot1_101.current.Rounding = 0
        sharedSlot1_101.current.Compact = true
        do
            sharedSlot1_102.current = (function(capturedValue19129_1)
                return function(localSlot427_1)
                    local localSlot427_2, localSlot427_3, localSlot427_4, localSlot427_5, localSlot427_6
                    localSlot427_2 = getfenv().UDim2
                    localSlot427_2 = localSlot427_2.new
                    localSlot427_3 = 0
                    localSlot427_4 = 2560
                    localSlot427_5 = 0
                    localSlot427_6 = localSlot427_1
                    localSlot427_2 = localSlot427_2(localSlot427_3, localSlot427_4, localSlot427_5, localSlot427_6)
                    capturedValue19129_1.Size = localSlot427_2
                    return
                end
            end)(sharedSlot1_95.current)
        end
        sharedSlot1_101.current.Callback = sharedSlot1_102.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddToggle
        sharedSlot1_99.current = "NotificationColors"
        localSlot1_100 = {}
        localSlot1_100.Text = "Force Color"
        localSlot1_100.Default = false
        localSlot1_100.Tooltip = "forces the notification colors based on the config, not the theme"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = table.create(4)
        sharedSlot1_99.current = "Main"
        localSlot1_100 = "Accent"
        sharedSlot1_101.current = "Outline"
        sharedSlot1_102.current = "Font"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_98.current[4] = sharedSlot1_102.current
        sharedSlot1_99.current = sharedSlot1_98.current
        localSlot1_100 = nil
        sharedSlot1_101.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            localSlot1_100 = controlFlow1_iteratorValue2
            sharedSlot1_101.current = controlFlow1_iteratorValue3
            sharedSlot1_103.current = sharedSlot1_97.current
            sharedSlot1_102.current = sharedSlot1_97.current.AddColorPicker
            sharedSlot1_104.current = "NotificationColors" .. sharedSlot1_101.current
            localSlot1_105 = {}
            localSlot1_106 = getfenv().Library
            sharedSlot1_107.current = sharedSlot1_101.current .. "Color"
            localSlot1_106 = localSlot1_106[sharedSlot1_107.current]
            localSlot1_105.Default = localSlot1_106
            localSlot1_106 = sharedSlot1_101.current .. " Color"
            localSlot1_105.Title = localSlot1_106
            sharedSlot1_102.current = sharedSlot1_102.current(sharedSlot1_103.current, sharedSlot1_104.current, localSlot1_105)
            sharedSlot1_97.current = sharedSlot1_102.current
            sharedSlot1_102.current = getfenv().Options
            sharedSlot1_103.current = "NotificationColors" .. sharedSlot1_101.current
            sharedSlot1_102.current = sharedSlot1_102.current[sharedSlot1_103.current]
            sharedSlot1_98.current[localSlot1_100] = sharedSlot1_102.current
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext14140 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext14140.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext14140.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext14140.cursor
        sharedSlot1_99.current = (nil)
        do
            localSlot1_100 = (function(capturedValue1, capturedCell1)
                return function()
                    local localValue1 = unpack
                    capturedCell1.current = function()
                        return localValue1(capturedValue1)
                    end
                end
            end)(sharedSlot1_98.current, sharedSlot1_99)
        end
        localSlot1_100()
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_101.current = nil
        sharedSlot1_102.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_101.current = controlFlow1_iteratorValue2
            sharedSlot1_102.current = controlFlow1_iteratorValue3
            sharedSlot1_104.current = sharedSlot1_102.current
            sharedSlot1_103.current = sharedSlot1_102.current.OnChanged
            do
                localSlot1_105 = (function(capturedValue1, capturedValue2)
                    return function(localSlot257_1)
                        local localSlot257_2
                        localSlot257_2 = capturedValue2
                        capturedValue1[localSlot257_2] = localSlot257_1
                        return
                    end
                end)(sharedSlot1_98.current, sharedSlot1_101.current)
            end
            sharedSlot1_103.current(sharedSlot1_104.current, localSlot1_105)
            sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114 = { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }
            sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126 = { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }
            sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138 = { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }
            sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext8485 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext8485.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext8485.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext8485.cursor
        localSlot1_100 = getfenv().Toggles
        localSlot1_100 = localSlot1_100.NotificationColors
        sharedSlot1_101.current = localSlot1_100
        localSlot1_100 = localSlot1_100.OnChanged
        do
            sharedSlot1_102.current = (function(capturedCell15816_1)
                return function(localSlot366_1)
                    local localSlot366_2, localSlot366_3
                    localSlot366_2 = getfenv().Library
                    localSlot366_2 = localSlot366_2.NotificationStyle
                    localSlot366_3 = localSlot366_1
                    if not (not localSlot366_3) then
                      localSlot366_3 = capturedCell15816_1.current
                    end
                    if not (localSlot366_3) then
                      localSlot366_3 = nil
                    end
                    localSlot366_2.OverrideColor = localSlot366_3
                    return
                end
            end)(sharedSlot1_99)
        end
        localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_101.current = sharedSlot1_96.current
        localSlot1_100 = sharedSlot1_96.current.AddDependencyBox
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current)
        sharedSlot1_102.current = localSlot1_100
        sharedSlot1_101.current = localSlot1_100.SetupDependencies
        sharedSlot1_103.current = table.create(1)
        sharedSlot1_104.current = table.create(2)
        localSlot1_105 = getfenv().Toggles
        localSlot1_105 = localSlot1_105.NotificationColors
        localSlot1_106 = true
        sharedSlot1_104.current[1] = localSlot1_105
        sharedSlot1_104.current[2] = localSlot1_106
        sharedSlot1_103.current[1] = sharedSlot1_104.current
        sharedSlot1_101.current(sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_102.current = localSlot1_100
        sharedSlot1_101.current = localSlot1_100.AddButton
        sharedSlot1_103.current = {}
        sharedSlot1_103.current.Text = "copy colors"
        sharedSlot1_103.current.Tooltip = "copys the colors from your current theme"
        sharedSlot1_103.current.DoubleClick = true
        do
            sharedSlot1_104.current = function(...)
                local localSlot168_1, localSlot168_2, localSlot168_3
                localSlot168_1 = getfenv().Options
                localSlot168_1 = localSlot168_1.NotificationColorsMain
                localSlot168_2 = localSlot168_1
                localSlot168_1 = localSlot168_1.SetValueRGB
                localSlot168_3 = getfenv().Library
                localSlot168_3 = localSlot168_3.MainColor
                localSlot168_1(localSlot168_2, localSlot168_3)
                localSlot168_1 = getfenv().Options
                localSlot168_1 = localSlot168_1.NotificationColorsAccent
                localSlot168_2 = localSlot168_1
                localSlot168_1 = localSlot168_1.SetValueRGB
                localSlot168_3 = getfenv().Library
                localSlot168_3 = localSlot168_3.AccentColor
                localSlot168_1(localSlot168_2, localSlot168_3)
                localSlot168_1 = getfenv().Options
                localSlot168_1 = localSlot168_1.NotificationColorsOutline
                localSlot168_2 = localSlot168_1
                localSlot168_1 = localSlot168_1.SetValueRGB
                localSlot168_3 = getfenv().Library
                localSlot168_3 = localSlot168_3.OutlineColor
                localSlot168_1(localSlot168_2, localSlot168_3)
                localSlot168_1 = getfenv().Options
                localSlot168_1 = localSlot168_1.NotificationColorsFont
                localSlot168_2 = localSlot168_1
                localSlot168_1 = localSlot168_1.SetValueRGB
                localSlot168_3 = getfenv().Library
                localSlot168_3 = localSlot168_3.FontColor
                localSlot168_1(localSlot168_2, localSlot168_3)
                return
            end
        end
        sharedSlot1_103.current.Func = sharedSlot1_104.current
        sharedSlot1_101.current(sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111 = { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }
        sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123 = { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }
        sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135 = { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }
        sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_99.current = "NotificationPositionX"
        localSlot1_100 = {}
        localSlot1_100.Text = "Position X"
        localSlot1_100.Default = 50
        localSlot1_100.Min = 0
        localSlot1_100.Max = 100
        localSlot1_100.Suffix = "%"
        localSlot1_100.Rounding = 0
        localSlot1_100.Compact = true
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.AddSlider
        sharedSlot1_99.current = "NotificationPositionY"
        localSlot1_100 = {}
        localSlot1_100.Text = "Position Y"
        localSlot1_100.Default = 60
        localSlot1_100.Min = 0
        localSlot1_100.Max = 100
        localSlot1_100.Suffix = "%"
        localSlot1_100.Rounding = 0
        localSlot1_100.Compact = true
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_99.current = "NotificationTransparency"
        localSlot1_100 = {}
        localSlot1_100.Text = "Transparency"
        localSlot1_100[("Default")] = (25)
        localSlot1_100.Min = 0
        localSlot1_100.Max = 100
        localSlot1_100.Suffix = "%"
        localSlot1_100.Rounding = 0
        localSlot1_100.Compact = true
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        do
            sharedSlot1_99.current = function(localSlot101_1)
                local localSlot101_2
                localSlot101_2 = localSlot101_1 / 100
                localSlot101_1 = 1 - localSlot101_2
                localSlot101_2 = getfenv().Library
                localSlot101_2 = localSlot101_2.NotificationStyle
                localSlot101_2.Transparency = localSlot101_1
                return
            end
        end
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = "X"
        sharedSlot1_99.current = "Y"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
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
            localSlot1_100 = getfenv().Options
            sharedSlot1_101.current = "NotificationPosition" .. sharedSlot1_99.current
            localSlot1_100 = localSlot1_100[sharedSlot1_101.current]
            sharedSlot1_101.current = localSlot1_100
            localSlot1_100 = localSlot1_100.OnChanged
            do
                sharedSlot1_102.current = (function(capturedValue6507_1)
                    return function(...)
                        local localSlot187_1, localSlot187_2, localSlot187_3, localSlot187_4, localSlot187_5
                        localSlot187_1 = getfenv().UDim2
                        localSlot187_1 = localSlot187_1.new
                        localSlot187_2 = getfenv().Options
                        localSlot187_2 = localSlot187_2.NotificationPositionX
                        localSlot187_2 = localSlot187_2.Value
                        localSlot187_2 = localSlot187_2 / 100
                        localSlot187_3 = 0
                        localSlot187_4 = getfenv().Options
                        localSlot187_4 = localSlot187_4.NotificationPositionY
                        localSlot187_4 = localSlot187_4.Value
                        localSlot187_4 = localSlot187_4 / 100
                        localSlot187_5 = 39
                        localSlot187_1 = localSlot187_1(localSlot187_2, localSlot187_3, localSlot187_4, localSlot187_5)
                        capturedValue6507_1.Position = localSlot187_1
                        return
                    end
                end)(sharedSlot1_95.current)
            end
            localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext19134 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext19134.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext19134.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext19134.cursor
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "NotificationAnchorStyle"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(3)
        sharedSlot1_102.current = "Left"
        sharedSlot1_103.current = "Right"
        sharedSlot1_104.current = "Center"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        sharedSlot1_101.current[3] = sharedSlot1_104.current
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 3
        localSlot1_100.Multi = false
        localSlot1_100.Text = "Alignment"
        localSlot1_100.Tooltip = "how the text is positioned"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        do
            sharedSlot1_99.current = (function(capturedValue2033_1)
                return function(localSlot87_1)
                    local localSlot87_2, localSlot87_3, localSlot87_4
                    localSlot87_2 = getfenv().Library
                    localSlot87_2 = localSlot87_2.NotificationArea
                    localSlot87_2 = localSlot87_2.UIListLayout
                    localSlot87_3 = getfenv().Enum
                    localSlot87_3 = localSlot87_3.HorizontalAlignment
                    localSlot87_3 = localSlot87_3[localSlot87_1]
                    localSlot87_2.HorizontalAlignment = localSlot87_3
                    if localSlot87_1 ~= "Center" then
                      if localSlot87_1 ~= "Left" then
                        if not (localSlot87_1 ~= "Right") then
                          localSlot87_2 = getfenv().Vector2
                          localSlot87_2 = localSlot87_2.new
                          localSlot87_3 = 1
                          localSlot87_4 = 0
                          localSlot87_2 = localSlot87_2(localSlot87_3, localSlot87_4)
                          capturedValue2033_1.AnchorPoint = localSlot87_2
                        end
                      else
                        localSlot87_2 = getfenv().Vector2
                        localSlot87_2 = localSlot87_2.new
                        localSlot87_3 = 0
                        localSlot87_4 = 0
                        localSlot87_2 = localSlot87_2(localSlot87_3, localSlot87_4)
                        capturedValue2033_1.AnchorPoint = localSlot87_2
                      end
                    else
                      localSlot87_2 = getfenv().Vector2
                      localSlot87_2 = localSlot87_2.new
                      localSlot87_3 = 0.5
                      localSlot87_4 = 0
                      localSlot87_2 = localSlot87_2(localSlot87_3, localSlot87_4)
                      capturedValue2033_1.AnchorPoint = localSlot87_2
                    end
                    return
                end
            end)(sharedSlot1_95.current)
        end
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "NotificationBarStyle"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(4)
        sharedSlot1_102.current = "Left"
        sharedSlot1_103.current = "Right"
        sharedSlot1_104.current = "Top"
        localSlot1_105 = "Bottom"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        sharedSlot1_101.current[3] = sharedSlot1_104.current
        sharedSlot1_101.current[4] = localSlot1_105
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 4
        localSlot1_100.Multi = false
        localSlot1_100.Text = "Bar Side"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        do
            sharedSlot1_99.current = function(localSlot98_1)
                local localSlot98_2
                localSlot98_2 = getfenv().Library
                localSlot98_2 = localSlot98_2.NotificationStyle
                localSlot98_2.BarSide = localSlot98_1
                return
            end
        end
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "NotificationStyleSortOrder"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(2)
        sharedSlot1_102.current = "Text Length"
        sharedSlot1_103.current = "Default"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 2
        localSlot1_100.Multi = false
        localSlot1_100.Text = "Sort Order"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.OnChanged
        do
            sharedSlot1_99.current = (function(capturedValue3522_1)
                return function(localSlot115_1)
                    local localSlot115_2, localSlot115_3, localSlot115_4
                    localSlot115_2 = capturedValue3522_1.UIListLayout
                    localSlot115_3 = getfenv().Enum
                    localSlot115_3 = localSlot115_3.SortOrder
                    localSlot115_4 = localSlot115_1 == "Text Length"
                    if not (not localSlot115_4) then
                      localSlot115_4 = "Name"
                    end
                    if not (localSlot115_4) then
                      localSlot115_4 = "LayoutOrder"
                    end
                    localSlot115_3 = localSlot115_3[localSlot115_4]
                    localSlot115_2.SortOrder = localSlot115_3
                    return
                end
            end)(sharedSlot1_94.current)
        end
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = 0.5
        sharedSlot1_98.current = 1073741824
        localSlot1_100 = sharedSlot1_96.current
        sharedSlot1_99.current = sharedSlot1_96.current.AddButton
        sharedSlot1_101.current = "Send Notification"
        do
            sharedSlot1_102.current = (function(capturedCell1, capturedValue1, capturedValue2)
                return function(...)
                    local localSlot293_1, localSlot293_2, localSlot293_3, localSlot293_4
                    localSlot293_1 = capturedValue1
                    localSlot293_2 = capturedCell1.current
                    localSlot293_3 = capturedValue2
                    localSlot293_2 = localSlot293_2 % localSlot293_3
                    localSlot293_3 = 0.5
                    localSlot293_1 = localSlot293_1(localSlot293_2, localSlot293_3)
                    localSlot293_1 = localSlot293_1 * 2
                    capturedCell1.current = localSlot293_1
                    localSlot293_1 = getfenv().Library
                    localSlot293_2 = localSlot293_1
                    localSlot293_1 = localSlot293_1.Notify
                    localSlot293_3 = capturedCell1.current
                    localSlot293_3 = localSlot293_3 .. ")"
                    localSlot293_3 = "test notification (" .. localSlot293_3
                    localSlot293_4 = 3
                    localSlot293_1(localSlot293_2, localSlot293_3, localSlot293_4)
                    return
                end
            end)(sharedSlot1_97, sharedSlot1_66.current, sharedSlot1_98.current)
        end
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110 = { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }
        sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122 = { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }
        sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134 = { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }
        sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        sharedSlot1_92.current = getfenv().Library
        sharedSlot1_92.current.KeypickerListMode = "Toggled"
        sharedSlot1_92.current = getfenv().Library
        sharedSlot1_92.current = sharedSlot1_92.current.KeybindFrame
        sharedSlot1_92.current.Visible = false
        sharedSlot1_92.current = getfenv().Library
        sharedSlot1_93.current = getfenv().Options
        sharedSlot1_93.current = sharedSlot1_93.current.MenuKeybind
        sharedSlot1_92.current.ToggleKeybind = sharedSlot1_93.current
        sharedSlot1_92.current = getfenv().ThemeManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.SetLibrary
        sharedSlot1_94.current = getfenv().Library
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = getfenv().SaveManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.SetLibrary
        sharedSlot1_94.current = getfenv().Library
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = getfenv().SaveManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.IgnoreThemeSettings
        sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_92.current = getfenv().ThemeManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.SetFolder
        sharedSlot1_94.current = "unnamed/themes"
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = getfenv().SaveManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.SetFolder
        sharedSlot1_94.current = "unnamed/rivals"
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = getfenv().SaveManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.BuildConfigSection
        sharedSlot1_94.current = sharedSlot1_90.current.settings
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = getfenv().ThemeManager
        sharedSlot1_92.current = sharedSlot1_92.current.BuiltInThemes
        sharedSlot1_93.current = table.create(2)
        sharedSlot1_94.current = 1
        sharedSlot1_95.current = {}
        sharedSlot1_95.current.BackgroundColor = "141414"
        sharedSlot1_95.current.MainColor = "181818"
        sharedSlot1_95.current.AccentColor = "ffffff"
        sharedSlot1_95.current.OutlineColor = "1f1f1f"
        sharedSlot1_95.current.FontColor = "ffffff"
        sharedSlot1_93.current[1] = sharedSlot1_94.current
        sharedSlot1_93.current[2] = sharedSlot1_95.current
        sharedSlot1_92.current.Default = sharedSlot1_93.current
        sharedSlot1_92.current = getfenv().ThemeManager
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.ApplyToTab
        sharedSlot1_94.current = sharedSlot1_90.current.settings
        sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_92.current = nil
        sharedSlot1_93.current = {}
        do
            sharedSlot1_94.current = (function(factoryCapture11082OpenCell1)
                return function()