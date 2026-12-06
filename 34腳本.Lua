        sharedSlot1_95.current.max = 24
        sharedSlot1_95.current.rounding = 1
        sharedSlot1_95.current.suffix = "h"
        sharedSlot1_94.current.ClockTime = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_90.current.world
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddLeftGroupbox
        sharedSlot1_97.current = "lighting"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = getfenv().pairs
        sharedSlot1_97.current = sharedSlot1_93.current
        sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current = sharedSlot1_96.current(sharedSlot1_97.current)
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
            sharedSlot1_99.current = sharedSlot1_92.current[sharedSlot1_98.current]
            localSlot1_100 = getfenv().typeof
            sharedSlot1_101.current = sharedSlot1_99.current
            localSlot1_100 = localSlot1_100(sharedSlot1_101.current)
            sharedSlot1_101.current = false
            sharedSlot1_102.current = false
            sharedSlot1_103.current = sharedSlot1_99.current
            do
                sharedSlot1_104.current = (function(capturedCell1, capturedCell2, capturedValue1, capturedValue2, capturedCell3, capturedCell4)
                    return function(...)
                        local localSlot313_1, localSlot313_2
                        capturedCell1.current = true
                        localSlot313_1 = capturedCell2.current
                        if not localSlot313_1 then
                          localSlot313_1 = capturedValue2
                          localSlot313_2 = capturedCell4.current
                          capturedValue1[localSlot313_1] = localSlot313_2
                        else
                          localSlot313_1 = capturedValue2
                          localSlot313_2 = capturedCell3.current
                          capturedValue1[localSlot313_1] = localSlot313_2
                        end
                        capturedCell1.current = false
                        return
                    end
                end)(sharedSlot1_101, sharedSlot1_102, sharedSlot1_92.current, sharedSlot1_98.current, sharedSlot1_103, sharedSlot1_99)
            end
            if localSlot1_100 ~= "Color3" then
              if localSlot1_100 ~= "number" then
                if not (localSlot1_100 ~= "boolean") then
                  localSlot1_106 = sharedSlot1_95.current
                  localSlot1_105 = sharedSlot1_95.current.AddToggle
                  sharedSlot1_107.current = "lighting_bool_" .. sharedSlot1_98.current
                  sharedSlot1_108.current = {}
                  sharedSlot1_108.current.Default = sharedSlot1_99.current
                  sharedSlot1_108.current.Text = sharedSlot1_98.current
                  localSlot1_105(localSlot1_106, sharedSlot1_107.current, sharedSlot1_108.current)
                  localSlot1_105 = getfenv().Toggles
                  localSlot1_106 = "lighting_bool_" .. sharedSlot1_98.current
                  localSlot1_105 = localSlot1_105[localSlot1_106]
                  localSlot1_106 = localSlot1_105
                  localSlot1_105 = localSlot1_105.OnChanged
                  do
                      sharedSlot1_107.current = (function(capturedCell1, capturedCell2, capturedValue1)
                          return function(localSlot411_1)
                              local localSlot411_2
                              capturedCell1.current = localSlot411_1
                              capturedCell2.current = localSlot411_1
                              localSlot411_2 = capturedValue1
                              localSlot411_2()
                              return
                          end
                      end)(sharedSlot1_102, sharedSlot1_103, sharedSlot1_104.current)
                  end
                  localSlot1_105(localSlot1_106, sharedSlot1_107.current)
                end
              else
                localSlot1_105 = sharedSlot1_94.current[sharedSlot1_98.current]
                sharedSlot1_107.current = sharedSlot1_95.current
                localSlot1_106 = sharedSlot1_95.current.AddToggle
                sharedSlot1_108.current = "lighting_toggle_" .. sharedSlot1_98.current
                sharedSlot1_109.current = {}
                sharedSlot1_109.current.Text = sharedSlot1_98.current
                sharedSlot1_109.current.Default = false
                localSlot1_106 = localSlot1_106(sharedSlot1_107.current, sharedSlot1_108.current, sharedSlot1_109.current)
                sharedSlot1_108.current = sharedSlot1_95.current
                sharedSlot1_107.current = sharedSlot1_95.current.AddDependencyBox
                sharedSlot1_107.current = sharedSlot1_107.current(sharedSlot1_108.current)
                sharedSlot1_109.current = sharedSlot1_107.current
                sharedSlot1_108.current = sharedSlot1_107.current.SetupDependencies
                sharedSlot1_110.current = table.create(1)
                sharedSlot1_111.current = table.create(2)
                sharedSlot1_112.current = localSlot1_106
                sharedSlot1_113.current = true
                sharedSlot1_111.current[1] = sharedSlot1_112.current
                sharedSlot1_111.current[2] = sharedSlot1_113.current
                sharedSlot1_110.current[1] = sharedSlot1_111.current
                sharedSlot1_108.current(sharedSlot1_109.current, sharedSlot1_110.current)
                sharedSlot1_109.current = sharedSlot1_107.current
                sharedSlot1_108.current = sharedSlot1_107.current.AddSlider
                sharedSlot1_110.current = "lighting_number_" .. sharedSlot1_98.current
                sharedSlot1_111.current = {}
                sharedSlot1_112.current = getfenv().string
                sharedSlot1_112.current = sharedSlot1_112.current.format
                sharedSlot1_113.current = localSlot1_105.rounding
                sharedSlot1_113.current = sharedSlot1_113.current .. "f"
                sharedSlot1_113.current = "%." .. sharedSlot1_113.current
                sharedSlot1_114.current = sharedSlot1_99.current
                sharedSlot1_112.current = sharedSlot1_112.current(sharedSlot1_113.current, sharedSlot1_114.current)
                sharedSlot1_111.current.Default = sharedSlot1_112.current
                sharedSlot1_112.current = localSlot1_105.min
                sharedSlot1_111.current.Min = sharedSlot1_112.current
                sharedSlot1_112.current = localSlot1_105.max
                sharedSlot1_111.current.Max = sharedSlot1_112.current
                sharedSlot1_112.current = localSlot1_105.rounding
                sharedSlot1_111.current.Rounding = sharedSlot1_112.current
                sharedSlot1_112.current = localSlot1_105.suffix
                sharedSlot1_111.current.Suffix = sharedSlot1_112.current
                sharedSlot1_111.current.Compact = true
                sharedSlot1_111.current[("Text")] = (sharedSlot1_98.current)
                sharedSlot1_108.current(sharedSlot1_109.current, sharedSlot1_110.current, sharedSlot1_111.current)
                sharedSlot1_108.current = getfenv().Toggles
                sharedSlot1_109.current = "lighting_toggle_" .. sharedSlot1_98.current
                sharedSlot1_108.current = sharedSlot1_108.current[sharedSlot1_109.current]
                sharedSlot1_109.current = sharedSlot1_108.current
                sharedSlot1_108.current = sharedSlot1_108.current.OnChanged
                do
                    sharedSlot1_110.current = (function(capturedCell1, capturedValue1)
                        return function(localSlot440_1)
                            local localSlot440_2
                            capturedCell1.current = localSlot440_1
                            localSlot440_2 = capturedValue1
                            localSlot440_2()
                            return
                        end
                    end)(sharedSlot1_102, sharedSlot1_104.current)
                end
                sharedSlot1_108.current(sharedSlot1_109.current, sharedSlot1_110.current)
                sharedSlot1_108.current = getfenv().Options
                sharedSlot1_109.current = "lighting_number_" .. sharedSlot1_98.current
                sharedSlot1_108.current = sharedSlot1_108.current[sharedSlot1_109.current]
                sharedSlot1_109.current = sharedSlot1_108.current
                sharedSlot1_108.current = sharedSlot1_108.current.OnChanged
                do
                    sharedSlot1_110.current = (function(capturedCell1, capturedValue1)
                        return function(localSlot292_1)
                            local localSlot292_2
                            capturedCell1.current = localSlot292_1
                            localSlot292_2 = capturedValue1
                            localSlot292_2()
                            return
                        end
                    end)(sharedSlot1_103, sharedSlot1_104.current)
                end
                sharedSlot1_108.current(sharedSlot1_109.current, sharedSlot1_110.current)
              end
            else
              localSlot1_106 = sharedSlot1_95.current
              localSlot1_105 = sharedSlot1_95.current.AddToggle
              sharedSlot1_107.current = "lighting_toggle_" .. sharedSlot1_98.current
              sharedSlot1_108.current = {}
              sharedSlot1_108.current.Text = sharedSlot1_98.current
              sharedSlot1_108.current.Default = false
              localSlot1_105 = localSlot1_105(localSlot1_106, sharedSlot1_107.current, sharedSlot1_108.current)
              localSlot1_106 = localSlot1_105
              localSlot1_105 = localSlot1_105.AddColorPicker
              sharedSlot1_107.current = "lighting_color" .. sharedSlot1_98.current
              sharedSlot1_108.current = {}
              sharedSlot1_108.current.Default = sharedSlot1_99.current
              sharedSlot1_109.current = sharedSlot1_98.current .. " Color"
              sharedSlot1_108.current.Title = sharedSlot1_109.current
              localSlot1_105(localSlot1_106, sharedSlot1_107.current, sharedSlot1_108.current)
              localSlot1_105 = getfenv().Toggles
              localSlot1_106 = "lighting_toggle_" .. sharedSlot1_98.current
              localSlot1_105 = localSlot1_105[localSlot1_106]
              localSlot1_106 = localSlot1_105
              localSlot1_105 = localSlot1_105.OnChanged
              do
                  sharedSlot1_107.current = (function(capturedCell1, capturedValue1)
                      return function(localSlot108_1)
                          local localSlot108_2
                          capturedCell1.current = localSlot108_1
                          localSlot108_2 = capturedValue1
                          localSlot108_2()
                          return
                      end
                  end)(sharedSlot1_102, sharedSlot1_104.current)
              end
              localSlot1_105(localSlot1_106, sharedSlot1_107.current)
              localSlot1_105 = getfenv().Options
              localSlot1_106 = "lighting_color" .. sharedSlot1_98.current
              localSlot1_105 = localSlot1_105[localSlot1_106]
              localSlot1_106 = localSlot1_105
              localSlot1_105 = localSlot1_105.OnChanged
              do
                  sharedSlot1_107.current = (function(capturedCell1, capturedValue1)
                      return function(localSlot42_1)
                          local localSlot42_2
                          capturedCell1.current = localSlot42_1
                          localSlot42_2 = capturedValue1
                          localSlot42_2()
                          return
                      end
                  end)(sharedSlot1_103, sharedSlot1_104.current)
              end
              localSlot1_105(localSlot1_106, sharedSlot1_107.current)
            end
            localSlot1_106 = sharedSlot1_92.current
            localSlot1_105 = sharedSlot1_92.current.GetPropertyChangedSignal
            sharedSlot1_107.current = sharedSlot1_98.current
            localSlot1_105 = localSlot1_105(localSlot1_106, sharedSlot1_107.current)
            localSlot1_106 = localSlot1_105
            localSlot1_105 = trackRuntimeConnectMethod(localSlot1_105)
            do
                sharedSlot1_107.current = (function(capturedCell1, capturedCell2, capturedValue1, capturedValue2, capturedCell3, capturedValue3)
                    return function(...)
                        local localSlot407_1
                        localSlot407_1 = capturedCell1.current
                        if not localSlot407_1 then
                          localSlot407_1 = capturedValue2
                          localSlot407_1 = capturedValue1[localSlot407_1]
                          capturedCell2.current = localSlot407_1
                          localSlot407_1 = capturedCell3.current
                          if not (not localSlot407_1) then
                            localSlot407_1 = capturedValue3
                            localSlot407_1()
                          end
                          return
                        else
                          return
                        end
                    end
                end)(sharedSlot1_101, sharedSlot1_99, sharedSlot1_92.current, sharedSlot1_98.current, sharedSlot1_102, sharedSlot1_104.current)
            end
            localSlot1_105(localSlot1_106, sharedSlot1_107.current)
            sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110 = { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }
            sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122 = { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }
            sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134 = { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }
            sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext16641 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext16641.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext16641.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext16641.cursor
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        
        sharedSlot1_92.current = nil
        do
            sharedSlot1_93.current = (function(capturedCell1, capturedValue1)
                return function(...)
                    local localSlot382_1, localSlot382_2, localSlot382_3
                    localSlot382_1 = getfenv().pcall
                    localSlot382_2 = getfenv().task
                    localSlot382_2 = localSlot382_2.cancel
                    localSlot382_3 = capturedCell1.current
                    localSlot382_1(localSlot382_2, localSlot382_3)
                    localSlot382_1 = getfenv().task
                    localSlot382_1 = localSlot382_1.delay
                    localSlot382_2 = 0.004166666666666667
                    do
                        localSlot382_3 = function(...)
                            local localSlot713_1, localSlot713_2
                            localSlot713_1 = capturedValue1.events
                            localSlot713_1 = localSlot713_1.esp_color_changed
                            localSlot713_2 = localSlot713_1
                            localSlot713_1 = localSlot713_1.Fire
                            localSlot713_1(localSlot713_2)
                            return
                        end
                    end
                    localSlot382_1 = localSlot382_1(localSlot382_2, localSlot382_3)
                    capturedCell1.current = localSlot382_1
                    return
                end
            end)(sharedSlot1_92, localSlot1_77)
        end
        sharedSlot1_94.current = sharedSlot1_90.current.esp
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddLeftTabbox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddTab
        sharedSlot1_97.current = "options"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        do
            sharedSlot1_96.current = (function(capturedValue1, capturedValue2)
                return function(localSlot333_1, localSlot333_2, localSlot333_3)
                    local localSlot333_0, localSlot333_4, localSlot333_5, localSlot333_6, localSlot333_7, localSlot333_8, localSlot333_9, localSlot333_10
                    localSlot333_4 = capturedValue1
                    localSlot333_5 = localSlot333_4
                    localSlot333_4 = localSlot333_4.AddDependencyBox
                    localSlot333_4 = localSlot333_4(localSlot333_5)
                    localSlot333_6 = localSlot333_4
                    localSlot333_5 = localSlot333_4.SetupDependencies
                    localSlot333_7 = table.create(1)
                    localSlot333_8 = table.create(2)
                    localSlot333_9 = getfenv().Toggles
                    localSlot333_10 = "esp_" .. localSlot333_1
                    localSlot333_9 = localSlot333_9[localSlot333_10]
                    localSlot333_10 = true
                    localSlot333_8[1] = localSlot333_9
                    localSlot333_8[2] = localSlot333_10
                    localSlot333_7[1] = localSlot333_8
                    localSlot333_5(localSlot333_6, localSlot333_7)
                    localSlot333_5 = capturedValue2
                    if not (not localSlot333_3) then
                      localSlot333_5 = localSlot333_0
                    end
                    if not (not localSlot333_2) then
                      localSlot333_7 = localSlot333_4
                      localSlot333_6 = localSlot333_4.AddToggle
                      localSlot333_8 = localSlot333_1 .. "_moving"
                      localSlot333_8 = "esp_" .. localSlot333_8
                      localSlot333_9 = {}
                      localSlot333_9.Text = "moving rotation"
                      localSlot333_9.Default = false
                      localSlot333_9.Callback = localSlot333_5
                      localSlot333_6(localSlot333_7, localSlot333_8, localSlot333_9)
                    end
                    localSlot333_7 = localSlot333_4
                    localSlot333_6 = localSlot333_4.AddSlider
                    localSlot333_8 = localSlot333_1 .. "_rotation"
                    localSlot333_8 = "esp_" .. localSlot333_8
                    localSlot333_9 = {}
                    localSlot333_9.Text = "rotation"
                    localSlot333_9.Default = 0
                    localSlot333_9.Increment = 5
                    localSlot333_9.Min = 0
                    localSlot333_9.Max = 360
                    localSlot333_9.Suffix = "°"
                    localSlot333_9.Rounding = 0
                    localSlot333_9.Compact = true
                    localSlot333_9.Callback = localSlot333_5
                    localSlot333_6 = localSlot333_6(localSlot333_7, localSlot333_8, localSlot333_9)
                    if not (not localSlot333_2) then
                      localSlot333_8 = localSlot333_6
                      localSlot333_7 = localSlot333_6.AddSlider
                      localSlot333_9 = localSlot333_1 .. "_rotation_speed"
                      localSlot333_9 = "esp_" .. localSlot333_9
                      localSlot333_10 = {}
                      localSlot333_10.Text = "speed"
                      localSlot333_10.Tooltip = "only if moving rotation is on"
                      localSlot333_10.Default = 0.1
                      localSlot333_10.Min = 0.1
                      localSlot333_10.Max = 5
                      localSlot333_10.Suffix = "rps"
                      localSlot333_10.Rounding = 1
                      localSlot333_10.Compact = true
                      localSlot333_7(localSlot333_8, localSlot333_9, localSlot333_10)
                    end
                    localSlot333_7 = localSlot333_4
                    return localSlot333_7
                end
            end)(sharedSlot1_95.current, sharedSlot1_93.current)
        end
        do
            sharedSlot1_97.current = (function(capturedValue1, capturedValue2)
                return function(localSlot334_1, localSlot334_2, localSlot334_3, localSlot334_4, localSlot334_5)
                    local localSlot334_6, localSlot334_7, localSlot334_8, localSlot334_9, localSlot334_10, localSlot334_11, localSlot334_12, localSlot334_13, localSlot334_14, localSlot334_15, localSlot334_16, localSlot334_17, localSlot334_18
                    local controlFlow334_nestedLoopContexts = {}
                    local controlFlow334_loopStep, controlFlow334_loopLimit, controlFlow334_loopCursor, controlFlow334_iteratorValue1, controlFlow334_iteratorValue2, controlFlow334_iteratorValue3
                    localSlot334_6 = capturedValue1
                    localSlot334_7 = localSlot334_6
                    localSlot334_6 = localSlot334_6.AddToggle
                    localSlot334_8 = "esp_" .. localSlot334_1
                    localSlot334_9 = {}
                    localSlot334_9.Text = localSlot334_1
                    localSlot334_9.Tooltip = localSlot334_4
                    localSlot334_9.Default = false
                    localSlot334_6 = localSlot334_6(localSlot334_7, localSlot334_8, localSlot334_9)
                    localSlot334_7 = 1
                    localSlot334_8 = localSlot334_2
                    localSlot334_9 = 1
                    controlFlow334_nestedLoopContexts[#controlFlow334_nestedLoopContexts + 1] = { step = controlFlow334_loopStep, limit = controlFlow334_loopLimit, cursor = controlFlow334_loopCursor }
                    controlFlow334_loopStep = localSlot334_9 + 0
                    controlFlow334_loopLimit = localSlot334_8 + 0
                    controlFlow334_loopCursor = localSlot334_7 - controlFlow334_loopStep
                    while true do
                      controlFlow334_loopCursor += controlFlow334_loopStep
                      if controlFlow334_loopStep <= 0 and controlFlow334_loopCursor >= controlFlow334_loopLimit or controlFlow334_loopCursor <= controlFlow334_loopLimit then
                        localSlot334_10 = controlFlow334_loopCursor
                        localSlot334_12 = localSlot334_6
                        localSlot334_11 = localSlot334_6.AddColorPicker
                        localSlot334_13 = "_color" .. localSlot334_10
                        localSlot334_13 = localSlot334_1 .. localSlot334_13
                        localSlot334_13 = "esp_" .. localSlot334_13
                        localSlot334_14 = {}
                        localSlot334_15 = getfenv().Color3
                        localSlot334_15 = localSlot334_15.new
                        localSlot334_16 = 1
                        localSlot334_17 = 1
                        localSlot334_18 = 1
                        localSlot334_15 = localSlot334_15(localSlot334_16, localSlot334_17, localSlot334_18)
                        localSlot334_14.Default = localSlot334_15
                        localSlot334_14.Transparency = localSlot334_3
                        localSlot334_15 = localSlot334_10 .. " customization"
                        localSlot334_15 = " color " .. localSlot334_15
                        localSlot334_15 = localSlot334_1 .. localSlot334_15
                        localSlot334_14.Title = localSlot334_15
                        localSlot334_15 = capturedValue2
                        localSlot334_14.Callback = localSlot334_15
                        localSlot334_11(localSlot334_12, localSlot334_13, localSlot334_14)
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow334_priorLoopContext88 = standardTable.remove(controlFlow334_nestedLoopContexts)
                    controlFlow334_loopStep = controlFlow334_priorLoopContext88.step
                    controlFlow334_loopLimit = controlFlow334_priorLoopContext88.limit
                    controlFlow334_loopCursor = controlFlow334_priorLoopContext88.cursor
                    localSlot334_7 = localSlot334_6
                    return localSlot334_7
                end
            end)(sharedSlot1_95.current, sharedSlot1_93.current)
        end
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "box"
        localSlot1_100 = 3
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_99.current = "box"
        localSlot1_100 = true
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "fill"
        localSlot1_100 = 3
        sharedSlot1_101.current = 0.5
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_99.current = "fill"
        localSlot1_100 = true
        sharedSlot1_101.current = true
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.AddDropdown
        localSlot1_100 = "esp_fill_image"
        sharedSlot1_101.current = {}
        sharedSlot1_102.current = table.create(1)
        sharedSlot1_103.current = "default"
        sharedSlot1_102.current[1] = sharedSlot1_103.current
        sharedSlot1_101.current.Values = sharedSlot1_102.current
        sharedSlot1_101.current.Default = 1
        sharedSlot1_101.current.Multi = false
        sharedSlot1_101.current.Text = "fill image"
        sharedSlot1_101.current.Callback = sharedSlot1_93.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "skeleton"
        localSlot1_100 = 3
        sharedSlot1_101.current = nil
        sharedSlot1_102.current = "heavy on performance with alot of players"
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_98.current = sharedSlot1_95.current.AddDependencyBox
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.SetupDependencies
        sharedSlot1_101.current = table.create(1)
        sharedSlot1_102.current = table.create(2)
        sharedSlot1_103.current = getfenv().Toggles
        sharedSlot1_103.current = sharedSlot1_103.current.esp_skeleton
        sharedSlot1_104.current = true
        sharedSlot1_102.current[1] = sharedSlot1_103.current
        sharedSlot1_102.current[2] = sharedSlot1_104.current
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddToggle
        sharedSlot1_101.current = "esp_skeleton_outline"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "outline"
        sharedSlot1_102.current.Tooltip = "enables skeleton outline"
        sharedSlot1_102.current.Default = false
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddSlider
        sharedSlot1_101.current = "esp_skeleton_thickness"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "thickness"
        sharedSlot1_102.current.Default = 1
        sharedSlot1_102.current.Min = 1
        sharedSlot1_102.current.Max = 3
        sharedSlot1_102.current.Suffix = "px"
        sharedSlot1_102.current.Rounding = 0
        sharedSlot1_102.current.Tooltip = "skeleton thickness"
        sharedSlot1_102.current.Compact = true
        sharedSlot1_102.current.Callback = sharedSlot1_93.current
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "name"
        localSlot1_100 = 3
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_99.current = "name"
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current)
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.AddDropdown
        localSlot1_100 = "esp_name_font"
        sharedSlot1_101.current = {}
        do
            sharedSlot1_102.current = (function(capturedValue11650_1)
                return function(...)
                    local localSlot288_1, localSlot288_2, localSlot288_3, localSlot288_4, localSlot288_5
                    localSlot288_1 = getfenv().table
                    localSlot288_1 = localSlot288_1.clone
                    localSlot288_2 = capturedValue11650_1.fonts
                    localSlot288_2 = localSlot288_2.list
                    localSlot288_1 = localSlot288_1(localSlot288_2)
                    localSlot288_2 = getfenv().table
                    localSlot288_2 = localSlot288_2.insert
                    localSlot288_3 = localSlot288_1
                    localSlot288_4 = 1
                    localSlot288_5 = "default"
                    localSlot288_2(localSlot288_3, localSlot288_4, localSlot288_5)
                    localSlot288_2 = localSlot288_1
                    return localSlot288_2
                end
            end)(localSlot1_77)
        end
        sharedSlot1_102.current = sharedSlot1_102.current()
        sharedSlot1_101.current.Values = sharedSlot1_102.current
        sharedSlot1_101.current.Default = 1
        sharedSlot1_101.current.Multi = false
        sharedSlot1_101.current.Text = "font override"
        sharedSlot1_101.current.Callback = sharedSlot1_93.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "weapon"
        localSlot1_100 = 3
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_99.current = "weapon"
        sharedSlot1_98.current(sharedSlot1_99.current)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_99.current = "distance"
        localSlot1_100 = 3
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_99.current = "distance"
        sharedSlot1_98.current(sharedSlot1_99.current)
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_98.current = sharedSlot1_95.current.AddToggle
        localSlot1_100 = "esp_healthbar"
        sharedSlot1_101.current = {}
        sharedSlot1_101.current.Text = "healthbar"
        sharedSlot1_101.current.Default = false
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.AddColorPicker
        localSlot1_100 = "esp_healthbar_color_start"
        sharedSlot1_101.current = {}
        sharedSlot1_102.current = getfenv().Color3
        sharedSlot1_102.current = sharedSlot1_102.current.new
        sharedSlot1_103.current = 0
        sharedSlot1_104.current = 1
        localSlot1_105 = 0
        sharedSlot1_102.current = sharedSlot1_102.current(sharedSlot1_103.current, sharedSlot1_104.current, localSlot1_105)
        sharedSlot1_101.current.Default = sharedSlot1_102.current
        sharedSlot1_101.current.Title = "healthbar start"
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.AddColorPicker
        localSlot1_100 = "esp_healthbar_color_middle"
        sharedSlot1_101.current = {}
        sharedSlot1_102.current = getfenv().Color3
        sharedSlot1_102.current = sharedSlot1_102.current.new
        sharedSlot1_103.current = 1
        sharedSlot1_104.current = 1
        localSlot1_105 = 0
        sharedSlot1_102.current = sharedSlot1_102.current(sharedSlot1_103.current, sharedSlot1_104.current, localSlot1_105)
        sharedSlot1_101.current.Default = sharedSlot1_102.current
        sharedSlot1_101.current.Title = "healthbar middle"
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.AddColorPicker
        localSlot1_100 = "esp_healthbar_color_end"
        sharedSlot1_101.current = {}
        sharedSlot1_102.current = getfenv().Color3
        sharedSlot1_102.current = sharedSlot1_102.current.new
        sharedSlot1_103.current = 1
        sharedSlot1_104.current = 0
        localSlot1_105 = 0
        sharedSlot1_102.current = sharedSlot1_102.current(sharedSlot1_103.current, sharedSlot1_104.current, localSlot1_105)
        sharedSlot1_101.current.Default = sharedSlot1_102.current
        sharedSlot1_101.current.Title = "healthbar end"
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_98.current = sharedSlot1_95.current
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddToggle
        sharedSlot1_101.current = "esp_healthbar_resize"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "resize outline"
        sharedSlot1_102.current.Default = true
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddToggle
        sharedSlot1_101.current = "esp_healthbar_moving"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "moving healthbar"
        sharedSlot1_102.current.Default = false
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddDropdown
        sharedSlot1_101.current = "esp_healthbar_type"
        sharedSlot1_102.current = {}
        sharedSlot1_103.current = table.create(3)
        sharedSlot1_104.current = "solid color"
        localSlot1_105 = "gradient"
        localSlot1_106 = "rainbow"
        sharedSlot1_103.current[1] = sharedSlot1_104.current
        sharedSlot1_103.current[2] = localSlot1_105
        sharedSlot1_103.current[3] = localSlot1_106
        sharedSlot1_102.current.Values = sharedSlot1_103.current
        sharedSlot1_102.current.Default = 2
        sharedSlot1_102.current.Multi = false
        sharedSlot1_102.current.Text = "healthbar type"
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddSlider
        sharedSlot1_101.current = "esp_healthbar_slices"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "slices"
        sharedSlot1_102.current.Default = 1
        sharedSlot1_102.current.Min = 1
        sharedSlot1_102.current.Max = 6
        sharedSlot1_102.current.Suffix = ""
        sharedSlot1_102.current.Rounding = 0
        sharedSlot1_102.current.Compact = true
        sharedSlot1_99.current = sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_99.current
        sharedSlot1_99.current = sharedSlot1_99.current.AddSlider
        sharedSlot1_101.current = "esp_healthbar_speed"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "speed"
        sharedSlot1_102.current.Default = 1
        sharedSlot1_102.current.Min = 0
        sharedSlot1_102.current.Max = 5
        sharedSlot1_102.current.Suffix = ""
        sharedSlot1_102.current.Rounding = 1
        sharedSlot1_102.current.Compact = true
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        localSlot1_100 = sharedSlot1_98.current
        sharedSlot1_99.current = sharedSlot1_98.current.AddSlider
        sharedSlot1_101.current = "esp_healthbar_health_lerp"
        sharedSlot1_102.current = {}
        sharedSlot1_102.current.Text = "health lerp"
        sharedSlot1_102.current.Default = 0.05
        sharedSlot1_102.current.Min = 0.01
        sharedSlot1_102.current.Max = 1
        sharedSlot1_102.current.Suffix = ""
        sharedSlot1_102.current.Rounding = 2
        sharedSlot1_102.current.Compact = true
        sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current)
        sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109 = { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }
        sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121 = { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }
        sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133 = { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }
        sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddTab
        sharedSlot1_97.current = "flags"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        do
            sharedSlot1_96.current = (function(capturedValue5482_1)
                return function(localSlot171_1, localSlot171_2)
                    local localSlot171_3, localSlot171_4, localSlot171_5, localSlot171_6, localSlot171_7, localSlot171_8, localSlot171_9, localSlot171_10, localSlot171_11, localSlot171_12, localSlot171_13, localSlot171_14, localSlot171_15, localSlot171_16
                    local controlFlow171_nestedLoopContexts = {}
                    local controlFlow171_loopStep, controlFlow171_loopLimit, controlFlow171_loopCursor, controlFlow171_iteratorValue1, controlFlow171_iteratorValue2, controlFlow171_iteratorValue3
                    localSlot171_4 = localSlot171_1
                    localSlot171_3 = localSlot171_1.gsub
                    localSlot171_5 = " "
                    localSlot171_6 = "_"
                    localSlot171_3 = localSlot171_3(localSlot171_4, localSlot171_5, localSlot171_6)
                    localSlot171_4 = capturedValue5482_1
                    localSlot171_5 = localSlot171_4
                    localSlot171_4 = localSlot171_4.AddToggle
                    localSlot171_6 = "esp_flag_" .. localSlot171_3
                    localSlot171_7 = {}
                    localSlot171_7.Text = localSlot171_1
                    localSlot171_8 = getfenv().tooltip
                    localSlot171_7.Tooltip = localSlot171_8
                    localSlot171_7.Default = false
                    localSlot171_4 = localSlot171_4(localSlot171_5, localSlot171_6, localSlot171_7)
                    localSlot171_5 = 1
                    localSlot171_6 = localSlot171_2
                    localSlot171_7 = 1
                    controlFlow171_nestedLoopContexts[#controlFlow171_nestedLoopContexts + 1] = { step = controlFlow171_loopStep, limit = controlFlow171_loopLimit, cursor = controlFlow171_loopCursor }
                    controlFlow171_loopStep = localSlot171_7 + 0
                    controlFlow171_loopLimit = localSlot171_6 + 0
                    controlFlow171_loopCursor = localSlot171_5 - controlFlow171_loopStep
                    while true do
                      controlFlow171_loopCursor += controlFlow171_loopStep
                      if controlFlow171_loopStep <= 0 and controlFlow171_loopCursor >= controlFlow171_loopLimit or controlFlow171_loopCursor <= controlFlow171_loopLimit then
                        localSlot171_8 = controlFlow171_loopCursor
                        localSlot171_10 = localSlot171_4
                        localSlot171_9 = localSlot171_4.AddColorPicker
                        localSlot171_11 = "_color" .. localSlot171_8
                        localSlot171_11 = localSlot171_3 .. localSlot171_11
                        localSlot171_11 = "esp_flag_" .. localSlot171_11
                        localSlot171_12 = {}
                        localSlot171_13 = getfenv().Color3
                        localSlot171_13 = localSlot171_13.new
                        localSlot171_14 = 1
                        localSlot171_15 = 1
                        localSlot171_16 = 1
                        localSlot171_13 = localSlot171_13(localSlot171_14, localSlot171_15, localSlot171_16)
                        localSlot171_12.Default = localSlot171_13
                        localSlot171_13 = getfenv().transparency
                        localSlot171_12.Transparency = localSlot171_13
                        localSlot171_13 = " color " .. localSlot171_8
                        localSlot171_13 = localSlot171_1 .. localSlot171_13
                        localSlot171_12.Title = localSlot171_13
                        localSlot171_9(localSlot171_10, localSlot171_11, localSlot171_12)
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow171_priorLoopContext60 = standardTable.remove(controlFlow171_nestedLoopContexts)
                    controlFlow171_loopStep = controlFlow171_priorLoopContext60.step
                    controlFlow171_loopLimit = controlFlow171_priorLoopContext60.limit
                    controlFlow171_loopCursor = controlFlow171_priorLoopContext60.cursor
                    localSlot171_5 = localSlot171_4
                    return localSlot171_5
                end
            end)(sharedSlot1_95.current)
        end
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_98.current = "staring text"
        sharedSlot1_99.current = 1
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_98.current = "health text"
        sharedSlot1_99.current = 2
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_99.current = "esp_flag_font"
        localSlot1_100 = {}
        sharedSlot1_101.current = localSlot1_77.fonts
        sharedSlot1_101.current = sharedSlot1_101.current.list
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = "smallest pixel"
        localSlot1_100.Multi = false
        localSlot1_100.Text = "font"
        localSlot1_100.Callback = sharedSlot1_93.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_99.current = "esp_flag_style"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(2)
        sharedSlot1_102.current = "upper"
        sharedSlot1_103.current = "lower"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 1
        localSlot1_100.Multi = false
        localSlot1_100.Text = "style"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_99.current = "esp_flag_prefix"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(4)
        sharedSlot1_102.current = "full"
        sharedSlot1_103.current = "minimal"
        sharedSlot1_104.current = "bridge only"
        localSlot1_105 = "none"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        sharedSlot1_101.current[3] = sharedSlot1_104.current
        sharedSlot1_101.current[4] = localSlot1_105
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 1
        localSlot1_100.Multi = false
        localSlot1_100.Text = "prefix"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddInput
        sharedSlot1_99.current = "esp_flag_bridge"
        localSlot1_100 = {}
        localSlot1_100.Placeholder = "..."
        localSlot1_100.Default = ": "
        localSlot1_100.Clear = false
        localSlot1_100.Finished = false
        localSlot1_100.Text = "bridge"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109 = { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }
        sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121 = { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }
        sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133 = { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }
        sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddTab
        sharedSlot1_97.current = "world"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_world_name"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "name"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_world_name_color"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "name color"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_world_image"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "image"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_world_distance"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "distance"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_world_distance_color"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "distance color"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "esp_world_object_scale"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "object scale"
        sharedSlot1_99.current.Increment = 2
        sharedSlot1_99.current.Default = 100
        sharedSlot1_99.current.Min = 40
        sharedSlot1_99.current.Max = 200
        sharedSlot1_99.current.Suffix = "%"
        sharedSlot1_99.current.Tooltip = "affects the size of the esp"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "esp_world_lerp_speed"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "lerp"
        sharedSlot1_99.current.Default = 0.1
        sharedSlot1_99.current.Min = 0.01
        sharedSlot1_99.current.Max = 1
        sharedSlot1_99.current.Suffix = "x"
        sharedSlot1_99.current.Tooltip = "how fast the size scales up"
        sharedSlot1_99.current.Rounding = 2
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddSlider
        sharedSlot1_98.current = "esp_world_fade"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "fade"
        sharedSlot1_99.current.Default = 0.2
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 2
        sharedSlot1_99.current.Suffix = "s"
        sharedSlot1_99.current.Rounding = 1
        sharedSlot1_99.current.Compact = true
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "esp_world_fade_mode"
        sharedSlot1_99.current = {}
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "fade"
        sharedSlot1_102.current = "shrink fade"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.Default = "shrink fade"
        sharedSlot1_99.current.Text = "fade style"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_96.current = table.create(6)
        sharedSlot1_97.current = "Grenade"
        sharedSlot1_98.current = "Molotov"
        sharedSlot1_99.current = "Satchel"
        localSlot1_100 = "Flashbang"
        sharedSlot1_101.current = "Smoke Grenade"
        sharedSlot1_102.current = "Subspace Tripmine"
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_96.current[2] = sharedSlot1_98.current
        sharedSlot1_96.current[3] = sharedSlot1_99.current
        sharedSlot1_96.current[4] = localSlot1_100
        sharedSlot1_96.current[5] = sharedSlot1_101.current
        sharedSlot1_96.current[6] = sharedSlot1_102.current
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_99.current = "esp_world_whitelist"
        localSlot1_100 = {}
        localSlot1_100.Values = sharedSlot1_96.current
        localSlot1_100[("Default")] = (sharedSlot1_96.current)
        localSlot1_100.AllowNull = true
        localSlot1_100.Multi = true
        localSlot1_100.Text = "whitelist"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_99.current = "esp_world_font"
        localSlot1_100 = {}
        sharedSlot1_101.current = localSlot1_77.fonts
        sharedSlot1_101.current = sharedSlot1_101.current.list
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = "monocraft"
        localSlot1_100.Multi = false
        localSlot1_100.Text = "font"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_94.current = sharedSlot1_90.current.esp
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddRightGroupbox
        sharedSlot1_96.current = "override appearance"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "esp_override_appearance"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "enabled"
        sharedSlot1_98.current.Default = false
        sharedSlot1_98.current.Callback = sharedSlot1_93.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_body_color"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "color"
        sharedSlot1_99.current.Default = false
        sharedSlot1_99.current.Callback = sharedSlot1_93.current
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = ("esp_body_color_value")
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "material customization"
        sharedSlot1_99.current.Callback = sharedSlot1_93.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_material"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "material"
        sharedSlot1_99.current.Default = false
        sharedSlot1_99.current.Callback = sharedSlot1_93.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDependencyBox
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "esp_material_value"
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(35)
        sharedSlot1_102.current = "ForceField"
        sharedSlot1_103.current = "Neon"
        sharedSlot1_104.current = "Plastic"
        localSlot1_105 = "SmoothPlastic"
        localSlot1_106 = "Wood"
        sharedSlot1_107.current = "WoodPlanks"
        sharedSlot1_108.current = "Marble"
        sharedSlot1_109.current = "Slate"
        sharedSlot1_110.current = "Concrete"
        sharedSlot1_111.current = "Granite"
        sharedSlot1_112.current = "Brick"
        sharedSlot1_113.current = "Pebble"
        sharedSlot1_114.current = "Cobblestone"
        sharedSlot1_115.current = "Rock"
        sharedSlot1_116.current = "Sandstone"
        sharedSlot1_117.current = "Basalt"
        sharedSlot1_118.current = "CrackedLava"
        sharedSlot1_119.current = "Limestone"
        sharedSlot1_120.current = "Pavement"
        sharedSlot1_121.current = "CorrodedMetal"
        sharedSlot1_122.current = "DiamondPlate"
        sharedSlot1_123.current = "Foil"
        sharedSlot1_124.current = "Metal"
        sharedSlot1_125.current = "Grass"
        sharedSlot1_126.current = "LeafyGrass"
        sharedSlot1_127.current = "Sand"
        sharedSlot1_128.current = "Fabric"
        sharedSlot1_129.current = "Snow"
        sharedSlot1_130.current = "Mud"
        sharedSlot1_131.current = "Ground"
        sharedSlot1_132.current = "Asphalt"
        sharedSlot1_133.current = "Salt"
        sharedSlot1_134.current = "Ice"
        sharedSlot1_135.current = "Glacier"
        sharedSlot1_136.current = "Glass"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        sharedSlot1_101.current[3] = sharedSlot1_104.current
        sharedSlot1_101.current[4] = localSlot1_105
        sharedSlot1_101.current[5] = localSlot1_106
        sharedSlot1_101.current[6] = sharedSlot1_107.current
        sharedSlot1_101.current[7] = sharedSlot1_108.current
        sharedSlot1_101.current[8] = sharedSlot1_109.current
        sharedSlot1_101.current[9] = sharedSlot1_110.current
        sharedSlot1_101.current[10] = sharedSlot1_111.current
        sharedSlot1_101.current[11] = sharedSlot1_112.current
        sharedSlot1_101.current[12] = sharedSlot1_113.current
        sharedSlot1_101.current[13] = sharedSlot1_114.current
        sharedSlot1_101.current[14] = sharedSlot1_115.current
        sharedSlot1_101.current[15] = sharedSlot1_116.current
        sharedSlot1_101.current[16] = sharedSlot1_117.current
        sharedSlot1_101.current[17] = sharedSlot1_118.current
        sharedSlot1_101.current[18] = sharedSlot1_119.current
        sharedSlot1_101.current[19] = sharedSlot1_120.current
        sharedSlot1_101.current[20] = sharedSlot1_121.current
        sharedSlot1_101.current[21] = sharedSlot1_122.current
        sharedSlot1_101.current[22] = sharedSlot1_123.current
        sharedSlot1_101.current[23] = sharedSlot1_124.current
        sharedSlot1_101.current[24] = sharedSlot1_125.current
        sharedSlot1_101.current[25] = sharedSlot1_126.current
        sharedSlot1_101.current[26] = sharedSlot1_127.current
        sharedSlot1_101.current[27] = sharedSlot1_128.current
        sharedSlot1_101.current[28] = sharedSlot1_129.current
        sharedSlot1_101.current[29] = sharedSlot1_130.current
        sharedSlot1_101.current[30] = sharedSlot1_131.current
        sharedSlot1_101.current[31] = sharedSlot1_132.current
        sharedSlot1_101.current[32] = sharedSlot1_133.current
        sharedSlot1_101.current[33] = sharedSlot1_134.current
        sharedSlot1_101.current[34] = sharedSlot1_135.current
        sharedSlot1_101.current[35] = sharedSlot1_136.current
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.Default = 1
        localSlot1_100.Text = "material"
        localSlot1_100.Callback = sharedSlot1_93.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.SetupDependencies
        sharedSlot1_99.current = table.create(1)
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = getfenv().Toggles
        sharedSlot1_101.current = sharedSlot1_101.current.esp_material
        sharedSlot1_102.current = true
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDropdown
        sharedSlot1_98.current = "esp_body_disables"
        sharedSlot1_99.current = {}
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = "decals"
        sharedSlot1_102.current = "clothing"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.AllowNull = true
        sharedSlot1_99.current.Multi = true
        sharedSlot1_99.current.Text = "disable"
        sharedSlot1_99.current.Callback = sharedSlot1_93.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddSlider
        sharedSlot1_98.current = "esp_body_transparency"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "transparency"
        sharedSlot1_99.current.Default = 100
        sharedSlot1_99.current.Min = 0
        sharedSlot1_99.current.Max = 100
        sharedSlot1_99.current.Suffix = "%"
        sharedSlot1_99.current.Rounding = 0
        sharedSlot1_99.current.Compact = true
        sharedSlot1_99.current.Callback = sharedSlot1_93.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_94.current = sharedSlot1_90.current.esp
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddRightTabbox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        do
            sharedSlot1_95.current = (function(capturedValue12125_1)
                return function(...)
                    local localSlot295_1, localSlot295_2
                    localSlot295_1 = capturedValue12125_1.events
                    localSlot295_1 = localSlot295_1.esp_chams_changed
                    localSlot295_2 = localSlot295_1
                    localSlot295_1 = localSlot295_1.Fire
                    localSlot295_1(localSlot295_2)
                    return
                end
            end)(localSlot1_77)
        end
        sharedSlot1_97.current = sharedSlot1_94.current
        sharedSlot1_96.current = sharedSlot1_94.current.AddTab
        sharedSlot1_98.current = ("highlight")
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddToggle
        sharedSlot1_99.current = "esp_chams"
        localSlot1_100 = {}
        localSlot1_100.Text = "enabled"
        localSlot1_100.Default = false
        localSlot1_100.Callback = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.AddColorPicker
        sharedSlot1_99.current = "esp_chams_color2"
        localSlot1_100 = {}
        sharedSlot1_101.current = getfenv().Color3
        sharedSlot1_101.current = sharedSlot1_101.current.new
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        sharedSlot1_104.current = 1
        sharedSlot1_101.current = sharedSlot1_101.current(sharedSlot1_102.current, sharedSlot1_103.current, sharedSlot1_104.current)
        localSlot1_100.Default = sharedSlot1_101.current
        localSlot1_100.Title = "fill customization"
        localSlot1_100.Callback = sharedSlot1_95.current
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.AddColorPicker
        sharedSlot1_99.current = "esp_chams_color"
        localSlot1_100 = {}
        sharedSlot1_101.current = getfenv().Color3
        sharedSlot1_101.current = sharedSlot1_101.current.new
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        sharedSlot1_104.current = 1
        sharedSlot1_101.current = sharedSlot1_101.current(sharedSlot1_102.current, sharedSlot1_103.current, sharedSlot1_104.current)
        localSlot1_100.Default = sharedSlot1_101.current
        localSlot1_100.Title = "outline customization"
        localSlot1_100.Callback = sharedSlot1_95.current
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_99.current = sharedSlot1_97.current
        sharedSlot1_98.current = sharedSlot1_97.current.AddSlider
        localSlot1_100 = "esp_chams_alpha_fill"
        sharedSlot1_101.current = {}
        sharedSlot1_101.current.Text = "fill transparency"
        sharedSlot1_101.current.Tooltip = "if pulse is enabled, uses this as the max before flipping"
        sharedSlot1_101.current.Default = 2
        sharedSlot1_101.current.Min = -10
        sharedSlot1_101.current.Max = 10
        sharedSlot1_101.current.Suffix = ""
        sharedSlot1_101.current.Rounding = 1
        sharedSlot1_101.current.Compact = true
        sharedSlot1_101.current.Callback = sharedSlot1_95.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_97.current
        sharedSlot1_98.current = sharedSlot1_97.current.AddSlider
        localSlot1_100 = "esp_chams_alpha_outline"
        sharedSlot1_101.current = {}
        sharedSlot1_101.current.Text = "outline transparency"
        sharedSlot1_101.current.Default = 1
        sharedSlot1_101.current.Min = 0
        sharedSlot1_101.current.Max = 1
        sharedSlot1_101.current.Suffix = ""
        sharedSlot1_101.current.Rounding = 2
        sharedSlot1_101.current.Compact = true
        sharedSlot1_101.current.Callback = sharedSlot1_95.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_99.current = sharedSlot1_97.current
        sharedSlot1_98.current = sharedSlot1_97.current.AddDropdown
        localSlot1_100 = "esp_chams_settings"
        sharedSlot1_101.current = {}
        sharedSlot1_102.current = table.create(2)
        sharedSlot1_103.current = "through walls"
        sharedSlot1_104.current = "pulse"
        sharedSlot1_102.current[1] = sharedSlot1_103.current
        sharedSlot1_102.current[2] = sharedSlot1_104.current
        sharedSlot1_101.current.Values = sharedSlot1_102.current
        sharedSlot1_101.current.AllowNull = true
        sharedSlot1_101.current.Multi = true
        sharedSlot1_101.current.Text = "highlight settings"
        sharedSlot1_101.current.Callback = sharedSlot1_95.current
        sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddTab
        sharedSlot1_97.current = "effects"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_effects_particle"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "particle"
        sharedSlot1_99.current.Tooltip = "selecting too many can affect performance"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_particle_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "start"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_particle_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "middle"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_particle_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "end"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDependencyBox
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "esp_effects_particle_value"
        localSlot1_100 = {}
        sharedSlot1_101.current = {}
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.AllowNull = true
        localSlot1_100.Multi = true
        localSlot1_100.Text = "particle"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.SetupDependencies
        sharedSlot1_99.current = table.create(1)
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = getfenv().Toggles
        sharedSlot1_101.current = sharedSlot1_101.current.esp_effects_particle
        sharedSlot1_102.current = true
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddToggle
        sharedSlot1_98.current = "esp_effects_aura"
        sharedSlot1_99.current = {}
        sharedSlot1_99.current.Text = "aura"
        sharedSlot1_99.current.Tooltip = "selecting too many can affect performance"
        sharedSlot1_99.current.Default = false
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_aura_color1"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "start"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_aura_color2"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "middle"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.AddColorPicker
        sharedSlot1_98.current = "esp_effects_aura_color3"
        sharedSlot1_99.current = {}
        localSlot1_100 = getfenv().Color3
        localSlot1_100 = localSlot1_100.new
        sharedSlot1_101.current = 1
        sharedSlot1_102.current = 1
        sharedSlot1_103.current = 1
        localSlot1_100 = localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current)
        sharedSlot1_99.current.Default = localSlot1_100
        sharedSlot1_99.current.Title = "end"
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_97.current = sharedSlot1_95.current
        sharedSlot1_96.current = sharedSlot1_95.current.AddDependencyBox
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.AddDropdown
        sharedSlot1_99.current = "esp_effects_aura_value"
        localSlot1_100 = {}
        sharedSlot1_101.current = {}
        localSlot1_100.Values = sharedSlot1_101.current
        localSlot1_100.AllowNull = true
        localSlot1_100.Multi = true
        localSlot1_100.Text = "aura"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_96.current
        sharedSlot1_97.current = sharedSlot1_96.current.SetupDependencies
        sharedSlot1_99.current = table.create(1)
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = getfenv().Toggles
        sharedSlot1_101.current = sharedSlot1_101.current.esp_effects_aura
        sharedSlot1_102.current = true
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_94.current = (sharedSlot1_90.current[("esp")])
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddRightGroupbox
        sharedSlot1_96.current = "customization"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "esp_show_team"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "include teammates"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "esp_bounds_type"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = "fixed"
        sharedSlot1_101.current = "dynamic"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = 2
        sharedSlot1_98.current.Multi = false
        sharedSlot1_98.current.Text = "bounding mode"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "esp_bounds_width_scale"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "fixed width scale"
        sharedSlot1_98.current.Default = 100
        sharedSlot1_98.current.Min = 40
        sharedSlot1_98.current.Max = 100
        sharedSlot1_98.current.Suffix = "%"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Tooltip = "the width multiplier of the fixed bounding mode"
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "esp_font"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = (localSlot1_77[("fonts")])
        sharedSlot1_99.current = sharedSlot1_99.current.list
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = "monocraft"
        sharedSlot1_98.current.Multi = false
        sharedSlot1_98.current.Text = "font"
        sharedSlot1_98.current.Callback = sharedSlot1_93.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "esp_name_type"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = "DisplayName"
        sharedSlot1_101.current = "Name"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = 2
        sharedSlot1_98.current.Multi = false
        sharedSlot1_98.current.Text = "name type"
        do
            sharedSlot1_99.current = (function(capturedValue13689_1)
                return function(...)
                    local localSlot323_1, localSlot323_2
                    localSlot323_1 = capturedValue13689_1.events
                    localSlot323_1 = localSlot323_1.esp_name_changed
                    localSlot323_2 = localSlot323_1
                    localSlot323_1 = localSlot323_1.Fire
                    localSlot323_1(localSlot323_2)
                    return
                end
            end)(localSlot1_77)
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.visuals
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "hit effects"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "hit_effects_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "hit_effects_col_1"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = sharedSlot1_98.current.new
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "start color"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "hit_effects_col_2"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = (sharedSlot1_98.current[("new")])
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "middle color"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddColorPicker
        sharedSlot1_96.current = "hit_effects_col_3"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = getfenv().Color3
        sharedSlot1_98.current = sharedSlot1_98.current.new
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_101.current = 1
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        sharedSlot1_97.current.Default = sharedSlot1_98.current
        sharedSlot1_97.current.Title = "end color"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Toggles
        sharedSlot1_99.current = sharedSlot1_99.current.hit_effects_enabled
        localSlot1_100 = true
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddToggle
        sharedSlot1_97.current = "hit_effects_weld"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "weld to player"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = ("hit_effects_selected")
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = {}
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = "fortnite damage"
        sharedSlot1_98.current.Multi = true
        sharedSlot1_98.current.Text = "effects selected"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "hit_effects_settings"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(4)
        localSlot1_100 = "remove accessories from clone"
        sharedSlot1_101.current = "stack damage together"
        sharedSlot1_102.current = "cycle colors for text"
        sharedSlot1_103.current = "original colors | phantom forces"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_99.current[3] = sharedSlot1_102.current
        sharedSlot1_99.current[4] = sharedSlot1_103.current
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.AllowNull = true
        sharedSlot1_98.current.Default = localSlot1_0
        sharedSlot1_98.current.Multi = true
        sharedSlot1_98.current.Tooltip = "the material (if used) for the effects"
        sharedSlot1_98.current[("Text")] = ("effect settings")
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_97.current = "hit_effects_material"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = "ForceField"
        sharedSlot1_101.current = "Neon"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = "ForceField"
        sharedSlot1_98.current.Multi = false
        sharedSlot1_98.current.Tooltip = "the material (if used) for the effects"
        sharedSlot1_98.current.Text = "preferred material"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_97.current = ("hit_effects_disable_marker")
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "disable hit marker"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_97.current = "hit_effects_disable_numbers"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "disable damage numbers"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "hit sounds"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "hit_sounds_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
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
        sharedSlot1_99.current = sharedSlot1_99.current.hit_sounds_enabled
        localSlot1_100 = (true)
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "hit_sounds_volume"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "volume"
        sharedSlot1_98.current.Default = 0.5
        sharedSlot1_98.current.Min = 0.1
        sharedSlot1_98.current.Max = 2
        sharedSlot1_98.current.Suffix = "db"
        sharedSlot1_98.current.Rounding = 1
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_97.current = sharedSlot1_94.current
        sharedSlot1_96.current = sharedSlot1_94.current.AddDropdown
        sharedSlot1_98.current = "hit_sounds_selected"
        sharedSlot1_99.current = {}
        localSlot1_100 = {}
        sharedSlot1_99.current.Values = localSlot1_100
        sharedSlot1_99.current.Default = "neverlose"
        sharedSlot1_99.current.Multi = false
        sharedSlot1_99.current.Text = "sound"
