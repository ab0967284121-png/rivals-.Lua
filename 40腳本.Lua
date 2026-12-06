                        localSlot414_11 = localSlot414_10
                        localSlot414_10 = localSlot414_10.lower
                        localSlot414_10 = localSlot414_10(localSlot414_11)
                        localSlot414_9.camel = localSlot414_10
                        localSlot414_10 = localSlot414_9.camel
                        localSlot414_11 = localSlot414_7[1]
                        localSlot414_12 = localSlot414_11
                        localSlot414_11 = localSlot414_11.lower
                        localSlot414_11 = localSlot414_11(localSlot414_12)
                        localSlot414_10 = localSlot414_10 .. localSlot414_11
                        localSlot414_9.camel = localSlot414_10
                        localSlot414_10 = 2
                        localSlot414_11 = #localSlot414_7
                        localSlot414_12 = 1
                        controlFlow414_nestedLoopContexts[#controlFlow414_nestedLoopContexts + 1] = { step = controlFlow414_loopStep, limit = controlFlow414_loopLimit, cursor = controlFlow414_loopCursor }
                        controlFlow414_loopStep = localSlot414_12 + 0
                        controlFlow414_loopLimit = localSlot414_11 + 0
                        controlFlow414_loopCursor = localSlot414_10 - controlFlow414_loopStep
                        while true do
                          controlFlow414_loopCursor += controlFlow414_loopStep
                          if controlFlow414_loopStep <= 0 and controlFlow414_loopCursor >= controlFlow414_loopLimit or controlFlow414_loopCursor <= controlFlow414_loopLimit then
                            localSlot414_13 = controlFlow414_loopCursor
                            localSlot414_14 = localSlot414_7[localSlot414_13]
                            localSlot414_15 = localSlot414_9.upper
                            localSlot414_15 = localSlot414_15 .. localSlot414_14
                            localSlot414_17 = localSlot414_9.lower
                            localSlot414_19 = localSlot414_14
                            localSlot414_18 = localSlot414_14.lower
                            localSlot414_18 = localSlot414_18(localSlot414_19)
                            localSlot414_17 = localSlot414_17 .. localSlot414_18
                            localSlot414_9.upper = localSlot414_15
                            localSlot414_9.lower = localSlot414_17
                            localSlot414_15 = localSlot414_9.underscore
                            localSlot414_17 = localSlot414_14
                            localSlot414_16 = localSlot414_14.lower
                            localSlot414_16 = localSlot414_16(localSlot414_17)
                            localSlot414_16 = localSlot414_16 .. "_"
                            localSlot414_15 = localSlot414_15 .. localSlot414_16
                            localSlot414_9.underscore = localSlot414_15
                            localSlot414_15 = localSlot414_9.camel
                            localSlot414_15 = localSlot414_15 .. localSlot414_14
                            localSlot414_9.camel = localSlot414_15
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow414_priorLoopContext244 = standardTable.remove(controlFlow414_nestedLoopContexts)
                        controlFlow414_loopStep = controlFlow414_priorLoopContext244.step
                        controlFlow414_loopLimit = controlFlow414_priorLoopContext244.limit
                        controlFlow414_loopCursor = controlFlow414_priorLoopContext244.cursor
                        localSlot414_10 = localSlot414_9.underscore
                        localSlot414_11 = localSlot414_10
                        localSlot414_10 = localSlot414_10.sub
                        localSlot414_12 = 1
                        localSlot414_13 = localSlot414_9.underscore
                        localSlot414_13 = #localSlot414_13
                        localSlot414_13 = localSlot414_13 - 1
                        localSlot414_10 = localSlot414_10(localSlot414_11, localSlot414_12, localSlot414_13)
                        localSlot414_9.underscore = localSlot414_10
                        localSlot414_10 = localSlot414_9
                        localSlot414_11 = nil
                        localSlot414_12 = nil
                        controlFlow414_nestedLoopContexts[#controlFlow414_nestedLoopContexts + 1] = { step = controlFlow414_loopStep, limit = controlFlow414_loopLimit, cursor = controlFlow414_loopCursor }
                        controlFlow414_loopCursor = standardCoroutine.wrap(function()
                            for iteratorKey, iteratorValue in localSlot414_10, localSlot414_11, localSlot414_12 do
                                standardCoroutine.yield(true, iteratorKey, iteratorValue)
                            end
                        end)
                        while true do
                          controlFlow414_iteratorValue1, controlFlow414_iteratorValue2, controlFlow414_iteratorValue3 = controlFlow414_loopCursor()
                          if controlFlow414_iteratorValue1 ~= nil then
                            localSlot414_11 = controlFlow414_iteratorValue2
                            localSlot414_12 = controlFlow414_iteratorValue3
                            localSlot414_13 = localSlot414_3
                            if not (localSlot414_13) then
                              localSlot414_13 = capturedValue18761_1
                            end
                            localSlot414_13[localSlot414_12] = localSlot414_2
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow414_priorLoopContext54 = standardTable.remove(controlFlow414_nestedLoopContexts)
                        controlFlow414_loopStep = controlFlow414_priorLoopContext54.step
                        controlFlow414_loopLimit = controlFlow414_priorLoopContext54.limit
                        controlFlow414_loopCursor = controlFlow414_priorLoopContext54.cursor
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow414_priorLoopContext119 = standardTable.remove(controlFlow414_nestedLoopContexts)
                    controlFlow414_loopStep = controlFlow414_priorLoopContext119.step
                    controlFlow414_loopLimit = controlFlow414_priorLoopContext119.limit
                    controlFlow414_loopCursor = controlFlow414_priorLoopContext119.cursor
                    return
                end
            end)(sharedSlot1_91.current)
        end
        do
            sharedSlot1_93.current = (function(capturedCell1, capturedValue1)
                return function(localSlot126_1)
                    local localSlot126_2, localSlot126_3, localSlot126_4, localSlot126_5
                    localSlot126_2 = getfenv().setmetatable
                    localSlot126_3 = {}
                    localSlot126_4 = {}
                    localSlot126_5 = {}
                    localSlot126_4.ui = localSlot126_5
                    localSlot126_3.cache = localSlot126_4
                    localSlot126_4 = capturedCell1.current
                    localSlot126_5 = "Maid"
                    localSlot126_4 = localSlot126_4(localSlot126_5)
                    localSlot126_3.maid = localSlot126_4
                    localSlot126_4 = {}
                    localSlot126_5 = capturedValue1
                    localSlot126_4.__index = localSlot126_5
                    localSlot126_2 = localSlot126_2(localSlot126_3, localSlot126_4)
                    localSlot126_2.file = localSlot126_1
                    localSlot126_2.name = localSlot126_1
                    localSlot126_3 = localSlot126_2
                    return localSlot126_3
                end
            end)(sharedSlot1_88, sharedSlot1_91.current)
        end
        sharedSlot1_91.current.new = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_94.current = table.create(2)
        sharedSlot1_95.current = "SetName"
        sharedSlot1_96.current = "Name"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        sharedSlot1_94.current[2] = sharedSlot1_96.current
        do
            sharedSlot1_95.current = function(localSlot178_1, localSlot178_2)
                localSlot178_1.name = localSlot178_2
                return
            end
        end
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_93.current = (sharedSlot1_92.current)
        sharedSlot1_94.current = table.create(1)
        sharedSlot1_95.current = "Unload"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        do
            sharedSlot1_95.current = (function(capturedValue11350_1)
                return function(localSlot279_1)
                    local localSlot279_2, localSlot279_3
                    localSlot279_2 = capturedValue11350_1.unload
                    localSlot279_3 = localSlot279_1
                    localSlot279_2(localSlot279_3)
                    return
                end
            end)(sharedSlot1_89.current)
        end
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_94.current = table.create(4)
        sharedSlot1_95.current = "Add"
        sharedSlot1_96.current = "Connection"
        sharedSlot1_97.current = "Connect"
        sharedSlot1_98.current = "AddConnection"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        sharedSlot1_94.current[2] = sharedSlot1_96.current
        sharedSlot1_94.current[3] = sharedSlot1_97.current
        sharedSlot1_94.current[4] = sharedSlot1_98.current
        do
            sharedSlot1_95.current = function(localSlot199_1, ...)
                local localSlot199_3, localSlot199_4
                localSlot199_3 = localSlot199_1.maid
                localSlot199_4 = localSlot199_3
                localSlot199_3 = localSlot199_3.Add
                localSlot199_3(localSlot199_4, ...)
                return ...
            end
        end
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_93.current = {}
        do
            sharedSlot1_94.current = (function(capturedValue1, capturedValue2)
                return function(localSlot336_1, localSlot336_2)
                    local localSlot336_3, localSlot336_4, localSlot336_5, localSlot336_6
                    localSlot336_3 = getfenv().setmetatable
                    localSlot336_4 = {}
                    localSlot336_4.source = localSlot336_2
                    localSlot336_4.api = localSlot336_1
                    localSlot336_5 = {}
                    do
                        localSlot336_6 = function(localSlot671_1, localSlot671_2)
                            local localSlot671_3, localSlot671_4, localSlot671_5, localSlot671_6
                            localSlot671_3 = capturedValue1
                            localSlot671_4 = localSlot671_2
                            localSlot671_5 = capturedValue2[localSlot671_2]
                            localSlot671_6 = localSlot671_1.source
                            localSlot671_6 = localSlot671_6[localSlot671_2]
                            localSlot671_3(localSlot671_4, localSlot671_5, localSlot671_6)
                            localSlot671_3 = capturedValue2[localSlot671_2]
                            if not (localSlot671_3) then
                              localSlot671_3 = localSlot671_1.source
                              localSlot671_3 = localSlot671_3[localSlot671_2]
                            end
                            return localSlot671_3
                        end
                    end
                    localSlot336_5.__index = localSlot336_6
                    return localSlot336_3(localSlot336_4, localSlot336_5)
                end
            end)(sharedSlot1_35.current, sharedSlot1_93.current)
        end
        sharedSlot1_93.current.new = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_95.current = "AddTab"
        do
            sharedSlot1_96.current = (function(capturedValue1, capturedValue2)
                return function(localSlot337_1, localSlot337_2)
                    local localSlot337_3, localSlot337_4, localSlot337_5, localSlot337_6
                    localSlot337_3 = capturedValue1.window
                    localSlot337_4 = localSlot337_3
                    localSlot337_3 = localSlot337_3.AddTab
                    localSlot337_5 = localSlot337_2
                    localSlot337_3 = localSlot337_3(localSlot337_4, localSlot337_5)
                    localSlot337_4 = getfenv().table
                    localSlot337_4 = localSlot337_4.insert
                    localSlot337_5 = localSlot337_1.cache
                    localSlot337_5 = localSlot337_5.ui
                    localSlot337_6 = localSlot337_3
                    localSlot337_4(localSlot337_5, localSlot337_6)
                    localSlot337_4 = capturedValue2.new
                    localSlot337_5 = localSlot337_1
                    localSlot337_6 = localSlot337_3
                    return localSlot337_4(localSlot337_5, localSlot337_6)
                end
            end)(localSlot1_77, sharedSlot1_93.current)
        end
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = table.create(4)
        sharedSlot1_95.current = "LeftGroupbox"
        sharedSlot1_96.current = "RightGroupbox"
        sharedSlot1_97.current = "LeftTabbox"
        sharedSlot1_98.current = "RightTabbox"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        sharedSlot1_94.current[2] = sharedSlot1_96.current
        sharedSlot1_94.current[3] = sharedSlot1_97.current
        sharedSlot1_94.current[4] = sharedSlot1_98.current
        sharedSlot1_95.current = nil
        sharedSlot1_96.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_95.current = controlFlow1_iteratorValue2
            sharedSlot1_96.current = controlFlow1_iteratorValue3
            sharedSlot1_97.current = "Add" .. sharedSlot1_96.current
            sharedSlot1_98.current = sharedSlot1_92.current
            sharedSlot1_99.current = table.create(1)
            localSlot1_100 = sharedSlot1_97.current
            sharedSlot1_99.current[1] = localSlot1_100
            do
                localSlot1_100 = (function(capturedValue1, capturedValue2)
                    return function(localSlot275_1, localSlot275_2)
                        local localSlot275_3, localSlot275_4, localSlot275_5, localSlot275_6
                        localSlot275_3 = localSlot275_1.source
                        localSlot275_4 = capturedValue1
                        localSlot275_3 = localSlot275_3[localSlot275_4]
                        localSlot275_4 = localSlot275_1.source
                        localSlot275_5 = localSlot275_2
                        localSlot275_3 = localSlot275_3(localSlot275_4, localSlot275_5)
                        localSlot275_4 = getfenv().table
                        localSlot275_4 = localSlot275_4.insert
                        localSlot275_5 = localSlot275_1.api
                        localSlot275_5 = localSlot275_5.cache
                        localSlot275_5 = localSlot275_5.ui
                        localSlot275_6 = localSlot275_3
                        localSlot275_4(localSlot275_5, localSlot275_6)
                        localSlot275_4 = capturedValue2.new
                        localSlot275_5 = localSlot275_1.api
                        localSlot275_6 = localSlot275_3
                        return localSlot275_4(localSlot275_5, localSlot275_6)
                    end
                end)(sharedSlot1_97.current, sharedSlot1_93.current)
            end
            sharedSlot1_101.current = sharedSlot1_93.current
            sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
            sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108 = { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }
            sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120 = { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }
            sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132 = { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }
            sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext19014 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext19014.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext19014.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext19014.cursor
        sharedSlot1_94.current = table.create(8)
        sharedSlot1_95.current = "Toggle"
        sharedSlot1_96.current = "Slider"
        sharedSlot1_97.current = "Dropdown"
        sharedSlot1_98.current = "Input"
        sharedSlot1_99.current = "Button"
        localSlot1_100 = "Divider"
        sharedSlot1_101.current = "Label"
        sharedSlot1_102.current = "DependencyBox"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        sharedSlot1_94.current[2] = sharedSlot1_96.current
        sharedSlot1_94.current[3] = sharedSlot1_97.current
        sharedSlot1_94.current[4] = sharedSlot1_98.current
        sharedSlot1_94.current[5] = sharedSlot1_99.current
        sharedSlot1_94.current[6] = localSlot1_100
        sharedSlot1_94.current[7] = sharedSlot1_101.current
        sharedSlot1_94.current[8] = sharedSlot1_102.current
        sharedSlot1_95.current = nil
        sharedSlot1_96.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_95.current = controlFlow1_iteratorValue2
            sharedSlot1_96.current = controlFlow1_iteratorValue3
            sharedSlot1_97.current = "Add" .. sharedSlot1_96.current
            sharedSlot1_98.current = sharedSlot1_92.current
            sharedSlot1_99.current = table.create(1)
            localSlot1_100 = sharedSlot1_97.current
            sharedSlot1_99.current[1] = localSlot1_100
            do
                localSlot1_100 = (function(capturedValue1, capturedValue2)
                    return function(localSlot232_1, ...)
                        local localSlot232_3, localSlot232_4, localSlot232_5, localSlot232_6
                        localSlot232_3 = localSlot232_1.source
                        localSlot232_4 = capturedValue1
                        localSlot232_3 = localSlot232_3[localSlot232_4]
                        localSlot232_4 = localSlot232_1.source
                        localSlot232_3 = localSlot232_3(localSlot232_4, ...)
                        localSlot232_4 = getfenv().table
                        localSlot232_4 = localSlot232_4.insert
                        localSlot232_5 = localSlot232_1.api
                        localSlot232_5 = localSlot232_5.cache
                        localSlot232_5 = localSlot232_5.ui
                        localSlot232_6 = localSlot232_3
                        localSlot232_4(localSlot232_5, localSlot232_6)
                        localSlot232_4 = capturedValue2.new
                        localSlot232_5 = localSlot232_1.api
                        localSlot232_6 = localSlot232_3
                        return localSlot232_4(localSlot232_5, localSlot232_6)
                    end
                end)(sharedSlot1_97.current, sharedSlot1_93.current)
            end
            sharedSlot1_101.current = sharedSlot1_93.current
            sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
            sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108 = { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }
            sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120 = { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }
            sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132 = { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }
            sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext8629 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext8629.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext8629.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext8629.cursor
        sharedSlot1_94.current = table.create(2)
        sharedSlot1_95.current = "KeyPicker"
        sharedSlot1_96.current = "ColorPicker"
        sharedSlot1_94.current[1] = sharedSlot1_95.current
        sharedSlot1_94.current[2] = sharedSlot1_96.current
        sharedSlot1_95.current = nil
        sharedSlot1_96.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_95.current = controlFlow1_iteratorValue2
            sharedSlot1_96.current = controlFlow1_iteratorValue3
            sharedSlot1_97.current = "Add" .. sharedSlot1_96.current
            sharedSlot1_98.current = (sharedSlot1_92.current)
            sharedSlot1_99.current = table.create(1)
            localSlot1_100 = sharedSlot1_97.current
            sharedSlot1_99.current[1] = localSlot1_100
            do
                localSlot1_100 = (function(capturedValue1, capturedValue2)
                    return function(localSlot385_1, localSlot385_2, ...)
                        local localSlot385_4, localSlot385_5, localSlot385_6, localSlot385_7
                        localSlot385_4 = localSlot385_1.source
                        localSlot385_5 = capturedValue1
                        localSlot385_4 = localSlot385_4[localSlot385_5]
                        localSlot385_5 = localSlot385_1.source
                        localSlot385_6 = localSlot385_2
                        localSlot385_4 = localSlot385_4(localSlot385_5, localSlot385_6, ...)
                        localSlot385_5 = getfenv().table
                        localSlot385_5 = localSlot385_5.insert
                        localSlot385_6 = localSlot385_1.api
                        localSlot385_6 = localSlot385_6.cache
                        localSlot385_6 = localSlot385_6.ui
                        localSlot385_7 = getfenv().Options
                        localSlot385_7 = localSlot385_7[localSlot385_2]
                        localSlot385_5(localSlot385_6, localSlot385_7)
                        localSlot385_5 = capturedValue2.new
                        localSlot385_6 = localSlot385_1.api
                        localSlot385_7 = localSlot385_4
                        return localSlot385_5(localSlot385_6, localSlot385_7)
                    end
                end)(sharedSlot1_97.current, sharedSlot1_93.current)
            end
            sharedSlot1_101.current = sharedSlot1_93.current
            sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
            sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108 = { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }
            sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120 = { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }
            sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132 = { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }
            sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext10637 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext10637.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext10637.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext10637.cursor
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        do
            sharedSlot1_92.current = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                return function(localSlot261_1)
                    local localSlot261_2, localSlot261_3, localSlot261_4, localSlot261_5, localSlot261_6, localSlot261_7, localSlot261_8, localSlot261_9, localSlot261_10
                    local controlFlow261_nestedLoopContexts = {}
                    local controlFlow261_loopStep, controlFlow261_loopLimit, controlFlow261_loopCursor, controlFlow261_iteratorValue1, controlFlow261_iteratorValue2, controlFlow261_iteratorValue3
                    localSlot261_2 = capturedValue1
                    localSlot261_3 = "scripts/" .. localSlot261_1
                    localSlot261_2 = localSlot261_2 .. localSlot261_3
                    localSlot261_3 = capturedValue2.isfile
                    localSlot261_4 = localSlot261_2
                    localSlot261_3 = localSlot261_3(localSlot261_4)
                    if localSlot261_3 then
                      localSlot261_3 = getfenv().loadstring
                      localSlot261_4 = capturedValue2.readfile
                      localSlot261_5 = localSlot261_2
                      localSlot261_4 = localSlot261_4(localSlot261_5)
                      localSlot261_5 = localSlot261_1
                      localSlot261_3, localSlot261_4 = localSlot261_3(localSlot261_4, localSlot261_5)
                      if localSlot261_3 then
                        localSlot261_5 = capturedValue3.loaded
                        localSlot261_5 = localSlot261_5[localSlot261_1]
                        if not (not localSlot261_5) then
                          localSlot261_5 = capturedValue3.unload
                          localSlot261_6 = localSlot261_1
                          localSlot261_5(localSlot261_6)
                        end
                        localSlot261_5 = capturedValue4.new
                        localSlot261_6 = localSlot261_1
                        localSlot261_5 = localSlot261_5(localSlot261_6)
                        localSlot261_6 = table.create(2)
                        localSlot261_7 = "api"
                        localSlot261_8 = "unnamed"
                        localSlot261_6[1] = localSlot261_7
                        localSlot261_6[2] = localSlot261_8
                        localSlot261_7 = nil
                        localSlot261_8 = nil
                        controlFlow261_nestedLoopContexts[#controlFlow261_nestedLoopContexts + 1] = { step = controlFlow261_loopStep, limit = controlFlow261_loopLimit, cursor = controlFlow261_loopCursor }
                        controlFlow261_loopCursor = standardCoroutine.wrap(function()
                            for iteratorKey, iteratorValue in localSlot261_6, localSlot261_7, localSlot261_8 do
                                standardCoroutine.yield(true, iteratorKey, iteratorValue)
                            end
                        end)
                        while true do
                          controlFlow261_iteratorValue1, controlFlow261_iteratorValue2, controlFlow261_iteratorValue3 = controlFlow261_loopCursor()
                          if controlFlow261_iteratorValue1 ~= nil then
                            localSlot261_7 = controlFlow261_iteratorValue2
                            localSlot261_8 = controlFlow261_iteratorValue3
                            localSlot261_9 = getfenv().getfenv
                            localSlot261_10 = localSlot261_3
                            localSlot261_9 = localSlot261_9(localSlot261_10)
                            localSlot261_9[localSlot261_8] = localSlot261_5
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow261_priorLoopContext106 = standardTable.remove(controlFlow261_nestedLoopContexts)
                        controlFlow261_loopStep = controlFlow261_priorLoopContext106.step
                        controlFlow261_loopLimit = controlFlow261_priorLoopContext106.limit
                        controlFlow261_loopCursor = controlFlow261_priorLoopContext106.cursor
                        localSlot261_6 = getfenv().task
                        localSlot261_6 = localSlot261_6.spawn
                        localSlot261_7 = localSlot261_3
                        localSlot261_8 = localSlot261_5
                        localSlot261_6(localSlot261_7, localSlot261_8)
                        localSlot261_6 = capturedValue3.loaded
                        localSlot261_6[localSlot261_1] = localSlot261_5
                        localSlot261_6 = getfenv().Library
                        localSlot261_7 = localSlot261_6
                        localSlot261_6 = localSlot261_6.Notify
                        localSlot261_8 = "successfully loaded '%*'."
                        localSlot261_9 = localSlot261_8
                        localSlot261_8 = localSlot261_8.format
                        localSlot261_10 = getfenv().wanted
                        localSlot261_8 = localSlot261_8(localSlot261_9, localSlot261_10)
                        localSlot261_6(localSlot261_7, localSlot261_8)
                        return
                      else
                        localSlot261_5 = getfenv().Library
                        localSlot261_6 = localSlot261_5
                        localSlot261_5 = localSlot261_5.Notify
                        localSlot261_7 = "invalid file content for file '%*'. (%*)"
                        localSlot261_8 = localSlot261_7
                        localSlot261_7 = localSlot261_7.format
                        localSlot261_9 = getfenv().wanted
                        localSlot261_10 = getfenv().syntax
                        localSlot261_7 = localSlot261_7(localSlot261_8, localSlot261_9, localSlot261_10)
                        return localSlot261_5(localSlot261_6, localSlot261_7)
                      end
                    else
                      localSlot261_3 = getfenv().Library
                      localSlot261_4 = localSlot261_3
                      localSlot261_3 = localSlot261_3.Notify
                      localSlot261_5 = "no file found for '%*', does it exist?"
                      localSlot261_6 = localSlot261_5
                      localSlot261_5 = localSlot261_5.format
                      localSlot261_7 = getfenv().wanted
                      localSlot261_5 = localSlot261_5(localSlot261_6, localSlot261_7)
                      return localSlot261_3(localSlot261_4, localSlot261_5)
                    end
                end
            end)(sharedSlot1_90.current, localSlot1_37, sharedSlot1_89.current, sharedSlot1_91.current)
        end
        sharedSlot1_89.current.new = sharedSlot1_92.current
        do
            sharedSlot1_92.current = (function(capturedValue10641_1)
                return function(localSlot262_1)
                    local localSlot262_0, localSlot262_2, localSlot262_3, localSlot262_4, localSlot262_5, localSlot262_6, localSlot262_7, localSlot262_8
                    local controlFlow262_nestedLoopContexts = {}
                    local controlFlow262_loopStep, controlFlow262_loopLimit, controlFlow262_loopCursor, controlFlow262_iteratorValue1, controlFlow262_iteratorValue2, controlFlow262_iteratorValue3
                    localSlot262_2 = getfenv()["type"]
                    localSlot262_3 = localSlot262_1
                    localSlot262_2 = localSlot262_2(localSlot262_3)
                    localSlot262_2 = localSlot262_2 == "table"
                    if not (not localSlot262_2) then
                      localSlot262_2 = localSlot262_1
                    end
                    if not (localSlot262_2) then
                      localSlot262_2 = capturedValue10641_1.loaded
                      localSlot262_2 = localSlot262_2[localSlot262_1]
                    end
                    if localSlot262_2 then
                      localSlot262_3 = capturedValue10641_1.loaded
                      localSlot262_4 = localSlot262_2.file
                      localSlot262_3[localSlot262_4] = localSlot262_0
                      localSlot262_3 = localSlot262_2.cache
                      localSlot262_3 = localSlot262_3.ui
                      localSlot262_4 = nil
                      localSlot262_5 = nil
                      controlFlow262_nestedLoopContexts[#controlFlow262_nestedLoopContexts + 1] = { step = controlFlow262_loopStep, limit = controlFlow262_loopLimit, cursor = controlFlow262_loopCursor }
                      controlFlow262_loopCursor = standardCoroutine.wrap(function()
                          for iteratorKey, iteratorValue in localSlot262_3, localSlot262_4, localSlot262_5 do
                              standardCoroutine.yield(true, iteratorKey, iteratorValue)
                          end
                      end)
                      while true do
                        controlFlow262_iteratorValue1, controlFlow262_iteratorValue2, controlFlow262_iteratorValue3 = controlFlow262_loopCursor()
                        if controlFlow262_iteratorValue1 ~= nil then
                          localSlot262_4 = controlFlow262_iteratorValue2
                          localSlot262_5 = controlFlow262_iteratorValue3
                          localSlot262_6 = getfenv().pcall
                          localSlot262_7 = localSlot262_5.Remove
                          localSlot262_8 = localSlot262_5
                          localSlot262_6(localSlot262_7, localSlot262_8)
                          continue
                        else
                          break
                        end
                      end
                      local controlFlow262_priorLoopContext124 = standardTable.remove(controlFlow262_nestedLoopContexts)
                      controlFlow262_loopStep = controlFlow262_priorLoopContext124.step
                      controlFlow262_loopLimit = controlFlow262_priorLoopContext124.limit
                      controlFlow262_loopCursor = controlFlow262_priorLoopContext124.cursor
                      localSlot262_3 = localSlot262_2.maid
                      localSlot262_4 = localSlot262_3
                      localSlot262_3 = localSlot262_3.Clean
                      localSlot262_3(localSlot262_4)
                      localSlot262_3 = getfenv().Library
                      localSlot262_4 = localSlot262_3
                      localSlot262_3 = localSlot262_3.Notify
                      localSlot262_5 = "'%*' was successfully unloaded."
                      localSlot262_6 = localSlot262_5
                      localSlot262_5 = localSlot262_5.format
                      localSlot262_7 = getfenv().api
                      localSlot262_7 = localSlot262_7.file
                      localSlot262_5 = localSlot262_5(localSlot262_6, localSlot262_7)
                      localSlot262_3(localSlot262_4, localSlot262_5)
                      localSlot262_3 = getfenv().table
                      localSlot262_3 = localSlot262_3.clear
                      localSlot262_4 = localSlot262_2
                      localSlot262_3(localSlot262_4)
                      return
                    else
                      localSlot262_3 = getfenv().Library
                      localSlot262_4 = localSlot262_3
                      localSlot262_3 = localSlot262_3.Notify
                      localSlot262_5 = "'%*' is not loaded."
                      localSlot262_6 = localSlot262_5
                      localSlot262_5 = localSlot262_5.format
                      localSlot262_7 = getfenv().wanted
                      localSlot262_5 = localSlot262_5(localSlot262_6, localSlot262_7)
                      return localSlot262_3(localSlot262_4, localSlot262_5)
                    end
                end
            end)(sharedSlot1_89.current)
        end
        sharedSlot1_89.current.unload = sharedSlot1_92.current
        do
            sharedSlot1_92.current = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot335_1, localSlot335_2
                    localSlot335_1 = capturedValue1.listfiles
                    localSlot335_2 = capturedValue2
                    localSlot335_2 = localSlot335_2 .. "scripts/"
                    return localSlot335_1(localSlot335_2)
                end
            end)(localSlot1_37, sharedSlot1_90.current)
        end
        sharedSlot1_89.current.scripts = sharedSlot1_92.current
        sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103 = { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }
        sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117 = { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }
        sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129 = { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }
        sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141 = { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }
        sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_91.current = getfenv().getgenv
        sharedSlot1_91.current = sharedSlot1_91.current()
        sharedSlot1_91.current.lua = sharedSlot1_89.current
        sharedSlot1_89, sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101 = { current = sharedSlot1_89.current }, { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }
        sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115 = { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }
        sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127 = { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }
        sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139 = { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }
        sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_90.current = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
        do
            sharedSlot1_91.current = function(localSlot146_1, localSlot146_2)
                local localSlot146_3, localSlot146_4, localSlot146_5, localSlot146_6, localSlot146_7, localSlot146_8, localSlot146_9, localSlot146_10, localSlot146_11, localSlot146_12, localSlot146_13, localSlot146_14
                local controlFlow146_nestedLoopContexts = {}
                local controlFlow146_loopStep, controlFlow146_loopLimit, controlFlow146_loopCursor, controlFlow146_iteratorValue1, controlFlow146_iteratorValue2, controlFlow146_iteratorValue3
                if not localSlot146_2 then
                  localSlot146_3 = localSlot146_1
                  return localSlot146_3
                else
                  if localSlot146_2 ~= "" then
                    localSlot146_3 = {}
                    localSlot146_4 = 1
                    localSlot146_5 = #localSlot146_1
                    localSlot146_6 = 1
                    controlFlow146_nestedLoopContexts[#controlFlow146_nestedLoopContexts + 1] = { step = controlFlow146_loopStep, limit = controlFlow146_loopLimit, cursor = controlFlow146_loopCursor }
                    controlFlow146_loopStep = localSlot146_6 + 0
                    controlFlow146_loopLimit = localSlot146_5 + 0
                    controlFlow146_loopCursor = localSlot146_4 - controlFlow146_loopStep
                    while true do
                      controlFlow146_loopCursor += controlFlow146_loopStep
                      if controlFlow146_loopStep <= 0 and controlFlow146_loopCursor >= controlFlow146_loopLimit or controlFlow146_loopCursor <= controlFlow146_loopLimit then
                        localSlot146_7 = controlFlow146_loopCursor
                        localSlot146_8 = getfenv().string
                        localSlot146_8 = localSlot146_8.char
                        localSlot146_9 = getfenv().bit32
                        localSlot146_9 = localSlot146_9.bxor
                        localSlot146_10 = getfenv().string
                        localSlot146_10 = localSlot146_10.byte
                        localSlot146_11 = localSlot146_1
                        localSlot146_12 = localSlot146_7
                        localSlot146_10 = localSlot146_10(localSlot146_11, localSlot146_12)
                        localSlot146_11 = getfenv().string
                        localSlot146_11 = localSlot146_11.byte
                        localSlot146_12 = localSlot146_2
                        localSlot146_13 = localSlot146_7 - 1
                        localSlot146_14 = #localSlot146_2
                        localSlot146_13 = localSlot146_13 % localSlot146_14
                        localSlot146_13 = localSlot146_13 + 1
                        localSlot146_8 = localSlot146_8(localSlot146_9(localSlot146_10, localSlot146_11(localSlot146_12, localSlot146_13)))
                        localSlot146_3[localSlot146_7] = localSlot146_8
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow146_priorLoopContext49 = standardTable.remove(controlFlow146_nestedLoopContexts)
                    controlFlow146_loopStep = controlFlow146_priorLoopContext49.step
                    controlFlow146_loopLimit = controlFlow146_priorLoopContext49.limit
                    controlFlow146_loopCursor = controlFlow146_priorLoopContext49.cursor
                    localSlot146_4 = getfenv().table
                    localSlot146_4 = localSlot146_4.concat
                    localSlot146_5 = localSlot146_3
                    return localSlot146_4(localSlot146_5)
                  else
                    localSlot146_3 = localSlot146_1
                    return localSlot146_3
                  end
                end
            end
        end
        do
            sharedSlot1_89.current = function(encodedAsset)
                local alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
                local cleanedAsset = string.gsub(encodedAsset, "[^ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/=]", "")
                local encryptedChunks = table.create(#cleanedAsset)
                local encryptedLength = 0
                for encodedIndex = 1, #cleanedAsset, 4 do
                    local encodedCharacter1 = string.sub(cleanedAsset, encodedIndex, encodedIndex)
                    local encodedCharacter2 = string.sub(cleanedAsset, encodedIndex + 1, encodedIndex + 1)
                    local encodedCharacter3 = string.sub(cleanedAsset, encodedIndex + 2, encodedIndex + 2)
                    local encodedCharacter4 = string.sub(cleanedAsset, encodedIndex + 3, encodedIndex + 3)
                    local alphabetIndex1 = string.find(alphabet, encodedCharacter1, 1, true)
                    local alphabetIndex2 = string.find(alphabet, encodedCharacter2, 1, true)
                    if not alphabetIndex1 or not alphabetIndex2 then
                        error("invalid embedded model Base64")
                    end
                    local alphabetIndex3 = encodedCharacter3 == "=" and 1 or string.find(alphabet, encodedCharacter3, 1, true)
                    local alphabetIndex4 = encodedCharacter4 == "=" and 1 or string.find(alphabet, encodedCharacter4, 1, true)
                    if not alphabetIndex3 or not alphabetIndex4 then
                        error("invalid embedded model Base64")
                    end
                    local packedValue = (alphabetIndex1 - 1) * 262144 + (alphabetIndex2 - 1) * 4096 + (alphabetIndex3 - 1) * 64 + alphabetIndex4 - 1
                    encryptedLength += 1
                    encryptedChunks[encryptedLength] = string.char(bit32.band(bit32.rshift(packedValue, 16), 255))
                    if encodedCharacter3 ~= "=" then
                        encryptedLength += 1
                        encryptedChunks[encryptedLength] = string.char(bit32.band(bit32.rshift(packedValue, 8), 255))
                    end
                    if encodedCharacter4 ~= "=" then
                        encryptedLength += 1
                        encryptedChunks[encryptedLength] = string.char(bit32.band(packedValue, 255))
                    end
                end
                local encryptedAsset = table.concat(encryptedChunks)
                local xorKey = "ender and re- rem on top."
                local decodedChunks = table.create(#encryptedAsset)
                for byteIndex = 1, #encryptedAsset do
                    local keyIndex = (byteIndex - 1) % #xorKey + 1
                    decodedChunks[byteIndex] = string.char(bit32.bxor(string.byte(encryptedAsset, byteIndex), string.byte(xorKey, keyIndex)))
                end
                local decodedAsset = table.concat(decodedChunks)
                if #decodedAsset ~= 46612 or string.sub(decodedAsset, 1, 8) ~= "<roblox!" then
                    error("embedded model decode mismatch")
                end
                return decodedAsset
            end
        end
        sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102 = { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }
        sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116 = { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }
        sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128 = { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }
        sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140 = { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }
        sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_90.current = sharedSlot1_28.current
        sharedSlot1_91.current = localSlot1_31
        sharedSlot1_92.current = getfenv().game
        sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current)
        sharedSlot1_91.current = sharedSlot1_91.current.__namecall
        sharedSlot1_90.current = sharedSlot1_90.current(sharedSlot1_91.current)
        if sharedSlot1_90.current then
          do
              sharedSlot1_90.current = createClosure274()
          end
          sharedSlot1_90.current()
          localSlot1_0 = nil
          sharedSlot1_1.current = nil
          sharedSlot1_2.current = nil
          sharedSlot1_3.current = nil
          sharedSlot1_4.current = nil
          sharedSlot1_5.current = nil
          sharedSlot1_6.current = nil
          sharedSlot1_7.current = nil
          sharedSlot1_8.current = nil
          sharedSlot1_9.current = nil
          sharedSlot1_10.current = nil
          sharedSlot1_11.current = nil
          sharedSlot1_12.current = nil
          localSlot1_13 = nil
          localSlot1_14 = nil
          localSlot1_15 = nil
          localSlot1_16 = nil
          localSlot1_17 = nil
          localSlot1_18 = nil
          localSlot1_19 = nil
          localSlot1_20 = nil
          sharedSlot1_21.current = nil
          localSlot1_22 = nil
          sharedSlot1_23.current = nil
          sharedSlot1_24.current = nil
          sharedSlot1_25.current = nil
          sharedSlot1_26.current = nil
          sharedSlot1_27.current = nil
          sharedSlot1_28.current = nil
          sharedSlot1_29.current = nil
          sharedSlot1_30.current = nil
          localSlot1_31 = nil
          localSlot1_32 = nil
          sharedSlot1_33.current = nil
          sharedSlot1_34.current = nil
          sharedSlot1_35.current = nil
          localSlot1_36 = nil
          localSlot1_37 = nil
          sharedSlot1_38.current = nil
          localSlot1_39 = nil
          sharedSlot1_40.current = nil
          sharedSlot1_41.current = nil
          sharedSlot1_42.current = nil
          sharedSlot1_43.current = nil
          localSlot1_44 = nil
          sharedSlot1_45.current = nil
          localSlot1_46 = nil
          sharedSlot1_47.current = nil
          sharedSlot1_48.current = nil
          sharedSlot1_49.current = nil
          sharedSlot1_50.current = nil
          sharedSlot1_51.current = nil
          localSlot1_52 = nil
          localSlot1_53 = nil
          sharedSlot1_54.current = nil
          localSlot1_55 = nil
          sharedSlot1_56.current = nil
          sharedSlot1_57.current = nil
          sharedSlot1_58.current = nil
          localSlot1_59 = nil
          localSlot1_60 = nil
          localSlot1_61 = nil
          localSlot1_62 = nil
          localSlot1_63 = nil
          localSlot1_64 = nil
          localSlot1_65 = nil
          sharedSlot1_66.current = nil
          localSlot1_67 = nil
          localSlot1_68 = nil
          localSlot1_69 = nil
          sharedSlot1_70.current = nil
          localSlot1_71 = nil
          localSlot1_72 = nil
          localSlot1_73 = nil
          sharedSlot1_74.current = nil
          sharedSlot1_75.current = nil
          sharedSlot1_76.current = nil
          localSlot1_77 = nil
          localSlot1_78 = nil
          localSlot1_79 = nil
          sharedSlot1_80.current = nil
          sharedSlot1_81.current = nil
          sharedSlot1_82.current = nil
          sharedSlot1_83.current = nil
          sharedSlot1_84.current = nil
          sharedSlot1_85.current = nil
          sharedSlot1_86.current = nil
          sharedSlot1_87.current = nil
          sharedSlot1_88.current = nil
          sharedSlot1_89.current = nil
          sharedSlot1_90.current = nil
          sharedSlot1_91.current = nil
          sharedSlot1_92.current = nil
          sharedSlot1_93.current = nil
          sharedSlot1_94.current = nil
          sharedSlot1_95.current = nil
          sharedSlot1_96.current = nil
          sharedSlot1_97.current = nil
          sharedSlot1_98.current = nil
          sharedSlot1_99.current = nil
          localSlot1_100 = nil
          sharedSlot1_101.current = nil
          sharedSlot1_102.current = nil
          sharedSlot1_103.current = nil
          sharedSlot1_104.current = nil
          localSlot1_105 = nil
          localSlot1_106 = nil
          sharedSlot1_107.current = nil
          sharedSlot1_108.current = nil
          sharedSlot1_109.current = nil
          sharedSlot1_110.current = nil
          sharedSlot1_111.current = nil
          sharedSlot1_112.current = nil
          sharedSlot1_113.current = nil
          sharedSlot1_114.current = nil
          sharedSlot1_115.current = nil
          sharedSlot1_116.current = nil
          sharedSlot1_117.current = nil
          sharedSlot1_118.current = nil
          sharedSlot1_119.current = nil
          sharedSlot1_120.current = nil
          sharedSlot1_121.current = nil
          sharedSlot1_122.current = nil
          sharedSlot1_123.current = nil
          sharedSlot1_124.current = nil
          sharedSlot1_125.current = nil
          sharedSlot1_126.current = nil
          sharedSlot1_127.current = nil
          sharedSlot1_128.current = nil
          sharedSlot1_129.current = nil
          sharedSlot1_130.current = nil
          sharedSlot1_131.current = nil
          sharedSlot1_132.current = nil
          sharedSlot1_133.current = nil
          sharedSlot1_134.current = nil
          sharedSlot1_135.current = nil
          sharedSlot1_136.current = nil
          sharedSlot1_137.current = nil
          sharedSlot1_138.current = nil
          sharedSlot1_139.current = nil
          sharedSlot1_140.current = nil
          sharedSlot1_141.current = nil
          sharedSlot1_142.current = nil
          sharedSlot1_143.current = nil
          localSlot1_144 = nil
          localSlot1_145 = nil
          localSlot1_146 = nil
          localSlot1_147 = nil
          localSlot1_148 = nil
          localSlot1_149 = nil
          localSlot1_150 = nil
          localSlot1_151 = nil
          local invalidOpcode1_17699 = {}
          if invalidOpcode1_17699 >= 119 then end
        else
          sharedSlot1_90.current = sharedSlot1_28.current
          sharedSlot1_91.current = localSlot1_31
          sharedSlot1_92.current = getfenv().game
          sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current)
          sharedSlot1_91.current = sharedSlot1_91.current.__index
          sharedSlot1_90.current = sharedSlot1_90.current(sharedSlot1_91.current)
          if sharedSlot1_90.current then
            do
                sharedSlot1_90.current = createClosure274()
            end
            sharedSlot1_90.current()
            localSlot1_0 = nil
            sharedSlot1_1.current = nil
            sharedSlot1_2.current = nil
            sharedSlot1_3.current = nil
            sharedSlot1_4.current = nil
            sharedSlot1_5.current = nil
            sharedSlot1_6.current = nil
            sharedSlot1_7.current = nil
            sharedSlot1_8.current = nil
            sharedSlot1_9.current = nil
            sharedSlot1_10.current = nil
            sharedSlot1_11.current = nil
            sharedSlot1_12.current = nil
            localSlot1_13 = nil
            localSlot1_14 = nil
            localSlot1_15 = nil
            localSlot1_16 = nil
            localSlot1_17 = nil
            localSlot1_18 = nil
            localSlot1_19 = nil
            localSlot1_20 = nil
            sharedSlot1_21.current = nil
            localSlot1_22 = nil
            sharedSlot1_23.current = nil
            sharedSlot1_24.current = nil
            sharedSlot1_25.current = nil
            sharedSlot1_26.current = nil
            sharedSlot1_27.current = nil
            sharedSlot1_28.current = nil
            sharedSlot1_29.current = nil
            sharedSlot1_30.current = nil
            localSlot1_31 = nil
            localSlot1_32 = nil
            sharedSlot1_33.current = nil
            sharedSlot1_34.current = nil
            sharedSlot1_35.current = nil
            localSlot1_36 = nil
            localSlot1_37 = nil
            sharedSlot1_38.current = nil
            localSlot1_39 = nil
            sharedSlot1_40.current = nil
            sharedSlot1_41.current = nil
            sharedSlot1_42.current = nil
            sharedSlot1_43.current = nil
            localSlot1_44 = nil
            sharedSlot1_45.current = nil
            localSlot1_46 = nil
            sharedSlot1_47.current = nil
            sharedSlot1_48.current = nil
            sharedSlot1_49.current = nil
            sharedSlot1_50.current = nil
            sharedSlot1_51.current = nil
            localSlot1_52 = nil
            localSlot1_53 = nil
            sharedSlot1_54.current = nil
            localSlot1_55 = nil
            sharedSlot1_56.current = nil
            sharedSlot1_57.current = nil
            sharedSlot1_58.current = nil
            localSlot1_59 = nil
            localSlot1_60 = nil
            localSlot1_61 = nil
            localSlot1_62 = nil
            localSlot1_63 = nil
            localSlot1_64 = nil
            localSlot1_65 = nil
            sharedSlot1_66.current = nil
            localSlot1_67 = nil
            localSlot1_68 = nil
            localSlot1_69 = nil
            sharedSlot1_70.current = nil
            localSlot1_71 = nil
            localSlot1_72 = nil
            localSlot1_73 = nil
            sharedSlot1_74.current = nil
            sharedSlot1_75.current = nil
            sharedSlot1_76.current = nil
            localSlot1_77 = nil
            localSlot1_78 = nil
            localSlot1_79 = nil
            sharedSlot1_80.current = nil
            sharedSlot1_81.current = nil
            sharedSlot1_82.current = nil
            sharedSlot1_83.current = nil
            sharedSlot1_84.current = nil
            sharedSlot1_85.current = nil
            sharedSlot1_86.current = nil
            sharedSlot1_87.current = nil
            sharedSlot1_88.current = nil
            sharedSlot1_89.current = nil
            sharedSlot1_90.current = nil
            sharedSlot1_91.current = nil
            sharedSlot1_92.current = nil
            sharedSlot1_93.current = nil
            sharedSlot1_94.current = nil
            sharedSlot1_95.current = nil
            sharedSlot1_96.current = nil
            sharedSlot1_97.current = nil
            sharedSlot1_98.current = nil
            sharedSlot1_99.current = nil
            localSlot1_100 = nil
            sharedSlot1_101.current = nil
            sharedSlot1_102.current = nil
            sharedSlot1_103.current = nil
            sharedSlot1_104.current = nil
            localSlot1_105 = nil
            localSlot1_106 = nil
            sharedSlot1_107.current = nil
            sharedSlot1_108.current = nil
            sharedSlot1_109.current = nil
            sharedSlot1_110.current = nil
            sharedSlot1_111.current = nil
            sharedSlot1_112.current = nil
            sharedSlot1_113.current = nil
            sharedSlot1_114.current = nil
            sharedSlot1_115.current = nil
            sharedSlot1_116.current = nil
            sharedSlot1_117.current = nil
            sharedSlot1_118.current = nil
            sharedSlot1_119.current = nil
            sharedSlot1_120.current = nil
            sharedSlot1_121.current = nil
            sharedSlot1_122.current = nil
            sharedSlot1_123.current = nil
            sharedSlot1_124.current = nil
            sharedSlot1_125.current = nil
            sharedSlot1_126.current = nil
            sharedSlot1_127.current = nil
            sharedSlot1_128.current = nil
            sharedSlot1_129.current = nil
            sharedSlot1_130.current = nil
            sharedSlot1_131.current = nil
            sharedSlot1_132.current = nil
            sharedSlot1_133.current = nil
            sharedSlot1_134.current = nil
            sharedSlot1_135.current = nil
            sharedSlot1_136.current = nil
            sharedSlot1_137.current = nil
            sharedSlot1_138.current = nil
            sharedSlot1_139.current = nil
            sharedSlot1_140.current = nil
            sharedSlot1_141.current = nil
            sharedSlot1_142.current = nil
            sharedSlot1_143.current = nil
            localSlot1_144 = nil
            localSlot1_145 = nil
            localSlot1_146 = nil
            localSlot1_147 = nil
            localSlot1_148 = nil
            localSlot1_149 = nil
            localSlot1_150 = nil
            localSlot1_151 = nil
            local invalidOpcode1_17699 = {}
            if invalidOpcode1_17699 >= 119 then end
          else
            sharedSlot1_90.current = sharedSlot1_28.current
            sharedSlot1_91.current = getfenv().game
            sharedSlot1_91.current = sharedSlot1_91.current.GetObjects
            sharedSlot1_90.current = sharedSlot1_90.current(sharedSlot1_91.current)
            if not sharedSlot1_90.current then
              do
                  sharedSlot1_90.current = function()
                              return embeddedData1
                          end
              end
              sharedSlot1_90.current = sharedSlot1_90.current()
              if not sharedSlot1_90.current then
                return
              else
                if sharedSlot1_90.current ~= "" then
                  sharedSlot1_91.current = nil
                  sharedSlot1_92.current = getfenv().game
                  sharedSlot1_93.current = sharedSlot1_92.current
                  sharedSlot1_92.current = sharedSlot1_92.current.GetChildren
                  sharedSlot1_92.current, sharedSlot1_93.current, sharedSlot1_94.current = sharedSlot1_92.current(sharedSlot1_93.current)
                  controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
                  controlFlow1_loopCursor = standardCoroutine.wrap(function()
                      for iteratorKey, iteratorValue in sharedSlot1_92.current, sharedSlot1_93.current, sharedSlot1_94.current do
                          standardCoroutine.yield(true, iteratorKey, iteratorValue)
                      end
                  end)
                  while true do
                    controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
                    if controlFlow1_iteratorValue1 ~= nil then
                      sharedSlot1_93.current = controlFlow1_iteratorValue2
                      sharedSlot1_94.current = controlFlow1_iteratorValue3
                      sharedSlot1_95.current = sharedSlot1_94.current.ClassName
                      sharedSlot1_96.current = getfenv().pcall
                      sharedSlot1_97.current = getfenv().game
                      sharedSlot1_97.current = sharedSlot1_97.current.GetService
                      sharedSlot1_98.current = getfenv().game
                      sharedSlot1_99.current = sharedSlot1_95.current
                      sharedSlot1_96.current, sharedSlot1_97.current = sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
                      if not (sharedSlot1_95.current ~= "SerializationService") then
                        sharedSlot1_91.current = sharedSlot1_94.current
                      end
                      continue
                    else
                      break
                    end
                  end
                  local controlFlow1_priorLoopContext12116 = standardTable.remove(controlFlow1_nestedLoopContexts)
                  controlFlow1_loopStep = controlFlow1_priorLoopContext12116.step
                  controlFlow1_loopLimit = controlFlow1_priorLoopContext12116.limit
                  controlFlow1_loopCursor = controlFlow1_priorLoopContext12116.cursor
                  if not (sharedSlot1_91.current) then
                    sharedSlot1_92.current = getfenv().game
                    sharedSlot1_93.current = sharedSlot1_92.current
                    sharedSlot1_92.current = sharedSlot1_92.current.GetService
                    sharedSlot1_94.current = "SerializationService"
                    sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
                    sharedSlot1_91.current = sharedSlot1_92.current
                  end
                  sharedSlot1_92.current = sharedSlot1_91.current.DeserializeInstancesAsync
                  sharedSlot1_93.current = getfenv().buffer
                  sharedSlot1_93.current = sharedSlot1_93.current.fromstring
                  sharedSlot1_94.current = getfenv().isfunctionhooked
                  sharedSlot1_95.current = sharedSlot1_92.current
                  sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
                  if not sharedSlot1_94.current then
                    sharedSlot1_94.current = getfenv().isfunctionhooked
                    sharedSlot1_95.current = sharedSlot1_93.current
                    sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
                    if not sharedSlot1_94.current then
                      return terminalRegion1_4078(...)
                    else
                      sharedSlot1_94.current = sharedSlot1_80.current
                      sharedSlot1_95.current = "buffer.fromstring hooked"
                      sharedSlot1_96.current = true
                      return sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
                    end
                  else
                    sharedSlot1_94.current = getfenv().pcall
                    sharedSlot1_95.current = getfenv().restorefunction
                    sharedSlot1_96.current = sharedSlot1_92.current
                    sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
                    return terminalRegion1_4078(...)
                  end
                else
                  return
                end
              end
            else
              do
                  sharedSlot1_90.current = createClosure274()
              end
              sharedSlot1_90.current()
              localSlot1_0 = nil
              sharedSlot1_1.current = nil
              sharedSlot1_2.current = nil
              sharedSlot1_3.current = nil
              sharedSlot1_4.current = nil
              sharedSlot1_5.current = nil
              sharedSlot1_6.current = nil
              sharedSlot1_7.current = nil
              sharedSlot1_8.current = nil
              sharedSlot1_9.current = nil
              sharedSlot1_10.current = nil
              sharedSlot1_11.current = nil
              sharedSlot1_12.current = nil
              localSlot1_13 = nil
              localSlot1_14 = nil
              localSlot1_15 = nil
              localSlot1_16 = nil
              localSlot1_17 = nil
              localSlot1_18 = nil
              localSlot1_19 = nil
              localSlot1_20 = nil
              sharedSlot1_21.current = nil
              localSlot1_22 = nil
              sharedSlot1_23.current = nil
              sharedSlot1_24.current = nil
              sharedSlot1_25.current = nil
              sharedSlot1_26.current = nil
              sharedSlot1_27.current = nil
              sharedSlot1_28.current = nil
              sharedSlot1_29.current = nil
              sharedSlot1_30.current = nil
              localSlot1_31 = nil
              localSlot1_32 = nil
              sharedSlot1_33.current = nil
              sharedSlot1_34.current = nil
              sharedSlot1_35.current = nil
              localSlot1_36 = nil
              localSlot1_37 = nil
              sharedSlot1_38.current = nil
              localSlot1_39 = nil
              sharedSlot1_40.current = nil
              sharedSlot1_41.current = nil
              sharedSlot1_42.current = nil
              sharedSlot1_43.current = nil
              localSlot1_44 = nil
              sharedSlot1_45.current = nil
              localSlot1_46 = nil
              sharedSlot1_47.current = nil
              sharedSlot1_48.current = nil
              sharedSlot1_49.current = nil
              sharedSlot1_50.current = nil
              sharedSlot1_51.current = nil
              localSlot1_52 = nil
              localSlot1_53 = nil
              sharedSlot1_54.current = nil
              localSlot1_55 = nil
              sharedSlot1_56.current = nil
              sharedSlot1_57.current = nil
              sharedSlot1_58.current = nil
              localSlot1_59 = nil
              localSlot1_60 = nil
              localSlot1_61 = nil
              localSlot1_62 = nil
              localSlot1_63 = nil
              localSlot1_64 = nil
              localSlot1_65 = nil
              sharedSlot1_66.current = nil
              localSlot1_67 = nil
              localSlot1_68 = nil
              localSlot1_69 = nil
              sharedSlot1_70.current = nil
              localSlot1_71 = nil
              localSlot1_72 = nil
              localSlot1_73 = nil
              sharedSlot1_74.current = nil
              sharedSlot1_75.current = nil
              sharedSlot1_76.current = nil
              localSlot1_77 = nil
              localSlot1_78 = nil
              localSlot1_79 = nil
              sharedSlot1_80.current = nil
              sharedSlot1_81.current = nil
              sharedSlot1_82.current = nil
              sharedSlot1_83.current = nil
              sharedSlot1_84.current = nil
              sharedSlot1_85.current = nil
              sharedSlot1_86.current = nil
              sharedSlot1_87.current = nil
              sharedSlot1_88.current = nil
              sharedSlot1_89.current = nil
              sharedSlot1_90.current = nil
              sharedSlot1_91.current = nil
              sharedSlot1_92.current = nil
              sharedSlot1_93.current = nil
              sharedSlot1_94.current = nil
              sharedSlot1_95.current = nil
              sharedSlot1_96.current = nil
              sharedSlot1_97.current = nil
              sharedSlot1_98.current = nil
              sharedSlot1_99.current = nil
              localSlot1_100 = nil
              sharedSlot1_101.current = nil
              sharedSlot1_102.current = nil
              sharedSlot1_103.current = nil
              sharedSlot1_104.current = nil
              localSlot1_105 = nil
              localSlot1_106 = nil
              sharedSlot1_107.current = nil
              sharedSlot1_108.current = nil
              sharedSlot1_109.current = nil
              sharedSlot1_110.current = nil
              sharedSlot1_111.current = nil
              sharedSlot1_112.current = nil
              sharedSlot1_113.current = nil
              sharedSlot1_114.current = nil
              sharedSlot1_115.current = nil
              sharedSlot1_116.current = nil
              sharedSlot1_117.current = nil
              sharedSlot1_118.current = nil
              sharedSlot1_119.current = nil
              sharedSlot1_120.current = nil
              sharedSlot1_121.current = nil
              sharedSlot1_122.current = nil
              sharedSlot1_123.current = nil
              sharedSlot1_124.current = nil
              sharedSlot1_125.current = nil
              sharedSlot1_126.current = nil
              sharedSlot1_127.current = nil
              sharedSlot1_128.current = nil
              sharedSlot1_129.current = nil
              sharedSlot1_130.current = nil
              sharedSlot1_131.current = nil
              sharedSlot1_132.current = nil
              sharedSlot1_133.current = nil
              sharedSlot1_134.current = nil
              sharedSlot1_135.current = nil
              sharedSlot1_136.current = nil
              sharedSlot1_137.current = nil
              sharedSlot1_138.current = nil
              sharedSlot1_139.current = nil
              sharedSlot1_140.current = nil
              sharedSlot1_141.current = nil
              sharedSlot1_142.current = nil
              sharedSlot1_143.current = nil
              localSlot1_144 = nil
              localSlot1_145 = nil
              localSlot1_146 = nil
              localSlot1_147 = nil
              localSlot1_148 = nil
              localSlot1_149 = nil
              localSlot1_150 = nil
              localSlot1_151 = nil
              local invalidOpcode1_17699 = {}
              if invalidOpcode1_17699 >= 119 then end
            end
          end
        end
      else
        while true do
          continue
        end
      end
    end
    local function terminalRegion1_4096(...)
      if runtimeEnvironment.__UEDEOBF_GENERATION ~= runtimeGeneration then
        return
      end
      if not sharedSlot1_10.current then
        sharedSlot1_23.current = getfenv().getgenv
        sharedSlot1_23.current = sharedSlot1_23.current()
        sharedSlot1_23.current.UE_LOADED = true
        sharedSlot1_23.current = getfenv().Options
        sharedSlot1_25.current = getfenv().Toggles
        sharedSlot1_27.current = getfenv().Library
        getfenv().Options = sharedSlot1_23.current
        getfenv().Toggles = sharedSlot1_25.current
        getfenv().Library = sharedSlot1_27.current
        if not (not sharedSlot1_10.current) then
          sharedSlot1_23.current = true
          if not (not sharedSlot1_23.current) then
            sharedSlot1_23.current = getfenv().pcall
            sharedSlot1_24.current = getfenv().queue_on_teleport
            sharedSlot1_25.current = "\t\tif (not isfile(\"LOAD_PERSISTENT\")) then\n\t\t\treturn;\n\t\tend;\n\t\tscript_key, SILENT = \"%s\", isfile(\"LOAD_SILENTLY\");\n\t\tloadstring(game:HttpGet(\"https://api.luarmor.net/files/v4/loaders/b6956594687d0095f5afdd3e2a2056ad.lua\"))();\n\t\t"
            sharedSlot1_26.current = sharedSlot1_25.current
            sharedSlot1_25.current = sharedSlot1_25.current.format
            sharedSlot1_27.current = getfenv().script_key
            if not (sharedSlot1_27.current) then
              sharedSlot1_27.current = "?"
            end
            sharedSlot1_23.current(sharedSlot1_24.current, sharedSlot1_25.current(sharedSlot1_26.current, sharedSlot1_27.current))
          end
        end
        sharedSlot1_23.current = getfenv().game
        sharedSlot1_24.current = sharedSlot1_23.current
        sharedSlot1_23.current = sharedSlot1_23.current.IsLoaded
        sharedSlot1_23.current = sharedSlot1_23.current(sharedSlot1_24.current)
        if not (sharedSlot1_23.current) then
          sharedSlot1_23.current = getfenv().game
          sharedSlot1_23.current = sharedSlot1_23.current.Loaded
          sharedSlot1_24.current = sharedSlot1_23.current
          sharedSlot1_23.current = sharedSlot1_23.current.Wait
          sharedSlot1_23.current(sharedSlot1_24.current)
        end
        sharedSlot1_23.current = getfenv().cloneref
        sharedSlot1_24.current = getfenv().game
        sharedSlot1_25.current = sharedSlot1_24.current
        sharedSlot1_24.current = sharedSlot1_24.current.GetService
        sharedSlot1_26.current = "Lighting"
        sharedSlot1_23.current = sharedSlot1_23.current(sharedSlot1_24.current(sharedSlot1_25.current, sharedSlot1_26.current))
        sharedSlot1_24.current = getfenv().cloneref
        sharedSlot1_25.current = getfenv().game
        sharedSlot1_26.current = sharedSlot1_25.current
        sharedSlot1_25.current = sharedSlot1_25.current.GetService
        sharedSlot1_27.current = "Players"
        sharedSlot1_24.current = sharedSlot1_24.current(sharedSlot1_25.current(sharedSlot1_26.current, sharedSlot1_27.current))
        while true do
          sharedSlot1_25.current = getfenv().task
          sharedSlot1_25.current = sharedSlot1_25.current.wait
          sharedSlot1_25.current()
          sharedSlot1_25.current = getfenv().game
          sharedSlot1_26.current = sharedSlot1_25.current
          sharedSlot1_25.current = sharedSlot1_25.current.IsLoaded
          sharedSlot1_25.current = sharedSlot1_25.current(sharedSlot1_26.current)
          if not sharedSlot1_25.current then
            continue
          end
          sharedSlot1_26.current = sharedSlot1_23.current
          sharedSlot1_25.current = sharedSlot1_23.current.FindFirstChild
          sharedSlot1_27.current = "LoadingScreen"
          sharedSlot1_28.current = true
          sharedSlot1_25.current = sharedSlot1_25.current(sharedSlot1_26.current, sharedSlot1_27.current, sharedSlot1_28.current)
          if sharedSlot1_25.current then
            continue
          end
          sharedSlot1_25.current = (sharedSlot1_24.current[("LocalPlayer")])
          sharedSlot1_25.current = sharedSlot1_25.current.Character
          if sharedSlot1_25.current == localSlot1_0 then
            continue
          else
            break
          end
        end
        do
            sharedSlot1_24.current = function() end
        end
        sharedSlot1_25.current = {}
        sharedSlot1_26.current = getfenv().setfenv
        sharedSlot1_27.current = sharedSlot1_24.current
        sharedSlot1_28.current = sharedSlot1_25.current
        sharedSlot1_26.current(sharedSlot1_27.current, sharedSlot1_28.current)
        sharedSlot1_26.current = getfenv().task
        sharedSlot1_26.current = sharedSlot1_26.current.spawn
        do
            sharedSlot1_27.current = (function(capturedValue7074_1)
                return function(...)
                    local localSlot197_1, localSlot197_2
                    while true do
                      localSlot197_1 = getfenv().task
                      localSlot197_1 = localSlot197_1.wait
                      localSlot197_2 = 9000000000
                      localSlot197_1 = localSlot197_1(localSlot197_2)
                      if not localSlot197_1 then
                        break
                      else
                        localSlot197_1 = capturedValue7074_1
                        localSlot197_1()
                        continue
                      end
                    end
                    return
                end
            end)(sharedSlot1_24.current)
        end
        sharedSlot1_26.current(sharedSlot1_27.current)
        sharedSlot1_24, sharedSlot1_25, sharedSlot1_26, sharedSlot1_27, sharedSlot1_28, sharedSlot1_29, sharedSlot1_30, sharedSlot1_33, sharedSlot1_34, sharedSlot1_35, sharedSlot1_38, sharedSlot1_40 = { current = sharedSlot1_24.current }, { current = sharedSlot1_25.current }, { current = sharedSlot1_26.current }, { current = sharedSlot1_27.current }, { current = sharedSlot1_28.current }, { current = sharedSlot1_29.current }, { current = sharedSlot1_30.current }, { current = sharedSlot1_33.current }, { current = sharedSlot1_34.current }, { current = sharedSlot1_35.current }, { current = sharedSlot1_38.current }, { current = sharedSlot1_40.current }
        sharedSlot1_41, sharedSlot1_42, sharedSlot1_43, sharedSlot1_45, sharedSlot1_47, sharedSlot1_48, sharedSlot1_49, sharedSlot1_50, sharedSlot1_51, sharedSlot1_54, sharedSlot1_56, sharedSlot1_57 = { current = sharedSlot1_41.current }, { current = sharedSlot1_42.current }, { current = sharedSlot1_43.current }, { current = sharedSlot1_45.current }, { current = sharedSlot1_47.current }, { current = sharedSlot1_48.current }, { current = sharedSlot1_49.current }, { current = sharedSlot1_50.current }, { current = sharedSlot1_51.current }, { current = sharedSlot1_54.current }, { current = sharedSlot1_56.current }, { current = sharedSlot1_57.current }
        sharedSlot1_58, sharedSlot1_66, sharedSlot1_70, sharedSlot1_74, sharedSlot1_75, sharedSlot1_76, sharedSlot1_80, sharedSlot1_81, sharedSlot1_82, sharedSlot1_83, sharedSlot1_84, sharedSlot1_85 = { current = sharedSlot1_58.current }, { current = sharedSlot1_66.current }, { current = sharedSlot1_70.current }, { current = sharedSlot1_74.current }, { current = sharedSlot1_75.current }, { current = sharedSlot1_76.current }, { current = sharedSlot1_80.current }, { current = sharedSlot1_81.current }, { current = sharedSlot1_82.current }, { current = sharedSlot1_83.current }, { current = sharedSlot1_84.current }, { current = sharedSlot1_85.current }
        sharedSlot1_86, sharedSlot1_87, sharedSlot1_88, sharedSlot1_89, sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97 = { current = sharedSlot1_86.current }, { current = sharedSlot1_87.current }, { current = sharedSlot1_88.current }, { current = sharedSlot1_89.current }, { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }
        sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112 = { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }
        sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124 = { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }
        sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136 = { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }
        sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_24.current = sharedSlot1_12.current - 8610
        if sharedSlot1_24.current == 785 then
          sharedSlot1_24.current = getfenv().debug
          sharedSlot1_24.current = sharedSlot1_24.current.info
          sharedSlot1_25.current = getfenv().hookfunction
          sharedSlot1_26.current = getfenv().clonefunction
          sharedSlot1_27.current = sharedSlot1_12.current + 5792
          if sharedSlot1_27.current == 15187 then
            sharedSlot1_27.current = getfenv().isourclosure
            sharedSlot1_28.current = getfenv().isfunctionhooked
            sharedSlot1_30.current = getfenv().coroutine
            sharedSlot1_30.current = sharedSlot1_30.current.wrap
            localSlot1_31 = getfenv().pcall
            do
                sharedSlot1_29.current = (function(capturedValue1, capturedCell1, capturedCell2, capturedCell3, capturedCell4, capturedCell5, capturedCell6)
                    return function(localSlot185_1, localSlot185_2)
                        local localSlot185_0, localSlot185_3, localSlot185_4, localSlot185_5, localSlot185_6, localSlot185_7, localSlot185_8, localSlot185_9, localSlot185_10, localSlot185_11, localSlot185_12
                        localSlot185_3 = capturedValue1
                        localSlot185_4 = getfenv().restorefunction
                        localSlot185_5 = localSlot185_1
                        localSlot185_3(localSlot185_4, localSlot185_5)
                        localSlot185_3 = capturedCell1.current
                        localSlot185_4 = localSlot185_1
                        localSlot185_3 = localSlot185_3(localSlot185_4)
                        if localSlot185_3 then
                          do
