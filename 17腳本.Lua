                                                while true do
                                                    localSlot673_9 = capturedValue343_12
                                                    localSlot673_10 = localSlot673_7
                                                    localSlot673_11 = localSlot673_8
                                                    localSlot673_12 = localSlot673_5
                                                    localSlot673_9 = localSlot673_9(localSlot673_10, localSlot673_11, localSlot673_12)
                                                    if localSlot673_9 then
                                                        localSlot673_10 = localSlot673_9.Instance
                                                        localSlot673_12 = localSlot673_10
                                                        localSlot673_11 = localSlot673_10.IsA
                                                        localSlot673_13 = "BasePart"
                                                        localSlot673_11 = localSlot673_11(localSlot673_12, localSlot673_13)
                                                        if localSlot673_11 then
                                                            localSlot673_11 = localSlot673_10.Name
                                                            localSlot673_12 = capturedValue5[localSlot673_11]
                                                            if localSlot673_12 then
                                                                localSlot673_13 = localSlot673_5
                                                                localSlot673_12 = localSlot673_5.AddToFilter
                                                                localSlot673_14 = localSlot673_10
                                                                localSlot673_12(localSlot673_13, localSlot673_14)
                                                                continue
                                                            else
                                                                localSlot673_12 = capturedCell5.current[localSlot673_11]
                                                                if not localSlot673_12 then
                                                                    neutralLoop673_66Exit = 2
                                                                    break
                                                                else
                                                                    localSlot673_13 = localSlot673_5
                                                                    localSlot673_12 = localSlot673_5.AddToFilter
                                                                    localSlot673_14 = localSlot673_10
                                                                    localSlot673_12(localSlot673_13, localSlot673_14)
                                                                    continue
                                                                end
                                                            end
                                                        else
                                                            neutralLoop673_66Exit = 1
                                                            break
                                                        end
                                                    else
                                                        neutralLoop673_66Exit = 3
                                                        break
                                                    end
                                                end
                                                if neutralLoop673_66Exit == 1 then
                                                    return capturedValue3(localSlot673_1)
                                                elseif neutralLoop673_66Exit == 2 then
                                                    localSlot673_6 = localSlot673_10
                                                    localSlot673_10 = localSlot673_6
                                                    localSlot673_9 = localSlot673_6.FindFirstAncestorOfClass
                                                    localSlot673_11 = "Model"
                                                    localSlot673_9 = localSlot673_9(localSlot673_10, localSlot673_11)
                                                    if localSlot673_9 then
                                                        localSlot673_11 = localSlot673_9
                                                        localSlot673_10 = localSlot673_9.FindFirstChildOfClass
                                                        localSlot673_12 = "Humanoid"
                                                        localSlot673_10 = localSlot673_10(localSlot673_11, localSlot673_12)
                                                        if not localSlot673_10 then
                                                            return capturedValue3(localSlot673_1)
                                                        else
                                                            localSlot673_11 = localSlot673_10.Health
                                                            if not (localSlot673_11 <= 0) then
                                                                localSlot673_11 = capturedValue343_13
                                                                localSlot673_12 = localSlot673_11
                                                                localSlot673_11 = localSlot673_11.GetPlayerFromCharacter
                                                                localSlot673_13 = localSlot673_9
                                                                localSlot673_11 = localSlot673_11(localSlot673_12, localSlot673_13)
                                                                if localSlot673_11 then
                                                                    localSlot673_12 = localSlot673_2[localSlot673_11]
                                                                    if not localSlot673_12 then
                                                                        return capturedValue3(localSlot673_1)
                                                                    else
                                                                        localSlot673_13 = localSlot673_12._is_ally
                                                                        if not localSlot673_13 then
                                                                            localSlot673_13 = localSlot673_12.ClientFighter
                                                                            if not localSlot673_13 then
                                                                                return capturedValue3(localSlot673_1)
                                                                            else
                                                                                localSlot673_14 = capturedValue343_14
                                                                                localSlot673_15 = localSlot673_13
                                                                                localSlot673_14 = localSlot673_14(localSlot673_15)
                                                                                if localSlot673_14 then
                                                                                    return capturedValue3(localSlot673_1)
                                                                                else
                                                                                    localSlot673_14 = capturedCell6.current["anti katana"]
                                                                                    if not localSlot673_14 then
                                                                                        localSlot673_14 = capturedCell7.current
                                                                                        if not (localSlot673_14 < localSlot673_1) then
                                                                                        else
                                                                                            capturedCell8.current = localSlot673_0
                                                                                        end
                                                                                        localSlot673_14 = capturedCell8.current
                                                                                        if not localSlot673_14 then
                                                                                            localSlot673_14 = capturedCell9.current
                                                                                            if not (localSlot673_1 < localSlot673_14) then
                                                                                                capturedCell8.current = localSlot673_10
                                                                                                localSlot673_14 = capturedCell10.current
                                                                                                localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                capturedCell7.current = localSlot673_14
                                                                                                localSlot673_14 = capturedCell11.current
                                                                                                localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                                                                               end
                                                            else
                                                                return capturedValue3(localSlot673_1)
                                                            end
                                                        end
                                                    else
                                                        return capturedValue3(localSlot673_1)
                                                    end
                                                elseif neutralLoop673_66Exit == 3 then
                                                    return capturedValue3(localSlot673_1)
                                                end
                                            else
                                                localSlot673_5 = localSlot673_3
                                                localSlot673_4 = localSlot673_3.IsFullyAiming
                                                localSlot673_4 = localSlot673_4(localSlot673_5)
                                                if localSlot673_4 then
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
                                                    while true do
                                                        localSlot673_9 = capturedValue343_12
                                                        localSlot673_10 = localSlot673_7
                                                        localSlot673_11 = localSlot673_8
                                                        localSlot673_12 = localSlot673_5
                                                        localSlot673_9 = localSlot673_9(localSlot673_10, localSlot673_11, localSlot673_12)
                                                        if localSlot673_9 then
                                                            localSlot673_10 = localSlot673_9.Instance
                                                            localSlot673_12 = localSlot673_10
                                                            localSlot673_11 = localSlot673_10.IsA
                                                            localSlot673_13 = "BasePart"
                                                            localSlot673_11 = localSlot673_11(localSlot673_12, localSlot673_13)
                                                            if localSlot673_11 then
                                                                localSlot673_11 = localSlot673_10.Name
                                                                localSlot673_12 = capturedValue5[localSlot673_11]
                                                                if localSlot673_12 then
                                                                    localSlot673_13 = localSlot673_5
                                                                    localSlot673_12 = localSlot673_5.AddToFilter
                                                                    localSlot673_14 = localSlot673_10
                                                                    localSlot673_12(localSlot673_13, localSlot673_14)
                                                                    continue
                                                                else
                                                                    localSlot673_12 = capturedCell5.current[localSlot673_11]
                                                                    if not localSlot673_12 then
                                                                        neutralLoop673_66Exit = 2
                                                                        break
                                                                    else
                                                                        localSlot673_13 = localSlot673_5
                                                                        localSlot673_12 = localSlot673_5.AddToFilter
                                                                        localSlot673_14 = localSlot673_10
                                                                        localSlot673_12(localSlot673_13, localSlot673_14)
                                                                        continue
                                                                    end
                                                                end
                                                            else
                                                                neutralLoop673_66Exit = 1
                                                                break
                                                            end
                                                        else
                                                            neutralLoop673_66Exit = 3
                                                            break
                                                        end
                                                    end
                                                    if neutralLoop673_66Exit == 1 then
                                                        return capturedValue3(localSlot673_1)
                                                    elseif neutralLoop673_66Exit == 2 then
                                                        localSlot673_6 = localSlot673_10
                                                        localSlot673_10 = localSlot673_6
                                                        localSlot673_9 = localSlot673_6.FindFirstAncestorOfClass
                                                        localSlot673_11 = "Model"
                                                        localSlot673_9 = localSlot673_9(localSlot673_10, localSlot673_11)
                                                        if localSlot673_9 then
                                                            localSlot673_11 = localSlot673_9
                                                            localSlot673_10 = localSlot673_9.FindFirstChildOfClass
                                                            localSlot673_12 = "Humanoid"
                                                            localSlot673_10 = localSlot673_10(localSlot673_11, localSlot673_12)
                                                            if not localSlot673_10 then
                                                                return capturedValue3(localSlot673_1)
                                                            else
                                                                localSlot673_11 = localSlot673_10.Health
                                                                if not (localSlot673_11 <= 0) then
                                                                    localSlot673_11 = capturedValue343_13
                                                                    localSlot673_12 = localSlot673_11
                                                                    localSlot673_11 = localSlot673_11.GetPlayerFromCharacter
                                                                    localSlot673_13 = localSlot673_9
                                                                    localSlot673_11 = localSlot673_11(localSlot673_12, localSlot673_13)
                                                                    if localSlot673_11 then
                                                                        localSlot673_12 = localSlot673_2[localSlot673_11]
                                                                        if not localSlot673_12 then
                                                                            return capturedValue3(localSlot673_1)
                                                                        else
                                                                            localSlot673_13 = localSlot673_12._is_ally
                                                                            if not localSlot673_13 then
                                                                                localSlot673_13 = localSlot673_12.ClientFighter
                                                                                if not localSlot673_13 then
                                                                                    return capturedValue3(localSlot673_1)
                                                                                else
                                                                                    localSlot673_14 = capturedValue343_14
                                                                                    localSlot673_15 = localSlot673_13
                                                                                    localSlot673_14 = localSlot673_14(localSlot673_15)
                                                                                    if localSlot673_14 then
                                                                                        return capturedValue3(localSlot673_1)
                                                                                    else
                                                                                        localSlot673_14 = capturedCell6.current["anti katana"]
                                                                                        if not localSlot673_14 then
                                                                                            localSlot673_14 = capturedCell7.current
                                                                                            if not (localSlot673_14 < localSlot673_1) then
                                                                                            else
                                                                                                capturedCell8.current = localSlot673_0
                                                                                            end
                                                                                            localSlot673_14 = capturedCell8.current
                                                                                            if not localSlot673_14 then
                                                                                                localSlot673_14 = capturedCell9.current
                                                                                                if not (localSlot673_1 < localSlot673_14) then
                                                                                                    capturedCell8.current = localSlot673_10
                                                                                                    localSlot673_14 = capturedCell10.current
                                                                                                    localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                    capturedCell7.current = localSlot673_14
                                                                                                    localSlot673_14 = capturedCell11.current
                                                                                                    localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                    capturedCell2.current = localSlot673_14
                                                                                                    localSlot673_14 = capturedValue343_16
                                                                                                    localSlot673_15 = 1
                                                                                                    localSlot673_14(localSlot673_15)
                                                                                                    localSlot673_14 = capturedValue6
                                                                                                    localSlot673_15 = localSlot673_3
                                                                                                    localSlot673_16 = "StartShooting"
                                                                                                    localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                    localSlot673_14 = capturedValue343_16
                                                                                                    localSlot673_15 = 8
                                                                                                    localSlot673_14(localSlot673_15)
                                                                                                    return
                                                                                                else
                                                                                                    return
                                                                                                end
                                                                                            else
                                                                                                localSlot673_14 = capturedCell8.current
                                                                                                if localSlot673_14 == localSlot673_10 then
                                                                                                    capturedCell8.current = localSlot673_10
                                                                                                    localSlot673_14 = capturedCell10.current
                                                                                                    localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                    capturedCell7.current = localSlot673_14
                                                                                                    localSlot673_14 = capturedCell11.current
                                                                                                    localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                    capturedCell2.current = localSlot673_14
                                                                                                    localSlot673_14 = capturedValue343_16
                                                                                                    localSlot673_15 = 1
                                                                                                    localSlot673_14(localSlot673_15)
                                                                                                    localSlot673_14 = capturedValue6
                                                                                                    localSlot673_15 = localSlot673_3
                                                                                                    localSlot673_16 = "StartShooting"
                                                                                                    localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                    localSlot673_14 = capturedValue343_16
                                                                                                    localSlot673_15 = 8
                                                                                                    localSlot673_14(localSlot673_15)
                                                                                                    return
                                                                                                else
                                                                                                    localSlot673_15 = capturedCell6.current["no delay between targets"]
                                                                                                    if not localSlot673_15 then
                                                                                                        localSlot673_14 = capturedCell9.current
                                                                                                        if not (localSlot673_1 < localSlot673_14) then
                                                                                                            capturedCell8.current = localSlot673_10
                                                                                                            localSlot673_14 = capturedCell10.current
                                                                                                            localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                            capturedCell7.current = localSlot673_14
                                                                                                            localSlot673_14 = capturedCell11.current
                                                                                                            localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                            capturedCell2.current = localSlot673_14
                                                                                                            localSlot673_14 = capturedValue343_16
                                                                                                            localSlot673_15 = 1
                                                                                                            localSlot673_14(localSlot673_15)
                                                                                                            localSlot673_14 = capturedValue6
                                                                                                            localSlot673_15 = localSlot673_3
                                                                                                            localSlot673_16 = "StartShooting"
                                                                                                            localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                            localSlot673_14 = capturedValue343_16
                                                                                                            localSlot673_15 = 8
                                                                                                            localSlot673_14(localSlot673_15)
                                                                                                            return
                                                                                                        else
                                                                                                            return
                                                                                                        end
                                                                                                    else
                                                                                                        capturedCell8.current = localSlot673_10
                                                                                                        localSlot673_14 = capturedCell10.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell7.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedCell11.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell2.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 1
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        localSlot673_14 = capturedValue6
                                                                                                        localSlot673_15 = localSlot673_3
                                                                                                        localSlot673_16 = "StartShooting"
                                                                                                        localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 8
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        return
                                                                                                    end
                                                                                                end
                                                                                            end
                                                                                        else
                                                                                            localSlot673_14 = capturedValue343_15
                                                                                            localSlot673_15 = localSlot673_13
                                                                                            localSlot673_14 = localSlot673_14(localSlot673_15)
                                                                                            if not localSlot673_14 then
                                                                                                localSlot673_14 = capturedCell7.current
                                                                                                if not (localSlot673_14 < localSlot673_1) then
                                                                                                else
                                                                                                    capturedCell8.current = localSlot673_0
                                                                                                end
                                                                                                localSlot673_14 = capturedCell8.current
                                                                                                if not localSlot673_14 then
                                                                                                    localSlot673_14 = capturedCell9.current
                                                                                                    if not (localSlot673_1 < localSlot673_14) then
                                                                                                        capturedCell8.current = localSlot673_10
                                                                                                        localSlot673_14 = capturedCell10.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell7.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedCell11.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell2.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 1
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        localSlot673_14 = capturedValue6
                                                                                                        localSlot673_15 = localSlot673_3
                                                                                                        localSlot673_16 = "StartShooting"
                                                                                                        localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 8
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        return
                                                                                                    else
                                                                                                        return
                                                                                                    end
                                                                                                else
                                                                                                    localSlot673_14 = capturedCell8.current
                                                                                                    if localSlot673_14 == localSlot673_10 then
                                                                                                        capturedCell8.current = localSlot673_10
                                                                                                        localSlot673_14 = capturedCell10.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell7.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedCell11.current
                                                                                                        localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                        capturedCell2.current = localSlot673_14
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 1
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        localSlot673_14 = capturedValue6
                                                                                                        localSlot673_15 = localSlot673_3
                                                                                                        localSlot673_16 = "StartShooting"
                                                                                                        localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                        localSlot673_14 = capturedValue343_16
                                                                                                        localSlot673_15 = 8
                                                                                                        localSlot673_14(localSlot673_15)
                                                                                                        return
                                                                                                    else
                                                                                                        localSlot673_15 = capturedCell6.current["no delay between targets"]
                                                                                                        if not localSlot673_15 then
                                                                                                            localSlot673_14 = capturedCell9.current
                                                                                                            if not (localSlot673_1 < localSlot673_14) then
                                                                                                                capturedCell8.current = localSlot673_10
                                                                                                                localSlot673_14 = capturedCell10.current
                                                                                                                localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                                capturedCell7.current = localSlot673_14
                                                                                                                localSlot673_14 = capturedCell11.current
                                                                                                                localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                                capturedCell2.current = localSlot673_14
                                                                                                                localSlot673_14 = capturedValue343_16
                                                                                                                localSlot673_15 = 1
                                                                                                                localSlot673_14(localSlot673_15)
                                                                                                                localSlot673_14 = capturedValue6
                                                                                                                localSlot673_15 = localSlot673_3
                                                                                                                localSlot673_16 = "StartShooting"
                                                                                                                localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                                localSlot673_14 = capturedValue343_16
                                                                                                                localSlot673_15 = 8
                                                                                                                localSlot673_14(localSlot673_15)
                                                                                                                return
                                                                                                            else
                                                                                                                return
                                                                                                            end
                                                                                                        else
                                                                                                            capturedCell8.current = localSlot673_10
                                                                                                            localSlot673_14 = capturedCell10.current
                                                                                                            localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                            capturedCell7.current = localSlot673_14
                                                                                                            localSlot673_14 = capturedCell11.current
                                                                                                            localSlot673_14 = localSlot673_1 + localSlot673_14
                                                                                                            capturedCell2.current = localSlot673_14
                                                                                                            localSlot673_14 = capturedValue343_16
                                                                                                            localSlot673_15 = 1
                                                                                                            localSlot673_14(localSlot673_15)
                                                                                                            localSlot673_14 = capturedValue6
                                                                                                            localSlot673_15 = localSlot673_3
                                                                                                            localSlot673_16 = "StartShooting"
                                                                                                            localSlot673_14(localSlot673_15, localSlot673_16)
                                                                                                            localSlot673_14 = capturedValue343_16
                                                                                                            localSlot673_15 = 8
                                                                                                            localSlot673_14(localSlot673_15)
                                                                                                            return
                                                                                                        end
                                                                                                    end
                                                                                                end
                                                                                            else
                                                                                                return capturedValue3(localSlot673_1)
                                                                                            end
                                                                                        end
                                                                                    end
                                                                                end
                                                                            else
                                                                                return capturedValue3(localSlot673_1)
                                                                            end
                                                                        end
                                                                    else
                                                                        return capturedValue3(localSlot673_1)
                                                                    end
                                                                else
                                                                    return capturedValue3(localSlot673_1)
                                                                end
                                                            end
                                                        else
                                                            return capturedValue3(localSlot673_1)
                                                        end
                                                    elseif neutralLoop673_66Exit == 3 then
                                                        return capturedValue3(localSlot673_1)
                                                    end
                                                else
                                                    return capturedValue3(localSlot673_1)
                                                end
                                            end
                                        else
                                            return capturedValue3(localSlot673_1)
                                        end
                                    end
                                else
                                    return
                                end
                            else
                                return
                            end
                        end
                    else
                        return
                    end
                end
            end
        end)(localSlot343_2, sharedSlot343_10, sharedSlot343_11, localSlot343_16, localSlot343_15, sharedSlot343_18, localSlot343_19, sharedSlot343_9, localSlot343_17, sharedSlot343_8, sharedSlot343_7, sharedSlot343_13, sharedSlot343_14, sharedSlot343_12, sharedSlot343_6, sharedSlot343_3, localSlot343_1)
    end
    localSlot343_26 = localSlot343_1
    localSlot343_20(localSlot343_21, localSlot343_22, localSlot343_23, localSlot343_24(localSlot343_25, localSlot343_26))
    return
end

local function aimbot_make_airborne_predicate(airborneStates, airMaterial)
    local function aimbot_is_airborne(humanoid)
    local humanoidState = humanoid:GetState()
    if airborneStates[humanoidState] then
        return true
    end
    return humanoid.FloorMaterial == airMaterial
    end
    return aimbot_is_airborne
end

local function aimbot_make_heartbeat_callback(
    activationState,
    inactiveCallback,
    targetState,
    cameraController,
    axisMatchEnabled,
    utilityRoot,
    targetInterpolationEnabled,
    cachedFighter,
    cachedAimPoint,
    interpolateAxis,
    advanceSmoothing,
    airbornePredicate,
    airborneSmoothingState,
    groundedSmoothingState,
    aimPointSmoothingState,
    vector3Constructor,
    lookAtConstructor,
    cameraSmoothingState,
    orientationConstructor,
    cameraDelta,
    playerState
)
    local function aimbot_heartbeat_update(deltaTime)
    if not activationState:GetState() then
        return inactiveCallback()
    end

    local targetPart = targetState.part
    if not targetPart then
        return inactiveCallback()
    end
    local targetCharacter = targetState.character
    if not targetCharacter then
        return inactiveCallback()
    end
    local targetHumanoid = targetCharacter.Humanoid
    if not targetHumanoid then
        return inactiveCallback()
    end

    local cameraFrame = cameraController:GetCameraCFrame()
    local cameraPosition = cameraFrame.Position
    local targetPosition = targetPart.Position
    if axisMatchEnabled then
        targetPosition = utilityRoot.utility:match_axis(targetPart, targetPosition, cameraFrame)
    end

    local aimPoint = targetPosition
    if targetInterpolationEnabled then
        local projectedPoint = cameraPosition + cameraFrame.LookVector * (cameraPosition - targetPosition).Magnitude
        if cachedFighter ~= targetState.fighter then
            cachedAimPoint = projectedPoint
            cachedFighter = targetState.fighter
        end
        if (projectedPoint - targetPosition).Magnitude < (cachedAimPoint - targetPosition).Magnitude then
            cachedAimPoint = projectedPoint
        end

        local verticalSmoothingState
        if airbornePredicate(targetHumanoid) then
            verticalSmoothingState = airborneSmoothingState
        else
            verticalSmoothingState = groundedSmoothingState
        end
        local smoothedY = interpolateAxis(
            cachedAimPoint.Y,
            targetPosition.Y,
            advanceSmoothing(verticalSmoothingState, deltaTime)
        )
        local interpolatedPoint = cachedAimPoint:Lerp(
            targetPosition,
            advanceSmoothing(aimPointSmoothingState, deltaTime)
        )
        aimPoint = vector3Constructor(interpolatedPoint.X, smoothedY, interpolatedPoint.Z)
        cachedAimPoint = aimPoint
    end

    local aimedCameraFrame = cameraFrame:Lerp(
        lookAtConstructor(cameraPosition, aimPoint),
        advanceSmoothing(cameraSmoothingState, deltaTime)
    )
    if aimedCameraFrame == aimedCameraFrame then
        cameraController:SetRotation(orientationConstructor(aimedCameraFrame:ToOrientation()))
        local swayDelta = cameraDelta(cameraFrame, aimedCameraFrame)
        local equippedItem = playerState.EquippedItem
        if equippedItem then
            local viewModel = equippedItem.ViewModel
            if viewModel then
                viewModel._sway_spring.Value = viewModel._sway_spring.Value + swayDelta * 35
                cameraController._sway_spring.Value = cameraController._sway_spring.Value + swayDelta * 0.25
            end
        end
    end
    end
    return aimbot_heartbeat_update
end

local function targeting_make_fov_visibility_callback(toggles, featurePrefix, utilityState)
    local function targeting_update_fov_visibility(requestedVisible)
    local visible = requestedVisible and toggles[featurePrefix .. "_showfov"].Value
    utilityState.drawings[featurePrefix].Visible = visible
    utilityState.drawings[featurePrefix .. "_outline"].Visible =
        toggles[featurePrefix .. "_fov_outline"].Value and visible
    end
    return targeting_update_fov_visibility
end

local targetingFovDrawingNames = {
    "aimbot",
    "aimbot_outline",
    "silent",
    "silent_outline",
}

local function targeting_center_fov_drawings(utilityState, screenCenter)
    local drawings = utilityState and utilityState.drawings
    if not drawings or typeof(screenCenter) ~= "Vector2" then
        return
    end

    for _, drawingName in targetingFovDrawingNames do
        local drawing = drawings[drawingName]
        if drawing and drawing.Position ~= screenCenter then
            drawing.Position = screenCenter
        end
    end
end

local function silent_make_get_camera_data_hook(
    selectFunction,
    originalGetCameraData,
    silentTarget,
    silentEnabledOption,
    randomInteger,
    hitChanceOption,
    silentActivationState,
    packResults,
    makeCameraData,
    manipulationState,
    playerState,
    cframeConstructor,
    projectileFlags,
    orientationConstructor,
    unpackResults,
    randomClass
)
    local function silent_get_camera_data_hook(receiver, ...)
    if selectFunction("#", ...) ~= 0 then
        return originalGetCameraData(receiver, ...)
    end

    local targetPart = silentTarget.part
    if not targetPart or not silentEnabledOption.Value then
        return originalGetCameraData(receiver, ...)
    end

    local chanceValue = hitChanceOption.Value
    if chanceValue < randomInteger(0, 99) then
        return originalGetCameraData(receiver, ...)
    end
    if not silentActivationState:GetState() then
        return originalGetCameraData(receiver, ...)
    end

    local packedCameraResults = packResults(originalGetCameraData(receiver, ...))
    local cameraData = makeCameraData("CameraData", packedCameraResults[1])
    local cameraFrame = cameraData:GetCameraCFrame()
    local muzzleFrame = cameraData:GetMuzzleCFrame()
    local manipulation = manipulationState.data
    local equippedItem = playerState.EquippedItem
    cameraData:SetHitOffset(cframeConstructor(randomClass.new():NextUnitVector() * 0.1))

    if not manipulation then
        local targetPosition = targetPart.Position
        cameraData:SetCameraCFrame(cframeConstructor(cameraFrame.Position, targetPosition))
        cameraData:SetMuzzleCFrame(cframeConstructor(muzzleFrame.Position, targetPosition))
    elseif manipulation.projectile then
        projectileFlags[chanceValue] = true
    else
        local adjustedCameraFrame = cameraFrame
        local adjustedMuzzleFrame = muzzleFrame
        if manipulation.c1 then
            adjustedCameraFrame = cframeConstructor(manipulation.c1) *
                orientationConstructor(cameraFrame:ToOrientation())
        end
        if manipulation.c2 then
            adjustedMuzzleFrame = cframeConstructor(manipulation.c2) *
                orientationConstructor(muzzleFrame:ToOrientation())
        end
        if manipulation.offset then
            adjustedMuzzleFrame = adjustedMuzzleFrame + manipulation.offset
            adjustedCameraFrame = adjustedCameraFrame + manipulation.offset
        end
        cameraData:SetCameraCFrame(adjustedCameraFrame)
        cameraData:SetMuzzleCFrame(adjustedMuzzleFrame)
        if manipulation.h_offset then
            cameraData:SetHitOffset(cframeConstructor(manipulation.h_offset))
        end
    end

    cameraData:SetHitPart(targetPart)
    return unpackResults(packedCameraResults, 1, packedCameraResults.n)
    end
    return silent_get_camera_data_hook
end

local function feature_make_option_refresh_callback(_initialValue, refreshCallback)
    local function feature_update_option_and_refresh(_newValue)
        refreshCallback()
    end
    return feature_update_option_and_refresh
end

local runtimeEnvironment = getgenv()
local previousRuntimeTeardown = rawget(runtimeEnvironment, '__UEDEOBF_TEARDOWN')
local replacingExistingRuntime = type(previousRuntimeTeardown) == 'function'
if type(previousRuntimeTeardown) == 'function' then
    pcall(previousRuntimeTeardown)
else
    local previousLibrary = rawget(runtimeEnvironment, 'Library')
    if type(previousLibrary) == 'table' and type(previousLibrary.Unload) == 'function' then
        pcall(previousLibrary.Unload, previousLibrary)
    end
end
runtimeEnvironment.UE_LOADED = nil
local runtimeLocalPlayer = game:GetService('Players').LocalPlayer
local runtimePlayerScripts = runtimeLocalPlayer:FindFirstChild('PlayerScripts') or runtimeLocalPlayer:WaitForChild('PlayerScripts', 5)

local function restoreRuntimeHookIfPresent(targetFunction)
    if type(targetFunction) ~= 'function'
        or type(isfunctionhooked) ~= 'function'
        or type(restorefunction) ~= 'function'
    then
        return
    end

    local checked, hooked = pcall(isfunctionhooked, targetFunction)
    if checked and hooked then
        pcall(restorefunction, targetFunction)
    end
end

if replacingExistingRuntime and runtimePlayerScripts then
    pcall(function()
        local clientItem = require(
            runtimePlayerScripts.Modules.ClientReplicatedClasses.ClientFighter.ClientItem
        )
        restoreRuntimeHookIfPresent(clientItem._CreateViewModel)
    end)
    pcall(function()
        local itemLibrary = require(game:GetService('ReplicatedStorage').Modules.ItemLibrary)
        restoreRuntimeHookIfPresent(itemLibrary.GetViewModelImage)
    end)
    pcall(function()
        local clientEntity = require(
            runtimePlayerScripts.Modules.ClientReplicatedClasses.ClientEntity
        )
        restoreRuntimeHookIfPresent(clientEntity._PlayFinisher)
    end)
end

local runtimeHookTargets = {}
runtimeEnvironment.__UEDEOBF_HOOK_TARGETS = runtimeHookTargets

local function prepareRuntimeHookTarget(targetFunction)
    if type(targetFunction) ~= 'function' or runtimeHookTargets[targetFunction] then
        return targetFunction
    end

    if replacingExistingRuntime
        and type(isfunctionhooked) == 'function'
        and type(restorefunction) == 'function'
    then
        local checked, hooked = pcall(isfunctionhooked, targetFunction)
        if checked and hooked then
            pcall(restorefunction, targetFunction)
        end
    end

    runtimeHookTargets[targetFunction] = true
    return targetFunction
end

local cosmeticValidationItemLibrary
local cosmeticValidationLibrary
local cosmeticValidationUtility
local function loadCosmeticValidationModules()
    if cosmeticValidationItemLibrary and cosmeticValidationLibrary and cosmeticValidationUtility then
        return true
    end

    local modules = game:GetService('ReplicatedStorage'):FindFirstChild('Modules')
    local itemLibraryModule = modules and modules:FindFirstChild('ItemLibrary')
    local cosmeticLibraryModule = modules and modules:FindFirstChild('CosmeticLibrary')
    local utilityModule = modules and modules:FindFirstChild('Utility')
    if not (itemLibraryModule and cosmeticLibraryModule and utilityModule) then
        return false
    end

    local loaded, itemLibrary, cosmeticLibrary, utility = pcall(function()
        return require(itemLibraryModule), require(cosmeticLibraryModule), require(utilityModule)
    end)
    if not loaded then
        return false
    end

    cosmeticValidationItemLibrary = itemLibrary
    cosmeticValidationLibrary = cosmeticLibrary
    cosmeticValidationUtility = utility
    return true
end

local function resolveEquippableSkin(baseWeaponName, candidateSkinName, cosmeticsCache)
    if type(baseWeaponName) ~= 'string' or type(candidateSkinName) ~= 'string' or candidateSkinName == '' then
        return nil
    end

    local skinsByWeapon = type(cosmeticsCache) == 'table' and cosmeticsCache.skin
    local compatibleSkins = type(skinsByWeapon) == 'table' and skinsByWeapon[baseWeaponName]
    if type(compatibleSkins) == 'table' and not table.find(compatibleSkins, candidateSkinName) then
        return nil
    end

    if not loadCosmeticValidationModules() then
        return nil
    end

    local cosmeticMetadata = cosmeticValidationLibrary.Cosmetics
        and cosmeticValidationLibrary.Cosmetics[candidateSkinName]
    if type(cosmeticMetadata) ~= 'table'
        or cosmeticMetadata.Type ~= 'Skin'
        or cosmeticMetadata.ItemName ~= baseWeaponName
    then
        return nil
    end

    local viewModelMetadata = cosmeticValidationItemLibrary.ViewModels
    if type(viewModelMetadata) ~= 'table' or viewModelMetadata[candidateSkinName] == nil then
        return nil
    end

    local playerScripts = runtimePlayerScripts or runtimeLocalPlayer:FindFirstChild('PlayerScripts')
    local assets = playerScripts and playerScripts:FindFirstChild('Assets')
    local viewModels = assets and assets:FindFirstChild('ViewModels')
    if not viewModels then
        return nil
    end

    local foundModel
    local searched = pcall(function()
        foundModel = cosmeticValidationUtility:LookThrough(viewModels, candidateSkinName)
    end)
    if not searched or foundModel == nil then
        return nil
    end

    return candidateSkinName
end
local runtimeGeneration = {}
runtimeEnvironment.__UEDEOBF_GENERATION = runtimeGeneration
local runtimeConnections = setmetatable({}, { __mode = 'k' })
local runtimeRenderBindings = {}
local runtimeTeardownStarted = false
local function trackRuntimeConnection(connection)
    if runtimeEnvironment.__UEDEOBF_GENERATION ~= runtimeGeneration then
        if connection then pcall(connection.Disconnect, connection) end
        return connection
    end
    if connection then runtimeConnections[connection] = true end
    return connection
end
local function trackRuntimeConnectMethod(signal)
    local connect = signal.Connect
    return function(...)
        return trackRuntimeConnection(connect(...))
    end
end
local function trackRuntimeRenderBinding(bindingName)
    if runtimeEnvironment.__UEDEOBF_GENERATION ~= runtimeGeneration then
        pcall(game:GetService('RunService').UnbindFromRenderStep, game:GetService('RunService'), bindingName)
        return bindingName
    end
    runtimeRenderBindings[bindingName] = true
    return bindingName
end
local function disconnectRuntimeCallbacks()
    if runtimeEnvironment.__UEDEOBF_GENERATION == runtimeGeneration then
        runtimeEnvironment.__UEDEOBF_GENERATION = nil
    end
    for connection in pairs(runtimeConnections) do
        pcall(connection.Disconnect, connection)
    end
    table.clear(runtimeConnections)
    local runService = game:GetService('RunService')
    for bindingName in pairs(runtimeRenderBindings) do
        pcall(runService.UnbindFromRenderStep, runService, bindingName)
    end
    table.clear(runtimeRenderBindings)
    if type(isfunctionhooked) == 'function' and type(restorefunction) == 'function' then
        for targetFunction in pairs(runtimeHookTargets) do
            local checked, hooked = pcall(isfunctionhooked, targetFunction)
            if checked and hooked then
                pcall(restorefunction, targetFunction)
            end
        end
    end
    table.clear(runtimeHookTargets)
end
local function teardownRuntime()
    if runtimeTeardownStarted then return end
    runtimeTeardownStarted = true
    disconnectRuntimeCallbacks()
    local library = rawget(runtimeEnvironment, 'Library')
    if type(library) == 'table' and type(library.Unload) == 'function' and not library.Unloaded then
        pcall(library.Unload, library)
    end
    if runtimeEnvironment.__UEDEOBF_TEARDOWN == teardownRuntime then
        runtimeEnvironment.__UEDEOBF_TEARDOWN = nil
    end
end
runtimeEnvironment.__UEDEOBF_TEARDOWN = teardownRuntime
local standardTable = table
local standardCoroutine = coroutine

local function createClosure373()
    return function(localSlot373_1, localSlot373_2)
        local localSlot373_3, localSlot373_4, localSlot373_5
        localSlot373_3 = getfenv().isfolder
        localSlot373_4 = localSlot373_1
        localSlot373_3 = localSlot373_3(localSlot373_4)
        localSlot373_4 = getfenv().isfolder
        localSlot373_5 = localSlot373_2
        localSlot373_4 = localSlot373_4(localSlot373_5)
        if localSlot373_3 == localSlot373_4 then
          localSlot373_4 = #localSlot373_1
          localSlot373_5 = #localSlot373_2
          localSlot373_4 = localSlot373_4 < localSlot373_5
          return localSlot373_4
        else
          localSlot373_4 = localSlot373_3
          return localSlot373_4
        end
    end
end

local function createClosure538()
    return function(localSlot538_1)
        return
    end
end

local function createClosure274()
    return function(...)
        local localSlot274_1, localSlot274_2, localSlot274_4, localSlot274_5, localSlot274_6, localSlot274_7, localSlot274_8, localSlot274_9, localSlot274_10
        localSlot274_1 = getfenv().string
        localSlot274_1 = localSlot274_1.byte
        localSlot274_2 = getfenv().string
        localSlot274_2 = localSlot274_2.rep
        localSlot274_4 = localSlot274_2
        localSlot274_5 = " "
        localSlot274_6 = 8
        localSlot274_4 = localSlot274_4(localSlot274_5, localSlot274_6)
        do
            localSlot274_5 = function(localSlot649_1, localSlot649_2)
                local localSlot649_3, localSlot649_4, localSlot649_5, localSlot649_6, localSlot649_7
                localSlot649_3 = 1
                localSlot649_4 = 0
                while true do
                  if not (0 < localSlot649_1) then
                    break
                  else
                    if not (0 < localSlot649_2) then
                      break
                    else
                      localSlot649_5 = localSlot649_1 % 2
                      localSlot649_6 = localSlot649_2 % 2
                      if not (localSlot649_5 == localSlot649_6) then
                        localSlot649_4 = localSlot649_4 + localSlot649_3
                      end
                      localSlot649_7 = localSlot649_1 - localSlot649_5
                      localSlot649_1 = localSlot649_7 / 2
                      localSlot649_7 = localSlot649_2 - localSlot649_6
                      localSlot649_2 = localSlot649_7 / 2
                      localSlot649_3 = localSlot649_3 * 2
                      continue
                    end
                  end
                end
                if not (not (localSlot649_1 < localSlot649_2)) then
                  localSlot649_1 = localSlot649_2
                end
                while true do
                  if not (0 < localSlot649_1) then
                    break
                  else
                    localSlot649_5 = localSlot649_1 % 2
                    if not (not (0 < localSlot649_5)) then
                      localSlot649_4 = localSlot649_4 + localSlot649_3
                    end
                    localSlot649_6 = localSlot649_1 - localSlot649_5
                    localSlot649_1 = localSlot649_6 / 2
                    localSlot649_3 = localSlot649_3 * 2
                    continue
                  end
                end
                localSlot649_5 = localSlot649_4
                return localSlot649_5
            end
        end
        do
            localSlot274_6 = function(localSlot650_1, localSlot650_2, localSlot650_3)
                local localSlot650_4, localSlot650_5, localSlot650_6
                if not localSlot650_3 then
                  localSlot650_4 = localSlot650_2 - 1
                  localSlot650_4 = 2 ^ localSlot650_4
                  localSlot650_5 = localSlot650_4 + localSlot650_4
                  localSlot650_5 = localSlot650_1 % localSlot650_5
                  localSlot650_5 = localSlot650_5 >= localSlot650_4
                  if not (not localSlot650_5) then
                    localSlot650_5 = 1
                  end
                  if not (localSlot650_5) then
                    localSlot650_5 = 0
                  end
                  return localSlot650_5
                else
                  localSlot650_4 = localSlot650_2 - 1
                  localSlot650_4 = 2 ^ localSlot650_4
                  localSlot650_4 = localSlot650_1 / localSlot650_4
                  localSlot650_5 = localSlot650_3 - 1
                  localSlot650_6 = localSlot650_2 - 1
                  localSlot650_5 = localSlot650_5 - localSlot650_6
                  localSlot650_5 = localSlot650_5 + 1
                  localSlot650_5 = 2 ^ localSlot650_5
                  localSlot650_4 = localSlot650_4 % localSlot650_5
                  localSlot650_5 = localSlot650_4 % 1
                  localSlot650_5 = localSlot650_4 - localSlot650_5
                  return localSlot650_5
                end
            end
        end
        do
            localSlot274_7 = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(...)
                    local localSlot651_1, localSlot651_2, localSlot651_3, localSlot651_4, localSlot651_5, localSlot651_6, localSlot651_7, localSlot651_8
                    localSlot651_1 = capturedValue1
                    localSlot651_2 = capturedValue2
                    localSlot651_3 = 1
                    localSlot651_4 = 4
                    localSlot651_1, localSlot651_2, localSlot651_3, localSlot651_4 = localSlot651_1(localSlot651_2, localSlot651_3, localSlot651_4)
                    localSlot651_5 = capturedValue3
                    localSlot651_6 = localSlot651_4
                    localSlot651_7 = 64
                    localSlot651_5 = localSlot651_5(localSlot651_6, localSlot651_7)
                    localSlot651_5 = localSlot651_5 * 16777216
                    localSlot651_6 = capturedValue3
                    localSlot651_7 = localSlot651_3
                    localSlot651_8 = 32
                    localSlot651_6 = localSlot651_6(localSlot651_7, localSlot651_8)
                    localSlot651_6 = localSlot651_6 * 65536
                    localSlot651_5 = localSlot651_5 + localSlot651_6
                    localSlot651_6 = capturedValue3
                    localSlot651_7 = localSlot651_2
                    localSlot651_8 = 16
                    localSlot651_6 = localSlot651_6(localSlot651_7, localSlot651_8)
                    localSlot651_6 = localSlot651_6 * 256
                    localSlot651_5 = localSlot651_5 + localSlot651_6
                    localSlot651_6 = capturedValue3
                    localSlot651_7 = localSlot651_1
                    localSlot651_8 = 8
                    localSlot651_6 = localSlot651_6(localSlot651_7, localSlot651_8)
                    localSlot651_5 = localSlot651_5 + localSlot651_6
                    return localSlot651_5
                end
            end)(localSlot274_1, localSlot274_4, localSlot274_5)
        end
        do
            localSlot274_8 = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot652_1, localSlot652_2, localSlot652_3, localSlot652_4, localSlot652_5, localSlot652_6, localSlot652_7, localSlot652_8
                    localSlot652_1 = capturedValue1
                    localSlot652_1 = localSlot652_1()
                    localSlot652_2 = capturedValue1
                    localSlot652_2 = localSlot652_2()
                    localSlot652_3 = 1
                    localSlot652_4 = capturedValue2
                    localSlot652_5 = localSlot652_2
                    localSlot652_6 = 1
                    localSlot652_7 = 20
                    localSlot652_4 = localSlot652_4(localSlot652_5, localSlot652_6, localSlot652_7)
                    localSlot652_4 = localSlot652_4 * 4294967296
                    localSlot652_4 = localSlot652_4 + localSlot652_1
                    localSlot652_5 = capturedValue2
                    localSlot652_6 = localSlot652_2
                    localSlot652_7 = 21
                    localSlot652_8 = 31
                    localSlot652_5 = localSlot652_5(localSlot652_6, localSlot652_7, localSlot652_8)
                    localSlot652_6 = capturedValue2
                    localSlot652_7 = localSlot652_2
                    localSlot652_8 = 32
                    localSlot652_6 = localSlot652_6(localSlot652_7, localSlot652_8)
                    localSlot652_6 = 1 ^ localSlot652_6
                    localSlot652_6 = -localSlot652_6
                    if localSlot652_5 ~= 0 then
                      if localSlot652_5 ~= 2047 then
                        localSlot652_7 = localSlot652_5 - 1023
                        localSlot652_7 = 2 ^ localSlot652_7
                        localSlot652_7 = localSlot652_6 * localSlot652_7
                        localSlot652_8 = localSlot652_4 / 4503599627370496
                        localSlot652_8 = localSlot652_3 + localSlot652_8
                        localSlot652_7 = localSlot652_7 * localSlot652_8
                        return localSlot652_7
                      else
                        localSlot652_7 = localSlot652_4 == 0
                        if not (not localSlot652_7) then
                          localSlot652_7 = localSlot652_6 * 1
                          localSlot652_7 = localSlot652_7 / 0
                        end
                        if not (localSlot652_7) then
                          localSlot652_7 = localSlot652_6 * 0
                          localSlot652_7 = localSlot652_7 / 0
                        end
                        return localSlot652_7
                      end
                    else
                      if localSlot652_4 ~= 0 then
                        localSlot652_5 = 1
                        localSlot652_3 = 0
                        localSlot652_7 = localSlot652_5 - 1023
                        localSlot652_7 = 2 ^ localSlot652_7
                        localSlot652_7 = localSlot652_6 * localSlot652_7
                        localSlot652_8 = localSlot652_4 / 4503599627370496
                        localSlot652_8 = localSlot652_3 + localSlot652_8
                        localSlot652_7 = localSlot652_7 * localSlot652_8
                        return localSlot652_7
                      else
                        localSlot652_7 = localSlot652_6 * 0
                        return localSlot652_7
                      end
                    end
                end
            end)(localSlot274_7, localSlot274_6)
        end
        do
            localSlot274_9 = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                return function(...)
                    local localSlot653_1, localSlot653_2, localSlot653_3, localSlot653_4, localSlot653_5, localSlot653_6, localSlot653_7, localSlot653_8, localSlot653_9, localSlot653_10, localSlot653_11, localSlot653_12, localSlot653_13, localSlot653_14, localSlot653_15, localSlot653_16, localSlot653_17
                    local controlFlow653_nestedLoopContexts = {}
                    local controlFlow653_loopStep, controlFlow653_loopLimit, controlFlow653_loopCursor, controlFlow653_iteratorValue1, controlFlow653_iteratorValue2, controlFlow653_iteratorValue3
                    localSlot653_1 = 1
                    localSlot653_2 = capturedValue1
                    localSlot653_2 = localSlot653_2()
                    localSlot653_3 = 1
                    controlFlow653_nestedLoopContexts[#controlFlow653_nestedLoopContexts + 1] = { step = controlFlow653_loopStep, limit = controlFlow653_loopLimit, cursor = controlFlow653_loopCursor }
                    controlFlow653_loopStep = localSlot653_3 + 0
                    controlFlow653_loopLimit = localSlot653_2 + 0
                    controlFlow653_loopCursor = localSlot653_1 - controlFlow653_loopStep
                    controlFlow653_loopCursor += controlFlow653_loopStep
                    if controlFlow653_loopStep <= 0 and controlFlow653_loopCursor >= controlFlow653_loopLimit or controlFlow653_loopCursor <= controlFlow653_loopLimit then
                      localSlot653_4 = controlFlow653_loopCursor
                      while true do
                      
                        localSlot653_5 = {}
                        localSlot653_6 = 0
                        localSlot653_7 = 255
                        localSlot653_8 = 1
                        controlFlow653_nestedLoopContexts[#controlFlow653_nestedLoopContexts + 1] = { step = controlFlow653_loopStep, limit = controlFlow653_loopLimit, cursor = controlFlow653_loopCursor }
                        controlFlow653_loopStep = localSlot653_8 + 0
                        controlFlow653_loopLimit = localSlot653_7 + 0
                        controlFlow653_loopCursor = localSlot653_6 - controlFlow653_loopStep
                        while true do
                          controlFlow653_loopCursor += controlFlow653_loopStep
                          if controlFlow653_loopStep <= 0 and controlFlow653_loopCursor >= controlFlow653_loopLimit or controlFlow653_loopCursor <= controlFlow653_loopLimit then
                            localSlot653_9 = controlFlow653_loopCursor
                            localSlot653_10 = capturedValue2
                            localSlot653_11 = capturedValue1
                            localSlot653_11 = localSlot653_11()
                            localSlot653_12 = capturedValue1
                            localSlot653_10 = localSlot653_10(localSlot653_11, localSlot653_12())
                            localSlot653_11 = capturedValue2
                            localSlot653_12 = capturedValue1
                            localSlot653_12 = localSlot653_12()
                            localSlot653_13 = capturedValue1
                            localSlot653_11 = localSlot653_11(localSlot653_12, localSlot653_13())
                            localSlot653_5[localSlot653_10] = localSlot653_11
                            localSlot653_10 = capturedValue2
                            localSlot653_11 = capturedValue1
                            localSlot653_11 = localSlot653_11()
                            localSlot653_12 = capturedValue1
                            localSlot653_10 = localSlot653_10(localSlot653_11, localSlot653_12())
                            localSlot653_11 = capturedValue2
                            localSlot653_12 = capturedValue1
                            localSlot653_12 = localSlot653_12()
                            localSlot653_13 = capturedValue1
                            localSlot653_11 = localSlot653_11(localSlot653_12, localSlot653_13())
                            localSlot653_5[localSlot653_10] = localSlot653_11
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow653_priorLoopContext133 = standardTable.remove(controlFlow653_nestedLoopContexts)
                        controlFlow653_loopStep = controlFlow653_priorLoopContext133.step
                        controlFlow653_loopLimit = controlFlow653_priorLoopContext133.limit
                        controlFlow653_loopCursor = controlFlow653_priorLoopContext133.cursor
                        localSlot653_6 = 1
                        localSlot653_7 = capturedValue1
                        localSlot653_7 = localSlot653_7()
                        localSlot653_8 = 1
                        controlFlow653_nestedLoopContexts[#controlFlow653_nestedLoopContexts + 1] = { step = controlFlow653_loopStep, limit = controlFlow653_loopLimit, cursor = controlFlow653_loopCursor }
                        controlFlow653_loopStep = localSlot653_8 + 0
                        controlFlow653_loopLimit = localSlot653_7 + 0
                        controlFlow653_loopCursor = localSlot653_6 - controlFlow653_loopStep
                        while true do
                          controlFlow653_loopCursor += controlFlow653_loopStep
                          if controlFlow653_loopStep <= 0 and controlFlow653_loopCursor >= controlFlow653_loopLimit or controlFlow653_loopCursor <= controlFlow653_loopLimit then
                            localSlot653_9 = controlFlow653_loopCursor
                            localSlot653_10 = 0
                            localSlot653_11 = 255
                            localSlot653_12 = 1
                            controlFlow653_nestedLoopContexts[#controlFlow653_nestedLoopContexts + 1] = { step = controlFlow653_loopStep, limit = controlFlow653_loopLimit, cursor = controlFlow653_loopCursor }
                            controlFlow653_loopStep = localSlot653_12 + 0
                            controlFlow653_loopLimit = localSlot653_11 + 0
                            controlFlow653_loopCursor = localSlot653_10 - controlFlow653_loopStep
                            while true do
                              controlFlow653_loopCursor += controlFlow653_loopStep
                              if controlFlow653_loopStep <= 0 and controlFlow653_loopCursor >= controlFlow653_loopLimit or controlFlow653_loopCursor <= controlFlow653_loopLimit then
                                localSlot653_13 = controlFlow653_loopCursor
                                localSlot653_14 = capturedValue3
                                localSlot653_14 = localSlot653_14()
                                if not (not localSlot653_14) then
                                  localSlot653_14 = capturedValue1
                                  localSlot653_14 = localSlot653_14()
                                end
                                localSlot653_15 = capturedValue3
                                localSlot653_15 = localSlot653_15()
                                localSlot653_15 = localSlot653_5[localSlot653_15]
                                if not (localSlot653_15) then
                                  localSlot653_15 = capturedValue2
                                  localSlot653_16 = capturedValue3
                                  localSlot653_16 = localSlot653_16()
                                  localSlot653_17 = capturedValue3
                                  localSlot653_15 = localSlot653_15(localSlot653_16, localSlot653_17())
                                end
                                localSlot653_5[localSlot653_14] = localSlot653_15
                                localSlot653_14 = capturedValue1
                                localSlot653_14 = localSlot653_14()
                                localSlot653_15 = capturedValue3
                                localSlot653_15 = localSlot653_15()
                                if not (not localSlot653_15) then
                                  localSlot653_15 = capturedValue3
                                  localSlot653_15 = localSlot653_15()
                                end
                                localSlot653_5[localSlot653_14] = localSlot653_15
                                localSlot653_14 = capturedValue4
                                localSlot653_15 = capturedValue3
                                localSlot653_15 = localSlot653_15()
                                localSlot653_16 = capturedValue1
                                localSlot653_14 = localSlot653_14(localSlot653_15, localSlot653_16())
                                localSlot653_15 = table.create(1)
                                localSlot653_16 = capturedValue3
                                localSlot653_16 = localSlot653_16()
                                localSlot653_17 = capturedValue1
                                local controlFlow653_openListValues99 = table.pack(localSlot653_16, localSlot653_17())
                                for controlFlow653_openListIndex99 = 1, controlFlow653_openListValues99.n do
                                  localSlot653_15[1 + controlFlow653_openListIndex99 - 1] = controlFlow653_openListValues99[controlFlow653_openListIndex99]
                                end
                                localSlot653_5[localSlot653_14] = localSlot653_15
                                continue
                              else
                                break
                              end
                            end
                            local controlFlow653_priorLoopContext67 = standardTable.remove(controlFlow653_nestedLoopContexts)
                            controlFlow653_loopStep = controlFlow653_priorLoopContext67.step
                            controlFlow653_loopLimit = controlFlow653_priorLoopContext67.limit
                            controlFlow653_loopCursor = controlFlow653_priorLoopContext67.cursor
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow653_priorLoopContext48 = standardTable.remove(controlFlow653_nestedLoopContexts)
                        controlFlow653_loopStep = controlFlow653_priorLoopContext48.step
                        controlFlow653_loopLimit = controlFlow653_priorLoopContext48.limit
                        controlFlow653_loopCursor = controlFlow653_priorLoopContext48.cursor
                        continue
                      end
                    else
                      local controlFlow653_priorLoopContext149 = standardTable.remove(controlFlow653_nestedLoopContexts)
                      controlFlow653_loopStep = controlFlow653_priorLoopContext149.step
                      controlFlow653_loopLimit = controlFlow653_priorLoopContext149.limit
                      controlFlow653_loopCursor = controlFlow653_priorLoopContext149.cursor
                      localSlot653_1 = capturedValue2
                      localSlot653_2 = capturedValue3
                      localSlot653_2 = localSlot653_2()
                      localSlot653_3 = capturedValue1
                      return localSlot653_1(localSlot653_2, localSlot653_3())
                    end
                end
            end)(localSlot274_7, localSlot274_5, localSlot274_8, localSlot274_6)
        end
        while true do
          localSlot274_10 = localSlot274_9
          localSlot274_10 = localSlot274_10()
          if not localSlot274_10 then
            break
          else
            localSlot274_10 = localSlot274_9
            localSlot274_10()
            continue
          end
        end
        return
    end
end

local function createClosure528()
    return function(...)
        local localSlot528_1, localSlot528_2, localSlot528_4, localSlot528_5, localSlot528_6, localSlot528_7, localSlot528_8, localSlot528_9, localSlot528_10
        localSlot528_1 = getfenv().string
        localSlot528_1 = localSlot528_1.byte
        localSlot528_2 = getfenv().string
        localSlot528_2 = (localSlot528_2[("rep")])
        localSlot528_4 = localSlot528_2
        localSlot528_5 = " "
        localSlot528_6 = 8
        localSlot528_4 = localSlot528_4(localSlot528_5, localSlot528_6)
        do
            localSlot528_5 = function(localSlot806_1, localSlot806_2)
                local localSlot806_3, localSlot806_4, localSlot806_5, localSlot806_6, localSlot806_7
                localSlot806_3 = 1
                localSlot806_4 = 0
                while true do
                  if not (0 < localSlot806_1) then
                    break
                  else
                    if not (0 < localSlot806_2) then
                      break
                    else
                      localSlot806_5 = localSlot806_1 % 2
                      localSlot806_6 = localSlot806_2 % 2
                      if not (localSlot806_5 == localSlot806_6) then
                        localSlot806_4 = localSlot806_4 + localSlot806_3
                      end
                      localSlot806_7 = localSlot806_1 - localSlot806_5
                      localSlot806_1 = localSlot806_7 / 2
                      localSlot806_7 = localSlot806_2 - localSlot806_6
                      localSlot806_2 = localSlot806_7 / 2
                      localSlot806_3 = localSlot806_3 * 2
                      continue
                    end
                  end
                end
                if not (not (localSlot806_1 < localSlot806_2)) then
                  localSlot806_1 = localSlot806_2
                end
                while true do
                  if not (0 < localSlot806_1) then
                    break
                  else
                    localSlot806_5 = localSlot806_1 % 2
                    if not (not (0 < localSlot806_5)) then
                      localSlot806_4 = ((localSlot806_4) + (localSlot806_3))
                    end
                    localSlot806_6 = localSlot806_1 - localSlot806_5
                    localSlot806_1 = localSlot806_6 / 2
                    localSlot806_3 = localSlot806_3 * 2
                    continue
                  end
                end
                localSlot806_5 = localSlot806_4
                return localSlot806_5
            end
        end
        do
            localSlot528_6 = function(localSlot808_1, localSlot808_2, localSlot808_3)
                local localSlot808_4, localSlot808_5, localSlot808_6
                if not localSlot808_3 then
                  localSlot808_4 = localSlot808_2 - 1
                  localSlot808_4 = 2 ^ localSlot808_4
                  localSlot808_5 = localSlot808_4 + localSlot808_4
                  localSlot808_5 = localSlot808_1 % localSlot808_5
                  localSlot808_5 = localSlot808_5 >= localSlot808_4
                  if not (not localSlot808_5) then
                    localSlot808_5 = 1
                  end
                  if not (localSlot808_5) then
                    localSlot808_5 = 0
                  end
                  return localSlot808_5
                else
                  localSlot808_4 = localSlot808_2 - 1
                  localSlot808_4 = 2 ^ localSlot808_4
                  localSlot808_4 = localSlot808_1 / localSlot808_4
                  localSlot808_5 = localSlot808_3 - 1
                  localSlot808_6 = localSlot808_2 - 1
                  localSlot808_5 = localSlot808_5 - localSlot808_6
                  localSlot808_5 = localSlot808_5 + 1
                  localSlot808_5 = 2 ^ localSlot808_5
                  localSlot808_4 = localSlot808_4 % localSlot808_5
                  localSlot808_5 = localSlot808_4 % 1
                  localSlot808_5 = localSlot808_4 - localSlot808_5
                  return localSlot808_5
                end
            end
        end
        do
            localSlot528_7 = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(...)
                    local localSlot809_1, localSlot809_2, localSlot809_3, localSlot809_4, localSlot809_5, localSlot809_6, localSlot809_7, localSlot809_8
                    localSlot809_1 = capturedValue1
                    localSlot809_2 = capturedValue2
                    localSlot809_3 = 1
                    localSlot809_4 = 4
                    localSlot809_1, localSlot809_2, localSlot809_3, localSlot809_4 = localSlot809_1(localSlot809_2, localSlot809_3, localSlot809_4)
                    localSlot809_5 = capturedValue3
                    localSlot809_6 = localSlot809_4
                    localSlot809_7 = 64
                    localSlot809_5 = localSlot809_5(localSlot809_6, localSlot809_7)
                    localSlot809_5 = localSlot809_5 * 16777216
                    localSlot809_6 = capturedValue3
                    localSlot809_7 = (localSlot809_3)
                    localSlot809_8 = 32
                    localSlot809_6 = localSlot809_6(localSlot809_7, localSlot809_8)
                    localSlot809_6 = localSlot809_6 * 65536
                    localSlot809_5 = localSlot809_5 + localSlot809_6
                    localSlot809_6 = capturedValue3
                    localSlot809_7 = localSlot809_2
                    localSlot809_8 = 16
                    localSlot809_6 = localSlot809_6(localSlot809_7, localSlot809_8)
                    localSlot809_6 = localSlot809_6 * 256
                    localSlot809_5 = ((localSlot809_5) + (localSlot809_6))
                    localSlot809_6 = capturedValue3
                    localSlot809_7 = localSlot809_1
                    localSlot809_8 = 8
                    localSlot809_6 = localSlot809_6(localSlot809_7, localSlot809_8)
                    localSlot809_5 = localSlot809_5 + localSlot809_6
                    return localSlot809_5
                end
            end)(localSlot528_1, localSlot528_4, localSlot528_5)
        end
        do
            localSlot528_8 = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot810_1, localSlot810_2, localSlot810_3, localSlot810_4, localSlot810_5, localSlot810_6, localSlot810_7, localSlot810_8
                    localSlot810_1 = capturedValue1
                    localSlot810_1 = localSlot810_1()
                    localSlot810_2 = capturedValue1
                    localSlot810_2 = localSlot810_2()
                    localSlot810_3 = 1
                    localSlot810_4 = capturedValue2
                    localSlot810_5 = localSlot810_2
                    localSlot810_6 = 1
                    localSlot810_7 = 20
                    localSlot810_4 = localSlot810_4(localSlot810_5, localSlot810_6, localSlot810_7)
                    localSlot810_4 = localSlot810_4 * 4294967296
                    localSlot810_4 = localSlot810_4 + localSlot810_1
                    localSlot810_5 = capturedValue2
                    localSlot810_6 = localSlot810_2
                    localSlot810_7 = 21
                    localSlot810_8 = 31
                    localSlot810_5 = localSlot810_5(localSlot810_6, localSlot810_7, localSlot810_8)
                    localSlot810_6 = capturedValue2
                    localSlot810_7 = localSlot810_2
                    localSlot810_8 = 32
                    localSlot810_6 = localSlot810_6(localSlot810_7, localSlot810_8)
                    localSlot810_6 = 1 ^ localSlot810_6
                    localSlot810_6 = -localSlot810_6
                    if localSlot810_5 ~= 0 then
                      if localSlot810_5 ~= 2047 then
                        localSlot810_7 = localSlot810_5 - 1023
                        localSlot810_7 = 2 ^ localSlot810_7
                        localSlot810_7 = localSlot810_6 * localSlot810_7
                        localSlot810_8 = localSlot810_4 / 4503599627370496
                        localSlot810_8 = ((localSlot810_3) + (localSlot810_8))
                        localSlot810_7 = localSlot810_7 * localSlot810_8
                        return localSlot810_7
                      else
                        localSlot810_7 = localSlot810_4 == 0
                        if not (not localSlot810_7) then
                          localSlot810_7 = localSlot810_6 * 1
                          localSlot810_7 = localSlot810_7 / 0
                        end
                        if not (localSlot810_7) then
                          localSlot810_7 = localSlot810_6 * 0
                          localSlot810_7 = localSlot810_7 / 0
                        end
                        return localSlot810_7
                      end
                    else
                      if localSlot810_4 ~= 0 then
                        localSlot810_5 = 1
                        localSlot810_3 = 0
                        localSlot810_7 = localSlot810_5 - 1023
                        localSlot810_7 = 2 ^ localSlot810_7
                        localSlot810_7 = localSlot810_6 * localSlot810_7
                        localSlot810_8 = localSlot810_4 / 4503599627370496
                        localSlot810_8 = ((localSlot810_3) + (localSlot810_8))
                        localSlot810_7 = localSlot810_7 * localSlot810_8
                        return localSlot810_7
                      else
                        localSlot810_7 = localSlot810_6 * 0
                        return localSlot810_7
                      end
                    end
                end
            end)(localSlot528_7, localSlot528_6)
        end
        do
            localSlot528_9 = (function(capturedValue1, capturedValue2, capturedValue3, capturedValue4)
                return function(...)
                    local localSlot807_1, localSlot807_2, localSlot807_3, localSlot807_4, localSlot807_5, localSlot807_6, localSlot807_7, localSlot807_8, localSlot807_9, localSlot807_10, localSlot807_11, localSlot807_12, localSlot807_13, localSlot807_14, localSlot807_15, localSlot807_16, localSlot807_17
                    local controlFlow807_nestedLoopContexts = {}
                    local controlFlow807_loopStep, controlFlow807_loopLimit, controlFlow807_loopCursor, controlFlow807_iteratorValue1, controlFlow807_iteratorValue2, controlFlow807_iteratorValue3
                    localSlot807_1 = 1
                    localSlot807_2 = capturedValue1
                    localSlot807_2 = localSlot807_2()
                    localSlot807_3 = 1
                    controlFlow807_nestedLoopContexts[#controlFlow807_nestedLoopContexts + 1] = { step = controlFlow807_loopStep, limit = controlFlow807_loopLimit, cursor = controlFlow807_loopCursor }
                    controlFlow807_loopStep = localSlot807_3 + 0
