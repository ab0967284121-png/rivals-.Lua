                    localSlot442_18 = localSlot442_18.AddToRegistry
                    localSlot442_20 = localSlot442_17
                    localSlot442_21 = {}
                    localSlot442_21.BackgroundColor3 = "AccentColor"
                    localSlot442_18(localSlot442_19, localSlot442_20, localSlot442_21)
                    localSlot442_18 = capturedValue1
                    localSlot442_19 = localSlot442_18
                    localSlot442_18 = localSlot442_18.CreateLabel
                    localSlot442_20 = {}
                    localSlot442_21 = getfenv().UDim2
                    localSlot442_21 = localSlot442_21.new
                    localSlot442_22 = 1
                    localSlot442_23 = 0
                    localSlot442_24 = 1
                    localSlot442_25 = 0
                    localSlot442_21 = localSlot442_21(localSlot442_22, localSlot442_23, localSlot442_24, localSlot442_25)
                    localSlot442_20.Size = localSlot442_21
                    localSlot442_20.TextSize = 14
                    localSlot442_20.Text = "Infinite"
                    localSlot442_20.ZIndex = 9
                    localSlot442_20.Parent = localSlot442_15
                    localSlot442_18 = localSlot442_18(localSlot442_19, localSlot442_20)
                    localSlot442_19 = capturedValue1
                    localSlot442_20 = localSlot442_19
                    localSlot442_19 = localSlot442_19.OnHighlight
                    localSlot442_21 = localSlot442_14
                    localSlot442_22 = localSlot442_14
                    localSlot442_23 = {}
                    localSlot442_23.BorderColor3 = "AccentColor"
                    localSlot442_24 = {}
                    localSlot442_24.BorderColor3 = "Black"
                    localSlot442_19(localSlot442_20, localSlot442_21, localSlot442_22, localSlot442_23, localSlot442_24)
                    localSlot442_19 = getfenv()["type"]
                    localSlot442_20 = localSlot442_3.Tooltip
                    localSlot442_19 = localSlot442_19(localSlot442_20)
                    if not (localSlot442_19 ~= "string") then
                      localSlot442_19 = capturedValue1
                      localSlot442_20 = localSlot442_19
                      localSlot442_19 = localSlot442_19.AddToolTip
                      localSlot442_21 = localSlot442_3.Tooltip
                      localSlot442_22 = localSlot442_14
                      localSlot442_19(localSlot442_20, localSlot442_21, localSlot442_22)
                    end
                    do
                        localSlot442_19 = (function(factoryCapture647Snapshot1)
                            return (function(factoryCapture647Snapshot2)
                                return (function(factoryCapture647Snapshot3)
                                    return (function(factoryCapture647Snapshot4)
                                        return (function(factoryCapture647Snapshot5)
                                            return (function(factoryCapture647OpenCell6)
                                                return (function(factoryCapture647Snapshot9)
                                                    return (function(factoryCapture647Snapshot11)
                                                        return (function(factoryCapture647Snapshot13)
                                                            return (function(factoryCapture647Snapshot14)
                                                                return (function(factoryCapture647Snapshot16)
                                                                    return function()
                                                                                function factoryCapture647Snapshot2:UpdateColors()
                                                                                    factoryCapture647Snapshot4.BackgroundColor3 = capturedValue1.AccentColor
                                                                                    factoryCapture647Snapshot4.BorderColor3 = capturedValue1.AccentColorDark
                                                                                end
                                                                                function factoryCapture647Snapshot2:Display()
                                                                                    local suffix = factoryCapture647Snapshot5.Suffix or ''
                                                                                    if factoryCapture647Snapshot5.Compact then
                                                                                        factoryCapture647Snapshot11.Text = factoryCapture647Snapshot5.Text .. ': ' .. factoryCapture647Snapshot2.Value .. suffix
                                                                                    elseif factoryCapture647Snapshot5.HideMax then
                                                                                        factoryCapture647Snapshot11.Text = string.format('%s', factoryCapture647Snapshot2.Value .. suffix)
                                                                                    else
                                                                                        factoryCapture647Snapshot11.Text = string.format('%s/%s', factoryCapture647Snapshot2.Value .. suffix, factoryCapture647Snapshot2.Max .. suffix)
                                                                                    end
                                                                                    local normalizedValue = capturedValue1:MapValue(factoryCapture647Snapshot2.Value, factoryCapture647Snapshot2.Min, factoryCapture647Snapshot2.Max, 0, 1)
                                                                                    if factoryCapture647OpenCell6.current then
                                                                                        factoryCapture647OpenCell6.current:Cancel()
                                                                                    end
                                                                                    factoryCapture647OpenCell6.current = capturedValue3:Create(factoryCapture647Snapshot4, TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
                                                                                        Size = UDim2.new(normalizedValue, 0, 1, 0),
                                                                                    })
                                                                                    factoryCapture647OpenCell6.current:Play()
                                                                                    factoryCapture647Snapshot9.Visible = not (normalizedValue == 1 or normalizedValue == 0)
                                                                                end
                                                                                function factoryCapture647Snapshot2:OnChanged(callback)
                                                                                    table.insert(factoryCapture647Snapshot2.ChangedFuncs, callback)
                                                                                    callback(factoryCapture647Snapshot2.Value)
                                                                                end
                                                                                local function roundToStep(rawValue)
                                                                                    if (factoryCapture647Snapshot2.Increment) then
                                                                                        local roundedValue = math.round(rawValue / factoryCapture647Snapshot2.Increment) * factoryCapture647Snapshot2.Increment
                                                                                        return tonumber(string.format('%.10f', roundedValue))
                                                                                    elseif factoryCapture647Snapshot2.Rounding == 0 then
                                                                                        return math.floor(rawValue)
                                                                                    end
                                                                                    return tonumber(string.format('%.' .. factoryCapture647Snapshot2.Rounding .. 'f', rawValue))
                                                                                end
                                                                                function factoryCapture647Snapshot2:GetValueFromXOffset(xOffset)
                                                                                    return roundToStep(capturedValue1:MapValue(xOffset, 0, factoryCapture647Snapshot2.MaxSize, factoryCapture647Snapshot2.Min, factoryCapture647Snapshot2.Max)) + 0
                                                                                end
                                                                                function factoryCapture647Snapshot2:Remove()
                                                                                    for instanceIndex, instance in factoryCapture647Snapshot16 do
                                                                                        instance:Destroy()
                                                                                    end
                                                                                    capturedValue5[factoryCapture647Snapshot14] = nil
                                                                                    factoryCapture647Snapshot2.HolderFrame:Destroy()
                                                                                    table.clear(factoryCapture647Snapshot2)
                                                                                    factoryCapture647Snapshot1:Resize()
                                                                                end
                                                                                function factoryCapture647Snapshot2:SetValue(newValue)
                                                                                    local numericValue = tonumber(newValue)
                                                                                    if (not numericValue) then
                                                                                        return
                                                                                    end
                                                                                    numericValue = math.clamp(numericValue, factoryCapture647Snapshot2.Min, factoryCapture647Snapshot2.Max)
                                                                                    factoryCapture647Snapshot2.Value = numericValue
                                                                                    factoryCapture647Snapshot2:Display()
                                                                                    capturedValue1:SafeCallback(factoryCapture647Snapshot2.Callback, factoryCapture647Snapshot2.Value)
                                                                                    for changedIndex, changedCallback in self.ChangedFuncs do
                                                                                        capturedValue1:SafeCallback(changedCallback, numericValue)
                                                                                    end
                                                                                end
                                                                                function factoryCapture647Snapshot2:AddSlider(childFlagName, childOptions)
                                                                                    return capturedValue4.AddSlider(factoryCapture647Snapshot1, childFlagName, childOptions, factoryCapture647Snapshot2)
                                                                                end
                                                                                trackRuntimeConnection(factoryCapture647Snapshot13.InputBegan:Connect(function(input)
                                                                                    if (capturedValue1.IsDragging) then
                                                                                        return
                                                                                    end
                                                                                    if (input.UserInputType == Enum.UserInputType.MouseButton1 and not capturedValue1:MouseIsOverOpenedFrame()) then
                                                                                        local dragStartX = capturedValue2.X
                                                                                        local initialFillOffset = factoryCapture647Snapshot4.Size.X.Offset
                                                                                        local pointerOffset = dragStartX - (factoryCapture647Snapshot4.AbsolutePosition.X + initialFillOffset)
                                                                                        while(capturedValue6:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) do
                                                                                            local currentMouseX = capturedValue2.X
                                                                                            local mouseFillOffset = math.clamp(initialFillOffset + (currentMouseX - dragStartX) + pointerOffset, 0, factoryCapture647Snapshot2.MaxSize)
                                                                                            local mouseValue = factoryCapture647Snapshot2:GetValueFromXOffset(mouseFillOffset)
                                                                                            local previousMouseValue = factoryCapture647Snapshot2.Value
                                                                                            factoryCapture647Snapshot2.Value = mouseValue
                                                                                            factoryCapture647Snapshot2:Display()
                                                                                            if (mouseValue ~= previousMouseValue) then
                                                                                                capturedValue1:SafeCallback(factoryCapture647Snapshot2.Callback, factoryCapture647Snapshot2.Value)
                                                                                                for mouseCallbackIndex, mouseChangedCallback in factoryCapture647Snapshot2.ChangedFuncs do
                                                                                                    capturedValue1:SafeCallback(mouseChangedCallback, mouseValue)
                                                                                                end
                                                                                            end
                                                                                            capturedValue7:Wait()
                                                                                        end
                                                                                        capturedValue1:AttemptSave()
                                                                                    end
                                                                                    if (input.UserInputType == Enum.UserInputType.Touch and not capturedValue1:MouseIsOverOpenedFrame()) then
                                                                                        local touchStartX = input.Position.X
                                                                                        local touchFillOffset = factoryCapture647Snapshot4.Size.X.Offset
                                                                                        local touchPointerOffset = touchStartX - (factoryCapture647Snapshot4.AbsolutePosition.X + touchFillOffset)
                                                                                        local touchActive = true
                                                                                        local touchEndedConnection
                                                                                        touchEndedConnection = trackRuntimeConnection(input.Changed:Connect(function()
                                                                                            if (input.UserInputState == Enum.UserInputState.End) then
                                                                                                touchActive = false
                                                                                            end
                                                                                        end))
                                                                                        while(touchActive) do
                                                                                            local currentTouchX = input.Position.X
                                                                                            local touchOffset = math.clamp(touchFillOffset + (currentTouchX - touchStartX) + touchPointerOffset, 0, factoryCapture647Snapshot2.MaxSize)
                                                                                            local touchValue = factoryCapture647Snapshot2:GetValueFromXOffset(touchOffset)
                                                                                            local previousTouchValue = factoryCapture647Snapshot2.Value
                                                                                            factoryCapture647Snapshot2.Value = touchValue
                                                                                            factoryCapture647Snapshot2:Display()
                                                                                            if (touchValue ~= previousTouchValue) then
                                                                                                capturedValue1:SafeCallback(factoryCapture647Snapshot2.Callback, factoryCapture647Snapshot2.Value)
                                                                                                for touchCallbackIndex, touchChangedCallback in factoryCapture647Snapshot2.ChangedFuncs do
                                                                                                    capturedValue1:SafeCallback(touchChangedCallback, touchValue)
                                                                                                end
                                                                                            end
                                                                                            capturedValue7:Wait()
                                                                                        end
                                                                                        if (touchEndedConnection) then
                                                                                            touchEndedConnection:Disconnect()
                                                                                        end
                                                                                        capturedValue1:AttemptSave()
                                                                                    end
                                                                                end))
                                                                                if (capturedValue1.FlagCopying) then
                                                                                    local contextMenu = capturedValue1:AddContextMenu(factoryCapture647Snapshot13)
                                                                                    contextMenu:AddOption('Copy Flag', function()
                                                                                        pcall(setclipboard, factoryCapture647Snapshot2.Idx)
                                                                                        task.wait()
                                                                                        capturedValue1:Notify('Copied flag to clipboard!', 2)
                                                                                        contextMenu:Hide()
                                                                                    end)
                                                                                end
                                                                                factoryCapture647Snapshot2:Display()
                                                                                if (not factoryCapture647Snapshot3) then
                                                                                    table.insert(factoryCapture647Snapshot16, factoryCapture647Snapshot1:AddBlank(factoryCapture647Snapshot5.BlankSize or 6))
                                                                                    factoryCapture647Snapshot1:Resize()
                                                                                end
                                                                                capturedValue5[factoryCapture647Snapshot14] = factoryCapture647Snapshot2
                                                                            end
                                                                end)(localSlot442_5)
                                                            end)(localSlot442_2)
                                                        end)(localSlot442_15)
                                                    end)(localSlot442_18)
                                                end)(localSlot442_17)
                                            end)(sharedSlot442_8)
                                        end)(localSlot442_3)
                                    end)(localSlot442_16)
                                end)(localSlot442_4)
                            end)(localSlot442_6)
                        end)(localSlot442_7)
                    end
                    localSlot442_19()
                    localSlot442_19 = localSlot442_6
                    return localSlot442_19
                end
            end)(sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_7, sharedSlot1_101.current, sharedSlot1_98.current, sharedSlot1_116.current, sharedSlot1_90.current, sharedSlot1_92.current, sharedSlot1_99.current)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_117.current = "AddDropdown"
        do
            sharedSlot1_118.current = (function(capturedCell1, capturedCell2, capturedValue1, capturedCell3, capturedCell4, capturedValue2, capturedValue3, capturedValue4, capturedValue5)
                return function(localSlot396_1, localSlot396_2, localSlot396_3)
                    local localSlot396_4, localSlot396_5, localSlot396_6, localSlot396_7, localSlot396_8, localSlot396_9, localSlot396_10, localSlot396_11, localSlot396_12, localSlot396_13, localSlot396_14, localSlot396_15, localSlot396_16, localSlot396_17, localSlot396_18, localSlot396_19, localSlot396_20, localSlot396_21, localSlot396_22, localSlot396_23
                    local controlFlow396_nestedLoopContexts = {}
                    local controlFlow396_loopStep, controlFlow396_loopLimit, controlFlow396_loopCursor, controlFlow396_iteratorValue1, controlFlow396_iteratorValue2, controlFlow396_iteratorValue3
                    localSlot396_4 = localSlot396_3.SpecialType
                    if localSlot396_4 ~= "Player" then
                      localSlot396_4 = localSlot396_3.SpecialType
                      if not (localSlot396_4 ~= "Team") then
                        localSlot396_4 = capturedCell2.current
                        localSlot396_4 = localSlot396_4()
                        localSlot396_3.Values = localSlot396_4
                        localSlot396_3.AllowNull = true
                      end
                    else
                      localSlot396_4 = capturedCell1.current
                      localSlot396_4 = localSlot396_4()
                      localSlot396_3.Values = localSlot396_4
                      localSlot396_3.AllowNull = true
                    end
                    localSlot396_4 = getfenv().assert
                    localSlot396_5 = localSlot396_3.Values
                    localSlot396_6 = "AddDropdown: Missing dropdown value list."
                    localSlot396_4(localSlot396_5, localSlot396_6)
                    localSlot396_4 = getfenv().assert
                    localSlot396_5 = localSlot396_3.AllowNull
                    if not (localSlot396_5) then
                      localSlot396_5 = localSlot396_3.Default
                    end
                    localSlot396_6 = "AddDropdown: Missing default value. Pass `AllowNull` as true if this was intentional."
                    localSlot396_4(localSlot396_5, localSlot396_6)
                    localSlot396_4 = localSlot396_3.Text
                    if not (localSlot396_4) then
                      localSlot396_3.Compact = true
                    end
                    localSlot396_4 = {}
                    localSlot396_5 = {}
                    localSlot396_6 = localSlot396_3.Illegal
                    localSlot396_5.Illegal = localSlot396_6
                    localSlot396_6 = localSlot396_3.Values
                    localSlot396_5.Values = localSlot396_6
                    localSlot396_6 = localSlot396_3.Multi
                    if not (not localSlot396_6) then
                      localSlot396_6 = {}
                    end
                    localSlot396_5.Value = localSlot396_6
                    localSlot396_6 = localSlot396_3.Multi
                    localSlot396_5.Multi = localSlot396_6
                    localSlot396_5.Type = "Dropdown"
                    localSlot396_6 = localSlot396_3.SpecialType
                    localSlot396_5.SpecialType = localSlot396_6
                    localSlot396_6 = localSlot396_3.Callback
                    if not (localSlot396_6) then
                      do
                          localSlot396_6 = function(localSlot716_1)
                              return
                          end
                      end
                    end
                    localSlot396_5.Callback = localSlot396_6
                    localSlot396_5.Idx = localSlot396_2
                    localSlot396_6 = localSlot396_1
                    localSlot396_7 = localSlot396_6.Container
                    localSlot396_8 = 0
                    localSlot396_9 = localSlot396_3.Compact
                    if not (localSlot396_9) then
                      localSlot396_9 = capturedValue1
                      localSlot396_10 = localSlot396_9
                      localSlot396_9 = localSlot396_9.CreateLabel
                      localSlot396_11 = {}
                      localSlot396_12 = getfenv().UDim2
                      localSlot396_12 = localSlot396_12.new
                      localSlot396_13 = 1
                      localSlot396_14 = 0
                      localSlot396_15 = 0
                      localSlot396_16 = 10
                      localSlot396_12 = localSlot396_12(localSlot396_13, localSlot396_14, localSlot396_15, localSlot396_16)
                      localSlot396_11.Size = localSlot396_12
                      localSlot396_11.TextSize = 14
                      localSlot396_12 = localSlot396_3.Text
                      localSlot396_11.Text = localSlot396_12
                      localSlot396_12 = getfenv().Enum
                      localSlot396_12 = localSlot396_12.TextXAlignment
                      localSlot396_12 = localSlot396_12.Left
                      localSlot396_11.TextXAlignment = localSlot396_12
                      localSlot396_12 = getfenv().Enum
                      localSlot396_12 = localSlot396_12.TextYAlignment
                      localSlot396_12 = localSlot396_12.Bottom
                      localSlot396_11.TextYAlignment = localSlot396_12
                      localSlot396_11.ZIndex = 5
                      localSlot396_11.ClipsDescendants = false
                      localSlot396_11.Parent = localSlot396_7
                      localSlot396_9 = localSlot396_9(localSlot396_10, localSlot396_11)
                      localSlot396_10 = getfenv().table
                      localSlot396_10 = localSlot396_10.insert
                      localSlot396_11 = localSlot396_4
                      localSlot396_12 = localSlot396_9
                      localSlot396_10(localSlot396_11, localSlot396_12)
                      localSlot396_10 = getfenv().table
                      localSlot396_10 = localSlot396_10.insert
                      localSlot396_11 = localSlot396_4
                      localSlot396_13 = localSlot396_6
                      localSlot396_12 = localSlot396_6.AddBlank
                      localSlot396_14 = 3
                      localSlot396_10(localSlot396_11, localSlot396_12(localSlot396_13, localSlot396_14))
                    end
                    localSlot396_9 = getfenv().next
                    localSlot396_11 = localSlot396_7
                    localSlot396_10 = localSlot396_7.GetChildren
                    local containerReadOk
                    containerReadOk, localSlot396_10, localSlot396_11 = pcall(localSlot396_10, localSlot396_11)
                    if not containerReadOk then
                      localSlot396_10 = {}
                      localSlot396_11 = nil
                    end
                    controlFlow396_nestedLoopContexts[#controlFlow396_nestedLoopContexts + 1] = { step = controlFlow396_loopStep, limit = controlFlow396_loopLimit, cursor = controlFlow396_loopCursor }
                    controlFlow396_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot396_9, localSlot396_10, localSlot396_11 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow396_iteratorValue1, controlFlow396_iteratorValue2, controlFlow396_iteratorValue3 = controlFlow396_loopCursor()
                      if controlFlow396_iteratorValue1 ~= nil then
                        localSlot396_10 = controlFlow396_iteratorValue2
                        localSlot396_11 = controlFlow396_iteratorValue3
                        localSlot396_13 = localSlot396_11
                        localSlot396_12 = localSlot396_11.IsA
                        localSlot396_14 = "UIListLayout"
                        localSlot396_12 = localSlot396_12(localSlot396_13, localSlot396_14)
                        if not (localSlot396_12) then
                          localSlot396_12 = localSlot396_11.Size
                          localSlot396_12 = localSlot396_12.Y
                          localSlot396_12 = localSlot396_12.Offset
                          localSlot396_8 = localSlot396_8 + localSlot396_12
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow396_priorLoopContext504 = standardTable.remove(controlFlow396_nestedLoopContexts)
                    controlFlow396_loopStep = controlFlow396_priorLoopContext504.step
                    controlFlow396_loopLimit = controlFlow396_priorLoopContext504.limit
                    controlFlow396_loopCursor = controlFlow396_priorLoopContext504.cursor
                    localSlot396_9 = capturedValue1
                    localSlot396_10 = localSlot396_9
                    localSlot396_9 = localSlot396_9.Create
                    localSlot396_11 = capturedCell3.current
                    localSlot396_12 = {}
                    localSlot396_13 = getfenv().Color3
                    localSlot396_13 = localSlot396_13.new
                    localSlot396_14 = 0
                    localSlot396_15 = 0
                    localSlot396_16 = 0
                    localSlot396_13 = localSlot396_13(localSlot396_14, localSlot396_15, localSlot396_16)
                    localSlot396_12.BackgroundColor3 = localSlot396_13
                    localSlot396_13 = getfenv().Color3
                    localSlot396_13 = localSlot396_13.new
                    localSlot396_14 = 0
                    localSlot396_15 = 0
                    localSlot396_16 = 0
                    localSlot396_13 = localSlot396_13(localSlot396_14, localSlot396_15, localSlot396_16)
                    localSlot396_12.BorderColor3 = localSlot396_13
                    localSlot396_13 = getfenv().UDim2
                    localSlot396_13 = localSlot396_13.new
                    localSlot396_14 = 1
                    localSlot396_15 = -4
                    localSlot396_16 = 0
                    localSlot396_17 = 20
                    localSlot396_13 = localSlot396_13(localSlot396_14, localSlot396_15, localSlot396_16, localSlot396_17)
                    localSlot396_12.Size = localSlot396_13
                    localSlot396_12.ZIndex = 5
                    localSlot396_12.Parent = localSlot396_7
                    localSlot396_9 = localSlot396_9(localSlot396_10, localSlot396_11, localSlot396_12)
                    localSlot396_10 = capturedValue1
                    localSlot396_11 = localSlot396_10
                    localSlot396_10 = localSlot396_10.AddToRegistry
                    localSlot396_12 = localSlot396_9
                    localSlot396_13 = {}
                    localSlot396_13.BorderColor3 = "Black"
                    localSlot396_10(localSlot396_11, localSlot396_12, localSlot396_13)
                    localSlot396_10 = capturedValue1
                    localSlot396_11 = localSlot396_10
                    localSlot396_10 = localSlot396_10.Create
                    localSlot396_12 = capturedCell3.current
                    localSlot396_13 = {}
                    localSlot396_14 = capturedValue1.MainColor
                    localSlot396_13.BackgroundColor3 = localSlot396_14
                    localSlot396_14 = capturedValue1.OutlineColor
                    localSlot396_13.BorderColor3 = localSlot396_14
                    localSlot396_14 = getfenv().Enum
                    localSlot396_14 = localSlot396_14.BorderMode
                    localSlot396_14 = localSlot396_14.Inset
                    localSlot396_13.BorderMode = localSlot396_14
                    localSlot396_14 = getfenv().UDim2
                    localSlot396_14 = localSlot396_14.new
                    localSlot396_15 = 1
                    localSlot396_16 = 0
                    localSlot396_17 = 1
                    localSlot396_18 = 0
                    localSlot396_14 = localSlot396_14(localSlot396_15, localSlot396_16, localSlot396_17, localSlot396_18)
                    localSlot396_13.Size = localSlot396_14
                    localSlot396_13.ZIndex = 6
                    localSlot396_13.Parent = localSlot396_9
                    localSlot396_10 = localSlot396_10(localSlot396_11, localSlot396_12, localSlot396_13)
                    localSlot396_11 = capturedValue1
                    localSlot396_12 = localSlot396_11
                    localSlot396_11 = localSlot396_11.AddToRegistry
                    localSlot396_13 = localSlot396_10
                    localSlot396_14 = {}
                    localSlot396_14.BackgroundColor3 = "MainColor"
                    localSlot396_15 = capturedCell4.current
                    localSlot396_14.BorderColor3 = localSlot396_15
                    localSlot396_11(localSlot396_12, localSlot396_13, localSlot396_14)
                    localSlot396_11 = capturedValue1
                    localSlot396_12 = localSlot396_11
                    localSlot396_11 = localSlot396_11.Create
                    localSlot396_13 = "UIGradient"
                    localSlot396_14 = {}
                    localSlot396_15 = getfenv().ColorSequence
                    localSlot396_15 = localSlot396_15.new
                    localSlot396_16 = table.create(1)
                    localSlot396_17 = getfenv().ColorSequenceKeypoint
                    localSlot396_17 = localSlot396_17.new
                    localSlot396_18 = 0
                    localSlot396_19 = getfenv().Color3
                    localSlot396_19 = localSlot396_19.new
                    localSlot396_20 = 1
                    localSlot396_21 = 1
                    localSlot396_22 = 1
                    localSlot396_17 = localSlot396_17(localSlot396_18, localSlot396_19(localSlot396_20, localSlot396_21, localSlot396_22))
                    localSlot396_18 = getfenv().ColorSequenceKeypoint
                    localSlot396_18 = localSlot396_18.new
                    localSlot396_19 = 1
                    localSlot396_20 = getfenv().Color3
                    localSlot396_20 = localSlot396_20.fromRGB
                    localSlot396_21 = 212
                    localSlot396_22 = 212
                    localSlot396_23 = 212
                    local controlFlow396_openListValues81 = table.pack(localSlot396_17, localSlot396_18(localSlot396_19, localSlot396_20(localSlot396_21, localSlot396_22, localSlot396_23)))
                    for controlFlow396_openListIndex81 = 1, controlFlow396_openListValues81.n do
                      localSlot396_16[1 + controlFlow396_openListIndex81 - 1] = controlFlow396_openListValues81[controlFlow396_openListIndex81]
                    end
                    localSlot396_15 = localSlot396_15(localSlot396_16)
                    localSlot396_14.Color = localSlot396_15
                    localSlot396_14.Rotation = 90
                    localSlot396_14.Parent = localSlot396_10
                    localSlot396_11(localSlot396_12, localSlot396_13, localSlot396_14)
                    localSlot396_11 = capturedValue1
                    localSlot396_12 = localSlot396_11
                    localSlot396_11 = localSlot396_11.CreateLabel
                    localSlot396_13 = {}
                    localSlot396_14 = getfenv().Vector2
                    localSlot396_14 = localSlot396_14.new
                    localSlot396_15 = 0
                    localSlot396_16 = 0.5
                    localSlot396_14 = localSlot396_14(localSlot396_15, localSlot396_16)
                    localSlot396_13.AnchorPoint = localSlot396_14
                    localSlot396_14 = getfenv().UDim2
                    localSlot396_14 = localSlot396_14.new
                    localSlot396_15 = 1
                    localSlot396_16 = -16
                    localSlot396_17 = 0.5
                    localSlot396_18 = 0
                    localSlot396_14 = localSlot396_14(localSlot396_15, localSlot396_16, localSlot396_17, localSlot396_18)
                    localSlot396_13.Position = localSlot396_14
                    localSlot396_14 = getfenv().UDim2
                    localSlot396_14 = localSlot396_14.new
                    localSlot396_15 = 0
                    localSlot396_16 = 12
                    localSlot396_17 = 0
                    localSlot396_18 = 12
                    localSlot396_14 = localSlot396_14(localSlot396_15, localSlot396_16, localSlot396_17, localSlot396_18)
                    localSlot396_13.Size = localSlot396_14
                    localSlot396_13.BackgroundTransparency = 1
                    localSlot396_14 = getfenv().Enum
                    localSlot396_14 = localSlot396_14.TextXAlignment
                    localSlot396_14 = localSlot396_14.Center
                    localSlot396_13.TextXAlignment = localSlot396_14
                    localSlot396_13.ZIndex = 7
                    localSlot396_13.TextSize = 13
                    localSlot396_13.Text = ">"
                    localSlot396_13.Parent = localSlot396_10
                    localSlot396_11 = localSlot396_11(localSlot396_12, localSlot396_13)
                    localSlot396_12 = capturedValue1
                    localSlot396_13 = localSlot396_12
                    localSlot396_12 = localSlot396_12.CreateLabel
                    localSlot396_14 = {}
                    localSlot396_15 = getfenv().UDim2
                    localSlot396_15 = localSlot396_15.new
                    localSlot396_16 = 0
                    localSlot396_17 = 5
                    localSlot396_18 = 0
                    localSlot396_19 = -1
                    localSlot396_15 = localSlot396_15(localSlot396_16, localSlot396_17, localSlot396_18, localSlot396_19)
                    localSlot396_14.Position = localSlot396_15
                    localSlot396_15 = getfenv().UDim2
                    localSlot396_15 = localSlot396_15.new
                    localSlot396_16 = 1
                    localSlot396_17 = -5
                    localSlot396_18 = 1
                    localSlot396_19 = 0
                    localSlot396_15 = localSlot396_15(localSlot396_16, localSlot396_17, localSlot396_18, localSlot396_19)
                    localSlot396_14.Size = localSlot396_15
                    localSlot396_14.TextSize = 14
                    localSlot396_14.Text = "..."
                    localSlot396_15 = getfenv().Enum
                    localSlot396_15 = localSlot396_15.TextXAlignment
                    localSlot396_15 = localSlot396_15.Left
                    localSlot396_14.TextXAlignment = localSlot396_15
                    localSlot396_14.TextWrapped = true
                    localSlot396_14.ZIndex = 7
                    localSlot396_14.Parent = localSlot396_10
                    localSlot396_12 = localSlot396_12(localSlot396_13, localSlot396_14)
                    localSlot396_13 = capturedValue1
                    localSlot396_14 = localSlot396_13
                    localSlot396_13 = localSlot396_13.OnHighlight
                    localSlot396_15 = localSlot396_9
                    localSlot396_16 = localSlot396_9
                    localSlot396_17 = {}
                    localSlot396_18 = capturedCell4.current
                    localSlot396_17.BorderColor3 = localSlot396_18
                    localSlot396_18 = {}
                    localSlot396_18.BorderColor3 = "Black"
                    localSlot396_13(localSlot396_14, localSlot396_15, localSlot396_16, localSlot396_17, localSlot396_18)
                    localSlot396_13 = getfenv().typeof
                    localSlot396_14 = localSlot396_3.Tooltip
                    localSlot396_13 = localSlot396_13(localSlot396_14)
                    if not (localSlot396_13 ~= "string") then
                      localSlot396_13 = capturedValue1
                      localSlot396_14 = localSlot396_13
                      localSlot396_13 = localSlot396_13.AddToolTip
                      localSlot396_15 = localSlot396_3.Tooltip
                      localSlot396_16 = localSlot396_9
                      localSlot396_13(localSlot396_14, localSlot396_15, localSlot396_16)
                    end
                    localSlot396_13 = 8
                    localSlot396_14 = capturedValue1
                    localSlot396_15 = localSlot396_14
                    localSlot396_14 = localSlot396_14.Create
                    localSlot396_16 = capturedCell3.current
                    localSlot396_17 = {}
                    localSlot396_18 = getfenv().Color3
                    localSlot396_18 = localSlot396_18.new
                    localSlot396_19 = 0
                    localSlot396_20 = 0
                    localSlot396_21 = 0
                    localSlot396_18 = localSlot396_18(localSlot396_19, localSlot396_20, localSlot396_21)
                    localSlot396_17.BackgroundColor3 = localSlot396_18
                    localSlot396_18 = getfenv().Color3
                    localSlot396_18 = localSlot396_18.new
                    localSlot396_19 = 0
                    localSlot396_20 = 0
                    localSlot396_21 = 0
                    localSlot396_18 = localSlot396_18(localSlot396_19, localSlot396_20, localSlot396_21)
                    localSlot396_17.BorderColor3 = localSlot396_18
                    localSlot396_17.ZIndex = 20
                    localSlot396_17.Visible = false
                    localSlot396_18 = localSlot396_9:FindFirstAncestorOfClass("ScreenGui") or capturedValue2
                    localSlot396_17.Parent = localSlot396_18
                    localSlot396_14 = localSlot396_14(localSlot396_15, localSlot396_16, localSlot396_17)
                    do
                        localSlot396_15 = (function(factoryCapture491Snapshot1)
                            return (function(factoryCapture491Snapshot3)
                                return (function(factoryCapture491Snapshot4)
                                    return (function(factoryCapture491Snapshot6)
                                        return (function(factoryCapture491Snapshot8)
                                            return (function(factoryCapture491Snapshot9)
                                                return (function(factoryCapture491Snapshot11)
                                                    return (function(factoryCapture491Snapshot12)
                                                        return (function(factoryCapture491Snapshot13)
                                                            return (function(factoryCapture491Snapshot14)
                                                                return function()
                                                                            local function localFunction1()
                                                                                factoryCapture491Snapshot3.Position = UDim2.fromOffset(factoryCapture491Snapshot9.AbsolutePosition.X, factoryCapture491Snapshot9.AbsolutePosition.Y + factoryCapture491Snapshot9.Size.Y.Offset + 1)
                                                                            end
                                                                            local function localFunction2(argument1)
                                                                                local localValue1 = argument1 or math.clamp(#factoryCapture491Snapshot1.Values * 20, 0, factoryCapture491Snapshot8 * 20) + 1
                                                                                factoryCapture491Snapshot3.Size = UDim2.fromOffset(factoryCapture491Snapshot9.AbsoluteSize.X + 0.5, localValue1)
                                                                            end
                                                                            localFunction1()
                                                                            localFunction2()
                                                                            trackRuntimeConnection(factoryCapture491Snapshot9:GetPropertyChangedSignal('AbsolutePosition'):Connect(localFunction1))
                                                                            local localValue2 = capturedValue1:Create(capturedCell3.current, {
                                                                                BackgroundColor3 = capturedValue1.MainColor,
                                                                                BorderColor3 = capturedValue1.OutlineColor,
                                                                                BorderMode = Enum.BorderMode.Inset,
                                                                                BorderSizePixel = 0,
                                                                                Size = UDim2.new(1, 0, 1, 0),
                                                                                ZIndex = 21,
                                                                                Parent = factoryCapture491Snapshot3,
                                                                            })
                                                                            capturedValue1:AddToRegistry(localValue2, {
                                                                                BackgroundColor3 = 'MainColor',
                                                                                BorderColor3 = capturedCell4.current,
                                                                            })
                                                                            local localValue3 = capturedValue1:Create('ScrollingFrame', {
                                                                                BackgroundTransparency = 1,
                                                                                BorderSizePixel = 0,
                                                                                CanvasSize = UDim2.new(0, 0, 0, 0),
                                                                                Size = UDim2.new(1, 0, 1, 0),
                                                                                ZIndex = 21,
                                                                                Parent = localValue2,
                                                                                TopImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png',
                                                                                BottomImage = 'rbxasset://textures/ui/Scroll/scroll-middle.png',
                                                                                ScrollingDirection = Enum.ScrollingDirection.Y,
                                                                                ScrollBarThickness = capturedValue1.IsMobile and 15 or 3,
                                                                                ScrollBarImageColor3 = capturedValue1.AccentColor,
                                                                            })
                                                                            capturedValue1:AddToRegistry(localValue3, {
                                                                                ScrollBarImageColor3 = 'AccentColor',
                                                                            })
                                                                            capturedValue1:Create('UIListLayout', {
                                                                                Padding = UDim.new(0, 0),
                                                                                FillDirection = Enum.FillDirection.Vertical,
                                                                                SortOrder = Enum.SortOrder.LayoutOrder,
                                                                                Parent = localValue3,
                                                                            })
                                                                            function factoryCapture491Snapshot1:Display()
                                                                                local localValue4 = factoryCapture491Snapshot1.Values
                                                                                local localValue5 = ''
                                                                                if factoryCapture491Snapshot4.Multi then
                                                                                    for loopKey1, loopValue1 in next, localValue4 do
                                                                                        if factoryCapture491Snapshot1.Value[loopValue1] then
                                                                                            localValue5 = localValue5 .. loopValue1 .. ', '
                                                                                        end
                                                                                    end
                                                                                    localValue5 = localValue5:sub(1, #localValue5 - 2)
                                                                                else
                                                                                    localValue5 = factoryCapture491Snapshot1.Value or ''
                                                                                end
                                                                                factoryCapture491Snapshot12.Text = (localValue5 == '' and '...' or localValue5)
                                                                            end
                                                                            function factoryCapture491Snapshot1:GetActiveValues()
                                                                                if factoryCapture491Snapshot4.Multi then
                                                                                    local localValue6 = {}
                                                                                    for loopKey2, loopValue2 in next, factoryCapture491Snapshot1.Value do
                                                                                        table.insert(localValue6, loopKey2)
                                                                                    end
                                                                                    return localValue6
                                                                                else
                                                                                    return factoryCapture491Snapshot1.Value and 1 or 0
                                                                                end
                                                                            end
                                                                            function factoryCapture491Snapshot1:BuildDropdownList()
                                                                                local localValue7 = factoryCapture491Snapshot1.Values
                                                                                local localValue8 = {}
                                                                                for loopKey3, loopValue3 in next, localValue3:GetChildren()do
                                                                                    if not loopValue3:IsA('UIListLayout') then
                                                                                        loopValue3:Destroy()
                                                                                    end
                                                                                end
                                                                                local localValue9 = 0
                                                                                for loopKey4, loopValue4 in next, localValue7 do
                                                                                    local localValue10 = {}
                                                                                    localValue9 = localValue9 + 1
                                                                                    local localValue11 = capturedValue1:Create('ImageButton', {
                                                                                        BackgroundColor3 = capturedValue1.MainColor,
                                                                                        BorderColor3 = capturedValue1.OutlineColor,
                                                                                        BorderMode = Enum.BorderMode.Middle,
                                                                                        Size = UDim2.new(1, -1, 0, 20),
                                                                                        ZIndex = 23,
                                                                                        Active = true,
                                                                                        Parent = localValue3,
                                                                                        Image = '',
                                                                                        Active = false,
                                                                                        AutoButtonColor = false,
                                                                                    })
                                                                                    capturedValue1:AddToRegistry(localValue11, {
                                                                                        BackgroundColor3 = 'MainColor',
                                                                                        BorderColor3 = capturedCell4.current,
                                                                                    })
                                                                                    local localValue12 = capturedValue1:CreateLabel({
                                                                                        Active = false,
                                                                                        Size = UDim2.new(1, -6, 1, 0),
                                                                                        Position = UDim2.new(0, 6, 0, 0),
                                                                                        TextSize = 14,
                                                                                        Text = loopValue4,
                                                                                        TextXAlignment = Enum.TextXAlignment.Left,
                                                                                        ZIndex = 25,
                                                                                        Parent = localValue11,
                                                                                    })
                                                                                    capturedValue1:OnHighlight(localValue11, localValue11, {
                                                                                        BorderColor3 = capturedCell4.current,
                                                                                        ZIndex = 24,
                                                                                    }, {
                                                                                        BorderColor3 = capturedCell4.current,
                                                                                        ZIndex = 23,
                                                                                    })
                                                                                    local localValue13
                                                                                    if factoryCapture491Snapshot4.Multi then
                                                                                        localValue13 = factoryCapture491Snapshot1.Value[loopValue4]
                                                                                    else
                                                                                        localValue13 = factoryCapture491Snapshot1.Value == loopValue4
                                                                                    end
                                                                                    function localValue10:UpdateButton()
                                                                                        if factoryCapture491Snapshot4.Multi then
                                                                                            localValue13 = factoryCapture491Snapshot1.Value[loopValue4]
                                                                                        else
                                                                                            localValue13 = factoryCapture491Snapshot1.Value == loopValue4
                                                                                        end
                                                                                        localValue12.TextColor3 = localValue13 and capturedValue1.AccentColor or capturedValue1.FontColor
                                                                                        capturedValue1.RegistryMap[localValue12].Properties.TextColor3 = localValue13 and 'AccentColor' or 'FontColor'
                                                                                    end
                                                                                    trackRuntimeConnection(localValue12.InputBegan:Connect(function(argument2)
                                                                                        if argument2.UserInputType == Enum.UserInputType.MouseButton1 or argument2.UserInputType == Enum.UserInputType.Touch then
                                                                                            local localValue14 = not localValue13
                                                                                            if factoryCapture491Snapshot1:GetActiveValues() == 1 and (not localValue14) and (not factoryCapture491Snapshot4.AllowNull) then
                                                                                            else
                                                                                                if factoryCapture491Snapshot4.Multi then
                                                                                                    localValue13 = localValue14
                                                                                                    if localValue13 then
                                                                                                        factoryCapture491Snapshot1.Value[loopValue4] = true
                                                                                                    else
                                                                                                        factoryCapture491Snapshot1.Value[loopValue4] = nil
                                                                                                    end
                                                                                                else
                                                                                                    localValue13 = localValue14
                                                                                                    if localValue13 then
                                                                                                        factoryCapture491Snapshot1.Value = loopValue4
                                                                                                    else
                                                                                                        factoryCapture491Snapshot1.Value = nil
                                                                                                    end
                                                                                                    for loopKey5, loopValue5 in next, localValue8 do
                                                                                                        loopValue5:UpdateButton()
                                                                                                    end
                                                                                                end
                                                                                                localValue10:UpdateButton()
                                                                                                factoryCapture491Snapshot1:Display()
                                                                                                capturedValue1:UpdateDependencyBoxes()
                                                                                                capturedValue1:SafeCallback(factoryCapture491Snapshot1.Callback, factoryCapture491Snapshot1.Value)
                                                                                                capturedValue1:SafeCallback(factoryCapture491Snapshot1.Changed, factoryCapture491Snapshot1.Value)
                                                                                                capturedValue1:AttemptSave()
                                                                                            end
                                                                                        end
                                                                                    end))
                                                                                    localValue10:UpdateButton()
                                                                                    localValue8[localValue11] = localValue10
                                                                                end
                                                                                factoryCapture491Snapshot1:Display()
                                                                                localValue3.CanvasSize = UDim2.fromOffset(0, (localValue9 * 20) + 1)
                                                                                localValue3.Visible = false
                                                                                localValue3.Visible = true
                                                                                local localValue15 = math.clamp(localValue9 * 20, 0, factoryCapture491Snapshot8 * 20) + 1
                                                                                localFunction2(localValue15)
                                                                            end
                                                                            function factoryCapture491Snapshot1:SetValues(argument3)
                                                                                if argument3 then
                                                                                    factoryCapture491Snapshot1.Values = argument3
                                                                                end
                                                                                factoryCapture491Snapshot1:BuildDropdownList()
                                                                            end
                                                                            function factoryCapture491Snapshot1:OpenDropdown()
                                                                                if capturedValue1.IsMobile then
                                                                                    capturedValue1.CanDrag = false
                                                                                end
                                                                                factoryCapture491Snapshot3.Visible = true
                                                                                capturedValue1.OpenedFrames[factoryCapture491Snapshot3] = true
                                                                                factoryCapture491Snapshot11.Rotation = 90
                                                                                localFunction2()
                                                                            end
                                                                            function factoryCapture491Snapshot1:CloseDropdown()
                                                                                if capturedValue1.IsMobile then
                                                                                    capturedValue1.CanDrag = true
                                                                                end
                                                                                factoryCapture491Snapshot3.Visible = false
                                                                                capturedValue1.OpenedFrames[factoryCapture491Snapshot3] = nil
                                                                                factoryCapture491Snapshot11.Rotation = 0
                                                                            end
                                                                            function factoryCapture491Snapshot1:OnChanged(argument4)
                                                                                factoryCapture491Snapshot1.Changed = argument4
                                                                                argument4(factoryCapture491Snapshot1.Value)
                                                                            end
                                                                            function factoryCapture491Snapshot1:SetValue(argument5)
                                                                                if factoryCapture491Snapshot1.Multi then
                                                                                    local localValue16 = {}
                                                                                    for loopKey6, loopValue6 in next, argument5 do
                                                                                        if factoryCapture491Snapshot1.Illegal or table.find(factoryCapture491Snapshot1.Values, loopKey6) then
                                                                                            localValue16[loopKey6] = true
                                                                                        end
                                                                                    end
                                                                                    factoryCapture491Snapshot1.Value = localValue16
                                                                                else
                                                                                    if (not argument5) then
                                                                                        factoryCapture491Snapshot1.Value = nil
                                                                                    elseif factoryCapture491Snapshot1.Illegal or table.find(factoryCapture491Snapshot1.Values, argument5) then
                                                                                        factoryCapture491Snapshot1.Value = argument5
                                                                                    end
                                                                                end
                                                                                factoryCapture491Snapshot1:BuildDropdownList()
                                                                                capturedValue1:SafeCallback(factoryCapture491Snapshot1.Callback, factoryCapture491Snapshot1.Value)
                                                                                capturedValue1:SafeCallback(factoryCapture491Snapshot1.Changed, factoryCapture491Snapshot1.Value)
                                                                            end
                                                                            function factoryCapture491Snapshot1:Remove()
                                                                                for loopKey7, loopValue7 in factoryCapture491Snapshot14 do
                                                                                    loopValue7:Destroy()
                                                                                end
                                                                                capturedValue3[factoryCapture491Snapshot13] = nil
                                                                                factoryCapture491Snapshot9:Destroy()
                                                                                table.clear(factoryCapture491Snapshot1)
                                                                            end
                                                                            trackRuntimeConnection(factoryCapture491Snapshot9.InputBegan:Connect(function(argument6)
                                                                                if (capturedValue1.IsDragging) then
                                                                                    return
                                                                                end
                                                                                if (argument6.UserInputType == Enum.UserInputType.MouseButton1 and not capturedValue1:MouseIsOverOpenedFrame()) or argument6.UserInputType == Enum.UserInputType.Touch then
                                                                                    if factoryCapture491Snapshot3.Visible then
                                                                                        factoryCapture491Snapshot1:CloseDropdown()
                                                                                    else
                                                                                        factoryCapture491Snapshot1:OpenDropdown()
                                                                                    end
                                                                                end
                                                                            end))
                                                                            trackRuntimeConnection(capturedValue5.InputBegan:Connect(function(argument7)
                                                                                if (capturedValue1.IsDragging) then
                                                                                    return
                                                                                end
                                                                                if argument7.UserInputType == Enum.UserInputType.MouseButton1 or argument7.UserInputType == Enum.UserInputType.Touch then
                                                                                    local localValue17, localValue18 = factoryCapture491Snapshot3.AbsolutePosition, factoryCapture491Snapshot3.AbsoluteSize
                                                                                    if capturedValue4.X < localValue17.X or capturedValue4.X > localValue17.X + localValue18.X or capturedValue4.Y < (localValue17.Y - 20 - 1) or capturedValue4.Y > localValue17.Y + localValue18.Y then
                                                                                        factoryCapture491Snapshot1:CloseDropdown()
                                                                                    end
                                                                                end
                                                                            end))
                                                                            if (capturedValue1.FlagCopying) then
                                                                                local localValue19 = capturedValue1:AddContextMenu(factoryCapture491Snapshot9)
                                                                                localValue19:AddOption('Copy Flag', function()
                                                                                    pcall(setclipboard, factoryCapture491Snapshot1.Idx)
                                                                                    task.wait()
                                                                                    capturedValue1:Notify('Copied flag to clipboard!', 2)
                                                                                    localValue19:Hide()
                                                                                end)
                                                                            end
                                                                            factoryCapture491Snapshot1:BuildDropdownList()
                                                                            factoryCapture491Snapshot1:Display()
                                                                            local localValue20 = {}
                                                                            if typeof(factoryCapture491Snapshot4.Default) == 'string' then
                                                                                local localValue21 = table.find(factoryCapture491Snapshot1.Values, factoryCapture491Snapshot4.Default)
                                                                                if localValue21 then
                                                                                    table.insert(localValue20, localValue21)
                                                                                end
                                                                            elseif typeof(factoryCapture491Snapshot4.Default) == 'table' then
                                                                                for loopKey8, loopValue8 in next, factoryCapture491Snapshot4.Default do
                                                                                    local localValue22 = table.find(factoryCapture491Snapshot1.Values, loopValue8)
                                                                                    if localValue22 then
                                                                                        table.insert(localValue20, localValue22)
                                                                                    end
                                                                                end
                                                                            elseif typeof(factoryCapture491Snapshot4.Default) == 'number' and factoryCapture491Snapshot1.Values[factoryCapture491Snapshot4.Default] ~= nil then
                                                                                table.insert(localValue20, factoryCapture491Snapshot4.Default)
                                                                            end
                                                                            if next(localValue20) then
                                                                                for loopIndex1 = 1, #localValue20 do
                                                                                    local localValue23 = localValue20[loopIndex1]
                                                                                    if factoryCapture491Snapshot4.Multi then
                                                                                        factoryCapture491Snapshot1.Value[factoryCapture491Snapshot1.Values[localValue23] ] = true
                                                                                    else
                                                                                        factoryCapture491Snapshot1.Value = factoryCapture491Snapshot1.Values[localValue23]
                                                                                    end
                                                                                    if (not factoryCapture491Snapshot4.Multi) then
                                                                                        break
                                                                                    end
                                                                                end
                                                                                factoryCapture491Snapshot1:BuildDropdownList()
                                                                                factoryCapture491Snapshot1:Display()
                                                                            end
                                                                            table.insert(factoryCapture491Snapshot14, factoryCapture491Snapshot6:AddBlank(factoryCapture491Snapshot4.BlankSize or 5))
                                                                            factoryCapture491Snapshot6:Resize()
                                                                            capturedValue3[factoryCapture491Snapshot13] = factoryCapture491Snapshot1
                                                                        end
                                                            end)(localSlot396_4)
                                                        end)(localSlot396_2)
                                                    end)(localSlot396_12)
                                                end)(localSlot396_11)
                                            end)(localSlot396_9)
                                        end)(localSlot396_13)
                                    end)(localSlot396_6)
                                end)(localSlot396_3)
                            end)(localSlot396_14)
                        end)(localSlot396_5)
                    end
                    localSlot396_15()
                    localSlot396_15 = localSlot396_5
                    return localSlot396_15
                end
            end)(sharedSlot1_112, sharedSlot1_113, sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_7, sharedSlot1_104.current, sharedSlot1_90.current, sharedSlot1_101.current, sharedSlot1_92.current)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_117.current = "AddDependencyBox"
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedCell1, capturedValue2)
                return function(localSlot397_1)
                    local localSlot397_2, localSlot397_3, localSlot397_4, localSlot397_5, localSlot397_6, localSlot397_7, localSlot397_8, localSlot397_9, localSlot397_10, localSlot397_11, localSlot397_12, localSlot397_13, localSlot397_14
                    localSlot397_2 = {}
                    localSlot397_3 = {}
                    localSlot397_2.Dependencies = localSlot397_3
                    localSlot397_3 = localSlot397_1
                    localSlot397_4 = localSlot397_3.Container
                    localSlot397_5 = capturedValue1
                    localSlot397_6 = localSlot397_5
                    localSlot397_5 = localSlot397_5.Create
                    localSlot397_7 = capturedCell1.current
                    localSlot397_8 = {}
                    localSlot397_8.BackgroundTransparency = 1
                    localSlot397_9 = getfenv().UDim2
                    localSlot397_9 = localSlot397_9.new
                    localSlot397_10 = 1
                    localSlot397_11 = 0
                    localSlot397_12 = 0
                    localSlot397_13 = 0
                    localSlot397_9 = localSlot397_9(localSlot397_10, localSlot397_11, localSlot397_12, localSlot397_13)
                    localSlot397_8.Size = localSlot397_9
                    localSlot397_8.Visible = false
                    localSlot397_8.Parent = localSlot397_4
                    localSlot397_5 = localSlot397_5(localSlot397_6, localSlot397_7, localSlot397_8)
                    localSlot397_6 = capturedValue1
                    localSlot397_7 = localSlot397_6
                    localSlot397_6 = localSlot397_6.Create
                    localSlot397_8 = capturedCell1.current
                    localSlot397_9 = {}
                    localSlot397_9.BackgroundTransparency = 1
                    localSlot397_10 = getfenv().UDim2
                    localSlot397_10 = localSlot397_10.new
                    localSlot397_11 = 1
                    localSlot397_12 = 0
                    localSlot397_13 = 1
                    localSlot397_14 = 0
                    localSlot397_10 = localSlot397_10(localSlot397_11, localSlot397_12, localSlot397_13, localSlot397_14)
                    localSlot397_9.Size = localSlot397_10
                    localSlot397_9.Visible = true
                    localSlot397_9.Parent = localSlot397_5
                    localSlot397_6 = localSlot397_6(localSlot397_7, localSlot397_8, localSlot397_9)
                    localSlot397_7 = capturedValue1
                    localSlot397_8 = localSlot397_7
                    localSlot397_7 = localSlot397_7.Create
                    localSlot397_9 = "UIListLayout"
                    localSlot397_10 = {}
                    localSlot397_11 = getfenv().Enum
                    localSlot397_11 = localSlot397_11.FillDirection
                    localSlot397_11 = localSlot397_11.Vertical
                    localSlot397_10.FillDirection = localSlot397_11
                    localSlot397_11 = getfenv().Enum
                    localSlot397_11 = localSlot397_11.SortOrder
                    localSlot397_11 = localSlot397_11.LayoutOrder
                    localSlot397_10.SortOrder = localSlot397_11
                    localSlot397_10.Parent = localSlot397_6
                    localSlot397_7 = localSlot397_7(localSlot397_8, localSlot397_9, localSlot397_10)
                    do
                        localSlot397_8 = (function(factoryCapture44Snapshot2)
                            return (function(factoryCapture44Snapshot4)
                                return (function(factoryCapture44Snapshot5)
                                    return (function(factoryCapture44Snapshot6)
                                        return (function(factoryCapture44Snapshot7)
                                            return function()
                                                        function factoryCapture44Snapshot2:Resize()
                                                            factoryCapture44Snapshot4.Size = UDim2.new(1, 0, 0, factoryCapture44Snapshot7.AbsoluteContentSize.Y)
                                                            factoryCapture44Snapshot5:Resize()
                                                        end
                                                        trackRuntimeConnection(factoryCapture44Snapshot7:GetPropertyChangedSignal('AbsoluteContentSize'):Connect(function()
                                                            factoryCapture44Snapshot2:Resize()
                                                        end))
                                                        trackRuntimeConnection(factoryCapture44Snapshot4:GetPropertyChangedSignal('Visible'):Connect(function()
                                                            factoryCapture44Snapshot2:Resize()
                                                        end))
                                                        function factoryCapture44Snapshot2:Update()
                                                            local shouldShow = false
                                                            for _, dependency in next, factoryCapture44Snapshot2.Dependencies do
                                                                if (dependency[1].Value == dependency[2]) then
                                                                    shouldShow = true
                                                                    break
                                                                end
                                                            end
                                                            factoryCapture44Snapshot4.Visible = shouldShow
                                                            factoryCapture44Snapshot2:Resize()
                                                        end
                                                        function factoryCapture44Snapshot2:SetupDependencies(dependencies)
                                                            for _, dependency in next, dependencies do
                                                                assert(type(dependency) == 'table', 'SetupDependencies: Dependency is not of type `table`.')
                                                                assert(dependency[1], 'SetupDependencies: Dependency is missing element argument.')
                                                                assert(dependency[2] ~= nil, 'SetupDependencies: Dependency is missing value argument.')
                                                            end
                                                            factoryCapture44Snapshot2.Dependencies = dependencies
                                                            factoryCapture44Snapshot2:Update()
                                                        end
                                                        function factoryCapture44Snapshot2:Remove()
                                                            table.remove(capturedValue1.DependencyBoxes, table.find(capturedValue1.DependencyBoxes, factoryCapture44Snapshot2))
                                                            table.clear(factoryCapture44Snapshot2)
                                                            factoryCapture44Snapshot4:Destroy()
                                                            factoryCapture44Snapshot5:Resize()
                                                        end
                                                        factoryCapture44Snapshot2.Container = factoryCapture44Snapshot6
                                                        setmetatable(factoryCapture44Snapshot2, capturedValue2)
                                                        table.insert(capturedValue1.DependencyBoxes, factoryCapture44Snapshot2)
                                                    end
                                        end)(localSlot397_7)
                                    end)(localSlot397_6)
                                end)(localSlot397_3)
                            end)(localSlot397_5)
                        end)(localSlot397_2)
                    end
                    localSlot397_8()
                    localSlot397_8 = localSlot397_2
                    return localSlot397_8
                end
            end)(sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_115.current)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_115.current.__index = sharedSlot1_116.current
        do
            sharedSlot1_117.current = (function(capturedValue17326_1)
                return function(localSlot393_1, localSlot393_2, ...)
                    local localSlot393_4
                    localSlot393_4 = capturedValue17326_1[localSlot393_2]
                    return localSlot393_4(...)
                end
            end)(sharedSlot1_116.current)
        end
        sharedSlot1_115.current.__namecall = sharedSlot1_117.current
        sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127 = { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }
        sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139 = { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }
        sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.Create
        sharedSlot1_118.current = sharedSlot1_6.current
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.BackgroundTransparency = 1
        sharedSlot1_120.current = getfenv().UDim2
        sharedSlot1_120.current = sharedSlot1_120.current.new
        sharedSlot1_121.current = 0
        sharedSlot1_122.current = 0
        sharedSlot1_123.current = 0
        sharedSlot1_124.current = 39
        sharedSlot1_120.current = sharedSlot1_120.current(sharedSlot1_121.current, sharedSlot1_122.current, sharedSlot1_123.current, sharedSlot1_124.current)
        sharedSlot1_119.current.Position = sharedSlot1_120.current
        sharedSlot1_120.current = getfenv().UDim2
        sharedSlot1_120.current = sharedSlot1_120.current.new
        sharedSlot1_121.current = 0
        sharedSlot1_122.current = 2560
        sharedSlot1_123.current = 0
        sharedSlot1_124.current = 200
        sharedSlot1_120.current = sharedSlot1_120.current(sharedSlot1_121.current, sharedSlot1_122.current, sharedSlot1_123.current, sharedSlot1_124.current)
        sharedSlot1_119.current.Size = sharedSlot1_120.current
        sharedSlot1_119.current.ZIndex = 100
        sharedSlot1_119.current.Parent = sharedSlot1_104.current
        sharedSlot1_116.current = sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_110.current.NotificationAreaHolder = sharedSlot1_116.current
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.Create
        sharedSlot1_118.current = sharedSlot1_6.current
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.BackgroundTransparency = 1
        sharedSlot1_120.current = getfenv().UDim2
        sharedSlot1_120.current = sharedSlot1_120.current.new
        sharedSlot1_121.current = 0
        sharedSlot1_122.current = (0)
        sharedSlot1_123.current = 0
        sharedSlot1_124.current = 1
        sharedSlot1_120.current = sharedSlot1_120.current(sharedSlot1_121.current, sharedSlot1_122.current, sharedSlot1_123.current, sharedSlot1_124.current)
        sharedSlot1_119.current.Position = sharedSlot1_120.current
        sharedSlot1_120.current = getfenv().UDim2
        sharedSlot1_120.current = sharedSlot1_120.current.new
        sharedSlot1_121.current = 1
        sharedSlot1_122.current = 0
        sharedSlot1_123.current = 1
        sharedSlot1_124.current = 0
        sharedSlot1_120.current = sharedSlot1_120.current(sharedSlot1_121.current, sharedSlot1_122.current, sharedSlot1_123.current, sharedSlot1_124.current)
        sharedSlot1_119.current.Size = sharedSlot1_120.current
        sharedSlot1_119.current.ZIndex = 100
        sharedSlot1_120.current = sharedSlot1_110.current.NotificationAreaHolder
        sharedSlot1_119.current.Parent = sharedSlot1_120.current
        sharedSlot1_116.current = sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_110.current.NotificationArea = sharedSlot1_116.current
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.Create
        sharedSlot1_118.current = "UIListLayout"
        sharedSlot1_119.current = {}
        sharedSlot1_120.current = getfenv().UDim
        sharedSlot1_120.current = sharedSlot1_120.current.new
        sharedSlot1_121.current = (0)
        sharedSlot1_122.current = 4
        sharedSlot1_120.current = sharedSlot1_120.current(sharedSlot1_121.current, sharedSlot1_122.current)
        sharedSlot1_119.current.Padding = sharedSlot1_120.current
        sharedSlot1_120.current = getfenv().Enum
