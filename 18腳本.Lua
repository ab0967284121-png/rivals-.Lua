                    controlFlow807_loopLimit = localSlot807_2 + 0
                    controlFlow807_loopCursor = localSlot807_1 - controlFlow807_loopStep
                    controlFlow807_loopCursor += controlFlow807_loopStep
                    if controlFlow807_loopStep <= 0 and controlFlow807_loopCursor >= controlFlow807_loopLimit or controlFlow807_loopCursor <= controlFlow807_loopLimit then
                      localSlot807_4 = controlFlow807_loopCursor
                      while true do
                        localSlot807_5 = {}
                        localSlot807_6 = 0
                        localSlot807_7 = 255
                        localSlot807_8 = 1
                        controlFlow807_nestedLoopContexts[#controlFlow807_nestedLoopContexts + 1] = { step = controlFlow807_loopStep, limit = controlFlow807_loopLimit, cursor = controlFlow807_loopCursor }
                        controlFlow807_loopStep = localSlot807_8 + 0
                        controlFlow807_loopLimit = localSlot807_7 + 0
                        controlFlow807_loopCursor = localSlot807_6 - controlFlow807_loopStep
                        while true do
                          controlFlow807_loopCursor += controlFlow807_loopStep
                          if controlFlow807_loopStep <= 0 and controlFlow807_loopCursor >= controlFlow807_loopLimit or controlFlow807_loopCursor <= controlFlow807_loopLimit then
                            localSlot807_9 = controlFlow807_loopCursor
                            localSlot807_10 = capturedValue2
                            localSlot807_11 = capturedValue1
                            localSlot807_11 = localSlot807_11()
                            localSlot807_12 = capturedValue1
                            localSlot807_10 = localSlot807_10(localSlot807_11, localSlot807_12())
                            localSlot807_11 = capturedValue2
                            localSlot807_12 = capturedValue1
                            localSlot807_12 = localSlot807_12()
                            localSlot807_13 = capturedValue1
                            localSlot807_11 = localSlot807_11(localSlot807_12, localSlot807_13())
                            localSlot807_5[localSlot807_10] = localSlot807_11
                            localSlot807_10 = capturedValue2
                            localSlot807_11 = capturedValue1
                            localSlot807_11 = localSlot807_11()
                            localSlot807_12 = capturedValue1
                            localSlot807_10 = localSlot807_10(localSlot807_11, localSlot807_12())
                            localSlot807_11 = capturedValue2
                            localSlot807_12 = capturedValue1
                            localSlot807_12 = localSlot807_12()
                            localSlot807_13 = capturedValue1
                            localSlot807_11 = localSlot807_11(localSlot807_12, localSlot807_13())
                            localSlot807_5[localSlot807_10] = localSlot807_11
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow807_priorLoopContext30 = standardTable.remove(controlFlow807_nestedLoopContexts)
                        controlFlow807_loopStep = controlFlow807_priorLoopContext30.step
                        controlFlow807_loopLimit = controlFlow807_priorLoopContext30.limit
                        controlFlow807_loopCursor = controlFlow807_priorLoopContext30.cursor
                        localSlot807_6 = 1
                        localSlot807_7 = capturedValue1
                        localSlot807_7 = localSlot807_7()
                        localSlot807_8 = (1)
                        controlFlow807_nestedLoopContexts[#controlFlow807_nestedLoopContexts + 1] = { step = controlFlow807_loopStep, limit = controlFlow807_loopLimit, cursor = controlFlow807_loopCursor }
                        controlFlow807_loopStep = localSlot807_8 + 0
                        controlFlow807_loopLimit = localSlot807_7 + 0
                        controlFlow807_loopCursor = localSlot807_6 - controlFlow807_loopStep
                        while true do
                          controlFlow807_loopCursor += controlFlow807_loopStep
                          if controlFlow807_loopStep <= 0 and controlFlow807_loopCursor >= controlFlow807_loopLimit or controlFlow807_loopCursor <= controlFlow807_loopLimit then
                            localSlot807_9 = controlFlow807_loopCursor
                            localSlot807_10 = 0
                            localSlot807_11 = (255)
                            localSlot807_12 = 1
                            controlFlow807_nestedLoopContexts[#controlFlow807_nestedLoopContexts + 1] = { step = controlFlow807_loopStep, limit = controlFlow807_loopLimit, cursor = controlFlow807_loopCursor }
                            controlFlow807_loopStep = localSlot807_12 + 0
                            controlFlow807_loopLimit = localSlot807_11 + 0
                            controlFlow807_loopCursor = localSlot807_10 - controlFlow807_loopStep
                            while true do
                              controlFlow807_loopCursor += controlFlow807_loopStep
                              if controlFlow807_loopStep <= 0 and controlFlow807_loopCursor >= controlFlow807_loopLimit or controlFlow807_loopCursor <= controlFlow807_loopLimit then
                                localSlot807_13 = controlFlow807_loopCursor
                                localSlot807_14 = capturedValue3
                                localSlot807_14 = localSlot807_14()
                                if not (not localSlot807_14) then
                                  localSlot807_14 = capturedValue1
                                  localSlot807_14 = localSlot807_14()
                                end
                                localSlot807_15 = capturedValue3
                                localSlot807_15 = localSlot807_15()
                                localSlot807_15 = localSlot807_5[localSlot807_15]
                                if not (localSlot807_15) then
                                  localSlot807_15 = capturedValue2
                                  localSlot807_16 = capturedValue3
                                  localSlot807_16 = localSlot807_16()
                                  localSlot807_17 = capturedValue3
                                  localSlot807_15 = localSlot807_15(localSlot807_16, localSlot807_17())
                                end
                                localSlot807_5[localSlot807_14] = localSlot807_15
                                localSlot807_14 = capturedValue1
                                localSlot807_14 = localSlot807_14()
                                localSlot807_15 = capturedValue3
                                localSlot807_15 = localSlot807_15()
                                if not (not localSlot807_15) then
                                  localSlot807_15 = capturedValue3
                                  localSlot807_15 = localSlot807_15()
                                end
                                localSlot807_5[localSlot807_14] = localSlot807_15
                                localSlot807_14 = capturedValue4
                                localSlot807_15 = capturedValue3
                                localSlot807_15 = localSlot807_15()
                                localSlot807_16 = capturedValue1
                                localSlot807_14 = localSlot807_14(localSlot807_15, localSlot807_16())
                                localSlot807_15 = table.create(1)
                                localSlot807_16 = capturedValue3
                                localSlot807_16 = localSlot807_16()
                                localSlot807_17 = capturedValue1
                                local controlFlow807_openListValues21 = table.pack(localSlot807_16, localSlot807_17())
                                for controlFlow807_openListIndex21 = 1, controlFlow807_openListValues21.n do
                                  localSlot807_15[1 + controlFlow807_openListIndex21 - 1] = controlFlow807_openListValues21[controlFlow807_openListIndex21]
                                end
                                localSlot807_5[localSlot807_14] = localSlot807_15
                                continue
                              else
                                break
                              end
                            end
                            local controlFlow807_priorLoopContext75 = standardTable.remove(controlFlow807_nestedLoopContexts)
                            controlFlow807_loopStep = controlFlow807_priorLoopContext75.step
                            controlFlow807_loopLimit = controlFlow807_priorLoopContext75.limit
                            controlFlow807_loopCursor = controlFlow807_priorLoopContext75.cursor
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow807_priorLoopContext154 = standardTable.remove(controlFlow807_nestedLoopContexts)
                        controlFlow807_loopStep = controlFlow807_priorLoopContext154.step
                        controlFlow807_loopLimit = controlFlow807_priorLoopContext154.limit
                        controlFlow807_loopCursor = controlFlow807_priorLoopContext154.cursor
                        continue
                      end
                    else
                      local controlFlow807_priorLoopContext204 = standardTable.remove(controlFlow807_nestedLoopContexts)
                      controlFlow807_loopStep = controlFlow807_priorLoopContext204.step
                      controlFlow807_loopLimit = controlFlow807_priorLoopContext204.limit
                      controlFlow807_loopCursor = controlFlow807_priorLoopContext204.cursor
                      localSlot807_1 = capturedValue2
                      localSlot807_2 = capturedValue3
                      localSlot807_2 = localSlot807_2()
                      localSlot807_3 = capturedValue1
                      return localSlot807_1(localSlot807_2, localSlot807_3())
                    end
                end
            end)(localSlot528_7, localSlot528_5, localSlot528_8, localSlot528_6)
        end
        while true do
          localSlot528_10 = localSlot528_9
          localSlot528_10 = localSlot528_10()
          if not localSlot528_10 then
            break
          else
            localSlot528_10 = localSlot528_9
            localSlot528_10()
            continue
          end
        end
        return
    end
end

local function createClosure454()
    return function(...)
        local localSlot454_0, localSlot454_1, localSlot454_2
        do
            localSlot454_1 = function(...)
                local localSlot776_1, localSlot776_2, localSlot776_4, localSlot776_5, localSlot776_6, localSlot776_7, localSlot776_8, localSlot776_9, localSlot776_10
                localSlot776_1 = getfenv().string
                localSlot776_1 = localSlot776_1.byte
                localSlot776_2 = getfenv().string
                localSlot776_2 = localSlot776_2.rep
                localSlot776_4 = localSlot776_2
                localSlot776_5 = " "
                localSlot776_6 = 8
                localSlot776_4 = localSlot776_4(localSlot776_5, localSlot776_6)
                do
                    localSlot776_5 = function(localSlot880_1, localSlot880_2)
                        local localSlot880_3, localSlot880_4, localSlot880_5, localSlot880_6, localSlot880_7
                        localSlot880_3 = 1
                        localSlot880_4 = 0
                        while true do
                          if not (0 < localSlot880_1) then
                            break
                          else
                            if not (0 < localSlot880_2) then
                              break
                            else
                              localSlot880_5 = localSlot880_1 % 2
                              localSlot880_6 = localSlot880_2 % 2
                              if not (localSlot880_5 == localSlot880_6) then
                                localSlot880_4 = localSlot880_4 + localSlot880_3
                              end
                              localSlot880_7 = localSlot880_1 - localSlot880_5
                              localSlot880_1 = localSlot880_7 / 2
                              localSlot880_7 = localSlot880_2 - localSlot880_6
                              localSlot880_2 = localSlot880_7 / 2
                              localSlot880_3 = localSlot880_3 * 2
                              continue
                            end
                          end
                        end
                        if not (not (localSlot880_1 < localSlot880_2)) then
                          localSlot880_1 = localSlot880_2
                        end
                        while true do
                          if not (0 < localSlot880_1) then
                            break
                          else
                            localSlot880_5 = localSlot880_1 % 2
                            if not (not (0 < localSlot880_5)) then
                              localSlot880_4 = ((localSlot880_4) + (localSlot880_3))
                            end
                            localSlot880_6 = localSlot880_1 - localSlot880_5
                            localSlot880_1 = localSlot880_6 / 2
                            localSlot880_3 = localSlot880_3 * 2
                            continue
                          end
                        end
                        localSlot880_5 = localSlot880_4
                        return localSlot880_5
                    end
                end
                do
                    localSlot776_6 = function(localSlot881_1, localSlot881_2, localSlot881_3)
                        local localSlot881_4, localSlot881_5, localSlot881_6
                        if not localSlot881_3 then
                          localSlot881_4 = localSlot881_2 - 1
                          localSlot881_4 = 2 ^ localSlot881_4
                          localSlot881_5 = localSlot881_4 + localSlot881_4
                          localSlot881_5 = localSlot881_1 % localSlot881_5
                          localSlot881_5 = localSlot881_5 >= localSlot881_4
                          if not (not localSlot881_5) then
                            localSlot881_5 = (1)
                          end
                          if not (localSlot881_5) then
                            localSlot881_5 = 0
                          end
                          return localSlot881_5
                        else
                          localSlot881_4 = localSlot881_2 - 1
                          localSlot881_4 = 2 ^ localSlot881_4
                          localSlot881_4 = localSlot881_1 / localSlot881_4
                          localSlot881_5 = localSlot881_3 - 1
                          localSlot881_6 = localSlot881_2 - 1
                          localSlot881_5 = localSlot881_5 - localSlot881_6
                          localSlot881_5 = localSlot881_5 + 1
                          localSlot881_5 = 2 ^ localSlot881_5
                          localSlot881_4 = localSlot881_4 % localSlot881_5
                          localSlot881_5 = localSlot881_4 % 1
                          localSlot881_5 = localSlot881_4 - localSlot881_5
                          return localSlot881_5
                        end
                    end
                end
                do
                    localSlot776_7 = (function(capturedValue1, capturedValue2, capturedValue3)
                        return function(...)
                            local localSlot882_1, localSlot882_2, localSlot882_3, localSlot882_4, localSlot882_5, localSlot882_6, localSlot882_7, localSlot882_8
                            localSlot882_1 = capturedValue1
                            localSlot882_2 = capturedValue2
                            localSlot882_3 = 1
                            localSlot882_4 = 4
                            localSlot882_1, localSlot882_2, localSlot882_3, localSlot882_4 = localSlot882_1(localSlot882_2, localSlot882_3, localSlot882_4)
                            localSlot882_5 = capturedValue3
                            localSlot882_6 = (localSlot882_4)
                            localSlot882_7 = 64
                            localSlot882_5 = localSlot882_5(localSlot882_6, localSlot882_7)
                            localSlot882_5 = localSlot882_5 * 16777216
                            localSlot882_6 = capturedValue3
                            localSlot882_7 = localSlot882_3
                            localSlot882_8 = 32
                            localSlot882_6 = localSlot882_6(localSlot882_7, localSlot882_8)
                            localSlot882_6 = localSlot882_6 * 65536
                            localSlot882_5 = localSlot882_5 + localSlot882_6
                            localSlot882_6 = capturedValue3
                            localSlot882_7 = (localSlot882_2)
                            localSlot882_8 = 16
                            localSlot882_6 = localSlot882_6(localSlot882_7, localSlot882_8)
                            localSlot882_6 = localSlot882_6 * 256
                            localSlot882_5 = ((localSlot882_5) + (localSlot882_6))
                            localSlot882_6 = capturedValue3
                            localSlot882_7 = localSlot882_1
                            localSlot882_8 = 8
                            localSlot882_6 = localSlot882_6(localSlot882_7, localSlot882_8)
                            localSlot882_5 = localSlot882_5 + localSlot882_6
                            return localSlot882_5
                        end
                    end)(localSlot776_1, localSlot776_4, localSlot776_5)
                end
                do
                    localSlot776_8 = (function(capturedValue1, capturedValue2)
                        return function(...)
                            local localSlot883_1, localSlot883_2, localSlot883_3, localSlot883_4, localSlot883_5, localSlot883_6, localSlot883_7, localSlot883_8
                            localSlot883_1 = capturedValue1
                            localSlot883_1 = localSlot883_1()
                            localSlot883_2 = capturedValue1
                            localSlot883_2 = localSlot883_2()
                            localSlot883_3 = 1
                            localSlot883_4 = capturedValue2
                            localSlot883_5 = localSlot883_2
                            localSlot883_6 = 1
                            localSlot883_7 = 20
                            localSlot883_4 = localSlot883_4(localSlot883_5, localSlot883_6, localSlot883_7)
                            localSlot883_4 = localSlot883_4 * 4294967296
                            localSlot883_4 = localSlot883_4 + localSlot883_1
                            localSlot883_5 = capturedValue2
                            localSlot883_6 = (localSlot883_2)
                            localSlot883_7 = 21
                            localSlot883_8 = 31
                            localSlot883_5 = localSlot883_5(localSlot883_6, localSlot883_7, localSlot883_8)
                            localSlot883_6 = capturedValue2
                            localSlot883_7 = localSlot883_2
                            localSlot883_8 = 32
                            localSlot883_6 = localSlot883_6(localSlot883_7, localSlot883_8)
                            localSlot883_6 = 1 ^ localSlot883_6
                            localSlot883_6 = -localSlot883_6
                            if localSlot883_5 ~= 0 then
                              if localSlot883_5 ~= 2047 then
                                localSlot883_7 = localSlot883_5 - 1023
                                localSlot883_7 = 2 ^ localSlot883_7
                                localSlot883_7 = localSlot883_6 * localSlot883_7
                                localSlot883_8 = localSlot883_4 / 4503599627370496
                                localSlot883_8 = ((localSlot883_3) + (localSlot883_8))
                                localSlot883_7 = localSlot883_7 * localSlot883_8
                                return localSlot883_7
                              else
                                localSlot883_7 = localSlot883_4 == 0
                                if not (not localSlot883_7) then
                                  localSlot883_7 = localSlot883_6 * 1
                                  localSlot883_7 = localSlot883_7 / 0
                                end
                                if not (localSlot883_7) then
                                  localSlot883_7 = localSlot883_6 * 0
                                  localSlot883_7 = localSlot883_7 / 0
                                end
                                return localSlot883_7
                              end
                            else
                              if localSlot883_4 ~= 0 then
                                localSlot883_5 = 1
                                localSlot883_3 = 0
                                localSlot883_7 = localSlot883_5 - 1023
                                localSlot883_7 = 2 ^ localSlot883_7
                                localSlot883_7 = localSlot883_6 * localSlot883_7
                                localSlot883_8 = localSlot883_4 / 4503599627370496
                                localSlot883_8 = ((localSlot883_3) + (localSlot883_8))
                                localSlot883_7 = localSlot883_7 * localSlot883_8
                                return localSlot883_7
                              else
                                localSlot883_7 = localSlot883_6 * 0
                                return localSlot883_7
                              end
                            end
                        end
                    end)(localSlot776_7, localSlot776_6)
                end
                do
                    localSlot776_9 = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                        return function(...)
                            local localSlot879_1, localSlot879_2, localSlot879_3, localSlot879_4, localSlot879_5, localSlot879_6, localSlot879_7, localSlot879_8, localSlot879_9, localSlot879_10, localSlot879_11, localSlot879_12, localSlot879_13, localSlot879_14, localSlot879_15, localSlot879_16, localSlot879_17
                            local controlFlow879_nestedLoopContexts = {}
                            local controlFlow879_loopStep, controlFlow879_loopLimit, controlFlow879_loopCursor, controlFlow879_iteratorValue1, controlFlow879_iteratorValue2, controlFlow879_iteratorValue3
                            localSlot879_1 = 1
                            localSlot879_2 = capturedValue1
                            localSlot879_2 = localSlot879_2()
                            localSlot879_3 = 1
                            controlFlow879_nestedLoopContexts[#controlFlow879_nestedLoopContexts + 1] = { step = controlFlow879_loopStep, limit = controlFlow879_loopLimit, cursor = controlFlow879_loopCursor }
                            controlFlow879_loopStep = localSlot879_3 + 0
                            controlFlow879_loopLimit = localSlot879_2 + 0
                            controlFlow879_loopCursor = localSlot879_1 - controlFlow879_loopStep
                            controlFlow879_loopCursor += controlFlow879_loopStep
                            if controlFlow879_loopStep <= 0 and controlFlow879_loopCursor >= controlFlow879_loopLimit or controlFlow879_loopCursor <= controlFlow879_loopLimit then
                              localSlot879_4 = controlFlow879_loopCursor
                              while true do
                                localSlot879_5 = {}
                                localSlot879_6 = 0
                                localSlot879_7 = 255
                                localSlot879_8 = 1
                                controlFlow879_nestedLoopContexts[#controlFlow879_nestedLoopContexts + 1] = { step = controlFlow879_loopStep, limit = controlFlow879_loopLimit, cursor = controlFlow879_loopCursor }
                                controlFlow879_loopStep = localSlot879_8 + 0
                                controlFlow879_loopLimit = localSlot879_7 + 0
                                controlFlow879_loopCursor = localSlot879_6 - controlFlow879_loopStep
                                while true do
                                  controlFlow879_loopCursor += controlFlow879_loopStep
                                  if controlFlow879_loopStep <= 0 and controlFlow879_loopCursor >= controlFlow879_loopLimit or controlFlow879_loopCursor <= controlFlow879_loopLimit then
                                    localSlot879_9 = controlFlow879_loopCursor
                                    localSlot879_10 = capturedValue2
                                    localSlot879_11 = capturedValue1
                                    localSlot879_11 = localSlot879_11()
                                    localSlot879_12 = capturedValue1
                                    localSlot879_10 = localSlot879_10(localSlot879_11, localSlot879_12())
                                    localSlot879_11 = capturedValue2
                                    localSlot879_12 = capturedValue1
                                    localSlot879_12 = localSlot879_12()
                                    localSlot879_13 = capturedValue1
                                    localSlot879_11 = localSlot879_11(localSlot879_12, localSlot879_13())
                                    localSlot879_5[localSlot879_10] = localSlot879_11
                                    localSlot879_10 = capturedValue2
                                    localSlot879_11 = capturedValue1
                                    localSlot879_11 = localSlot879_11()
                                    localSlot879_12 = capturedValue1
                                    localSlot879_10 = localSlot879_10(localSlot879_11, localSlot879_12())
                                    localSlot879_11 = capturedValue2
                                    localSlot879_12 = capturedValue1
                                    localSlot879_12 = localSlot879_12()
                                    localSlot879_13 = capturedValue1
                                    localSlot879_11 = localSlot879_11(localSlot879_12, localSlot879_13())
                                    localSlot879_5[localSlot879_10] = localSlot879_11
                                    continue
                                  else
                                    break
                                  end
                                end
                                local controlFlow879_priorLoopContext189 = standardTable.remove(controlFlow879_nestedLoopContexts)
                                controlFlow879_loopStep = controlFlow879_priorLoopContext189.step
                                controlFlow879_loopLimit = controlFlow879_priorLoopContext189.limit
                                controlFlow879_loopCursor = controlFlow879_priorLoopContext189.cursor
                                localSlot879_6 = 1
                                localSlot879_7 = capturedValue1
                                localSlot879_7 = localSlot879_7()
                                localSlot879_8 = 1
                                controlFlow879_nestedLoopContexts[#controlFlow879_nestedLoopContexts + 1] = { step = controlFlow879_loopStep, limit = controlFlow879_loopLimit, cursor = controlFlow879_loopCursor }
                                controlFlow879_loopStep = localSlot879_8 + 0
                                controlFlow879_loopLimit = localSlot879_7 + 0
                                controlFlow879_loopCursor = localSlot879_6 - controlFlow879_loopStep
                                while true do
                                  controlFlow879_loopCursor += controlFlow879_loopStep
                                  if controlFlow879_loopStep <= 0 and controlFlow879_loopCursor >= controlFlow879_loopLimit or controlFlow879_loopCursor <= controlFlow879_loopLimit then
                                    localSlot879_9 = controlFlow879_loopCursor
                                    localSlot879_10 = 0
                                    localSlot879_11 = 255
                                    localSlot879_12 = 1
                                    controlFlow879_nestedLoopContexts[#controlFlow879_nestedLoopContexts + 1] = { step = controlFlow879_loopStep, limit = controlFlow879_loopLimit, cursor = controlFlow879_loopCursor }
                                    controlFlow879_loopStep = localSlot879_12 + 0
                                    controlFlow879_loopLimit = localSlot879_11 + 0
                                    controlFlow879_loopCursor = localSlot879_10 - controlFlow879_loopStep
                                    while true do
                                      controlFlow879_loopCursor += controlFlow879_loopStep
                                      if controlFlow879_loopStep <= 0 and controlFlow879_loopCursor >= controlFlow879_loopLimit or controlFlow879_loopCursor <= controlFlow879_loopLimit then
                                        localSlot879_13 = controlFlow879_loopCursor
                                        localSlot879_14 = capturedValue3
                                        localSlot879_14 = localSlot879_14()
                                        if not (not localSlot879_14) then
                                          localSlot879_14 = capturedValue1
                                          localSlot879_14 = localSlot879_14()
                                        end
                                        localSlot879_15 = capturedValue3
                                        localSlot879_15 = localSlot879_15()
                                        localSlot879_15 = localSlot879_5[localSlot879_15]
                                        if not (localSlot879_15) then
                                          localSlot879_15 = capturedValue2
                                          localSlot879_16 = capturedValue3
                                          localSlot879_16 = localSlot879_16()
                                          localSlot879_17 = capturedValue3
                                          localSlot879_15 = localSlot879_15(localSlot879_16, localSlot879_17())
                                        end
                                        localSlot879_5[localSlot879_14] = localSlot879_15
                                        localSlot879_14 = capturedValue1
                                        localSlot879_14 = localSlot879_14()
                                        localSlot879_15 = capturedValue3
                                        localSlot879_15 = localSlot879_15()
                                        if not (not localSlot879_15) then
                                          localSlot879_15 = capturedValue3
                                          localSlot879_15 = localSlot879_15()
                                        end
                                        localSlot879_5[localSlot879_14] = localSlot879_15
                                        localSlot879_14 = capturedValue4
                                        localSlot879_15 = capturedValue3
                                        localSlot879_15 = localSlot879_15()
                                        localSlot879_16 = capturedValue1
                                        localSlot879_14 = localSlot879_14(localSlot879_15, localSlot879_16())
                                        localSlot879_15 = table.create(1)
                                        localSlot879_16 = capturedValue3
                                        localSlot879_16 = localSlot879_16()
                                        localSlot879_17 = capturedValue1
                                        local controlFlow879_openListValues251 = table.pack(localSlot879_16, localSlot879_17())
                                        for controlFlow879_openListIndex251 = 1, controlFlow879_openListValues251.n do
                                          localSlot879_15[1 + controlFlow879_openListIndex251 - 1] = controlFlow879_openListValues251[controlFlow879_openListIndex251]
                                        end
                                        localSlot879_5[localSlot879_14] = localSlot879_15
                                        continue
                                      else
                                        break
                                      end
                                    end
                                    local controlFlow879_priorLoopContext149 = standardTable.remove(controlFlow879_nestedLoopContexts)
                                    controlFlow879_loopStep = controlFlow879_priorLoopContext149.step
                                    controlFlow879_loopLimit = controlFlow879_priorLoopContext149.limit
                                    controlFlow879_loopCursor = controlFlow879_priorLoopContext149.cursor
                                    continue
                                  else
                                    break
                                  end
                                end
                                local controlFlow879_priorLoopContext132 = standardTable.remove(controlFlow879_nestedLoopContexts)
                                controlFlow879_loopStep = controlFlow879_priorLoopContext132.step
                                controlFlow879_loopLimit = controlFlow879_priorLoopContext132.limit
                                controlFlow879_loopCursor = controlFlow879_priorLoopContext132.cursor
                                continue
                              end
                            else
                              local controlFlow879_priorLoopContext33 = standardTable.remove(controlFlow879_nestedLoopContexts)
                              controlFlow879_loopStep = controlFlow879_priorLoopContext33.step
                              controlFlow879_loopLimit = controlFlow879_priorLoopContext33.limit
                              controlFlow879_loopCursor = controlFlow879_priorLoopContext33.cursor
                              localSlot879_1 = capturedValue2
                              localSlot879_2 = capturedValue3
                              localSlot879_2 = localSlot879_2()
                              localSlot879_3 = capturedValue1
                              return localSlot879_1(localSlot879_2, localSlot879_3())
                            end
                        end
                    end)(localSlot776_7, localSlot776_5, localSlot776_8, localSlot776_6)
                end
                while true do
                  localSlot776_10 = localSlot776_9
                  localSlot776_10 = localSlot776_10()
                  if not localSlot776_10 then
                    break
                  else
                    localSlot776_10 = localSlot776_9
                    localSlot776_10()
                    continue
                  end
                end
                return
            end
        end
        localSlot454_1()
        localSlot454_0 = nil
        localSlot454_1 = nil
        localSlot454_1 = nil
        localSlot454_2 = nil
        local invalidOpcode454_29 = {}
        if invalidOpcode454_29 >= 119 then end
    end
end

local function createClosure455()
    return function(...)
        local localSlot455_1, localSlot455_2, localSlot455_4, localSlot455_5, localSlot455_6, localSlot455_7, localSlot455_8, localSlot455_9, localSlot455_10
        localSlot455_1 = getfenv().string
        localSlot455_1 = localSlot455_1.byte
        localSlot455_2 = getfenv().string
        localSlot455_2 = localSlot455_2.rep
        localSlot455_4 = localSlot455_2
        localSlot455_5 = " "
        localSlot455_6 = (8)
        localSlot455_4 = localSlot455_4(localSlot455_5, localSlot455_6)
        do
            localSlot455_5 = function(localSlot777_1, localSlot777_2)
                local localSlot777_3, localSlot777_4, localSlot777_5, localSlot777_6, localSlot777_7
                localSlot777_3 = 1
                localSlot777_4 = 0
                while true do
                  if not (0 < localSlot777_1) then
                    break
                  else
                    if not (0 < localSlot777_2) then
                      break
                    else
                      localSlot777_5 = localSlot777_1 % 2
                      localSlot777_6 = localSlot777_2 % 2
                      if not (localSlot777_5 == localSlot777_6) then
                        localSlot777_4 = localSlot777_4 + localSlot777_3
                      end
                      localSlot777_7 = localSlot777_1 - localSlot777_5
                      localSlot777_1 = localSlot777_7 / 2
                      localSlot777_7 = localSlot777_2 - localSlot777_6
                      localSlot777_2 = localSlot777_7 / 2
                      localSlot777_3 = localSlot777_3 * 2
                      continue
                    end
                  end
                end
                if not (not (localSlot777_1 < localSlot777_2)) then
                  localSlot777_1 = localSlot777_2
                end
                while true do
                  if not (0 < localSlot777_1) then
                    break
                  else
                    localSlot777_5 = localSlot777_1 % 2
                    if not (not (0 < localSlot777_5)) then
                      localSlot777_4 = localSlot777_4 + localSlot777_3
                    end
                    localSlot777_6 = localSlot777_1 - localSlot777_5
                    localSlot777_1 = localSlot777_6 / 2
                    localSlot777_3 = localSlot777_3 * 2
                    continue
                  end
                end
                localSlot777_5 = localSlot777_4
                return localSlot777_5
            end
        end
        do
            localSlot455_6 = function(localSlot778_1, localSlot778_2, localSlot778_3)
                local localSlot778_4, localSlot778_5, localSlot778_6
                if not localSlot778_3 then
                  localSlot778_4 = localSlot778_2 - 1
                  localSlot778_4 = 2 ^ localSlot778_4
                  localSlot778_5 = ((localSlot778_4) + (localSlot778_4))
                  localSlot778_5 = localSlot778_1 % localSlot778_5
                  localSlot778_5 = localSlot778_5 >= localSlot778_4
                  if not (not localSlot778_5) then
                    localSlot778_5 = 1
                  end
                  if not (localSlot778_5) then
                    localSlot778_5 = 0
                  end
                  return localSlot778_5
                else
                  localSlot778_4 = localSlot778_2 - 1
                  localSlot778_4 = 2 ^ localSlot778_4
                  localSlot778_4 = localSlot778_1 / localSlot778_4
                  localSlot778_5 = localSlot778_3 - 1
                  localSlot778_6 = localSlot778_2 - 1
                  localSlot778_5 = localSlot778_5 - localSlot778_6
                  localSlot778_5 = localSlot778_5 + 1
                  localSlot778_5 = 2 ^ localSlot778_5
                  localSlot778_4 = localSlot778_4 % localSlot778_5
                  localSlot778_5 = localSlot778_4 % 1
                  localSlot778_5 = localSlot778_4 - localSlot778_5
                  return localSlot778_5
                end
            end
        end
        do
            localSlot455_7 = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(...)
                    local localSlot779_1, localSlot779_2, localSlot779_3, localSlot779_4, localSlot779_5, localSlot779_6, localSlot779_7, localSlot779_8
                    localSlot779_1 = capturedValue1
                    localSlot779_2 = capturedValue2
                    localSlot779_3 = (1)
                    localSlot779_4 = 4
                    localSlot779_1, localSlot779_2, localSlot779_3, localSlot779_4 = localSlot779_1(localSlot779_2, localSlot779_3, localSlot779_4)
                    localSlot779_5 = capturedValue3
                    localSlot779_6 = (localSlot779_4)
                    localSlot779_7 = 64
                    localSlot779_5 = localSlot779_5(localSlot779_6, localSlot779_7)
                    localSlot779_5 = localSlot779_5 * 16777216
                    localSlot779_6 = capturedValue3
                    localSlot779_7 = (localSlot779_3)
                    localSlot779_8 = 32
                    localSlot779_6 = localSlot779_6(localSlot779_7, localSlot779_8)
                    localSlot779_6 = localSlot779_6 * 65536
                    localSlot779_5 = localSlot779_5 + localSlot779_6
                    localSlot779_6 = capturedValue3
                    localSlot779_7 = localSlot779_2
                    localSlot779_8 = 16
                    localSlot779_6 = localSlot779_6(localSlot779_7, localSlot779_8)
                    localSlot779_6 = localSlot779_6 * 256
                    localSlot779_5 = localSlot779_5 + localSlot779_6
                    localSlot779_6 = capturedValue3
                    localSlot779_7 = (localSlot779_1)
                    localSlot779_8 = 8
                    localSlot779_6 = localSlot779_6(localSlot779_7, localSlot779_8)
                    localSlot779_5 = localSlot779_5 + localSlot779_6
                    return localSlot779_5
                end
            end)(localSlot455_1, localSlot455_4, localSlot455_5)
        end
        do
            localSlot455_8 = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot780_1, localSlot780_2, localSlot780_3, localSlot780_4, localSlot780_5, localSlot780_6, localSlot780_7, localSlot780_8
                    localSlot780_1 = capturedValue1
                    localSlot780_1 = localSlot780_1()
                    localSlot780_2 = capturedValue1
                    localSlot780_2 = localSlot780_2()
                    localSlot780_3 = 1
                    localSlot780_4 = capturedValue2
                    localSlot780_5 = localSlot780_2
                    localSlot780_6 = 1
                    localSlot780_7 = 20
                    localSlot780_4 = localSlot780_4(localSlot780_5, localSlot780_6, localSlot780_7)
                    localSlot780_4 = localSlot780_4 * 4294967296
                    localSlot780_4 = localSlot780_4 + localSlot780_1
                    localSlot780_5 = capturedValue2
                    localSlot780_6 = localSlot780_2
                    localSlot780_7 = 21
                    localSlot780_8 = (31)
                    localSlot780_5 = localSlot780_5(localSlot780_6, localSlot780_7, localSlot780_8)
                    localSlot780_6 = capturedValue2
                    localSlot780_7 = localSlot780_2
                    localSlot780_8 = 32
                    localSlot780_6 = localSlot780_6(localSlot780_7, localSlot780_8)
                    localSlot780_6 = 1 ^ localSlot780_6
                    localSlot780_6 = -localSlot780_6
                    if localSlot780_5 ~= 0 then
                      if localSlot780_5 ~= 2047 then
                        localSlot780_7 = localSlot780_5 - 1023
                        localSlot780_7 = 2 ^ localSlot780_7
                        localSlot780_7 = localSlot780_6 * localSlot780_7
                        localSlot780_8 = localSlot780_4 / 4503599627370496
                        localSlot780_8 = localSlot780_3 + localSlot780_8
                        localSlot780_7 = localSlot780_7 * localSlot780_8
                        return localSlot780_7
                      else
                        localSlot780_7 = localSlot780_4 == 0
                        if not (not localSlot780_7) then
                          localSlot780_7 = localSlot780_6 * 1
                          localSlot780_7 = localSlot780_7 / 0
                        end
                        if not (localSlot780_7) then
                          localSlot780_7 = localSlot780_6 * 0
                          localSlot780_7 = localSlot780_7 / 0
                        end
                        return localSlot780_7
                      end
                    else
                      if localSlot780_4 ~= 0 then
                        localSlot780_5 = 1
                        localSlot780_3 = (0)
                        localSlot780_7 = localSlot780_5 - 1023
                        localSlot780_7 = 2 ^ localSlot780_7
                        localSlot780_7 = localSlot780_6 * localSlot780_7
                        localSlot780_8 = localSlot780_4 / 4503599627370496
                        localSlot780_8 = localSlot780_3 + localSlot780_8
                        localSlot780_7 = localSlot780_7 * localSlot780_8
                        return localSlot780_7
                      else
                        localSlot780_7 = localSlot780_6 * 0
                        return localSlot780_7
                      end
                    end
                end
            end)(localSlot455_7, localSlot455_6)
        end
        do
            localSlot455_9 = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                return function(...)
                    local localSlot781_1, localSlot781_2, localSlot781_3, localSlot781_4, localSlot781_5, localSlot781_6, localSlot781_7, localSlot781_8, localSlot781_9, localSlot781_10, localSlot781_11, localSlot781_12, localSlot781_13, localSlot781_14, localSlot781_15, localSlot781_16, localSlot781_17
                    local controlFlow781_nestedLoopContexts = {}
                    local controlFlow781_loopStep, controlFlow781_loopLimit, controlFlow781_loopCursor, controlFlow781_iteratorValue1, controlFlow781_iteratorValue2, controlFlow781_iteratorValue3
                    localSlot781_1 = 1
                    localSlot781_2 = capturedValue1
                    localSlot781_2 = localSlot781_2()
                    localSlot781_3 = 1
                    controlFlow781_nestedLoopContexts[#controlFlow781_nestedLoopContexts + 1] = { step = controlFlow781_loopStep, limit = controlFlow781_loopLimit, cursor = controlFlow781_loopCursor }
                    controlFlow781_loopStep = localSlot781_3 + 0
                    controlFlow781_loopLimit = localSlot781_2 + 0
                    controlFlow781_loopCursor = localSlot781_1 - controlFlow781_loopStep
                    controlFlow781_loopCursor += controlFlow781_loopStep
                    if controlFlow781_loopStep <= 0 and controlFlow781_loopCursor >= controlFlow781_loopLimit or controlFlow781_loopCursor <= controlFlow781_loopLimit then
                      localSlot781_4 = controlFlow781_loopCursor
                      while true do
                        localSlot781_5 = {}
                        localSlot781_6 = 0
                        localSlot781_7 = 255
                        localSlot781_8 = 1
                        controlFlow781_nestedLoopContexts[#controlFlow781_nestedLoopContexts + 1] = { step = controlFlow781_loopStep, limit = controlFlow781_loopLimit, cursor = controlFlow781_loopCursor }
                        controlFlow781_loopStep = localSlot781_8 + 0
                        controlFlow781_loopLimit = localSlot781_7 + 0
                        controlFlow781_loopCursor = localSlot781_6 - controlFlow781_loopStep
                        while true do
                          controlFlow781_loopCursor += controlFlow781_loopStep
                          if controlFlow781_loopStep <= 0 and controlFlow781_loopCursor >= controlFlow781_loopLimit or controlFlow781_loopCursor <= controlFlow781_loopLimit then
                            localSlot781_9 = controlFlow781_loopCursor
                            localSlot781_10 = capturedValue2
                            localSlot781_11 = capturedValue1
                            localSlot781_11 = localSlot781_11()
                            localSlot781_12 = capturedValue1
                            localSlot781_10 = localSlot781_10(localSlot781_11, localSlot781_12())
                            localSlot781_11 = capturedValue2
                            localSlot781_12 = capturedValue1
                            localSlot781_12 = localSlot781_12()
                            localSlot781_13 = capturedValue1
                            localSlot781_11 = localSlot781_11(localSlot781_12, localSlot781_13())
                            localSlot781_5[localSlot781_10] = localSlot781_11
                            localSlot781_10 = capturedValue2
                            localSlot781_11 = capturedValue1
                            localSlot781_11 = localSlot781_11()
                            localSlot781_12 = capturedValue1
                            localSlot781_10 = localSlot781_10(localSlot781_11, localSlot781_12())
                            localSlot781_11 = capturedValue2
                            localSlot781_12 = capturedValue1
                            localSlot781_12 = localSlot781_12()
                            localSlot781_13 = capturedValue1
                            localSlot781_11 = localSlot781_11(localSlot781_12, localSlot781_13())
                            localSlot781_5[localSlot781_10] = localSlot781_11
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow781_priorLoopContext159 = standardTable.remove(controlFlow781_nestedLoopContexts)
                        controlFlow781_loopStep = controlFlow781_priorLoopContext159.step
                        controlFlow781_loopLimit = controlFlow781_priorLoopContext159.limit
                        controlFlow781_loopCursor = controlFlow781_priorLoopContext159.cursor
                        localSlot781_6 = (1)
                        localSlot781_7 = capturedValue1
                        localSlot781_7 = localSlot781_7()
                        localSlot781_8 = 1
                        controlFlow781_nestedLoopContexts[#controlFlow781_nestedLoopContexts + 1] = { step = controlFlow781_loopStep, limit = controlFlow781_loopLimit, cursor = controlFlow781_loopCursor }
                        controlFlow781_loopStep = localSlot781_8 + 0
                        controlFlow781_loopLimit = localSlot781_7 + 0
                        controlFlow781_loopCursor = localSlot781_6 - controlFlow781_loopStep
                        while true do
                          controlFlow781_loopCursor += controlFlow781_loopStep
                          if controlFlow781_loopStep <= 0 and controlFlow781_loopCursor >= controlFlow781_loopLimit or controlFlow781_loopCursor <= controlFlow781_loopLimit then
                            localSlot781_9 = controlFlow781_loopCursor
                            localSlot781_10 = 0
                            localSlot781_11 = 255
                            localSlot781_12 = 1
                            controlFlow781_nestedLoopContexts[#controlFlow781_nestedLoopContexts + 1] = { step = controlFlow781_loopStep, limit = controlFlow781_loopLimit, cursor = controlFlow781_loopCursor }
                            controlFlow781_loopStep = localSlot781_12 + 0
                            controlFlow781_loopLimit = localSlot781_11 + 0
                            controlFlow781_loopCursor = localSlot781_10 - controlFlow781_loopStep
                            while true do
                              controlFlow781_loopCursor += controlFlow781_loopStep
                              if controlFlow781_loopStep <= 0 and controlFlow781_loopCursor >= controlFlow781_loopLimit or controlFlow781_loopCursor <= controlFlow781_loopLimit then
                                localSlot781_13 = controlFlow781_loopCursor
                                localSlot781_14 = capturedValue3
                                localSlot781_14 = localSlot781_14()
                                if not (not localSlot781_14) then
                                  localSlot781_14 = capturedValue1
                                  localSlot781_14 = localSlot781_14()
                                end
                                localSlot781_15 = capturedValue3
                                localSlot781_15 = localSlot781_15()
                                localSlot781_15 = (localSlot781_5[(localSlot781_15)])
                                if not (localSlot781_15) then
                                  localSlot781_15 = capturedValue2
                                  localSlot781_16 = capturedValue3
                                  localSlot781_16 = localSlot781_16()
                                  localSlot781_17 = capturedValue3
                                  localSlot781_15 = localSlot781_15(localSlot781_16, localSlot781_17())
                                end
                                localSlot781_5[localSlot781_14] = localSlot781_15
                                localSlot781_14 = capturedValue1
                                localSlot781_14 = localSlot781_14()
                                localSlot781_15 = capturedValue3
                                localSlot781_15 = localSlot781_15()
                                if not (not localSlot781_15) then
                                  localSlot781_15 = capturedValue3
                                  localSlot781_15 = localSlot781_15()
                                end
                                localSlot781_5[localSlot781_14] = localSlot781_15
                                localSlot781_14 = capturedValue4
                                localSlot781_15 = capturedValue3
                                localSlot781_15 = localSlot781_15()
                                localSlot781_16 = capturedValue1
                                localSlot781_14 = localSlot781_14(localSlot781_15, localSlot781_16())
                                localSlot781_15 = table.create(1)
                                localSlot781_16 = capturedValue3
                                localSlot781_16 = localSlot781_16()
                                localSlot781_17 = capturedValue1
                                local controlFlow781_openListValues201 = table.pack(localSlot781_16, localSlot781_17())
                                for controlFlow781_openListIndex201 = 1, controlFlow781_openListValues201.n do
                                  localSlot781_15[1 + controlFlow781_openListIndex201 - 1] = controlFlow781_openListValues201[controlFlow781_openListIndex201]
                                end
                                localSlot781_5[localSlot781_14] = localSlot781_15
                                continue
                              else
                                break
                              end
                            end
                            local controlFlow781_priorLoopContext141 = standardTable.remove(controlFlow781_nestedLoopContexts)
                            controlFlow781_loopStep = controlFlow781_priorLoopContext141.step
                            controlFlow781_loopLimit = controlFlow781_priorLoopContext141.limit
                            controlFlow781_loopCursor = controlFlow781_priorLoopContext141.cursor
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow781_priorLoopContext118 = standardTable.remove(controlFlow781_nestedLoopContexts)
                        controlFlow781_loopStep = controlFlow781_priorLoopContext118.step
                        controlFlow781_loopLimit = controlFlow781_priorLoopContext118.limit
                        controlFlow781_loopCursor = controlFlow781_priorLoopContext118.cursor
                        continue
                      end
                    else
                      local controlFlow781_priorLoopContext177 = standardTable.remove(controlFlow781_nestedLoopContexts)
                      controlFlow781_loopStep = controlFlow781_priorLoopContext177.step
                      controlFlow781_loopLimit = controlFlow781_priorLoopContext177.limit
                      controlFlow781_loopCursor = controlFlow781_priorLoopContext177.cursor
                      localSlot781_1 = capturedValue2
                      localSlot781_2 = capturedValue3
                      localSlot781_2 = localSlot781_2()
                      localSlot781_3 = capturedValue1
                      return localSlot781_1(localSlot781_2, localSlot781_3())
                    end
                end
            end)(localSlot455_7, localSlot455_5, localSlot455_8, localSlot455_6)
        end
        while true do
          localSlot455_10 = localSlot455_9
          localSlot455_10 = localSlot455_10()
          if not localSlot455_10 then
            break
          else
            localSlot455_10 = localSlot455_9
            localSlot455_10()
            continue
          end
        end
        return
    end
end

local function createClosure719()
    return function(localSlot719_1, localSlot719_2)
        local localSlot719_3, localSlot719_4
        localSlot719_3 = getfenv().error
        localSlot719_4 = "attempt to index: " .. localSlot719_2
        localSlot719_3(localSlot719_4)
        return
    end
end

local function createClosure665()
    return function(...)
        local localSlot665_1, localSlot665_2, localSlot665_4, localSlot665_5, localSlot665_6, localSlot665_7, localSlot665_8, localSlot665_9, localSlot665_10
        localSlot665_1 = getfenv().string
        localSlot665_1 = localSlot665_1.byte
        localSlot665_2 = getfenv().string
        localSlot665_2 = localSlot665_2.rep
        localSlot665_4 = (localSlot665_2)
        localSlot665_5 = " "
        localSlot665_6 = 8
        localSlot665_4 = localSlot665_4(localSlot665_5, localSlot665_6)
        do
            localSlot665_5 = function(localSlot858_1, localSlot858_2)
                local localSlot858_3, localSlot858_4, localSlot858_5, localSlot858_6, localSlot858_7
                localSlot858_3 = 1
                localSlot858_4 = 0
                while true do
                  if not (0 < localSlot858_1) then
                    break
                  else
                    if not (0 < localSlot858_2) then
                      break
                    else
                      localSlot858_5 = localSlot858_1 % 2
                      localSlot858_6 = localSlot858_2 % 2
                      if not (localSlot858_5 == localSlot858_6) then
                        localSlot858_4 = localSlot858_4 + localSlot858_3
                      end
                      localSlot858_7 = localSlot858_1 - localSlot858_5
                      localSlot858_1 = localSlot858_7 / 2
                      localSlot858_7 = localSlot858_2 - localSlot858_6
                      localSlot858_2 = localSlot858_7 / 2
                      localSlot858_3 = localSlot858_3 * 2
                      continue
                    end
                  end
                end
                if not (not (localSlot858_1 < localSlot858_2)) then
                  localSlot858_1 = localSlot858_2
                end
                while true do
                  if not (0 < localSlot858_1) then
                    break
                  else
                    localSlot858_5 = localSlot858_1 % 2
                    if not (not (0 < localSlot858_5)) then
                      localSlot858_4 = localSlot858_4 + localSlot858_3
                    end
                    localSlot858_6 = localSlot858_1 - localSlot858_5
                    localSlot858_1 = localSlot858_6 / 2
                    localSlot858_3 = localSlot858_3 * 2
                    continue
                  end
                end
                localSlot858_5 = localSlot858_4
                return localSlot858_5
            end
        end
        do
            localSlot665_6 = function(localSlot859_1, localSlot859_2, localSlot859_3)
                local localSlot859_4, localSlot859_5, localSlot859_6
                if not localSlot859_3 then
                  localSlot859_4 = localSlot859_2 - 1
                  localSlot859_4 = 2 ^ localSlot859_4
                  localSlot859_5 = ((localSlot859_4) + (localSlot859_4))
                  localSlot859_5 = localSlot859_1 % localSlot859_5
                  localSlot859_5 = localSlot859_5 >= localSlot859_4
                  if not (not localSlot859_5) then
                    localSlot859_5 = 1
                  end
                  if not (localSlot859_5) then
                    localSlot859_5 = 0
                  end
                  return localSlot859_5
                else
                  localSlot859_4 = localSlot859_2 - 1
                  localSlot859_4 = 2 ^ localSlot859_4
                  localSlot859_4 = localSlot859_1 / localSlot859_4
                  localSlot859_5 = localSlot859_3 - 1
                  localSlot859_6 = localSlot859_2 - 1
                  localSlot859_5 = localSlot859_5 - localSlot859_6
                  localSlot859_5 = localSlot859_5 + 1
                  localSlot859_5 = 2 ^ localSlot859_5
                  localSlot859_4 = localSlot859_4 % localSlot859_5
                  localSlot859_5 = localSlot859_4 % 1
                  localSlot859_5 = localSlot859_4 - localSlot859_5
                  return localSlot859_5
                end
            end
        end
        do
            localSlot665_7 = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(...)
                    local localSlot860_1, localSlot860_2, localSlot860_3, localSlot860_4, localSlot860_5, localSlot860_6, localSlot860_7, localSlot860_8
                    localSlot860_1 = capturedValue1
                    localSlot860_2 = capturedValue2
                    localSlot860_3 = 1
                    localSlot860_4 = 4
                    localSlot860_1, localSlot860_2, localSlot860_3, localSlot860_4 = localSlot860_1(localSlot860_2, localSlot860_3, localSlot860_4)
                    localSlot860_5 = capturedValue3
                    localSlot860_6 = (localSlot860_4)
                    localSlot860_7 = 64
                    localSlot860_5 = localSlot860_5(localSlot860_6, localSlot860_7)
                    localSlot860_5 = localSlot860_5 * 16777216
                    localSlot860_6 = capturedValue3
                    localSlot860_7 = localSlot860_3
                    localSlot860_8 = 32
                    localSlot860_6 = localSlot860_6(localSlot860_7, localSlot860_8)
                    localSlot860_6 = localSlot860_6 * 65536
                    localSlot860_5 = localSlot860_5 + localSlot860_6
                    localSlot860_6 = capturedValue3
                    localSlot860_7 = localSlot860_2
                    localSlot860_8 = 16
                    localSlot860_6 = localSlot860_6(localSlot860_7, localSlot860_8)
                    localSlot860_6 = localSlot860_6 * 256
                    localSlot860_5 = localSlot860_5 + localSlot860_6
                    localSlot860_6 = capturedValue3
                    localSlot860_7 = localSlot860_1
                    localSlot860_8 = 8
                    localSlot860_6 = localSlot860_6(localSlot860_7, localSlot860_8)
                    localSlot860_5 = localSlot860_5 + localSlot860_6
                    return localSlot860_5
                end
            end)(localSlot665_1, localSlot665_4, localSlot665_5)
        end
        do
            localSlot665_8 = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot856_1, localSlot856_2, localSlot856_3, localSlot856_4, localSlot856_5, localSlot856_6, localSlot856_7, localSlot856_8
                    localSlot856_1 = capturedValue1
                    localSlot856_1 = localSlot856_1()
                    localSlot856_2 = capturedValue1
                    localSlot856_2 = localSlot856_2()
                    localSlot856_3 = 1
                    localSlot856_4 = capturedValue2
                    localSlot856_5 = localSlot856_2
                    localSlot856_6 = (1)
                    localSlot856_7 = 20
                    localSlot856_4 = localSlot856_4(localSlot856_5, localSlot856_6, localSlot856_7)
                    localSlot856_4 = localSlot856_4 * 4294967296
                    localSlot856_4 = localSlot856_4 + localSlot856_1
                    localSlot856_5 = capturedValue2
                    localSlot856_6 = (localSlot856_2)
                    localSlot856_7 = 21
                    localSlot856_8 = 31
                    localSlot856_5 = localSlot856_5(localSlot856_6, localSlot856_7, localSlot856_8)
                    localSlot856_6 = capturedValue2
                    localSlot856_7 = localSlot856_2
                    localSlot856_8 = 32
                    localSlot856_6 = localSlot856_6(localSlot856_7, localSlot856_8)
                    localSlot856_6 = 1 ^ localSlot856_6
                    localSlot856_6 = -localSlot856_6
                    if localSlot856_5 ~= 0 then
                      if localSlot856_5 ~= 2047 then
                        localSlot856_7 = localSlot856_5 - 1023
                        localSlot856_7 = 2 ^ localSlot856_7
                        localSlot856_7 = localSlot856_6 * localSlot856_7
                        localSlot856_8 = localSlot856_4 / 4503599627370496
                        localSlot856_8 = localSlot856_3 + localSlot856_8
                        localSlot856_7 = localSlot856_7 * localSlot856_8
                        return localSlot856_7
                      else
                        localSlot856_7 = localSlot856_4 == 0
                        if not (not localSlot856_7) then
                          localSlot856_7 = localSlot856_6 * 1
                          localSlot856_7 = localSlot856_7 / 0
                        end
                        if not (localSlot856_7) then
                          localSlot856_7 = localSlot856_6 * 0
                          localSlot856_7 = localSlot856_7 / 0
                        end
                        return localSlot856_7
                      end
                    else
                      if localSlot856_4 ~= 0 then
                        localSlot856_5 = 1
                        localSlot856_3 = (0)
                        localSlot856_7 = localSlot856_5 - 1023
                        localSlot856_7 = 2 ^ localSlot856_7
                        localSlot856_7 = localSlot856_6 * localSlot856_7
                        localSlot856_8 = localSlot856_4 / 4503599627370496
                        localSlot856_8 = localSlot856_3 + localSlot856_8
                        localSlot856_7 = localSlot856_7 * localSlot856_8
                        return localSlot856_7
                      else
                        localSlot856_7 = localSlot856_6 * 0
                        return localSlot856_7
                      end
                    end
                end
            end)(localSlot665_7, localSlot665_6)
        end
        do
            localSlot665_9 = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                return function(...)
                    local localSlot857_1, localSlot857_2, localSlot857_3, localSlot857_4, localSlot857_5, localSlot857_6, localSlot857_7, localSlot857_8, localSlot857_9, localSlot857_10, localSlot857_11, localSlot857_12, localSlot857_13, localSlot857_14, localSlot857_15, localSlot857_16, localSlot857_17
                    local controlFlow857_nestedLoopContexts = {}
                    local controlFlow857_loopStep, controlFlow857_loopLimit, controlFlow857_loopCursor, controlFlow857_iteratorValue1, controlFlow857_iteratorValue2, controlFlow857_iteratorValue3
                    localSlot857_1 = 1
                    localSlot857_2 = capturedValue1
                    localSlot857_2 = localSlot857_2()
                    localSlot857_3 = 1
                    controlFlow857_nestedLoopContexts[#controlFlow857_nestedLoopContexts + 1] = { step = controlFlow857_loopStep, limit = controlFlow857_loopLimit, cursor = controlFlow857_loopCursor }
                    controlFlow857_loopStep = localSlot857_3 + 0
                    controlFlow857_loopLimit = localSlot857_2 + 0
                    controlFlow857_loopCursor = localSlot857_1 - controlFlow857_loopStep
                    controlFlow857_loopCursor += controlFlow857_loopStep
                    if controlFlow857_loopStep <= 0 and controlFlow857_loopCursor >= controlFlow857_loopLimit or controlFlow857_loopCursor <= controlFlow857_loopLimit then
                      localSlot857_4 = controlFlow857_loopCursor
                      while true do
                        localSlot857_5 = {}
                        localSlot857_6 = 0
                        localSlot857_7 = 255
                        localSlot857_8 = 1
                        controlFlow857_nestedLoopContexts[#controlFlow857_nestedLoopContexts + 1] = { step = controlFlow857_loopStep, limit = controlFlow857_loopLimit, cursor = controlFlow857_loopCursor }
                        controlFlow857_loopStep = localSlot857_8 + 0
                        controlFlow857_loopLimit = localSlot857_7 + 0
                        controlFlow857_loopCursor = localSlot857_6 - controlFlow857_loopStep
                        while true do
                          controlFlow857_loopCursor += controlFlow857_loopStep
                          if controlFlow857_loopStep <= 0 and controlFlow857_loopCursor >= controlFlow857_loopLimit or controlFlow857_loopCursor <= controlFlow857_loopLimit then
                            localSlot857_9 = controlFlow857_loopCursor
                            localSlot857_10 = capturedValue2
                            localSlot857_11 = capturedValue1
                            localSlot857_11 = localSlot857_11()
                            localSlot857_12 = capturedValue1
                            localSlot857_10 = localSlot857_10(localSlot857_11, localSlot857_12())
                            localSlot857_11 = capturedValue2
                            localSlot857_12 = capturedValue1
                            localSlot857_12 = localSlot857_12()
                            localSlot857_13 = capturedValue1
                            localSlot857_11 = localSlot857_11(localSlot857_12, localSlot857_13())
                            localSlot857_5[localSlot857_10] = localSlot857_11
                            localSlot857_10 = capturedValue2
                            localSlot857_11 = capturedValue1
                            localSlot857_11 = localSlot857_11()
                            localSlot857_12 = capturedValue1
                            localSlot857_10 = localSlot857_10(localSlot857_11, localSlot857_12())
                            localSlot857_11 = capturedValue2
                            localSlot857_12 = capturedValue1
                            localSlot857_12 = localSlot857_12()
                            localSlot857_13 = capturedValue1
                            localSlot857_11 = localSlot857_11(localSlot857_12, localSlot857_13())
                            localSlot857_5[localSlot857_10] = localSlot857_11
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow857_priorLoopContext2 = standardTable.remove(controlFlow857_nestedLoopContexts)
                        controlFlow857_loopStep = controlFlow857_priorLoopContext2.step
                        controlFlow857_loopLimit = controlFlow857_priorLoopContext2.limit
                        controlFlow857_loopCursor = controlFlow857_priorLoopContext2.cursor
                        localSlot857_6 = (1)
                        localSlot857_7 = capturedValue1
                        localSlot857_7 = localSlot857_7()
                        localSlot857_8 = (1)
                        controlFlow857_nestedLoopContexts[#controlFlow857_nestedLoopContexts + 1] = { step = controlFlow857_loopStep, limit = controlFlow857_loopLimit, cursor = controlFlow857_loopCursor }
                        controlFlow857_loopStep = localSlot857_8 + 0
                        controlFlow857_loopLimit = localSlot857_7 + 0
                        controlFlow857_loopCursor = localSlot857_6 - controlFlow857_loopStep
                        while true do
                          controlFlow857_loopCursor += controlFlow857_loopStep
                          if controlFlow857_loopStep <= 0 and controlFlow857_loopCursor >= controlFlow857_loopLimit or controlFlow857_loopCursor <= controlFlow857_loopLimit then
                            localSlot857_9 = controlFlow857_loopCursor
                            localSlot857_10 = 0
                            localSlot857_11 = 255
                            localSlot857_12 = 1
                            controlFlow857_nestedLoopContexts[#controlFlow857_nestedLoopContexts + 1] = { step = controlFlow857_loopStep, limit = controlFlow857_loopLimit, cursor = controlFlow857_loopCursor }
                            controlFlow857_loopStep = localSlot857_12 + 0
                            controlFlow857_loopLimit = localSlot857_11 + 0
                            controlFlow857_loopCursor = localSlot857_10 - controlFlow857_loopStep
                            while true do
                              controlFlow857_loopCursor += controlFlow857_loopStep
                              if controlFlow857_loopStep <= 0 and controlFlow857_loopCursor >= controlFlow857_loopLimit or controlFlow857_loopCursor <= controlFlow857_loopLimit then
                                localSlot857_13 = controlFlow857_loopCursor
                                localSlot857_14 = capturedValue3
                                localSlot857_14 = localSlot857_14()
                                if not (not localSlot857_14) then
                                  localSlot857_14 = capturedValue1
                                  localSlot857_14 = localSlot857_14()
                                end
                                localSlot857_15 = capturedValue3
                                localSlot857_15 = localSlot857_15()
                                localSlot857_15 = localSlot857_5[localSlot857_15]
                                if not (localSlot857_15) then
                                  localSlot857_15 = capturedValue2
                                  localSlot857_16 = capturedValue3
                                  localSlot857_16 = localSlot857_16()
                                  localSlot857_17 = capturedValue3
                                  localSlot857_15 = localSlot857_15(localSlot857_16, localSlot857_17())
                                end
                                localSlot857_5[localSlot857_14] = localSlot857_15
                                localSlot857_14 = capturedValue1
                                localSlot857_14 = localSlot857_14()
                                localSlot857_15 = capturedValue3
                                localSlot857_15 = localSlot857_15()
                                if not (not localSlot857_15) then
                                  localSlot857_15 = capturedValue3
                                  localSlot857_15 = localSlot857_15()
                                end
                                localSlot857_5[localSlot857_14] = localSlot857_15
                                localSlot857_14 = capturedValue4
                                localSlot857_15 = capturedValue3
                                localSlot857_15 = localSlot857_15()
                                localSlot857_16 = capturedValue1
                                localSlot857_14 = localSlot857_14(localSlot857_15, localSlot857_16())
                                localSlot857_15 = table.create(1)
                                localSlot857_16 = capturedValue3
                                localSlot857_16 = localSlot857_16()
                                localSlot857_17 = capturedValue1
                                local controlFlow857_openListValues138 = table.pack(localSlot857_16, localSlot857_17())
                                for controlFlow857_openListIndex138 = 1, controlFlow857_openListValues138.n do
                                  localSlot857_15[1 + controlFlow857_openListIndex138 - 1] = controlFlow857_openListValues138[controlFlow857_openListIndex138]
                                end
                                localSlot857_5[localSlot857_14] = localSlot857_15
                                continue
                              else
                                break
                              end
                            end
                            local controlFlow857_priorLoopContext63 = standardTable.remove(controlFlow857_nestedLoopContexts)
                            controlFlow857_loopStep = controlFlow857_priorLoopContext63.step
                            controlFlow857_loopLimit = controlFlow857_priorLoopContext63.limit
                            controlFlow857_loopCursor = controlFlow857_priorLoopContext63.cursor
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow857_priorLoopContext83 = standardTable.remove(controlFlow857_nestedLoopContexts)
                        controlFlow857_loopStep = controlFlow857_priorLoopContext83.step
                        controlFlow857_loopLimit = controlFlow857_priorLoopContext83.limit
                        controlFlow857_loopCursor = controlFlow857_priorLoopContext83.cursor
                        continue
                      end
                    else
                      local controlFlow857_priorLoopContext206 = standardTable.remove(controlFlow857_nestedLoopContexts)
                      controlFlow857_loopStep = controlFlow857_priorLoopContext206.step
                      controlFlow857_loopLimit = controlFlow857_priorLoopContext206.limit
                      controlFlow857_loopCursor = controlFlow857_priorLoopContext206.cursor
                      localSlot857_1 = capturedValue2
                      localSlot857_2 = capturedValue3
                      localSlot857_2 = localSlot857_2()
                      localSlot857_3 = capturedValue1
                      return localSlot857_1(localSlot857_2, localSlot857_3())
                    end
                end
            end)(localSlot665_7, localSlot665_5, localSlot665_8, localSlot665_6)
        end
        while true do
          localSlot665_10 = localSlot665_9
          localSlot665_10 = localSlot665_10()
          if not localSlot665_10 then
            break
          else
            localSlot665_10 = localSlot665_9
            localSlot665_10()
            continue
          end
        end
        return
    end
end

local function createClosure360()
    return function(localSlot360_1)
        local localSlot360_2, localSlot360_4, localSlot360_8
        local sharedSlot360_3 = {}
        local sharedSlot360_6 = {}
        local sharedSlot360_7 = {}
        localSlot360_2 = 1103515245
        sharedSlot360_3.current = 12345
        localSlot360_4 = 99999999
        sharedSlot360_6.current = localSlot360_1 % 2147483648
        sharedSlot360_7.current = 1
        do
            localSlot360_8 = (function(capturedValue1, capturedValue2, capturedCell1, capturedCell2, capturedCell3)
                return function(localSlot685_1, localSlot685_2)
                    local localSlot685_3, localSlot685_4, localSlot685_5, localSlot685_6, localSlot685_7
                    localSlot685_3 = capturedValue1
                    localSlot685_4 = capturedValue2
                    localSlot685_5 = capturedCell1.current
                    localSlot685_4 = localSlot685_4 * localSlot685_5
                    localSlot685_5 = capturedCell2.current
                    localSlot685_4 = localSlot685_4 + localSlot685_5
                    localSlot685_5 = localSlot685_4 % localSlot685_3
                    localSlot685_6 = capturedCell3.current
                    localSlot685_5 = ((localSlot685_5) + (localSlot685_6))
                    localSlot685_6 = capturedCell3.current
                    localSlot685_6 = localSlot685_6 + 1
                    capturedCell3.current = localSlot685_6
                    capturedCell1.current = localSlot685_5
                    localSlot685_6 = localSlot685_4 % 4859
                    localSlot685_7 = localSlot685_3 % 5781
                    localSlot685_6 = localSlot685_6 * localSlot685_7
                    capturedCell2.current = localSlot685_6
                    localSlot685_6 = localSlot685_5 % localSlot685_2
                    localSlot685_6 = localSlot685_1 + localSlot685_6
                    localSlot685_6 = localSlot685_6 - localSlot685_1
                    localSlot685_6 = localSlot685_6 + 1
                    return localSlot685_6
                end
            end)(localSlot360_4, localSlot360_2, sharedSlot360_6, sharedSlot360_3, sharedSlot360_7)
        end
        return localSlot360_8
    end
end

local function createClosure64()
    return function(...)
        return
    end
end

local function createClosure68()
    return function(localSlot68_1)
        local localSlot68_2, localSlot68_4, localSlot68_8
        local sharedSlot68_3 = {}
        local sharedSlot68_6 = {}
        local sharedSlot68_7 = {}
        localSlot68_2 = 1103515245
        sharedSlot68_3.current = 12345
        localSlot68_4 = 99999999
        sharedSlot68_6.current = localSlot68_1 % 2147483648
        sharedSlot68_7.current = 1
        do
            localSlot68_8 = (function(capturedValue1, capturedValue2, capturedCell1, capturedCell2, capturedCell3)
                return function(localSlot449_1, localSlot449_2)
                    local localSlot449_3, localSlot449_4, localSlot449_5, localSlot449_6, localSlot449_7
                    localSlot449_3 = capturedValue1
                    localSlot449_4 = capturedValue2
                    localSlot449_5 = capturedCell1.current
                    localSlot449_4 = localSlot449_4 * localSlot449_5
                    localSlot449_5 = capturedCell2.current
                    localSlot449_4 = localSlot449_4 + localSlot449_5
                    localSlot449_5 = localSlot449_4 % localSlot449_3
                    localSlot449_6 = capturedCell3.current
                    localSlot449_5 = localSlot449_5 + localSlot449_6
                    localSlot449_6 = capturedCell3.current
                    localSlot449_6 = localSlot449_6 + 1
                    capturedCell3.current = localSlot449_6
                    capturedCell1.current = localSlot449_5
                    localSlot449_6 = localSlot449_4 % 4859
                    localSlot449_7 = localSlot449_3 % 5781
                    localSlot449_6 = localSlot449_6 * localSlot449_7
                    capturedCell2.current = localSlot449_6
                    localSlot449_6 = localSlot449_5 % localSlot449_2
                    localSlot449_6 = localSlot449_1 + localSlot449_6
                    localSlot449_6 = localSlot449_6 - localSlot449_1
                    localSlot449_6 = localSlot449_6 + 1
                    return localSlot449_6
                end
            end)(localSlot68_4, localSlot68_2, sharedSlot68_6, sharedSlot68_3, sharedSlot68_7)
        end
        return localSlot68_8
    end
end

local function createClosure53()
    return function(localSlot53_1)
        local localSlot53_2, localSlot53_4, localSlot53_8
        local sharedSlot53_3 = {}
        local sharedSlot53_6 = {}
        local sharedSlot53_7 = {}
        localSlot53_2 = (1103515245)
        sharedSlot53_3.current = 12345
        localSlot53_4 = 99999999
        sharedSlot53_6.current = localSlot53_1 % 2147483648
        sharedSlot53_7.current = 1
        do
            localSlot53_8 = (function(capturedValue1, capturedValue2, capturedCell1, capturedCell2, capturedCell3)
                return function(localSlot446_1, localSlot446_2)
                    local localSlot446_3, localSlot446_4, localSlot446_5, localSlot446_6, localSlot446_7
                    localSlot446_3 = capturedValue1
                    localSlot446_4 = capturedValue2
                    localSlot446_5 = capturedCell1.current
                    localSlot446_4 = localSlot446_4 * localSlot446_5
                    localSlot446_5 = capturedCell2.current
                    localSlot446_4 = localSlot446_4 + localSlot446_5
                    localSlot446_5 = localSlot446_4 % localSlot446_3
                    localSlot446_6 = capturedCell3.current
                    localSlot446_5 = localSlot446_5 + localSlot446_6
                    localSlot446_6 = capturedCell3.current
                    localSlot446_6 = localSlot446_6 + 1
                    capturedCell3.current = localSlot446_6
                    capturedCell1.current = localSlot446_5
                    localSlot446_6 = localSlot446_4 % 4859
                    localSlot446_7 = localSlot446_3 % 5781
                    localSlot446_6 = localSlot446_6 * localSlot446_7
                    capturedCell2.current = localSlot446_6
                    localSlot446_6 = localSlot446_5 % localSlot446_2
                    localSlot446_6 = localSlot446_1 + localSlot446_6
                    localSlot446_6 = localSlot446_6 - localSlot446_1
                    localSlot446_6 = localSlot446_6 + 1
                    return localSlot446_6
                end
            end)(localSlot53_4, localSlot53_2, sharedSlot53_6, sharedSlot53_3, sharedSlot53_7)
        end
        return localSlot53_8
    end
end

local function createClosure320()
    return function(localSlot320_1)
        local localSlot320_2, localSlot320_4, localSlot320_8
        local sharedSlot320_3 = {}
        local sharedSlot320_6 = {}
        local sharedSlot320_7 = {}
        localSlot320_2 = 1103515245
        sharedSlot320_3.current = 12345
        localSlot320_4 = 99999999
        sharedSlot320_6.current = localSlot320_1 % 2147483648
        sharedSlot320_7.current = 1
        do
            localSlot320_8 = (function(capturedValue1, capturedValue2, capturedCell1, capturedCell2, capturedCell3)
                return function(localSlot670_1, localSlot670_2)
                    local localSlot670_3, localSlot670_4, localSlot670_5, localSlot670_6, localSlot670_7
                    localSlot670_3 = capturedValue1
                    localSlot670_4 = capturedValue2
                    localSlot670_5 = capturedCell1.current
                    localSlot670_4 = localSlot670_4 * localSlot670_5
                    localSlot670_5 = capturedCell2.current
                    localSlot670_4 = ((localSlot670_4) + (localSlot670_5))
                    localSlot670_5 = localSlot670_4 % localSlot670_3
                    localSlot670_6 = capturedCell3.current
                    localSlot670_5 = ((localSlot670_5) + (localSlot670_6))
                    localSlot670_6 = capturedCell3.current
                    localSlot670_6 = localSlot670_6 + 1
                    capturedCell3.current = localSlot670_6
                    capturedCell1.current = localSlot670_5
                    localSlot670_6 = localSlot670_4 % 4859
                    localSlot670_7 = localSlot670_3 % 5781
                    localSlot670_6 = localSlot670_6 * localSlot670_7
                    capturedCell2.current = localSlot670_6
                    localSlot670_6 = localSlot670_5 % localSlot670_2
                    localSlot670_6 = localSlot670_1 + localSlot670_6
                    localSlot670_6 = localSlot670_6 - localSlot670_1
                    localSlot670_6 = localSlot670_6 + 1
                    return localSlot670_6
                end
            end)(localSlot320_4, localSlot320_2, sharedSlot320_6, sharedSlot320_3, sharedSlot320_7)
        end
        return localSlot320_8
    end
end

local function directEntry(...)
    local localSlot1_negative111, localSlot1_0, localSlot1_13, localSlot1_14, localSlot1_15, localSlot1_16, localSlot1_17, localSlot1_18, localSlot1_19, localSlot1_20, localSlot1_22, localSlot1_31, localSlot1_32, localSlot1_36, localSlot1_37, localSlot1_39, localSlot1_44, localSlot1_46, localSlot1_52, localSlot1_53, localSlot1_55, localSlot1_59, localSlot1_60, localSlot1_61, localSlot1_62, localSlot1_63, localSlot1_64, localSlot1_65, localSlot1_67, localSlot1_68, localSlot1_69, localSlot1_71, localSlot1_72, localSlot1_73, localSlot1_77, localSlot1_78, localSlot1_79, localSlot1_100, localSlot1_105, localSlot1_106, localSlot1_144, localSlot1_145, localSlot1_146, localSlot1_147, localSlot1_148, localSlot1_149, localSlot1_150, localSlot1_151, localSlot1_152, localSlot1_159
    local controlFlow1_nestedLoopContexts = {}
    local controlFlow1_loopStep, controlFlow1_loopLimit, controlFlow1_loopCursor, controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3
    local sharedSlot1_1 = {}
    local sharedSlot1_2 = {}
    local sharedSlot1_3 = {}
    local sharedSlot1_4 = {}
    local sharedSlot1_5 = {}
    local sharedSlot1_6 = {}
    local sharedSlot1_7 = {}
    local sharedSlot1_8 = {}
    local sharedSlot1_9 = {}
    local sharedSlot1_10 = {}
    local sharedSlot1_11 = {}
    local sharedSlot1_12 = {}
    local sharedSlot1_21 = {}
    local sharedSlot1_23 = {}
    local sharedSlot1_24 = {}
    local sharedSlot1_25 = {}
    local sharedSlot1_26 = {}
    local sharedSlot1_27 = {}
    local sharedSlot1_28 = {}
    local sharedSlot1_29 = {}
    local sharedSlot1_30 = {}
    local sharedSlot1_33 = {}
    local sharedSlot1_34 = {}
    local sharedSlot1_35 = {}
    local sharedSlot1_38 = {}
    local sharedSlot1_40 = {}
    local sharedSlot1_41 = {}
    local sharedSlot1_42 = {}
    local sharedSlot1_43 = {}
    local sharedSlot1_45 = {}
    local sharedSlot1_47 = {}
    local sharedSlot1_48 = {}
    local sharedSlot1_49 = {}
    local sharedSlot1_50 = {}
    local sharedSlot1_51 = {}
    local sharedSlot1_54 = {}
    local sharedSlot1_56 = {}
    local sharedSlot1_57 = {}
    local sharedSlot1_58 = {}
    local sharedSlot1_66 = {}
    local sharedSlot1_70 = {}
    local sharedSlot1_74 = {}
    local sharedSlot1_75 = {}
    local sharedSlot1_76 = {}
    local sharedSlot1_80 = {}
    local sharedSlot1_81 = {}
    local sharedSlot1_82 = {}
    local sharedSlot1_83 = {}
    local sharedSlot1_84 = {}
    local sharedSlot1_85 = {}
    local sharedSlot1_86 = {}
    local sharedSlot1_87 = {}
    local sharedSlot1_88 = {}
    local sharedSlot1_89 = {}
    local sharedSlot1_90 = {}
    local sharedSlot1_91 = {}
    local sharedSlot1_92 = {}
    local sharedSlot1_93 = {}
    local sharedSlot1_94 = {}
    local sharedSlot1_95 = {}
    local sharedSlot1_96 = {}
    local sharedSlot1_97 = {}
    local sharedSlot1_98 = {}
    local sharedSlot1_99 = {}
    local sharedSlot1_101 = {}
    local sharedSlot1_102 = {}
    local sharedSlot1_103 = {}
    local sharedSlot1_104 = {}
    local sharedSlot1_107 = {}
    local sharedSlot1_108 = {}
    local sharedSlot1_109 = {}
    local sharedSlot1_110 = {}
    local sharedSlot1_111 = {}
    local sharedSlot1_112 = {}
    local sharedSlot1_113 = {}
    local sharedSlot1_114 = {}
    local sharedSlot1_115 = {}
    local sharedSlot1_116 = {}
    local sharedSlot1_117 = {}
    local sharedSlot1_118 = {}
    local sharedSlot1_119 = {}
    local sharedSlot1_120 = {}
    local sharedSlot1_121 = {}
    local sharedSlot1_122 = {}
    local sharedSlot1_123 = {}
    local sharedSlot1_124 = {}
    local sharedSlot1_125 = {}
    local sharedSlot1_126 = {}
    local sharedSlot1_127 = {}
    local sharedSlot1_128 = {}
    local sharedSlot1_129 = {}
    local sharedSlot1_130 = {}
    local sharedSlot1_131 = {}
    local sharedSlot1_132 = {}
    local sharedSlot1_133 = {}
    local sharedSlot1_134 = {}
    local sharedSlot1_135 = {}
    local sharedSlot1_136 = {}
    local sharedSlot1_137 = {}
    local sharedSlot1_138 = {}
    local sharedSlot1_139 = {}
    local sharedSlot1_140 = {}
    local sharedSlot1_141 = {}
    local sharedSlot1_142 = {}
    local sharedSlot1_143 = {}
    local terminalRegion1_4078
    local function terminalRegion1_1981(...)
      localSlot1_37 = localSlot1_37()
      sharedSlot1_38.current = getfenv().Drawing
      getfenv().real_drawing = sharedSlot1_38.current
      sharedSlot1_38.current = sharedSlot1_11.current - 776
      if sharedSlot1_38.current == 188 then
        do
            sharedSlot1_38.current = (function(capturedCell1, capturedCell2, capturedCell3, capturedCell4, capturedCell5, capturedCell6, capturedCell7, capturedCell8, capturedCell9)
                return function()
                    if capturedCell1.current(1386) ~= 4293 then
                        while true do end
                    else
                        local textService = cloneref(game:GetService('TextService'))
                        local drawingApi = {
                            Fonts = {
                                UI = 0,
                                System = 1,
                                Plex = 2,
                                Monospace = 3,
                            },
                        }
                        local runtimeEnvironment = getrenv()
                        local pi = runtimeEnvironment.math.pi
                        local unboundedTextWidth = runtimeEnvironment.math.huge
                        local assertValue = capturedCell4.current(runtimeEnvironment.assert)
                        local newColor3 = capturedCell4.current(runtimeEnvironment.Color3.new)
                        local newInstance = capturedCell4.current(runtimeEnvironment.Instance.new)
                        local atan2 = capturedCell4.current(runtimeEnvironment.math.atan2)
                        local clamp = capturedCell4.current(runtimeEnvironment.math.clamp)
                        local maxValue = capturedCell4.current(runtimeEnvironment.math.max)
                        local setMetatable = capturedCell4.current(runtimeEnvironment.setmetatable)
                        local formatString = capturedCell4.current(runtimeEnvironment.string.format)
                        local spawnTask = capturedCell4.current(runtimeEnvironment.task.spawn)
                        local newUDim = capturedCell4.current(runtimeEnvironment.UDim.new)
                        local udim2FromOffset = capturedCell4.current(runtimeEnvironment.UDim2.fromOffset)
                        local newUDim2 = capturedCell4.current(runtimeEnvironment.UDim2.new)
                        local newVector2 = capturedCell4.current(runtimeEnvironment.Vector2.new)
                        local destroyInstance = capturedCell4.current(game.Destroy)
                        local getTextBoundsAsync = capturedCell4.current(textService.GetTextBoundsAsync)
                        local httpGet = capturedCell4.current(game.HttpGet)
                        local writeCustomAsset = writecustomasset and capturedCell4.current(writecustomasset)
                        local protectInstance = protectinstance and capturedCell4.current(protectinstance)
                        local function createInstance(className, instanceProperties, childInstances)
                            local instance = newInstance(className)
                            for propertyName, propertyValue in instanceProperties do
                                if propertyName ~= 'Parent' then
                                    instance[propertyName] = propertyValue
                                end
                            end
                            if childInstances then
                                for childIndex, childInstance in childInstances do
                                    childInstance.Parent = instance
                                end
                            end
                            if protectInstance then
                                if 15746 ~= capturedCell1.current(3592) then
                                    while true do end
                                else
                                    protectInstance(instance)
                                end
                            end
                            instance.Parent = instanceProperties.Parent
                            return instance
                        end
                        do
                            local fontFacesToWarm = {
                                Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                Font.new('rbxasset://fonts/families/HighwayGothic.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                Font.new('rbxasset://fonts/families/Ubuntu.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                            }
                            for fontIndex, fontFace in fontFacesToWarm do
                                game:GetService('TextService'):GetTextBoundsAsync(createInstance('GetTextBoundsParams', {
                                    Text = '\\\\',
                                    Size = 12,
                                    Font = fontFace,
                                    Width = unboundedTextWidth,
                                }))
                            end
                        end
                        do
                            local drawingGui = createInstance('ScreenGui', {
                                DisplayOrder = 15,
                                IgnoreGuiInset = true,
                                Name = 'drawingDirectory',
                                Parent = getfenv().UE_GUI_HOST(),
                                ResetOnSpawn = false,
                                ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
                            })
                            local function updateLineGeometry(lineFrame, fromPosition, toPosition, thickness)
                                local midpoint = (fromPosition + toPosition) / 2
                                local delta = toPosition - fromPosition
                                lineFrame.Position = udim2FromOffset(midpoint.X, midpoint.Y)
                                lineFrame.Rotation = atan2(delta.Y, delta.X) * 180 / pi
                                lineFrame.Size = udim2FromOffset(delta.Magnitude, thickness)
                            end
                            if capturedCell7.current + 8181 ~= 17576 then
                                while true do end
                            end
                            local nextDrawingId = 0
                            local drawingObjects = {}
                            local drawingClassByName = {}
                            do
                                if capturedCell5.current - 610 ~= 354 then
                                    if (capturedCell1.current(5140) <= 21280) and (21280 >= capturedCell1.current(5140)) then
                                        while true do end
                                    else
                                        while true do end
                                    end
                                end
                                local lineClass = {}
                                function lineClass.new()
                                    nextDrawingId = nextDrawingId + 1
                                    if capturedCell7.current + 3788 ~= 13183 then
                                        while true do end
                                    end
                                    local objectId = nextDrawingId
                                    local lineObject = setMetatable({
                                        _id = objectId,
                                        __OBJECT_EXISTS = true,
                                        _properties = {
                                            Color = newColor3(),
                                            From = newVector2(),
                                            Thickness = 1,
                                            To = newVector2(),
                                            Transparency = 1,
                                            Visible = false,
                                            ZIndex = 0,
                                        },
                                        _frame = createInstance(capturedCell2.current, {
                                            Name = objectId,
                                            AnchorPoint = newVector2(0.5, 0.5),
                                            BackgroundColor3 = newColor3(),
                                            BorderSizePixel = 0,
                                            Parent = drawingGui,
                                            Position = newUDim2(),
                                            Size = newUDim2(),
                                            Visible = false,
                                            ZIndex = 0,
                                        }),
                                    }, lineClass)
                                    drawingObjects[objectId] = lineObject
                                    return lineObject
                                end
                                function lineClass:__index(propertyName)
                                    local propertyValue = self._properties[propertyName]
                                    if propertyValue ~= nil then
                                        return propertyValue
                                    end
                                    return lineClass[propertyName]
                                end
                                function lineClass:__newindex(propertyName, newValue)
                                    if (self.__OBJECT_EXISTS == true) then
                                        local properties = self._properties
                                        properties[propertyName] = newValue
                                        if propertyName == 'Color' then
                                            self._frame.BackgroundColor3 = newValue
                                        elseif propertyName == 'From' then
                                            self:_updatePosition()
                                        elseif propertyName == 'Thickness' then
                                            self._frame.Size = udim2FromOffset(self._frame.AbsoluteSize.X, maxValue(newValue, 1))
                                        elseif propertyName == 'To' then
                                            self:_updatePosition()
                                        elseif propertyName == 'Transparency' then
                                            self._frame.BackgroundTransparency = clamp(1 - newValue, 0, 1)
                                        elseif propertyName == 'Visible' then
                                            self._frame.Visible = newValue
                                        elseif propertyName == 'ZIndex' then
