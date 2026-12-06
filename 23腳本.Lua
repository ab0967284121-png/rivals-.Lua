                    localSlot368_6 = localSlot368_1.Container
                    localSlot368_7 = localSlot368_3.Default
                    if not (localSlot368_7) then
                      localSlot368_7 = "..."
                    end
                    localSlot368_3.Default = localSlot368_7
                    localSlot368_7 = localSlot368_3.Mode
                    if not (localSlot368_7) then
                      localSlot368_7 = "Always"
                    end
                    localSlot368_3.Mode = localSlot368_7
                    localSlot368_7 = localSlot368_3.Modes
                    if not (not localSlot368_7) then
                      localSlot368_7 = getfenv().table
                      localSlot368_7 = localSlot368_7.find
                      localSlot368_8 = localSlot368_3.Modes
                      localSlot368_9 = localSlot368_3.Mode
                      localSlot368_7 = localSlot368_7(localSlot368_8, localSlot368_9)
                      if not (localSlot368_7) then
                        localSlot368_7 = localSlot368_3.Modes
                        localSlot368_7 = localSlot368_7[1]
                        if not (localSlot368_7) then
                          localSlot368_7 = "Toggle"
                        end
                        localSlot368_3.Mode = localSlot368_7
                      end
                    end
                    localSlot368_7 = {}
                    localSlot368_8 = localSlot368_3.Default
                    localSlot368_7.Value = localSlot368_8
                    localSlot368_7.Toggled = false
                    localSlot368_8 = localSlot368_3.Mode
                    localSlot368_7.Mode = localSlot368_8
                    localSlot368_7.Type = "KeyPicker"
                    localSlot368_8 = localSlot368_3.Callback
                    if not (localSlot368_8) then
                      do
                          localSlot368_8 = function(localSlot707_1)
                              return
                          end
                      end
                    end
                    localSlot368_7.Callback = localSlot368_8
                    localSlot368_8 = localSlot368_3.ChangedCallback
                    if not (localSlot368_8) then
                      do
                          localSlot368_8 = function(localSlot708_1)
                              return
                          end
                      end
                    end
                    localSlot368_7.ChangedCallback = localSlot368_8
                    localSlot368_8 = localSlot368_3.NoUI
                    localSlot368_7.NoUI = localSlot368_8
                    localSlot368_8 = localSlot368_3.SyncToggleState
                    if not (localSlot368_8) then
                      localSlot368_8 = false
                    end
                    localSlot368_7.SyncToggleState = localSlot368_8
                    localSlot368_7.Parent = localSlot368_4
                    localSlot368_8 = {}
                    localSlot368_7.Connections = localSlot368_8
                    localSlot368_7.Idx = localSlot368_2
                    localSlot368_8 = localSlot368_7.SyncToggleState
                    if not (not localSlot368_8) then
                      localSlot368_8 = table.create(1)
                      localSlot368_9 = "Toggle"
                      localSlot368_8[1] = localSlot368_9
                      localSlot368_3.Modes = localSlot368_8
                      localSlot368_3.Mode = "Toggle"
                    end
                    localSlot368_8 = capturedValue1
                    localSlot368_9 = localSlot368_8
                    localSlot368_8 = localSlot368_8.Create
                    localSlot368_10 = capturedCell1.current
                    localSlot368_11 = {}
                    localSlot368_12 = getfenv().Color3
                    localSlot368_12 = localSlot368_12.new
                    localSlot368_13 = 0
                    localSlot368_14 = 0
                    localSlot368_15 = 0
                    localSlot368_12 = localSlot368_12(localSlot368_13, localSlot368_14, localSlot368_15)
                    localSlot368_11.BackgroundColor3 = localSlot368_12
                    localSlot368_12 = getfenv().Color3
                    localSlot368_12 = localSlot368_12.new
                    localSlot368_13 = 0
                    localSlot368_14 = 0
                    localSlot368_15 = 0
                    localSlot368_12 = localSlot368_12(localSlot368_13, localSlot368_14, localSlot368_15)
                    localSlot368_11.BorderColor3 = localSlot368_12
                    localSlot368_12 = getfenv().UDim2
                    localSlot368_12 = localSlot368_12.new
                    localSlot368_13 = 0
                    localSlot368_14 = 28
                    localSlot368_15 = 0
                    localSlot368_16 = 15
                    localSlot368_12 = localSlot368_12(localSlot368_13, localSlot368_14, localSlot368_15, localSlot368_16)
                    localSlot368_11.Size = localSlot368_12
                    localSlot368_11.ZIndex = 6
                    localSlot368_11.Parent = localSlot368_5
                    localSlot368_8 = localSlot368_8(localSlot368_9, localSlot368_10, localSlot368_11)
                    localSlot368_9 = capturedValue1
                    localSlot368_10 = localSlot368_9
                    localSlot368_9 = localSlot368_9.Create
                    localSlot368_11 = capturedCell1.current
                    localSlot368_12 = {}
                    localSlot368_13 = capturedValue1.BackgroundColor
                    localSlot368_12.BackgroundColor3 = localSlot368_13
                    localSlot368_13 = capturedValue1.OutlineColor
                    localSlot368_12.BorderColor3 = localSlot368_13
                    localSlot368_13 = getfenv().Enum
                    localSlot368_13 = localSlot368_13.BorderMode
                    localSlot368_13 = localSlot368_13.Inset
                    localSlot368_12.BorderMode = localSlot368_13
                    localSlot368_13 = getfenv().UDim2
                    localSlot368_13 = localSlot368_13.new
                    localSlot368_14 = 1
                    localSlot368_15 = 0
                    localSlot368_16 = 1
                    localSlot368_17 = 0
                    localSlot368_13 = localSlot368_13(localSlot368_14, localSlot368_15, localSlot368_16, localSlot368_17)
                    localSlot368_12.Size = localSlot368_13
                    localSlot368_12.ZIndex = 7
                    localSlot368_12.Parent = localSlot368_8
                    localSlot368_9 = localSlot368_9(localSlot368_10, localSlot368_11, localSlot368_12)
                    localSlot368_10 = capturedValue1
                    localSlot368_11 = localSlot368_10
                    localSlot368_10 = localSlot368_10.AddToRegistry
                    localSlot368_12 = localSlot368_9
                    localSlot368_13 = {}
                    localSlot368_13.BackgroundColor3 = "BackgroundColor"
                    localSlot368_14 = capturedCell2.current
                    localSlot368_13.BorderColor3 = localSlot368_14
                    localSlot368_10(localSlot368_11, localSlot368_12, localSlot368_13)
                    localSlot368_10 = capturedValue1
                    localSlot368_11 = localSlot368_10
                    localSlot368_10 = localSlot368_10.CreateLabel
                    localSlot368_12 = {}
                    localSlot368_13 = getfenv().UDim2
                    localSlot368_13 = localSlot368_13.new
                    localSlot368_14 = 1
                    localSlot368_15 = 0
                    localSlot368_16 = 1
                    localSlot368_17 = 0
                    localSlot368_13 = localSlot368_13(localSlot368_14, localSlot368_15, localSlot368_16, localSlot368_17)
                    localSlot368_12.Size = localSlot368_13
                    localSlot368_12.TextSize = 13
                    localSlot368_13 = localSlot368_3.Default
                    localSlot368_12.Text = localSlot368_13
                    localSlot368_12.TextWrapped = true
                    localSlot368_12.ZIndex = 8
                    localSlot368_12.Parent = localSlot368_9
                    localSlot368_10 = localSlot368_10(localSlot368_11, localSlot368_12)
                    localSlot368_11 = capturedValue1
                    localSlot368_12 = localSlot368_11
                    localSlot368_11 = localSlot368_11.Create
                    localSlot368_13 = capturedCell1.current
                    localSlot368_14 = {}
                    localSlot368_15 = getfenv().Color3
                    localSlot368_15 = localSlot368_15.new
                    localSlot368_16 = 0
                    localSlot368_17 = 0
                    localSlot368_18 = 0
                    localSlot368_15 = localSlot368_15(localSlot368_16, localSlot368_17, localSlot368_18)
                    localSlot368_14.BorderColor3 = localSlot368_15
                    localSlot368_15 = getfenv().UDim2
                    localSlot368_15 = localSlot368_15.fromOffset
                    localSlot368_16 = localSlot368_5.AbsolutePosition
                    localSlot368_16 = localSlot368_16.X
                    localSlot368_17 = localSlot368_5.AbsoluteSize
                    localSlot368_17 = localSlot368_17.X
                    localSlot368_16 = localSlot368_16 + localSlot368_17
                    localSlot368_16 = localSlot368_16 + 4
                    localSlot368_17 = localSlot368_5.AbsolutePosition
                    localSlot368_17 = localSlot368_17.Y
                    localSlot368_17 = localSlot368_17 + 1
                    localSlot368_15 = localSlot368_15(localSlot368_16, localSlot368_17)
                    localSlot368_14.Position = localSlot368_15
                    localSlot368_15 = getfenv().UDim2
                    localSlot368_15 = localSlot368_15.new
                    localSlot368_16 = 0
                    localSlot368_17 = 60
                    localSlot368_18 = 0
                    localSlot368_19 = 47
                    localSlot368_15 = localSlot368_15(localSlot368_16, localSlot368_17, localSlot368_18, localSlot368_19)
                    localSlot368_14.Size = localSlot368_15
                    localSlot368_14.Visible = false
                    localSlot368_14.ZIndex = 14
                    localSlot368_15 = capturedValue2
                    localSlot368_14.Parent = localSlot368_15
                    localSlot368_11 = localSlot368_11(localSlot368_12, localSlot368_13, localSlot368_14)
                    localSlot368_13 = localSlot368_5
                    localSlot368_12 = localSlot368_5.GetPropertyChangedSignal
                    localSlot368_14 = "AbsolutePosition"
                    localSlot368_12 = localSlot368_12(localSlot368_13, localSlot368_14)
                    localSlot368_13 = localSlot368_12
                    localSlot368_12 = trackRuntimeConnectMethod(localSlot368_12)
                    do
                        localSlot368_14 = (function(capturedValue60_1)
                            return (function(capturedValue60_2)
                                return function(...)
                                    local localSlot706_1, localSlot706_2, localSlot706_3
                                    localSlot706_1 = getfenv().UDim2
                                    localSlot706_1 = localSlot706_1.fromOffset
                                    localSlot706_2 = capturedValue60_2.AbsolutePosition
                                    localSlot706_2 = localSlot706_2.X
                                    localSlot706_3 = capturedValue60_2.AbsoluteSize
                                    localSlot706_3 = localSlot706_3.X
                                    localSlot706_2 = localSlot706_2 + localSlot706_3
                                    localSlot706_2 = localSlot706_2 + 4
                                    localSlot706_3 = capturedValue60_2.AbsolutePosition
                                    localSlot706_3 = localSlot706_3.Y
                                    localSlot706_3 = localSlot706_3 + 1
                                    localSlot706_1 = localSlot706_1(localSlot706_2, localSlot706_3)
                                    capturedValue60_1.Position = localSlot706_1
                                    return
                                end
                            end)(localSlot368_5)
                        end)(localSlot368_11)
                    end
                    localSlot368_12(localSlot368_13, localSlot368_14)
                    localSlot368_12 = capturedValue1
                    localSlot368_13 = localSlot368_12
                    localSlot368_12 = localSlot368_12.Create
                    localSlot368_14 = capturedCell1.current
                    localSlot368_15 = {}
                    localSlot368_16 = capturedValue1.BackgroundColor
                    localSlot368_15.BackgroundColor3 = localSlot368_16
                    localSlot368_16 = capturedValue1.OutlineColor
                    localSlot368_15.BorderColor3 = localSlot368_16
                    localSlot368_16 = getfenv().Enum
                    localSlot368_16 = localSlot368_16.BorderMode
                    localSlot368_16 = localSlot368_16.Inset
                    localSlot368_15.BorderMode = localSlot368_16
                    localSlot368_16 = getfenv().UDim2
                    localSlot368_16 = localSlot368_16.new
                    localSlot368_17 = 1
                    localSlot368_18 = 0
                    localSlot368_19 = 1
                    localSlot368_20 = 0
                    localSlot368_16 = localSlot368_16(localSlot368_17, localSlot368_18, localSlot368_19, localSlot368_20)
                    localSlot368_15.Size = localSlot368_16
                    localSlot368_15.ZIndex = 15
                    localSlot368_15.Parent = localSlot368_11
                    localSlot368_12 = localSlot368_12(localSlot368_13, localSlot368_14, localSlot368_15)
                    localSlot368_13 = capturedValue1
                    localSlot368_14 = localSlot368_13
                    localSlot368_13 = localSlot368_13.AddToRegistry
                    localSlot368_15 = localSlot368_12
                    localSlot368_16 = {}
                    localSlot368_16.BackgroundColor3 = "BackgroundColor"
                    localSlot368_17 = capturedCell2.current
                    localSlot368_16.BorderColor3 = localSlot368_17
                    localSlot368_13(localSlot368_14, localSlot368_15, localSlot368_16)
                    localSlot368_13 = capturedValue1
                    localSlot368_14 = localSlot368_13
                    localSlot368_13 = localSlot368_13.Create
                    localSlot368_15 = "UIListLayout"
                    localSlot368_16 = {}
                    localSlot368_17 = getfenv().Enum
                    localSlot368_17 = localSlot368_17.FillDirection
                    localSlot368_17 = localSlot368_17.Vertical
                    localSlot368_16.FillDirection = localSlot368_17
                    localSlot368_17 = getfenv().Enum
                    localSlot368_17 = localSlot368_17.SortOrder
                    localSlot368_17 = localSlot368_17.LayoutOrder
                    localSlot368_16.SortOrder = localSlot368_17
                    localSlot368_16.Parent = localSlot368_12
                    localSlot368_13(localSlot368_14, localSlot368_15, localSlot368_16)
                    localSlot368_13 = capturedValue1
                    localSlot368_14 = localSlot368_13
                    localSlot368_13 = localSlot368_13.CreateLabel
                    localSlot368_15 = {}
                    localSlot368_16 = getfenv().Enum
                    localSlot368_16 = localSlot368_16.TextXAlignment
                    localSlot368_16 = localSlot368_16.Left
                    localSlot368_15.TextXAlignment = localSlot368_16
                    localSlot368_16 = getfenv().UDim2
                    localSlot368_16 = localSlot368_16.new
                    localSlot368_17 = 1
                    localSlot368_18 = 0
                    localSlot368_19 = 0
                    localSlot368_20 = 18
                    localSlot368_16 = localSlot368_16(localSlot368_17, localSlot368_18, localSlot368_19, localSlot368_20)
                    localSlot368_15.Size = localSlot368_16
                    localSlot368_15.TextSize = 13
                    localSlot368_15.Visible = false
                    localSlot368_15.ZIndex = 110
                    localSlot368_16 = capturedValue1.KeybindContainer
                    localSlot368_15.Parent = localSlot368_16
                    localSlot368_16 = true
                    localSlot368_13 = localSlot368_13(localSlot368_14, localSlot368_15, localSlot368_16)
                    do
                        localSlot368_14 = (function(factoryCapture154Snapshot1)
                            return (function(factoryCapture154Snapshot3)
                                return (function(factoryCapture154Snapshot4)
                                    return (function(factoryCapture154Snapshot6)
                                        return (function(factoryCapture154Snapshot7)
                                            return (function(factoryCapture154Snapshot8)
                                                return (function(factoryCapture154Snapshot9)
                                                    return (function(factoryCapture154Snapshot10)
                                                        return function()
                                                                    local localValue1 = factoryCapture154Snapshot4.Modes or {
                                                                        'Always',
                                                                        'Toggle',
                                                                        'Hold',
                                                                    }
                                                                    local localValue2 = capturedValue1:AddContextMenu(factoryCapture154Snapshot3)
                                                                    local localValue3 = {}
                                                                    for loopKey1, loopValue1 in localValue1 do
                                                                        local localValue4
                                                                        localValue4 = localValue2:AddOption(loopValue1, function()
                                                                            factoryCapture154Snapshot1.Mode = loopValue1
                                                                            localValue4.TextColor3 = capturedValue1.AccentColor
                                                                            for loopKey2, loopValue2 in localValue3 do
                                                                                if (loopValue2 ~= localValue4) then
                                                                                    loopValue2.TextColor3 = loopKey2 == factoryCapture154Snapshot1.Mode and capturedValue1.AccentColor or capturedValue1.FontColor
                                                                                end
                                                                            end
                                                                            capturedValue1:AttemptSave()
                                                                        end)
                                                                        trackRuntimeConnection(localValue4:GetPropertyChangedSignal('TextColor3'):Connect(function()
                                                                            if (loopValue1 == factoryCapture154Snapshot1.Mode) then
                                                                                localValue4.TextColor3 = capturedValue1.AccentColor
                                                                            else
                                                                                localValue4.TextColor3 = capturedValue1.FontColor
                                                                            end
                                                                        end))
                                                                        localValue3[loopValue1] = localValue4
                                                                    end
                                                                    if (capturedValue1.FlagCopying) then
                                                                        localValue2:AddOption('Copy Flag', function()
                                                                            pcall(setclipboard, factoryCapture154Snapshot1.Idx)
                                                                            task.wait()
                                                                            capturedValue1:Notify('Copied flag to clipboard!', 2)
                                                                            localValue2:Hide()
                                                                        end)
                                                                    end
                                                                    for loopKey3, loopValue3 in localValue3 do
                                                                        loopValue3.TextColor3 = loopKey3 == factoryCapture154Snapshot1.Mode and capturedValue1.AccentColor or capturedValue1.FontColor
                                                                    end
                                                                    local localValue5 = function(argument1)
                                                                        local localValue6 = factoryCapture154Snapshot1.Mode
                                                                        localValue6 = localValue6 ~= 'Always' and factoryCapture154Snapshot1.Override and 'Override' or localValue6
                                                                        factoryCapture154Snapshot6.Text = string.format('[%s] %s (%s)', factoryCapture154Snapshot1.Value, factoryCapture154Snapshot4.Text, localValue6)
                                                                        factoryCapture154Snapshot6.Visible = true
                                                                        factoryCapture154Snapshot6.TextColor3 = argument1 and capturedValue1.AccentColor or capturedValue1.FontColor
                                                                        capturedValue1.RegistryMap[factoryCapture154Snapshot6].Properties.TextColor3 = argument1 and 'AccentColor' or 'FontColor'
                                                                    end
                                                                    function factoryCapture154Snapshot1:Update()
                                                                        if not factoryCapture154Snapshot1.NoUI then
                                                                            local localValue7 = capturedValue1.KeypickerListMode
                                                                            local localValue8 = factoryCapture154Snapshot1:GetState()
                                                                            if (localValue7 == 'Active' and factoryCapture154Snapshot1.Parent.Type == 'Toggle' and (not localValue8 or not factoryCapture154Snapshot1.Parent.Value)) then
                                                                                factoryCapture154Snapshot6.Visible = false
                                                                            elseif (localValue7 == 'Toggled' and factoryCapture154Snapshot1.Parent.Type == 'Toggle' and not factoryCapture154Snapshot1.Parent.Value) then
                                                                                factoryCapture154Snapshot6.Visible = false
                                                                            else
                                                                                localValue5(localValue8)
                                                                            end
                                                                        else
                                                                            factoryCapture154Snapshot6.Visible = false
                                                                        end
                                                                        local localValue9 = 0
                                                                        local localValue10 = 0
                                                                        for loopKey4, loopValue4 in next, capturedValue1.KeybindContainer:GetChildren()do
                                                                            if loopValue4:IsA('TextLabel') and loopValue4.Visible then
                                                                                localValue9 = localValue9 + 18
                                                                                if (loopValue4.TextBounds.X > localValue10) then
                                                                                    localValue10 = loopValue4.TextBounds.X
                                                                                end
                                                                            end
                                                                        end
                                                                        capturedValue1.KeybindFrame.Size = UDim2.new(0, math.max(localValue10 + 10, 210), 0, localValue9 + 23)
                                                                        capturedValue1.KeybindFrame.Visible = capturedValue1.KeypickerListVisible and (localValue9 ~= 0)
                                                                    end
                                                                    function factoryCapture154Snapshot1:OverrideState(argument2)
                                                                        if (self.Override == argument2) then
                                                                            return
                                                                        end
                                                                        self.Override = argument2
                                                                        factoryCapture154Snapshot1.Toggled = false
                                                                        factoryCapture154Snapshot1:Update()
                                                                    end
                                                                    local localValue11, localValue12 = capturedValue3.IsMouseButtonPressed, capturedValue3.IsKeyDown
                                                                    local localValue13, localValue14 = Enum.UserInputType.MouseButton1, Enum.UserInputType.MouseButton2
                                                                    local localValue15 = Enum.KeyCode
                                                                    function factoryCapture154Snapshot1:GetState()
                                                                        local localValue16 = factoryCapture154Snapshot1.Mode
                                                                        if localValue16 == 'Always' then
                                                                            return true
                                                                        end
                                                                        local localValue17 = factoryCapture154Snapshot1.Value
                                                                        if (localValue17 == '...') then
                                                                            return true
                                                                        end
                                                                        local localValue18 = nil
                                                                        if (localValue16 == 'Hold') then
                                                                            if (localValue17 == 'MB1' or localValue17 == 'MB2') then
                                                                                localValue18 = localValue17 == 'MB1' and localValue11(capturedValue3, localValue13) or localValue17 == 'MB2' and localValue11(capturedValue3, localValue14)
                                                                            else
                                                                                localValue18 = localValue12(capturedValue3, localValue15[localValue17])
                                                                            end
                                                                        else
                                                                            localValue18 = factoryCapture154Snapshot1.Toggled
                                                                        end
                                                                        if (localValue18 and self.Override) then
                                                                            factoryCapture154Snapshot1:OverrideState(false)
                                                                        end
                                                                        return localValue18 or self.Override
                                                                    end
                                                                    function factoryCapture154Snapshot1:SetValue(argument3)
                                                                        local localValue19, localValue20 = argument3[1], argument3[2]
                                                                        factoryCapture154Snapshot8.Text = localValue19
                                                                        factoryCapture154Snapshot1.Value, factoryCapture154Snapshot1.Mode = localValue19, localValue20
                                                                        for loopKey5, loopValue5 in localValue3 do
                                                                            loopValue5.TextColor3 = loopKey5 == factoryCapture154Snapshot1.Mode and capturedValue1.AccentColor or capturedValue1.FontColor
                                                                        end
                                                                        factoryCapture154Snapshot1:Update()
                                                                    end
                                                                    function factoryCapture154Snapshot1:OnClick(argument4)
                                                                        factoryCapture154Snapshot1.Clicked = argument4
                                                                    end
                                                                    function factoryCapture154Snapshot1:OnChanged(argument5)
                                                                        factoryCapture154Snapshot1.Changed = argument5
                                                                        argument5(factoryCapture154Snapshot1.Value)
                                                                    end
                                                                    if factoryCapture154Snapshot9.Addons then
                                                                        table.insert(factoryCapture154Snapshot9.Addons, factoryCapture154Snapshot1)
                                                                    end
                                                                    function factoryCapture154Snapshot1:DoClick()
                                                                        if (factoryCapture154Snapshot1.Override) then
                                                                            factoryCapture154Snapshot1.Override = false
                                                                            factoryCapture154Snapshot1.Toggled = false
                                                                        end
                                                                        if factoryCapture154Snapshot9.Type == 'Toggle' and factoryCapture154Snapshot1.SyncToggleState then
                                                                            factoryCapture154Snapshot9:SetValue(not factoryCapture154Snapshot9.Value)
                                                                        end
                                                                        capturedValue1:SafeCallback(factoryCapture154Snapshot1.Callback, factoryCapture154Snapshot1.Toggled)
                                                                        capturedValue1:SafeCallback(factoryCapture154Snapshot1.Clicked, factoryCapture154Snapshot1.Toggled)
                                                                    end
                                                                    function factoryCapture154Snapshot1:SetupConnection(argument6)
                                                                        table.insert(self.Connections, argument6)
                                                                        capturedValue1:GiveSignal(argument6)
                                                                    end
                                                                    function factoryCapture154Snapshot1:Remove()
                                                                        capturedValue4[factoryCapture154Snapshot7] = nil
                                                                        for loopKey6, loopValue6 in factoryCapture154Snapshot1.Connections do
                                                                            loopValue6:Disconnect()
                                                                        end
                                                                        table.clear(factoryCapture154Snapshot1)
                                                                        factoryCapture154Snapshot3:Destroy()
                                                                        factoryCapture154Snapshot6:Destroy()
                                                                    end
                                                                    function factoryCapture154Snapshot1:SetModePickerVisibility(argument7)
                                                                        factoryCapture154Snapshot10.Visible = argument7
                                                                    end
                                                                    function factoryCapture154Snapshot1:GetModePickerVisibility()
                                                                        return factoryCapture154Snapshot10.Visible
                                                                    end
                                                                    local localValue21 = false
                                                                    local localValue22 = {
                                                                        [Enum.KeyCode.Escape] = true,
                                                                        [Enum.KeyCode.Backspace] = true,
                                                                    }
                                                                    trackRuntimeConnection(factoryCapture154Snapshot3.InputBegan:Connect(function(argument8)
                                                                        if not localValue21 and argument8.UserInputType == Enum.UserInputType.MouseButton1 and not capturedValue1:MouseIsOverOpenedFrame() then
                                                                            localValue21 = true
                                                                            factoryCapture154Snapshot8.Text = ''
                                                                            local localValue23
                                                                            local localValue24 = ''
                                                                            task.spawn(function()
                                                                                while(not localValue23) do
                                                                                    if localValue24 == '...' then
                                                                                        localValue24 = ''
                                                                                    end
                                                                                    localValue24 = localValue24 .. '.'
                                                                                    factoryCapture154Snapshot8.Text = localValue24
                                                                                    wait(0.4)
                                                                                end
                                                                            end)
                                                                            wait(0.2)
                                                                            local localValue25
                                                                            localValue25 = trackRuntimeConnection(capturedValue3.InputBegan:Connect(function(argument9)
                                                                                local localValue26
                                                                                if argument9.UserInputType == Enum.UserInputType.Keyboard then
                                                                                    localValue26 = localValue22[argument9.KeyCode] and '...' or argument9.KeyCode.Name
                                                                                elseif argument9.UserInputType == Enum.UserInputType.MouseButton1 then
                                                                                    localValue26 = 'MB1'
                                                                                elseif argument9.UserInputType == Enum.UserInputType.MouseButton2 then
                                                                                    localValue26 = 'MB2'
                                                                                end
                                                                                localValue23 = true
                                                                                localValue21 = false
                                                                                factoryCapture154Snapshot8.Text = localValue26
                                                                                factoryCapture154Snapshot1.Value = localValue26
                                                                                capturedValue1:SafeCallback(factoryCapture154Snapshot1.ChangedCallback, argument9.KeyCode or argument9.UserInputType)
                                                                                capturedValue1:SafeCallback(factoryCapture154Snapshot1.Changed, argument9.KeyCode or argument9.UserInputType)
                                                                                capturedValue1:AttemptSave()
                                                                                localValue25:Disconnect()
                                                                            end))
                                                                        end
                                                                    end))
                                                                    factoryCapture154Snapshot1:SetupConnection(trackRuntimeConnection(capturedValue3.InputBegan:Connect(function(argument10, argument11)
                                                                        if (not localValue21 and not argument11) then
                                                                            if factoryCapture154Snapshot1.Mode == 'Toggle' then
                                                                                local localValue27 = factoryCapture154Snapshot1.Value
                                                                                if localValue27 == 'MB1' or localValue27 == 'MB2' then
                                                                                    if localValue27 == 'MB1' and argument10.UserInputType == Enum.UserInputType.MouseButton1 or localValue27 == 'MB2' and argument10.UserInputType == Enum.UserInputType.MouseButton2 then
                                                                                        factoryCapture154Snapshot1.Toggled = not factoryCapture154Snapshot1.Toggled
                                                                                        factoryCapture154Snapshot1:DoClick()
                                                                                    end
                                                                                elseif argument10.UserInputType == Enum.UserInputType.Keyboard then
                                                                                    if argument10.KeyCode.Name == localValue27 then
                                                                                        factoryCapture154Snapshot1.Toggled = not factoryCapture154Snapshot1.Toggled
                                                                                        factoryCapture154Snapshot1:DoClick()
                                                                                    end
                                                                                end
                                                                            end
                                                                            factoryCapture154Snapshot1:Update()
                                                                        end
                                                                    end)))
                                                                    factoryCapture154Snapshot1:SetupConnection(trackRuntimeConnection(capturedValue3.InputEnded:Connect(function(argument12)
                                                                        if (not localValue21) then
                                                                            factoryCapture154Snapshot1:Update()
                                                                        end
                                                                    end)))
                                                                    factoryCapture154Snapshot1:Update()
                                                                    capturedValue4[factoryCapture154Snapshot7] = factoryCapture154Snapshot1
                                                                end
                                                    end)(localSlot368_11)
                                                end)(localSlot368_4)
                                            end)(localSlot368_10)
                                        end)(localSlot368_2)
                                    end)(localSlot368_13)
                                end)(localSlot368_3)
                            end)(localSlot368_8)
                        end)(localSlot368_7)
                    end
                    localSlot368_14()
                    localSlot368_14 = localSlot368_1
                    return localSlot368_14
                end
            end)(sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_7, sharedSlot1_104.current, sharedSlot1_92.current, sharedSlot1_90.current)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_114.current.__index = sharedSlot1_116.current
        do
            sharedSlot1_117.current = (function(capturedValue905_1)
                return function(localSlot60_1, localSlot60_2, ...)
                    local localSlot60_4
                    localSlot60_4 = capturedValue905_1[localSlot60_2]
                    return localSlot60_4(...)
                end
            end)(sharedSlot1_116.current)
        end
        sharedSlot1_114.current.__namecall = sharedSlot1_117.current
        sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127 = { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }
        sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139 = { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }
        sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_116.current = {}
        sharedSlot1_117.current = "AddBlank"
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedCell1)
                return function(localSlot341_1, localSlot341_2, localSlot341_3)
                    local localSlot341_4, localSlot341_5, localSlot341_6, localSlot341_7, localSlot341_8, localSlot341_9, localSlot341_10, localSlot341_11, localSlot341_12, localSlot341_13, localSlot341_14
                    localSlot341_4 = localSlot341_1
                    localSlot341_5 = localSlot341_4.Container
                    localSlot341_6 = capturedValue1
                    localSlot341_7 = localSlot341_6
                    localSlot341_6 = localSlot341_6.Create
                    localSlot341_8 = capturedCell1.current
                    localSlot341_9 = {}
                    localSlot341_9.BackgroundTransparency = 1
                    localSlot341_10 = getfenv().UDim2
                    localSlot341_10 = localSlot341_10.new
                    localSlot341_11 = 1
                    localSlot341_12 = 0
                    localSlot341_13 = 0
                    localSlot341_14 = localSlot341_2
                    localSlot341_10 = localSlot341_10(localSlot341_11, localSlot341_12, localSlot341_13, localSlot341_14)
                    localSlot341_9.Size = localSlot341_10
                    localSlot341_10 = getfenv().typeof
                    localSlot341_11 = localSlot341_3
                    localSlot341_10 = localSlot341_10(localSlot341_11)
                    localSlot341_10 = localSlot341_10 ~= "boolean"
                    if not (not localSlot341_10) then
                      localSlot341_10 = true
                    end
                    if not (localSlot341_10) then
                      localSlot341_10 = localSlot341_3
                    end
                    localSlot341_9.Visible = localSlot341_10
                    localSlot341_9.ZIndex = 1
                    localSlot341_9.Parent = localSlot341_5
                    return localSlot341_6(localSlot341_7, localSlot341_8, localSlot341_9)
                end
            end)(sharedSlot1_110.current, sharedSlot1_6)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_117.current = "AddLabel"
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedValue2)
                return function(localSlot342_1, localSlot342_2, localSlot342_3)
                    local localSlot342_4, localSlot342_6, localSlot342_7, localSlot342_8, localSlot342_9, localSlot342_10, localSlot342_11, localSlot342_12, localSlot342_13, localSlot342_14, localSlot342_15, localSlot342_16, localSlot342_17, localSlot342_18
                    localSlot342_4 = {}
                    localSlot342_6 = localSlot342_1
                    localSlot342_7 = localSlot342_6.Container
                    localSlot342_8 = capturedValue1
                    localSlot342_9 = localSlot342_8
                    localSlot342_8 = localSlot342_8.CreateLabel
                    localSlot342_10 = {}
                    localSlot342_11 = getfenv().UDim2
                    localSlot342_11 = localSlot342_11.new
                    localSlot342_12 = 1
                    localSlot342_13 = -4
                    localSlot342_14 = 0
                    localSlot342_15 = 15
                    localSlot342_11 = localSlot342_11(localSlot342_12, localSlot342_13, localSlot342_14, localSlot342_15)
                    localSlot342_10.Size = localSlot342_11
                    localSlot342_10.TextSize = 14
                    localSlot342_10.Text = localSlot342_2
                    localSlot342_11 = localSlot342_3
                    if not (localSlot342_11) then
                      localSlot342_11 = false
                    end
                    localSlot342_10.TextWrapped = localSlot342_11
                    localSlot342_11 = getfenv().Enum
                    localSlot342_11 = localSlot342_11.TextXAlignment
                    localSlot342_11 = localSlot342_11.Left
                    localSlot342_10.TextXAlignment = localSlot342_11
                    localSlot342_10.ZIndex = 5
                    localSlot342_10.Parent = localSlot342_7
                    localSlot342_10.RichText = true
                    localSlot342_8 = localSlot342_8(localSlot342_9, localSlot342_10)
                    if not localSlot342_3 then
                      localSlot342_9 = capturedValue1
                      localSlot342_10 = localSlot342_9
                      localSlot342_9 = localSlot342_9.Create
                      localSlot342_11 = "UIListLayout"
                      localSlot342_12 = {}
                      localSlot342_13 = getfenv().UDim
                      localSlot342_13 = localSlot342_13.new
                      localSlot342_14 = 0
                      localSlot342_15 = 4
                      localSlot342_13 = localSlot342_13(localSlot342_14, localSlot342_15)
                      localSlot342_12.Padding = localSlot342_13
                      localSlot342_13 = getfenv().Enum
                      localSlot342_13 = localSlot342_13.FillDirection
                      localSlot342_13 = localSlot342_13.Horizontal
                      localSlot342_12.FillDirection = localSlot342_13
                      localSlot342_13 = getfenv().Enum
                      localSlot342_13 = localSlot342_13.HorizontalAlignment
                      localSlot342_13 = localSlot342_13.Right
                      localSlot342_12.HorizontalAlignment = localSlot342_13
                      localSlot342_13 = getfenv().Enum
                      localSlot342_13 = localSlot342_13.SortOrder
                      localSlot342_13 = localSlot342_13.LayoutOrder
                      localSlot342_12.SortOrder = localSlot342_13
                      localSlot342_12.Parent = localSlot342_8
                      localSlot342_9(localSlot342_10, localSlot342_11, localSlot342_12)
                    else
                      localSlot342_9 = getfenv().select
                      localSlot342_10 = 2
                      localSlot342_11 = capturedValue1
                      localSlot342_12 = localSlot342_11
                      localSlot342_11 = localSlot342_11.GetTextBounds
                      localSlot342_13 = localSlot342_2
                      localSlot342_14 = capturedValue1.Font
                      localSlot342_15 = 14
                      localSlot342_16 = getfenv().Vector2
                      localSlot342_16 = localSlot342_16.new
                      localSlot342_17 = localSlot342_8.AbsoluteSize
                      localSlot342_17 = localSlot342_17.X
                      localSlot342_18 = getfenv().math
                      localSlot342_18 = localSlot342_18.huge
                      localSlot342_9 = localSlot342_9(localSlot342_10, localSlot342_11(localSlot342_12, localSlot342_13, localSlot342_14, localSlot342_15, localSlot342_16(localSlot342_17, localSlot342_18)))
                      localSlot342_10 = getfenv().UDim2
                      localSlot342_10 = localSlot342_10.new
                      localSlot342_11 = 1
                      localSlot342_12 = -4
                      localSlot342_13 = 0
                      localSlot342_14 = localSlot342_9
                      localSlot342_10 = localSlot342_10(localSlot342_11, localSlot342_12, localSlot342_13, localSlot342_14)
                      localSlot342_8.Size = localSlot342_10
                    end
                    localSlot342_4.TextLabel = localSlot342_8
                    localSlot342_4.Container = localSlot342_7
                    do
                        localSlot342_9 = (function(factoryCapture87Snapshot1)
                            return (function(factoryCapture87Snapshot4)
                                return (function(factoryCapture87Snapshot5)
                                    return (function(factoryCapture87Snapshot6)
                                        return function()
                                                    function factoryCapture87Snapshot5:SetText(text)
                                                        factoryCapture87Snapshot4.Text = text
                                                        if factoryCapture87Snapshot6 then
                                                            local textHeight = select(2, capturedValue1:GetTextBounds(text, capturedValue1.Font, 14, Vector2.new(factoryCapture87Snapshot4.AbsoluteSize.X, math.huge)))
                                                            factoryCapture87Snapshot4.Size = UDim2.new(1, -4, 0, textHeight)
                                                        end
                                                        factoryCapture87Snapshot1:Resize()
                                                    end
                                                    local ownedObjects = {}
                                                    function factoryCapture87Snapshot5:Remove()
                                                        for _, object in ownedObjects do
                                                            object:Destroy()
                                                        end
                                                        factoryCapture87Snapshot4:Destroy()
                                                        table.clear(factoryCapture87Snapshot5)
                                                        factoryCapture87Snapshot1:Resize()
                                                    end
                                                    if (not factoryCapture87Snapshot6) then
                                                        setmetatable(factoryCapture87Snapshot5, capturedValue2)
                                                    end
                                                    table.insert(ownedObjects, factoryCapture87Snapshot1:AddBlank(5))
                                                    factoryCapture87Snapshot1:Resize()
                                                end
                                    end)(localSlot342_3)
                                end)(localSlot342_4)
                            end)(localSlot342_8)
                        end)(localSlot342_6)
                    end
                    localSlot342_9()
                    localSlot342_9 = localSlot342_4
                    return localSlot342_9
                end
            end)(sharedSlot1_110.current, sharedSlot1_114.current)
        end
        sharedSlot1_116.current[sharedSlot1_117.current] = sharedSlot1_118.current
        sharedSlot1_117.current = "AddButton"
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedCell1, capturedCell2, capturedCell3)
                return function(localSlot243_1, ...)
                    local localSlot243_3, localSlot243_4, localSlot243_5, localSlot243_6, localSlot243_7, localSlot243_8, localSlot243_9, localSlot243_10
                    localSlot243_3 = getfenv().typeof
                    localSlot243_4 = getfenv().select
                    localSlot243_5 = 1
                    localSlot243_3 = localSlot243_3(localSlot243_4(localSlot243_5, ...))
                    localSlot243_3 = localSlot243_3 == "table"
                    if not (not localSlot243_3) then
                      localSlot243_3 = getfenv().select
                      localSlot243_4 = 1
                      localSlot243_3 = localSlot243_3(localSlot243_4, ...)
                    end
                    if not (localSlot243_3) then
                      localSlot243_3 = {}
                      localSlot243_4 = getfenv().select
                      localSlot243_5 = 1
                      localSlot243_4 = localSlot243_4(localSlot243_5, ...)
                      localSlot243_3.Text = localSlot243_4
                      localSlot243_4 = getfenv().select
                      localSlot243_5 = 2
                      localSlot243_4 = localSlot243_4(localSlot243_5, ...)
                      localSlot243_3.Func = localSlot243_4
                    end
                    localSlot243_4 = getfenv().assert
                    localSlot243_5 = getfenv().typeof
                    localSlot243_6 = localSlot243_3.Func
                    localSlot243_5 = localSlot243_5(localSlot243_6)
                    localSlot243_5 = localSlot243_5 == "function"
                    localSlot243_6 = "AddButton: `Func` callback is missing."
                    localSlot243_4(localSlot243_5, localSlot243_6)
                    localSlot243_4 = localSlot243_1
                    localSlot243_5 = localSlot243_4.Container
                    do
                        localSlot243_6 = function(localSlot608_1)
                            local localSlot608_2, localSlot608_3, localSlot608_4, localSlot608_5, localSlot608_6, localSlot608_7, localSlot608_8, localSlot608_9, localSlot608_10, localSlot608_11, localSlot608_12, localSlot608_13, localSlot608_14, localSlot608_15, localSlot608_16, localSlot608_17
                            localSlot608_2 = capturedValue1
                            localSlot608_3 = localSlot608_2
                            localSlot608_2 = localSlot608_2.Create
                            localSlot608_4 = capturedCell1.current
                            localSlot608_5 = {}
                            localSlot608_6 = getfenv().Color3
                            localSlot608_6 = localSlot608_6.new
                            localSlot608_7 = 0
                            localSlot608_8 = 0
                            localSlot608_9 = 0
                            localSlot608_6 = localSlot608_6(localSlot608_7, localSlot608_8, localSlot608_9)
                            localSlot608_5.BackgroundColor3 = localSlot608_6
                            localSlot608_6 = getfenv().Color3
                            localSlot608_6 = localSlot608_6.new
                            localSlot608_7 = 0
                            localSlot608_8 = 0
                            localSlot608_9 = 0
                            localSlot608_6 = localSlot608_6(localSlot608_7, localSlot608_8, localSlot608_9)
                            localSlot608_5.BorderColor3 = localSlot608_6
                            localSlot608_6 = getfenv().UDim2
                            localSlot608_6 = localSlot608_6.new
                            localSlot608_7 = 1
                            localSlot608_8 = -4
                            localSlot608_9 = 0
                            localSlot608_10 = 20
                            localSlot608_6 = localSlot608_6(localSlot608_7, localSlot608_8, localSlot608_9, localSlot608_10)
                            localSlot608_5.Size = localSlot608_6
                            localSlot608_5.ZIndex = 5
                            localSlot608_2 = localSlot608_2(localSlot608_3, localSlot608_4, localSlot608_5)
                            localSlot608_3 = capturedValue1
                            localSlot608_4 = localSlot608_3
                            localSlot608_3 = localSlot608_3.Create
                            localSlot608_5 = capturedCell1.current
                            localSlot608_6 = {}
                            localSlot608_7 = capturedValue1.MainColor
                            localSlot608_6.BackgroundColor3 = localSlot608_7
                            localSlot608_7 = capturedValue1.OutlineColor
                            localSlot608_6.BorderColor3 = localSlot608_7
                            localSlot608_7 = getfenv().Enum
                            localSlot608_7 = localSlot608_7.BorderMode
                            localSlot608_7 = localSlot608_7.Inset
                            localSlot608_6.BorderMode = localSlot608_7
                            localSlot608_7 = getfenv().UDim2
                            localSlot608_7 = localSlot608_7.new
                            localSlot608_8 = 1
                            localSlot608_9 = 0
                            localSlot608_10 = 1
                            localSlot608_11 = 0
                            localSlot608_7 = localSlot608_7(localSlot608_8, localSlot608_9, localSlot608_10, localSlot608_11)
                            localSlot608_6.Size = localSlot608_7
                            localSlot608_6.ZIndex = 6
                            localSlot608_6.Parent = localSlot608_2
                            localSlot608_3 = localSlot608_3(localSlot608_4, localSlot608_5, localSlot608_6)
                            localSlot608_4 = capturedValue1
                            localSlot608_5 = localSlot608_4
                            localSlot608_4 = localSlot608_4.CreateLabel
                            localSlot608_6 = {}
                            localSlot608_7 = getfenv().UDim2
                            localSlot608_7 = localSlot608_7.new
                            localSlot608_8 = 1
                            localSlot608_9 = 0
                            localSlot608_10 = 1
                            localSlot608_11 = -1
                            localSlot608_7 = localSlot608_7(localSlot608_8, localSlot608_9, localSlot608_10, localSlot608_11)
                            localSlot608_6.Size = localSlot608_7
                            localSlot608_6.TextSize = 14
                            localSlot608_7 = localSlot608_1.Text
                            localSlot608_6.Text = localSlot608_7
                            localSlot608_6.ZIndex = 6
                            localSlot608_6.Parent = localSlot608_3
                            localSlot608_4 = localSlot608_4(localSlot608_5, localSlot608_6)
                            localSlot608_5 = capturedValue1
                            localSlot608_6 = localSlot608_5
                            localSlot608_5 = localSlot608_5.Create
                            localSlot608_7 = "UIGradient"
                            localSlot608_8 = {}
                            localSlot608_9 = getfenv().ColorSequence
                            localSlot608_9 = localSlot608_9.new
                            localSlot608_10 = table.create(1)
                            localSlot608_11 = getfenv().ColorSequenceKeypoint
                            localSlot608_11 = localSlot608_11.new
                            localSlot608_12 = 0
                            localSlot608_13 = getfenv().Color3
                            localSlot608_13 = localSlot608_13.new
                            localSlot608_14 = 1
                            localSlot608_15 = 1
                            localSlot608_16 = 1
                            localSlot608_11 = localSlot608_11(localSlot608_12, localSlot608_13(localSlot608_14, localSlot608_15, localSlot608_16))
                            localSlot608_12 = getfenv().ColorSequenceKeypoint
                            localSlot608_12 = localSlot608_12.new
                            localSlot608_13 = 1
                            localSlot608_14 = getfenv().Color3
                            localSlot608_14 = localSlot608_14.fromRGB
                            localSlot608_15 = 212
                            localSlot608_16 = 212
                            localSlot608_17 = 212
                            local controlFlow608_openListValues73 = table.pack(localSlot608_11, localSlot608_12(localSlot608_13, localSlot608_14(localSlot608_15, localSlot608_16, localSlot608_17)))
                            for controlFlow608_openListIndex73 = 1, controlFlow608_openListValues73.n do
                              localSlot608_10[1 + controlFlow608_openListIndex73 - 1] = controlFlow608_openListValues73[controlFlow608_openListIndex73]
                            end
                            localSlot608_9 = localSlot608_9(localSlot608_10)
                            localSlot608_8.Color = localSlot608_9
                            localSlot608_8.Rotation = 90
                            localSlot608_8.Parent = localSlot608_3
                            localSlot608_5(localSlot608_6, localSlot608_7, localSlot608_8)
                            localSlot608_5 = capturedValue1
                            localSlot608_6 = localSlot608_5
                            localSlot608_5 = localSlot608_5.AddToRegistry
                            localSlot608_7 = localSlot608_2
                            localSlot608_8 = {}
                            localSlot608_8.BorderColor3 = "Black"
                            localSlot608_5(localSlot608_6, localSlot608_7, localSlot608_8)
                            localSlot608_5 = capturedValue1
                            localSlot608_6 = localSlot608_5
                            localSlot608_5 = localSlot608_5.AddToRegistry
                            localSlot608_7 = localSlot608_3
                            localSlot608_8 = {}
                            localSlot608_8.BackgroundColor3 = "MainColor"
                            localSlot608_9 = capturedCell2.current
                            localSlot608_8.BorderColor3 = localSlot608_9
                            localSlot608_5(localSlot608_6, localSlot608_7, localSlot608_8)
                            localSlot608_5 = capturedValue1
                            localSlot608_6 = localSlot608_5
                            localSlot608_5 = localSlot608_5.OnHighlight
                            localSlot608_7 = localSlot608_2
                            localSlot608_8 = localSlot608_2
                            localSlot608_9 = {}
                            localSlot608_10 = capturedCell2.current
                            localSlot608_9.BorderColor3 = localSlot608_10
                            localSlot608_10 = {}
                            localSlot608_10.BorderColor3 = "Black"
                            localSlot608_5(localSlot608_6, localSlot608_7, localSlot608_8, localSlot608_9, localSlot608_10)
                            localSlot608_5 = localSlot608_2
                            localSlot608_6 = localSlot608_3
                            localSlot608_7 = localSlot608_4
                            return localSlot608_5, localSlot608_6, localSlot608_7
                        end
                    end
                    do
                        localSlot243_7 = function(localSlot610_1)
                            local localSlot610_2, localSlot610_3, localSlot610_4, localSlot610_5, localSlot610_6
                            do
                                localSlot610_2 = function(localSlot833_1, localSlot833_2, localSlot833_3)
                                    local localSlot833_4, localSlot833_5, localSlot833_6, localSlot833_7, localSlot833_8
                                    localSlot833_4 = getfenv().Instance
                                    localSlot833_4 = localSlot833_4.new
                                    localSlot833_5 = capturedCell3.current
                                    localSlot833_4 = localSlot833_4(localSlot833_5)
                                    localSlot833_6 = localSlot833_1
                                    localSlot833_5 = localSlot833_1.Once
                                    do
                                        localSlot833_7 = (function(capturedValue36_1)
                                            return (function(capturedValue36_2)
                                                return function(...)
                                                    local localSlot906_2, localSlot906_3, localSlot906_4
                                                    localSlot906_2 = getfenv().typeof
                                                    localSlot906_3 = capturedValue36_1
                                                    localSlot906_2 = localSlot906_2(localSlot906_3)
                                                    if localSlot906_2 ~= "function" then
                                                      localSlot906_2 = capturedValue36_2
                                                      localSlot906_3 = localSlot906_2
                                                      localSlot906_2 = localSlot906_2.Fire
                                                      localSlot906_4 = false
                                                      localSlot906_2(localSlot906_3, localSlot906_4)
                                                    else
                                                      localSlot906_3 = capturedValue36_1
                                                      localSlot906_3 = localSlot906_3(...)
                                                      if not localSlot906_3 then
                                                        localSlot906_2 = capturedValue36_2
                                                        localSlot906_3 = localSlot906_2
                                                        localSlot906_2 = localSlot906_2.Fire
                                                        localSlot906_4 = false
                                                        localSlot906_2(localSlot906_3, localSlot906_4)
                                                      else
                                                        localSlot906_2 = capturedValue36_2
                                                        localSlot906_3 = localSlot906_2
                                                        localSlot906_2 = localSlot906_2.Fire
                                                        localSlot906_4 = true
                                                        localSlot906_2(localSlot906_3, localSlot906_4)
                                                      end
                                                    end
                                                    return
                                                end
                                            end)(localSlot833_4)
                                        end)(localSlot833_3)
                                    end
                                    localSlot833_5 = localSlot833_5(localSlot833_6, localSlot833_7)
                                    localSlot833_6 = getfenv().task
                                    localSlot833_6 = localSlot833_6.delay
                                    localSlot833_7 = localSlot833_2
                                    do
                                        localSlot833_8 = (function(capturedValue12_1)
                                            return (function(capturedValue12_2)
                                                return function(...)
                                                    local localSlot905_1, localSlot905_2, localSlot905_3
                                                    localSlot905_1 = capturedValue12_1
                                                    localSlot905_2 = localSlot905_1
                                                    localSlot905_1 = localSlot905_1.disconnect
                                                    localSlot905_1(localSlot905_2)
                                                    localSlot905_1 = capturedValue12_2
                                                    localSlot905_2 = localSlot905_1
                                                    localSlot905_1 = localSlot905_1.Fire
                                                    localSlot905_3 = false
                                                    localSlot905_1(localSlot905_2, localSlot905_3)
                                                    return
                                                end
                                            end)(localSlot833_4)
                                        end)(localSlot833_5)
                                    end
                                    localSlot833_6(localSlot833_7, localSlot833_8)
                                    localSlot833_6 = localSlot833_4.Event
                                    localSlot833_7 = localSlot833_6
                                    localSlot833_6 = localSlot833_6.Wait
                                    return localSlot833_6(localSlot833_7)
                                end
                            end
                            do
                                localSlot610_3 = function(localSlot834_1)
                                    local localSlot834_2, localSlot834_3, localSlot834_4
                                    localSlot834_2 = capturedValue1
                                    localSlot834_3 = localSlot834_2
                                    localSlot834_2 = localSlot834_2.MouseIsOverOpenedFrame
                                    localSlot834_4 = localSlot834_1
                                    localSlot834_2 = localSlot834_2(localSlot834_3, localSlot834_4)
                                    if not localSlot834_2 then
                                      localSlot834_2 = localSlot834_1.UserInputType
                                      localSlot834_3 = getfenv().Enum
                                      localSlot834_3 = localSlot834_3.UserInputType
                                      localSlot834_3 = localSlot834_3.MouseButton1
                                      if localSlot834_2 ~= localSlot834_3 then
                                        localSlot834_2 = localSlot834_1.UserInputType
                                        localSlot834_3 = getfenv().Enum
                                        localSlot834_3 = localSlot834_3.UserInputType
                                        localSlot834_3 = localSlot834_3.Touch
                                        if localSlot834_2 ~= localSlot834_3 then
                                          localSlot834_2 = false
                                          return localSlot834_2
                                        else
                                          localSlot834_2 = true
                                          return localSlot834_2
                                        end
                                      else
                                        localSlot834_2 = true
                                        return localSlot834_2
                                      end
                                    else
                                      localSlot834_2 = false
                                      return localSlot834_2
                                    end
                                end
                            end
                            localSlot610_4 = localSlot610_1.Outer
                            localSlot610_4 = localSlot610_4.InputBegan
                            localSlot610_5 = localSlot610_4
                            localSlot610_4 = trackRuntimeConnectMethod(localSlot610_4)
                            do
                                localSlot610_6 = (function(capturedValue8_1)
                                    return (function(capturedValue8_2)
                                        return (function(capturedValue8_4)
                                            return function(localSlot835_1)
                                                local localSlot835_2, localSlot835_3, localSlot835_4, localSlot835_5, localSlot835_6, localSlot835_7
                                                localSlot835_2 = capturedValue8_1
                                                localSlot835_3 = localSlot835_1
                                                localSlot835_2 = localSlot835_2(localSlot835_3)
                                                if localSlot835_2 then
                                                  localSlot835_2 = capturedValue8_2.Locked
                                                  if not localSlot835_2 then
                                                    localSlot835_2 = capturedValue8_2.DoubleClick
                                                    if not localSlot835_2 then
                                                      localSlot835_2 = capturedValue1
                                                      localSlot835_3 = localSlot835_2
                                                      localSlot835_2 = localSlot835_2.SafeCallback
                                                      localSlot835_4 = capturedValue8_2.Func
                                                      localSlot835_2(localSlot835_3, localSlot835_4)
                                                      return
                                                    else
                                                      localSlot835_2 = capturedValue1
                                                      localSlot835_3 = localSlot835_2
                                                      localSlot835_2 = localSlot835_2.RemoveFromRegistry
                                                      localSlot835_4 = capturedValue8_2.Label
                                                      localSlot835_2(localSlot835_3, localSlot835_4)
                                                      localSlot835_2 = capturedValue1
                                                      localSlot835_3 = localSlot835_2
                                                      localSlot835_2 = localSlot835_2.AddToRegistry
                                                      localSlot835_4 = capturedValue8_2.Label
                                                      localSlot835_5 = {}
                                                      localSlot835_5.TextColor3 = "RiskColor"
                                                      localSlot835_2(localSlot835_3, localSlot835_4, localSlot835_5)
                                                      localSlot835_2 = capturedValue8_2.Label
                                                      localSlot835_3 = capturedValue1.RiskColor
                                                      localSlot835_2.TextColor3 = localSlot835_3
                                                      localSlot835_2 = capturedValue8_2.Label
                                                      localSlot835_2.Text = "Are you sure?"
                                                      capturedValue8_2.Locked = true
                                                      localSlot835_2 = capturedValue8_4
                                                      localSlot835_3 = capturedValue8_2.Outer
                                                      localSlot835_3 = localSlot835_3.InputBegan
                                                      localSlot835_4 = 1
                                                      localSlot835_5 = capturedValue8_1
                                                      localSlot835_2 = localSlot835_2(localSlot835_3, localSlot835_4, localSlot835_5)
                                                      localSlot835_3 = capturedValue1
                                                      localSlot835_4 = localSlot835_3
                                                      localSlot835_3 = localSlot835_3.RemoveFromRegistry
                                                      localSlot835_5 = capturedValue8_2.Label
                                                      localSlot835_3(localSlot835_4, localSlot835_5)
                                                      localSlot835_3 = capturedValue1
                                                      localSlot835_4 = localSlot835_3
                                                      localSlot835_3 = localSlot835_3.AddToRegistry
                                                      localSlot835_5 = capturedValue8_2.Label
                                                      localSlot835_6 = {}
                                                      localSlot835_6.TextColor3 = "FontColor"
                                                      localSlot835_3(localSlot835_4, localSlot835_5, localSlot835_6)
                                                      localSlot835_3 = capturedValue8_2.Label
                                                      localSlot835_4 = capturedValue1.FontColor
                                                      localSlot835_3.TextColor3 = localSlot835_4
                                                      localSlot835_3 = capturedValue8_2.Label
                                                      localSlot835_4 = capturedValue8_2.Text
                                                      localSlot835_3.Text = localSlot835_4
                                                      localSlot835_3 = getfenv().task
                                                      localSlot835_3 = localSlot835_3.defer
                                                      localSlot835_4 = getfenv().rawset
                                                      localSlot835_5 = capturedValue8_2
                                                      localSlot835_6 = "Locked"
                                                      localSlot835_7 = false
                                                      localSlot835_3(localSlot835_4, localSlot835_5, localSlot835_6, localSlot835_7)
                                                      if not (not localSlot835_2) then
                                                        localSlot835_3 = capturedValue1
                                                        localSlot835_4 = localSlot835_3
                                                        localSlot835_3 = localSlot835_3.SafeCallback
                                                        localSlot835_5 = capturedValue8_2.Func
                                                        localSlot835_3(localSlot835_4, localSlot835_5)
                                                      end
                                                      return
                                                    end
                                                  else
                                                    return
                                                  end
                                                else
                                                  return
                                                end
                                            end
                                        end)(localSlot610_2)
                                    end)(localSlot610_1)
                                end)(localSlot610_3)
                            end
                            localSlot610_4(localSlot610_5, localSlot610_6)
                            return
                        end
                    end
                    localSlot243_8 = localSlot243_6
                    localSlot243_9 = localSlot243_3
                    localSlot243_8, localSlot243_9, localSlot243_10 = localSlot243_8(localSlot243_9)
                    localSlot243_3.Outer = localSlot243_8
                    localSlot243_3.Inner = localSlot243_9
                    localSlot243_3.Label = localSlot243_10
                    localSlot243_8 = localSlot243_3.Outer
                    localSlot243_8.Parent = localSlot243_5
                    localSlot243_8 = localSlot243_7
                    localSlot243_9 = localSlot243_3
                    localSlot243_8(localSlot243_9)
                    localSlot243_8 = "AddTooltip"
                    do
                        localSlot243_9 = function(localSlot609_1, localSlot609_2)
                            local localSlot609_3, localSlot609_4, localSlot609_5, localSlot609_6
                            localSlot609_3 = getfenv().typeof
                            localSlot609_4 = localSlot609_2
                            localSlot609_3 = localSlot609_3(localSlot609_4)
                            if not (localSlot609_3 ~= "string") then
                              localSlot609_3 = capturedValue1
                              localSlot609_4 = localSlot609_3
                              localSlot609_3 = localSlot609_3.AddToolTip
                              localSlot609_5 = localSlot609_2
                              localSlot609_6 = localSlot609_1.Outer
                              localSlot609_3(localSlot609_4, localSlot609_5, localSlot609_6)
                            end
                            localSlot609_3 = localSlot609_1
                            return localSlot609_3
                        end
                    end
                    localSlot243_3[localSlot243_8] = localSlot243_9
                    do
                        localSlot243_8 = (function(factoryCapture33Snapshot1)
                            return (function(factoryCapture33Snapshot2)
                                return (function(factoryCapture33Snapshot3)
                                    return (function(factoryCapture33Snapshot4)
                                        return function()
                                                    function factoryCapture33Snapshot2:AddButton(...)
                                                        local childButton = typeof(select(1, ...)) == 'table' and select(1, ...) or {
                                                            Text = select(1, ...),
                                                            Func = select(2, ...),
                                                        }
                                                        assert(typeof(childButton.Func) == 'function', 'AddButton: `Func` callback is missing.')
                                                        self.Outer.Size = UDim2.new(0.5, -2, 0, 20)
                                                        childButton.Outer, childButton.Inner, childButton.Label = factoryCapture33Snapshot4(childButton)
                                                        childButton.Outer.Position = UDim2.new(1, 3, 0, 0)
                                                        childButton.Outer.Size = UDim2.new(1, -3, 1, 0)
                                                        childButton.Outer.Parent = self.Outer
                                                        function childButton:AddTooltip(text)
                                                            if typeof(text) == 'string' then
                                                                capturedValue1:AddToolTip(text, self.Outer)
                                                            end
                                                            return childButton
                                                        end
                                                        if typeof(childButton.Tooltip) == 'string' then
                                                            childButton:AddTooltip(childButton.Tooltip)
                                                        end
                                                        factoryCapture33Snapshot1(childButton)
                                                        return childButton
                                                    end
                                                    local ownedObjects = {}
                                                    function factoryCapture33Snapshot2:Remove()
                                                        for _, object in ownedObjects do
                                                            object:Destroy()
                                                        end
                                                        factoryCapture33Snapshot2.Outer:Destroy()
                                                        table.clear(factoryCapture33Snapshot2)
                                                        factoryCapture33Snapshot3:Resize()
                                                    end
                                                    if typeof(factoryCapture33Snapshot2.Tooltip) == 'string' then
                                                        factoryCapture33Snapshot2:AddTooltip(factoryCapture33Snapshot2.Tooltip)
                                                    end
                                                    table.insert(ownedObjects, factoryCapture33Snapshot3:AddBlank(5))
                                                    factoryCapture33Snapshot3:Resize()
                                                end
                                    end)(localSlot243_6)
                                end)(localSlot243_4)
                            end)(localSlot243_3)
                        end)(localSlot243_7)
                    end
                    localSlot243_8()
                    localSlot243_8 = localSlot243_3
                    return localSlot243_8
                end