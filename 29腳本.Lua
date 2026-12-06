                                                end
                                                if windowVisible and capturedValue1.BlockInput then
                                                    capturedValue4:BindAction('Freeze', function()
                                                        return Enum.ContextActionResult.Sink
                                                    end, false, table.unpack(Enum.PlayerActions:GetEnumItems()))
                                                else
                                                    capturedValue4:UnbindAction('Freeze')
                                                end
                                                capturedValue6.Enabled = windowVisible
                                                capturedValue9.Enabled = windowVisible
                                                capturedValue8.Enabled = windowVisible
                                                factoryCapture1303Snapshot10.Visible = windowVisible
                                            end
                                            capturedValue1:GiveSignal(trackRuntimeConnection(capturedValue7.InputBegan:Connect(function(input, gameProcessed)
                                                if typeof(capturedValue1.ToggleKeybind) == 'table' and capturedValue1.ToggleKeybind.Type == 'KeyPicker' then
                                                    if input.UserInputType == Enum.UserInputType.Keyboard and input.KeyCode.Name == capturedValue1.ToggleKeybind.Value then
                                                        task.spawn(capturedValue1.Toggle)
                                                    end
                                                elseif input.KeyCode == Enum.KeyCode.RightControl or (input.KeyCode == Enum.KeyCode.Insert and (not gameProcessed)) then
                                                    task.spawn(capturedValue1.Toggle)
                                                end
                                            end)))
                                        end
                            end)(localSlot216_6)
                        end)(localSlot216_17)
                    end
                    localSlot216_18()
                    localSlot216_18 = capturedValue1.IsMobile
                    if not (not localSlot216_18) then
                      localSlot216_18 = capturedValue1
                      localSlot216_19 = localSlot216_18
                      localSlot216_18 = localSlot216_18.Create
                      localSlot216_20 = capturedCell2.current
                      localSlot216_21 = {}
                      localSlot216_22 = getfenv().Color3
                      localSlot216_22 = localSlot216_22.new
                      localSlot216_23 = 0
                      localSlot216_24 = 0
                      localSlot216_25 = 0
                      localSlot216_22 = localSlot216_22(localSlot216_23, localSlot216_24, localSlot216_25)
                      localSlot216_21.BorderColor3 = localSlot216_22
                      localSlot216_22 = getfenv().UDim2
                      localSlot216_22 = localSlot216_22.new
                      localSlot216_23 = 0.008
                      localSlot216_24 = 0
                      localSlot216_25 = 0.018
                      localSlot216_26 = 0
                      localSlot216_22 = localSlot216_22(localSlot216_23, localSlot216_24, localSlot216_25, localSlot216_26)
                      localSlot216_21.Position = localSlot216_22
                      localSlot216_22 = getfenv().UDim2
                      localSlot216_22 = localSlot216_22.new
                      localSlot216_23 = 0
                      localSlot216_24 = 77
                      localSlot216_25 = 0
                      localSlot216_26 = 30
                      localSlot216_22 = localSlot216_22(localSlot216_23, localSlot216_24, localSlot216_25, localSlot216_26)
                      localSlot216_21.Size = localSlot216_22
                      localSlot216_21.ZIndex = 200
                      localSlot216_21.Visible = true
                      localSlot216_22 = capturedValue2
                      localSlot216_21.Parent = localSlot216_22
                      localSlot216_18 = localSlot216_18(localSlot216_19, localSlot216_20, localSlot216_21)
                      localSlot216_19 = capturedValue1
                      localSlot216_20 = localSlot216_19
                      localSlot216_19 = localSlot216_19.Create
                      localSlot216_21 = capturedCell2.current
                      localSlot216_22 = {}
                      localSlot216_23 = capturedValue1.MainColor
                      localSlot216_22.BackgroundColor3 = localSlot216_23
                      localSlot216_23 = capturedValue1.AccentColor
                      localSlot216_22.BorderColor3 = localSlot216_23
                      localSlot216_23 = getfenv().Enum
                      localSlot216_23 = localSlot216_23.BorderMode
                      localSlot216_23 = localSlot216_23.Inset
                      localSlot216_22.BorderMode = localSlot216_23
                      localSlot216_23 = getfenv().UDim2
                      localSlot216_23 = localSlot216_23.new
                      localSlot216_24 = 1
                      localSlot216_25 = 0
                      localSlot216_26 = 1
                      localSlot216_27 = 0
                      localSlot216_23 = localSlot216_23(localSlot216_24, localSlot216_25, localSlot216_26, localSlot216_27)
                      localSlot216_22.Size = localSlot216_23
                      localSlot216_22.ZIndex = 201
                      localSlot216_22.Parent = localSlot216_18
                      localSlot216_19 = localSlot216_19(localSlot216_20, localSlot216_21, localSlot216_22)
                      localSlot216_20 = capturedValue1
                      localSlot216_21 = localSlot216_20
                      localSlot216_20 = localSlot216_20.AddToRegistry
                      localSlot216_22 = localSlot216_19
                      localSlot216_23 = {}
                      localSlot216_23.BorderColor3 = "AccentColor"
                      localSlot216_20(localSlot216_21, localSlot216_22, localSlot216_23)
                      localSlot216_20 = capturedValue1
                      localSlot216_21 = localSlot216_20
                      localSlot216_20 = localSlot216_20.Create
                      localSlot216_22 = capturedCell2.current
                      localSlot216_23 = {}
                      localSlot216_24 = getfenv().Color3
                      localSlot216_24 = localSlot216_24.new
                      localSlot216_25 = 1
                      localSlot216_26 = 1
                      localSlot216_27 = 1
                      localSlot216_24 = localSlot216_24(localSlot216_25, localSlot216_26, localSlot216_27)
                      localSlot216_23.BackgroundColor3 = localSlot216_24
                      localSlot216_23.BorderSizePixel = 0
                      localSlot216_24 = getfenv().UDim2
                      localSlot216_24 = localSlot216_24.new
                      localSlot216_25 = 0
                      localSlot216_26 = 1
                      localSlot216_27 = 0
                      localSlot216_28 = 1
                      localSlot216_24 = localSlot216_24(localSlot216_25, localSlot216_26, localSlot216_27, localSlot216_28)
                      localSlot216_23.Position = localSlot216_24
                      localSlot216_24 = getfenv().UDim2
                      localSlot216_24 = localSlot216_24.new
                      localSlot216_25 = 1
                      localSlot216_26 = -2
                      localSlot216_27 = 1
                      localSlot216_28 = -2
                      localSlot216_24 = localSlot216_24(localSlot216_25, localSlot216_26, localSlot216_27, localSlot216_28)
                      localSlot216_23.Size = localSlot216_24
                      localSlot216_23.ZIndex = 202
                      localSlot216_23.Parent = localSlot216_19
                      localSlot216_20 = localSlot216_20(localSlot216_21, localSlot216_22, localSlot216_23)
                      localSlot216_21 = capturedValue1
                      localSlot216_22 = localSlot216_21
                      localSlot216_21 = localSlot216_21.Create
                      localSlot216_23 = "UIGradient"
                      localSlot216_24 = {}
                      localSlot216_25 = getfenv().ColorSequence
                      localSlot216_25 = localSlot216_25.new
                      localSlot216_26 = table.create(1)
                      localSlot216_27 = getfenv().ColorSequenceKeypoint
                      localSlot216_27 = localSlot216_27.new
                      localSlot216_28 = 0
                      localSlot216_29 = capturedValue1
                      localSlot216_30 = localSlot216_29
                      localSlot216_29 = localSlot216_29.GetDarkerColor
                      localSlot216_31 = capturedValue1.MainColor
                      localSlot216_27 = localSlot216_27(localSlot216_28, localSlot216_29(localSlot216_30, localSlot216_31))
                      localSlot216_28 = getfenv().ColorSequenceKeypoint
                      localSlot216_28 = localSlot216_28.new
                      localSlot216_29 = 1
                      localSlot216_30 = capturedValue1.MainColor
                      local controlFlow216_openListValues806 = table.pack(localSlot216_27, localSlot216_28(localSlot216_29, localSlot216_30))
                      for controlFlow216_openListIndex806 = 1, controlFlow216_openListValues806.n do
                        localSlot216_26[1 + controlFlow216_openListIndex806 - 1] = controlFlow216_openListValues806[controlFlow216_openListIndex806]
                      end
                      localSlot216_25 = localSlot216_25(localSlot216_26)
                      localSlot216_24.Color = localSlot216_25
                      localSlot216_24.Rotation = -90
                      localSlot216_24.Parent = localSlot216_20
                      localSlot216_21 = localSlot216_21(localSlot216_22, localSlot216_23, localSlot216_24)
                      localSlot216_22 = capturedValue1
                      localSlot216_23 = localSlot216_22
                      localSlot216_22 = localSlot216_22.AddToRegistry
                      localSlot216_24 = localSlot216_21
                      localSlot216_25 = {}
                      do
                          localSlot216_26 = function(...)
                              local localSlot545_1, localSlot545_2, localSlot545_3, localSlot545_4, localSlot545_5, localSlot545_6, localSlot545_7
                              localSlot545_1 = getfenv().ColorSequence
                              localSlot545_1 = localSlot545_1.new
                              localSlot545_2 = table.create(1)
                              localSlot545_3 = getfenv().ColorSequenceKeypoint
                              localSlot545_3 = localSlot545_3.new
                              localSlot545_4 = 0
                              localSlot545_5 = capturedValue1
                              localSlot545_6 = localSlot545_5
                              localSlot545_5 = localSlot545_5.GetDarkerColor
                              localSlot545_7 = capturedValue1.MainColor
                              localSlot545_3 = localSlot545_3(localSlot545_4, localSlot545_5(localSlot545_6, localSlot545_7))
                              localSlot545_4 = getfenv().ColorSequenceKeypoint
                              localSlot545_4 = localSlot545_4.new
                              localSlot545_5 = 1
                              localSlot545_6 = capturedValue1.MainColor
                              local controlFlow545_openListValues40 = table.pack(localSlot545_3, localSlot545_4(localSlot545_5, localSlot545_6))
                              for controlFlow545_openListIndex40 = 1, controlFlow545_openListValues40.n do
                                localSlot545_2[1 + controlFlow545_openListIndex40 - 1] = controlFlow545_openListValues40[controlFlow545_openListIndex40]
                              end
                              return localSlot545_1(localSlot545_2)
                          end
                      end
                      localSlot216_25.Color = localSlot216_26
                      localSlot216_22(localSlot216_23, localSlot216_24, localSlot216_25)
                      localSlot216_22 = capturedValue1
                      localSlot216_23 = localSlot216_22
                      localSlot216_22 = localSlot216_22.Create
                      localSlot216_24 = "TextButton"
                      localSlot216_25 = {}
                      localSlot216_26 = getfenv().UDim2
                      localSlot216_26 = localSlot216_26.new
                      localSlot216_27 = 0
                      localSlot216_28 = 5
                      localSlot216_29 = 0
                      localSlot216_30 = 0
                      localSlot216_26 = localSlot216_26(localSlot216_27, localSlot216_28, localSlot216_29, localSlot216_30)
                      localSlot216_25.Position = localSlot216_26
                      localSlot216_26 = getfenv().UDim2
                      localSlot216_26 = localSlot216_26.new
                      localSlot216_27 = 1
                      localSlot216_28 = -4
                      localSlot216_29 = 1
                      localSlot216_30 = 0
                      localSlot216_26 = localSlot216_26(localSlot216_27, localSlot216_28, localSlot216_29, localSlot216_30)
                      localSlot216_25.Size = localSlot216_26
                      localSlot216_25.BackgroundTransparency = 1
                      localSlot216_26 = capturedValue1.Font
                      localSlot216_25.Font = localSlot216_26
                      localSlot216_25.Text = "Toggle UI"
                      localSlot216_26 = capturedValue1.FontColor
                      localSlot216_25.TextColor3 = localSlot216_26
                      localSlot216_25.TextSize = 14
                      localSlot216_26 = getfenv().Enum
                      localSlot216_26 = localSlot216_26.TextXAlignment
                      localSlot216_26 = localSlot216_26.Left
                      localSlot216_25.TextXAlignment = localSlot216_26
                      localSlot216_25.TextStrokeTransparency = 0
                      localSlot216_25.ZIndex = 203
                      localSlot216_25.Parent = localSlot216_20
                      localSlot216_22 = localSlot216_22(localSlot216_23, localSlot216_24, localSlot216_25)
                      localSlot216_23 = capturedValue1
                      localSlot216_24 = localSlot216_23
                      localSlot216_23 = localSlot216_23.MakeDraggableUsingParent
                      localSlot216_25 = localSlot216_22
                      localSlot216_26 = localSlot216_18
                      localSlot216_23(localSlot216_24, localSlot216_25, localSlot216_26)
                      localSlot216_23 = localSlot216_22.MouseButton1Down
                      localSlot216_24 = localSlot216_23
                      localSlot216_23 = trackRuntimeConnectMethod(localSlot216_23)
                      do
                          localSlot216_25 = function(...)
                              local localSlot542_1, localSlot542_2
                              localSlot542_1 = capturedValue1
                              localSlot542_2 = localSlot542_1
                              localSlot542_1 = localSlot542_1.Toggle
                              localSlot542_1(localSlot542_2)
                              return
                          end
                      end
                      localSlot216_23(localSlot216_24, localSlot216_25)
                      localSlot216_23 = capturedValue1
                      localSlot216_24 = localSlot216_23
                      localSlot216_23 = localSlot216_23.Create
                      localSlot216_25 = capturedCell2.current
                      localSlot216_26 = {}
                      localSlot216_27 = getfenv().Color3
                      localSlot216_27 = localSlot216_27.new
                      localSlot216_28 = 0
                      localSlot216_29 = 0
                      localSlot216_30 = 0
                      localSlot216_27 = localSlot216_27(localSlot216_28, localSlot216_29, localSlot216_30)
                      localSlot216_26.BorderColor3 = localSlot216_27
                      localSlot216_27 = getfenv().UDim2
                      localSlot216_27 = localSlot216_27.new
                      localSlot216_28 = 0.008
                      localSlot216_29 = 0
                      localSlot216_30 = 0.075
                      localSlot216_31 = 0
                      localSlot216_27 = localSlot216_27(localSlot216_28, localSlot216_29, localSlot216_30, localSlot216_31)
                      localSlot216_26.Position = localSlot216_27
                      localSlot216_27 = getfenv().UDim2
                      localSlot216_27 = localSlot216_27.new
                      localSlot216_28 = 0
                      localSlot216_29 = 77
                      localSlot216_30 = 0
                      localSlot216_31 = 30
                      localSlot216_27 = localSlot216_27(localSlot216_28, localSlot216_29, localSlot216_30, localSlot216_31)
                      localSlot216_26.Size = localSlot216_27
                      localSlot216_26.ZIndex = 200
                      localSlot216_26.Visible = true
                      localSlot216_27 = capturedValue2
                      localSlot216_26.Parent = localSlot216_27
                      localSlot216_23 = localSlot216_23(localSlot216_24, localSlot216_25, localSlot216_26)
                      localSlot216_24 = capturedValue1
                      localSlot216_25 = localSlot216_24
                      localSlot216_24 = localSlot216_24.Create
                      localSlot216_26 = capturedCell2.current
                      localSlot216_27 = {}
                      localSlot216_28 = capturedValue1.MainColor
                      localSlot216_27.BackgroundColor3 = localSlot216_28
                      localSlot216_28 = capturedValue1.AccentColor
                      localSlot216_27.BorderColor3 = localSlot216_28
                      localSlot216_28 = getfenv().Enum
                      localSlot216_28 = localSlot216_28.BorderMode
                      localSlot216_28 = localSlot216_28.Inset
                      localSlot216_27.BorderMode = localSlot216_28
                      localSlot216_28 = getfenv().UDim2
                      localSlot216_28 = localSlot216_28.new
                      localSlot216_29 = 1
                      localSlot216_30 = 0
                      localSlot216_31 = 1
                      localSlot216_32 = 0
                      localSlot216_28 = localSlot216_28(localSlot216_29, localSlot216_30, localSlot216_31, localSlot216_32)
                      localSlot216_27.Size = localSlot216_28
                      localSlot216_27.ZIndex = 201
                      localSlot216_27.Parent = localSlot216_23
                      localSlot216_24 = localSlot216_24(localSlot216_25, localSlot216_26, localSlot216_27)
                      localSlot216_25 = capturedValue1
                      localSlot216_26 = localSlot216_25
                      localSlot216_25 = localSlot216_25.AddToRegistry
                      localSlot216_27 = localSlot216_24
                      localSlot216_28 = {}
                      localSlot216_28.BorderColor3 = "AccentColor"
                      localSlot216_25(localSlot216_26, localSlot216_27, localSlot216_28)
                      localSlot216_25 = capturedValue1
                      localSlot216_26 = localSlot216_25
                      localSlot216_25 = localSlot216_25.Create
                      localSlot216_27 = capturedCell2.current
                      localSlot216_28 = {}
                      localSlot216_29 = getfenv().Color3
                      localSlot216_29 = localSlot216_29.new
                      localSlot216_30 = 1
                      localSlot216_31 = 1
                      localSlot216_32 = 1
                      localSlot216_29 = localSlot216_29(localSlot216_30, localSlot216_31, localSlot216_32)
                      localSlot216_28.BackgroundColor3 = localSlot216_29
                      localSlot216_28.BorderSizePixel = 0
                      localSlot216_29 = getfenv().UDim2
                      localSlot216_29 = localSlot216_29.new
                      localSlot216_30 = 0
                      localSlot216_31 = 1
                      localSlot216_32 = 0
                      localSlot216_33 = 1
                      localSlot216_29 = localSlot216_29(localSlot216_30, localSlot216_31, localSlot216_32, localSlot216_33)
                      localSlot216_28.Position = localSlot216_29
                      localSlot216_29 = getfenv().UDim2
                      localSlot216_29 = localSlot216_29.new
                      localSlot216_30 = 1
                      localSlot216_31 = -2
                      localSlot216_32 = 1
                      localSlot216_33 = -2
                      localSlot216_29 = localSlot216_29(localSlot216_30, localSlot216_31, localSlot216_32, localSlot216_33)
                      localSlot216_28.Size = localSlot216_29
                      localSlot216_28.ZIndex = 202
                      localSlot216_28.Parent = localSlot216_24
                      localSlot216_25 = localSlot216_25(localSlot216_26, localSlot216_27, localSlot216_28)
                      localSlot216_26 = capturedValue1
                      localSlot216_27 = localSlot216_26
                      localSlot216_26 = localSlot216_26.Create
                      localSlot216_28 = "UIGradient"
                      localSlot216_29 = {}
                      localSlot216_30 = getfenv().ColorSequence
                      localSlot216_30 = localSlot216_30.new
                      localSlot216_31 = table.create(1)
                      localSlot216_32 = getfenv().ColorSequenceKeypoint
                      localSlot216_32 = localSlot216_32.new
                      localSlot216_33 = 0
                      localSlot216_34 = capturedValue1
                      localSlot216_35 = localSlot216_34
                      localSlot216_34 = localSlot216_34.GetDarkerColor
                      localSlot216_36 = capturedValue1.MainColor
                      localSlot216_32 = localSlot216_32(localSlot216_33, localSlot216_34(localSlot216_35, localSlot216_36))
                      localSlot216_33 = getfenv().ColorSequenceKeypoint
                      localSlot216_33 = localSlot216_33.new
                      localSlot216_34 = 1
                      localSlot216_35 = capturedValue1.MainColor
                      local controlFlow216_openListValues373 = table.pack(localSlot216_32, localSlot216_33(localSlot216_34, localSlot216_35))
                      for controlFlow216_openListIndex373 = 1, controlFlow216_openListValues373.n do
                        localSlot216_31[1 + controlFlow216_openListIndex373 - 1] = controlFlow216_openListValues373[controlFlow216_openListIndex373]
                      end
                      localSlot216_30 = localSlot216_30(localSlot216_31)
                      localSlot216_29.Color = localSlot216_30
                      localSlot216_29.Rotation = -90
                      localSlot216_29.Parent = localSlot216_25
                      localSlot216_26 = localSlot216_26(localSlot216_27, localSlot216_28, localSlot216_29)
                      localSlot216_27 = capturedValue1
                      localSlot216_28 = localSlot216_27
                      localSlot216_27 = localSlot216_27.AddToRegistry
                      localSlot216_29 = localSlot216_26
                      localSlot216_30 = {}
                      do
                          localSlot216_31 = function(...)
                              local localSlot543_1, localSlot543_2, localSlot543_3, localSlot543_4, localSlot543_5, localSlot543_6, localSlot543_7
                              localSlot543_1 = getfenv().ColorSequence
                              localSlot543_1 = localSlot543_1.new
                              localSlot543_2 = table.create(1)
                              localSlot543_3 = getfenv().ColorSequenceKeypoint
                              localSlot543_3 = localSlot543_3.new
                              localSlot543_4 = 0
                              localSlot543_5 = capturedValue1
                              localSlot543_6 = localSlot543_5
                              localSlot543_5 = localSlot543_5.GetDarkerColor
                              localSlot543_7 = capturedValue1.MainColor
                              localSlot543_3 = localSlot543_3(localSlot543_4, localSlot543_5(localSlot543_6, localSlot543_7))
                              localSlot543_4 = getfenv().ColorSequenceKeypoint
                              localSlot543_4 = localSlot543_4.new
                              localSlot543_5 = 1
                              localSlot543_6 = capturedValue1.MainColor
                              local controlFlow543_openListValues58 = table.pack(localSlot543_3, localSlot543_4(localSlot543_5, localSlot543_6))
                              for controlFlow543_openListIndex58 = 1, controlFlow543_openListValues58.n do
                                localSlot543_2[1 + controlFlow543_openListIndex58 - 1] = controlFlow543_openListValues58[controlFlow543_openListIndex58]
                              end
                              return localSlot543_1(localSlot543_2)
                          end
                      end
                      localSlot216_30.Color = localSlot216_31
                      localSlot216_27(localSlot216_28, localSlot216_29, localSlot216_30)
                      localSlot216_27 = capturedValue1
                      localSlot216_28 = localSlot216_27
                      localSlot216_27 = localSlot216_27.Create
                      localSlot216_29 = "TextButton"
                      localSlot216_30 = {}
                      localSlot216_31 = getfenv().UDim2
                      localSlot216_31 = localSlot216_31.new
                      localSlot216_32 = 0
                      localSlot216_33 = 5
                      localSlot216_34 = 0
                      localSlot216_35 = 0
                      localSlot216_31 = localSlot216_31(localSlot216_32, localSlot216_33, localSlot216_34, localSlot216_35)
                      localSlot216_30.Position = localSlot216_31
                      localSlot216_31 = getfenv().UDim2
                      localSlot216_31 = localSlot216_31.new
                      localSlot216_32 = 1
                      localSlot216_33 = -4
                      localSlot216_34 = 1
                      localSlot216_35 = 0
                      localSlot216_31 = localSlot216_31(localSlot216_32, localSlot216_33, localSlot216_34, localSlot216_35)
                      localSlot216_30.Size = localSlot216_31
                      localSlot216_30.BackgroundTransparency = 1
                      localSlot216_31 = capturedValue1.Font
                      localSlot216_30.Font = localSlot216_31
                      localSlot216_30.Text = "Lock UI"
                      localSlot216_31 = capturedValue1.FontColor
                      localSlot216_30.TextColor3 = localSlot216_31
                      localSlot216_30.TextSize = 14
                      localSlot216_31 = getfenv().Enum
                      localSlot216_31 = localSlot216_31.TextXAlignment
                      localSlot216_31 = localSlot216_31.Left
                      localSlot216_30.TextXAlignment = localSlot216_31
                      localSlot216_30.TextStrokeTransparency = 0
                      localSlot216_30.ZIndex = 203
                      localSlot216_30.Parent = localSlot216_25
                      localSlot216_27 = localSlot216_27(localSlot216_28, localSlot216_29, localSlot216_30)
                      localSlot216_28 = capturedValue1
                      localSlot216_29 = localSlot216_28
                      localSlot216_28 = localSlot216_28.MakeDraggableUsingParent
                      localSlot216_30 = localSlot216_27
                      localSlot216_31 = localSlot216_23
                      localSlot216_28(localSlot216_29, localSlot216_30, localSlot216_31)
                      localSlot216_28 = localSlot216_27.MouseButton1Down
                      localSlot216_29 = localSlot216_28
                      localSlot216_28 = trackRuntimeConnectMethod(localSlot216_28)
                      do
                          localSlot216_30 = (function(capturedValue227_2)
                              return function(...)
                                  local localSlot541_1
                                  localSlot541_1 = capturedValue1.CantDragForced
                                  localSlot541_1 = not localSlot541_1
                                  capturedValue1.CantDragForced = localSlot541_1
                                  localSlot541_1 = capturedValue1.CantDragForced
                                  if not (not localSlot541_1) then
                                    localSlot541_1 = "Unlock UI"
                                  end
                                  if not (localSlot541_1) then
                                    localSlot541_1 = "Lock UI"
                                  end
                                  capturedValue227_2.Text = localSlot541_1
                                  return
                              end
                          end)(localSlot216_27)
                      end
                      localSlot216_28(localSlot216_29, localSlot216_30)
                    end
                    localSlot216_18 = localSlot216_4.AutoShow
                    if not (not localSlot216_18) then
                      localSlot216_18 = getfenv().task
                      localSlot216_18 = localSlot216_18.spawn
                      localSlot216_19 = capturedValue1.Toggle
                      localSlot216_18(localSlot216_19)
                    end
                    localSlot216_5.Holder = localSlot216_6
                    capturedValue1.Window = localSlot216_5
                    localSlot216_18 = localSlot216_5
                    return localSlot216_18
                end
            end)(sharedSlot1_111, sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_104.current, sharedSlot1_109, sharedSlot1_7, sharedSlot1_115.current, sharedSlot1_102.current, sharedSlot1_99.current, localSlot1_106, sharedSlot1_92.current, localSlot1_105, sharedSlot1_107.current, sharedSlot1_90.current)
        end
        sharedSlot1_110.current[sharedSlot1_116.current] = sharedSlot1_117.current
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.AddToRegistry
        sharedSlot1_118.current = localSlot1_106
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.Size = "BlurSize"
        sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.AddToRegistry
        sharedSlot1_118.current = sharedSlot1_107.current
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.Brightness = "Brightness"
        sharedSlot1_119.current.Contrast = "Contrast"
        sharedSlot1_119.current.Saturation = "Saturation"
        sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.AddToRegistry
        sharedSlot1_118.current = localSlot1_105.ViewportFrame
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.BackgroundColor3 = "BackColor"
        sharedSlot1_119.current[("BackgroundTransparency")] = ("BackTransparency")
        sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_117.current = sharedSlot1_110.current
        sharedSlot1_116.current = sharedSlot1_110.current.AddToRegistry
        sharedSlot1_118.current = localSlot1_105.ViewportFrame
        sharedSlot1_118.current = sharedSlot1_118.current.ViewportFrame
        sharedSlot1_119.current = {}
        sharedSlot1_119.current.ImageColor3 = "SwordColor"
        sharedSlot1_116.current(sharedSlot1_117.current, sharedSlot1_118.current, sharedSlot1_119.current)
        sharedSlot1_116.current = getfenv().next
        sharedSlot1_117.current = localSlot1_105.ViewportFrame
        sharedSlot1_117.current = sharedSlot1_117.current.ViewportFrame
        sharedSlot1_118.current = sharedSlot1_117.current
        sharedSlot1_117.current = sharedSlot1_117.current.GetChildren
        sharedSlot1_117.current, sharedSlot1_118.current = sharedSlot1_117.current(sharedSlot1_118.current)
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_116.current, sharedSlot1_117.current, sharedSlot1_118.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_117.current = controlFlow1_iteratorValue2
            sharedSlot1_118.current = controlFlow1_iteratorValue3
            sharedSlot1_120.current = sharedSlot1_110.current
            sharedSlot1_119.current = sharedSlot1_110.current.AddToRegistry
            sharedSlot1_121.current = sharedSlot1_118.current
            sharedSlot1_122.current = {}
            sharedSlot1_122.current.Transparency = "SwordTransparency"
            sharedSlot1_122.current[("Reflectance")] = ("SwordReflectance")
            sharedSlot1_122.current.Material = "SwordMaterial"
            sharedSlot1_119.current(sharedSlot1_120.current, sharedSlot1_121.current, sharedSlot1_122.current)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext3657 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext3657.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext3657.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext3657.cursor
        sharedSlot1_116.current = localSlot1_105.ViewportFrame
        sharedSlot1_116.current = sharedSlot1_116.current.ViewportFrame
        sharedSlot1_117.current = nil
        sharedSlot1_118.current = sharedSlot1_97.current.RenderStepped
        sharedSlot1_119.current = sharedSlot1_118.current
        sharedSlot1_118.current = trackRuntimeConnectMethod(sharedSlot1_118.current)
        do
            sharedSlot1_120.current = (function(capturedCell1, capturedValue1, capturedValue2, capturedCell2)
                return function(frameDelta, ...)
                    if not capturedCell1.current then
                        return
                    end
                    local itemType = capturedValue1.ItemType
                    local foundItem = capturedValue2:FindFirstChild(itemType)
                    if not foundItem and itemType == "Emblem" then
                        foundItem = capturedValue2:FindFirstChild("Unnamed Enhancements")
                        if foundItem then
                            foundItem.Name = "Emblem"
                        end
                    end
                    if foundItem ~= capturedCell2.current then
                        if capturedCell2.current then
                            capturedCell2.current.Position = Vector3.new(0, 1000, 0)
                        end
                        if foundItem then
                            foundItem.Position = Vector3.new(0, 10, 10)
                            if itemType == "Emblem" then
                                foundItem.Rotation = Vector3.new(-40, 0, 0)
                            end
                        end
                        capturedCell2.current = foundItem
                    end
                    if not capturedCell2.current then
                        return
                    end
                    capturedCell2.current.CFrame = capturedCell2.current.CFrame
                        * CFrame.Angles(0, capturedValue1.SwordSpeed / 10 * frameDelta * 60, 0)
                end
            end)(sharedSlot1_111, sharedSlot1_110.current, sharedSlot1_116.current, sharedSlot1_117)
        end
        sharedSlot1_118.current(sharedSlot1_119.current, sharedSlot1_120.current)
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedCell1)
                return function()
                    local playerNames = capturedCell1.current()
                    for _, control in next, capturedValue1 do
                        if control.Type == 'Dropdown' and control.SpecialType == 'Player' then
                            control:SetValues(playerNames)
                        end
                    end
                end
            end)(sharedSlot1_90.current, sharedSlot1_112)
        end
        sharedSlot1_120.current = sharedSlot1_110.current
        sharedSlot1_119.current = sharedSlot1_110.current.GiveSignal
        sharedSlot1_121.current = sharedSlot1_96.current.PlayerAdded
        sharedSlot1_122.current = sharedSlot1_121.current
        sharedSlot1_121.current = trackRuntimeConnectMethod(sharedSlot1_121.current)
        sharedSlot1_123.current = sharedSlot1_118.current
        sharedSlot1_119.current(sharedSlot1_120.current, sharedSlot1_121.current(sharedSlot1_122.current, sharedSlot1_123.current))
        sharedSlot1_120.current = sharedSlot1_110.current
        sharedSlot1_119.current = sharedSlot1_110.current.GiveSignal
        sharedSlot1_121.current = sharedSlot1_96.current.PlayerRemoving
        sharedSlot1_122.current = sharedSlot1_121.current
        sharedSlot1_121.current = trackRuntimeConnectMethod(sharedSlot1_121.current)
        sharedSlot1_123.current = sharedSlot1_118.current
        sharedSlot1_119.current(sharedSlot1_120.current, sharedSlot1_121.current(sharedSlot1_122.current, sharedSlot1_123.current))
        sharedSlot1_119.current = (getfenv()[("getgenv")])
        sharedSlot1_119.current = sharedSlot1_119.current()
        sharedSlot1_119.current.Library = sharedSlot1_110.current
        sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103 = { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }
        sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117 = { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }
        sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129 = { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }
        sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141 = { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }
        sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_91.current = {}
        sharedSlot1_92.current = {}
        do
            sharedSlot1_93.current = (function(capturedValue1, capturedValue2, capturedValue3, capturedCell1)
                return function()
                    local localValue1 = cloneref or function(argument1)
                        return argument1
                    end
                    local httpService = localValue1(game:GetService('HttpService'))
                    local localValue2, localValue3, localValue4 = isfolder, isfile, listfiles
                    do
                        capturedValue1.Folder = ''
                        capturedValue1.Ignore = {}
                        capturedValue1.Parser = {
                            Toggle = {
                                Save = function(argument2, argument3)
                                    return {
                                        type = 'Toggle',
                                        idx = argument2,
                                        value = argument3.Value,
                                    }
                                end,
                                Load = function(argument4, argument5)
                                    if capturedValue3[argument4] then
                                        capturedValue3[argument4]:SetValue(argument5.value)
                                    end
                                end,
                            },
                            Slider = {
                                Save = function(argument6, argument7)
                                    return {
                                        type = 'Slider',
                                        idx = argument6,
                                        value = tostring(argument7.Value),
                                    }
                                end,
                                Load = function(argument8, argument9)
                                    if capturedValue2[argument8] then
                                        capturedValue2[argument8]:SetValue(argument9.value)
                                    end
                                end,
                            },
                            Dropdown = {
                                Save = function(argument10, argument11)
                                    return {
                                        type = 'Dropdown',
                                        idx = argument10,
                                        value = argument11.Value,
                                        mutli = argument11.Multi,
                                    }
                                end,
                                Load = function(argument12, argument13)
                                    if capturedValue2[argument12] then
                                        capturedValue2[argument12]:SetValue(argument13.value)
                                    end
                                end,
                            },
                            ColorPicker = {
                                Save = function(argument14, argument15)
                                    return {
                                        type = 'ColorPicker',
                                        idx = argument14,
                                        value = argument15.Value:ToHex(),
                                        transparency = argument15.Transparency,
                                    }
                                end,
                                Load = function(argument16, argument17)
                                    if capturedValue2[argument16] then
                                        capturedValue2[argument16]:SetValueRGB(Color3.fromHex(argument17.value), argument17.transparency)
                                    end
                                end,
                            },
                            KeyPicker = {
                                Save = function(argument18, argument19)
                                    return {
                                        type = 'KeyPicker',
                                        idx = argument18,
                                        mode = argument19.Mode,
                                        key = argument19.Value,
                                    }
                                end,
                                Load = function(argument20, argument21)
                                    if capturedValue2[argument20] then
                                        capturedValue2[argument20]:SetValue({
                                            argument21.key,
                                            argument21.mode,
                                        })
                                    end
                                end,
                            },
                            Input = {
                                Save = function(argument22, argument23)
                                    return {
                                        type = 'Input',
                                        idx = argument22,
                                        text = argument23.Value,
                                    }
                                end,
                                Load = function(argument24, argument25)
                                    if capturedValue2[argument24] and type(argument25.text) == 'string' then
                                        capturedValue2[argument24]:SetValue(argument25.text)
                                    end
                                end,
                            },
                        }
                        function capturedValue1:BuildFolderTree()
                            local localValue5 = {
                                self.Folder,
                                self.Folder .. '/settings',
                                self.Folder .. '/themes',
                            }
                            for loopIndex1 = 1, #localValue5 do
                                local localValue6 = localValue5[loopIndex1]
                                if not localValue2(localValue6) then
                                    makefolder(localValue6)
                                end
                            end
                        end
                        function capturedValue1:CheckFolderTree()
                            if not localValue2(self.Folder) then
                                capturedValue1:BuildFolderTree()
                                task.wait()
                            end
                        end
                        function capturedValue1:SetIgnoreIndexes(argument26)
                            for loopKey1, loopValue1 in next, argument26 do
                                self.Ignore[loopValue1] = true
                            end
                        end
                        function capturedValue1:SetFolder(argument27)
                            self.Folder = argument27
                            self:BuildFolderTree()
                        end
                        function capturedValue1:Save(argument28, argument29)
                            if (not argument28) then
                                return false, 'no config file is selected'
                            end
                            capturedValue1:CheckFolderTree()
                            local localValue7 = self.Folder .. '/settings/' .. argument28 .. '.json'
                            local localValue8 = {objects = {}}
                            for loopKey2, loopValue2 in next, capturedValue3 do
                                if self.Ignore[loopKey2] then
                                    continue
                                end
                                table.insert(localValue8.objects, self.Parser[loopValue2.Type].Save(loopKey2, loopValue2))
                            end
                            for loopKey3, loopValue3 in next, capturedValue2 do
                                if not self.Parser[loopValue3.Type] then
                                    continue
                                end
                                if self.Ignore[loopKey3] then
                                    continue
                                end
                                table.insert(localValue8.objects, self.Parser[loopValue3.Type].Save(loopKey3, loopValue3))
                            end
                            local localValue9, localValue10 = pcall(httpService.JSONEncode, httpService, localValue8)
                            if not localValue9 then
                                return false, 'failed to encode data'
                            end
                            if (not argument29) then
                                writefile(localValue7, localValue10)
                            end
                            return true, localValue10
                        end
                        function capturedValue1:Load(argument30)
                            if (not argument30) then
                                return false, 'no config file is selected'
                            end
                            if (type(argument30) == 'table') then
                                for loopKey4, loopValue4 in next, argument30.objects do
                                    if self.Parser[loopValue4.type] then
                                        task.spawn(function()
                                            self.Parser[loopValue4.type].Load(loopValue4.idx, loopValue4)
                                        end)
                                    end
                                end
                                return true
                            end
                            capturedValue1:CheckFolderTree()
                            local localValue11 = self.Folder .. '/settings/' .. argument30 .. '.json'
                            if not localValue3(localValue11) then
                                return false, 'invalid file'
                            end
                            local localValue12, localValue13 = pcall(httpService.JSONDecode, httpService, readfile(localValue11))
                            if not localValue12 then
                                return false, 'decode error'
                            end
                            for loopKey5, loopValue5 in next, localValue13.objects do
                                if self.Parser[loopValue5.type] then
                                    task.spawn(function()
                                        self.Parser[loopValue5.type].Load(loopValue5.idx, loopValue5)
                                    end)
                                end
                            end
                            return true
                        end
                        function capturedValue1:Delete(argument31)
                            if (not argument31) then
                                return false, 'no config file is selected'
                            end
                            local localValue14 = self.Folder .. '/settings/' .. argument31 .. '.json'
                            if not localValue3(localValue14) then
                                return false, 'invalid file'
                            end
                            local localValue15, localValue16 = pcall(delfile, localValue14)
                            if not localValue15 then
                                return false, 'delete file error'
                            end
                            return true
                        end
                        function capturedValue1:IgnoreThemeSettings()
                            self:SetIgnoreIndexes({
                                'ThemeManager_ThemeList',
                                'ThemeManager_CustomThemeList',
                                'ThemeManager_CustomThemeName',
                                'VideoLink',
                                'Brightness',
                                'Contrast',
                                'Saturation',
                                'Brightness',
                                'BlurSize',
                                'FontColor',
                                'RiskColor',
                                'MainColor',
                                'AccentColor',
                                'BackgroundColor',
                                capturedCell1.current,
                                'SwordColor',
                                'ItemType',
                                'BackTransparency',
                                'BackColor',
                                'SwordTransparency',
                                'SwordReflectance',
                                'SwordMaterial',
                                'SwordSpeed',
                            })
                        end
                        function capturedValue1:RefreshConfigList()
                            local localValue17 = localValue4(self.Folder .. '/settings')
                            local localValue18 = {}
                            for loopIndex2 = 1, #localValue17 do
                                local localValue19 = localValue17[loopIndex2]
                                if localValue19:sub(-5) == '.json' then
                                    local localValue20 = localValue19:find('.json', 1, true)
                                    local localValue21 = localValue20
                                    local localValue22 = localValue19:sub(localValue20, localValue20)
                                    while localValue22 ~= '/' and localValue22 ~= '\\' and localValue22 ~= '' do
                                        localValue20 = localValue20 - 1
                                        localValue22 = localValue19:sub(localValue20, localValue20)
                                    end
                                    if localValue22 == '/' or localValue22 == '\\' then
                                        table.insert(localValue18, localValue19:sub(localValue20 + 1, localValue21 - 1))
                                    end
                                end
                            end
                            return localValue18
                        end
                        function capturedValue1:SetLibrary(argument32)
                            self.Library = argument32
                        end
                        function capturedValue1:LoadAutoloadConfig()
                            capturedValue1:CheckFolderTree()
                            if localValue3(self.Folder .. '/settings/autoload.txt') then
                                local localValue23 = readfile(self.Folder .. '/settings/autoload.txt')
                                local localValue24, localValue25 = self:Load(localValue23)
                                if not localValue24 then
                                    return self.Library:Notify('Failed to load autoload config: ' .. localValue25)
                                end
                                if (not SILENT) then
                                    self.Library:Notify(string.format('Auto loaded config %q', localValue23))
                                end
                            end
                        end
                    end
                    getgenv().SaveManager = capturedValue1
                end
            end)(sharedSlot1_92.current, sharedSlot1_90.current, sharedSlot1_89.current, sharedSlot1_7)
        end
        sharedSlot1_93.current()
        do
            sharedSlot1_93.current = (function(capturedValue1, capturedValue2, capturedCell1)
                return function()
                    local cloneReference = cloneref or function(value)
                        return value
                    end
                    local httpService = cloneReference(game:GetService('HttpService'))
                    local httpRequest = (syn and syn.request) or (http and http.request) or http_request or (fluxus and fluxus.request) or request
                    local getCustomAsset = getcustomasset or getsynasset
                    do
                        capturedValue2.Folder = ''
                        capturedValue2.Library = nil
                        capturedValue2.BuiltInThemes = {
                            Default = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"131313",\n\t\t\t\t"AccentColor":"ffffff",\n\t\t\t\t"BackgroundColor":"151515",\n\t\t\t\t"OutlineColor":"212121",\n\t\t\t\t"RiskColor":"ffffff",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            ['Tokyo Night'] = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"191925",\n\t\t\t\t"AccentColor":"6956cb",\n\t\t\t\t"BackgroundColor":"15151e",\n\t\t\t\t"OutlineColor":"272727",\n\t\t\t\t"RiskColor":"fb5f5f",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Nord = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"1c1e20",\n\t\t\t\t"AccentColor":"9effc8",\n\t\t\t\t"BackgroundColor":"1c1e20",\n\t\t\t\t"OutlineColor":"24282d",\n\t\t\t\t"RiskColor":"ff7a00",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Skeet = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"131313",\n\t\t\t\t"AccentColor":"81ff54",\n\t\t\t\t"BackgroundColor":"151515",\n\t\t\t\t"OutlineColor":"2a2a2a",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Fatality = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"181537",\n\t\t\t\t"AccentColor":"ca0756",\n\t\t\t\t"BackgroundColor":"201c46",\n\t\t\t\t"OutlineColor":"39335a",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Neverlose = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"0c1014",\n\t\t\t\t"AccentColor":"01a3f1",\n\t\t\t\t"BackgroundColor":"0c0f14",\n\t\t\t\t"OutlineColor":"191919",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Onetap = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"1e1d22",\n\t\t\t\t"AccentColor":"faa614",\n\t\t\t\t"BackgroundColor":"18181c",\n\t\t\t\t"OutlineColor":"313033",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Imgui = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"151617",\n\t\t\t\t"AccentColor":"406ba8",\n\t\t\t\t"BackgroundColor":"151617",\n\t\t\t\t"OutlineColor":"242424",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Iniuria = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"1e1d1e",\n\t\t\t\t"AccentColor":"c41275",\n\t\t\t\t"BackgroundColor":"1e1d1e",\n\t\t\t\t"OutlineColor":"33252b",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Primordial = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"181818",\n\t\t\t\t"AccentColor":"d7a6b0",\n\t\t\t\t"BackgroundColor":"1f1f1f",\n\t\t\t\t"OutlineColor":"2a2a2a",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Monolith = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"141115",\n\t\t\t\t"AccentColor":"c707bd",\n\t\t\t\t"BackgroundColor":"171417",\n\t\t\t\t"OutlineColor":"272427",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            V3rmillion = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"202020",\n\t\t\t\t"AccentColor":"cd1818",\n\t\t\t\t"BackgroundColor":"202020",\n\t\t\t\t"OutlineColor":"2a2a2a",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                            Dark = {
                                1,
                                httpService:JSONDecode('{\n\t\t\t\t"FontColor":"ffffff",\n\t\t\t\t"MainColor":"0a0a0a",\n\t\t\t\t"AccentColor":"5945ff",\n\t\t\t\t"BackgroundColor":"0a0a0a",\n\t\t\t\t"OutlineColor":"171717",\n\t\t\t\t"RiskColor":"e50000",\n\n\t\t\t\t"ItemType":"Emblem",\n\t\t\t\t"SwordColor":"ffffff",\n\t\t\t\t"SwordTransparency":"0",\n\t\t\t\t"SwordReflectance":"0",\n\t\t\t\t"SwordSpeed":"0.15",\n\t\t\t\t"SwordMaterial":"Neon",\n\n\t\t\t\t"Contrast":"0",\n\t\t\t\t"Saturation":"0",\n\t\t\t\t"Brightness":"0",\n\n\n\t\t\t\t"BackColor":"000000",\n\t\t\t\t"BlurSize":"15",\n\t\t\t\t"BackTransparency":"0.7"\n\t\t\t}'),
                            },
                        }
                        function capturedValue2:ApplyTheme(themeName)
                            if (not themeName) then
                                return
                            end
                            local customTheme = self:GetCustomTheme(themeName)
                            local selectedTheme = customTheme or self.BuiltInThemes[themeName]
                            if not selectedTheme then
                                return
                            end
                            if self.Library.InnerVideoBackground ~= nil then
                                self.Library.InnerVideoBackground.Visible = false
                            end
                            local themeSettings = selectedTheme[2]
                            for settingName, settingValue in next, customTheme or themeSettings do
                                if settingName:find('Color') then
                                    self.Library[settingName] = Color3.fromHex(settingValue)
                                    if capturedValue1[settingName] then
                                        capturedValue1[settingName]:SetValueRGB(Color3.fromHex(settingValue))
                                    end
                                else
                                    self.Library[settingName] = settingValue
                                    if capturedValue1[settingName] then
                                        capturedValue1[settingName]:SetValue(settingValue)
                                    end
                                end
                            end
                            self:ThemeUpdate()
                        end
                        function capturedValue2:ThemeUpdate()
                            if self.Library.InnerVideoBackground ~= nil then
                                self.Library.InnerVideoBackground.Visible = false
                            end
                            local managedSettingNames = {
                                'Contrast',
                                'Saturation',
                                'Brightness',
                                'BlurSize',
                                'FontColor',
                                'RiskColor',
                                'MainColor',
                                'AccentColor',
                                'BackgroundColor',
                                capturedCell1.current,
                                'SwordColor',
                                'ItemType',
                                'BackTransparency',
                                'BackColor',
                                'SwordTransparency',
                                'SwordReflectance',
                                'SwordMaterial',
                                'SwordSpeed',
                            }
                            for settingIndex, settingName in next, managedSettingNames do
                                if capturedValue1 and capturedValue1[settingName] then
                                    self.Library[settingName] = capturedValue1[settingName].Value
                                end
                            end
                            self.Library.AccentColorDark = self.Library:GetDarkerColor(self.Library.AccentColor)
                            self.Library:UpdateColorsUsingRegistry()
                        end
                        function capturedValue2:LoadDefault()
                            local themeName = 'Default'
                            local savedDefaultTheme = isfile(self.Folder .. '/themes/default.txt') and readfile(self.Folder .. '/themes/default.txt')
                            local useBuiltInTheme = true
                            if savedDefaultTheme then
                                if self.BuiltInThemes[savedDefaultTheme] then
                                    themeName = savedDefaultTheme
                                elseif self:GetCustomTheme(savedDefaultTheme) then
                                    themeName = savedDefaultTheme
                                    useBuiltInTheme = false
                                end
                            elseif self.BuiltInThemes[self.DefaultTheme] then
                                themeName = self.DefaultTheme
                            end
                            if useBuiltInTheme then
                                capturedValue1.ThemeManager_ThemeList:SetValue(themeName)
                            else
                                self:ApplyTheme(themeName)
                            end
                        end
                        function capturedValue2:SaveDefault(themeName)
                            writefile(self.Folder .. '/themes/default.txt', themeName)
                        end
                        function capturedValue2:Delete(themeName)
                            if (not themeName) then
                                return false, 'no config file is selected'
                            end
                            local themePath = self.Folder .. '/themes/' .. themeName
                            if not isfile(themePath) then
                                return false, 'invalid file'
                            end
                            local deleteSucceeded, deleteError = pcall(delfile, themePath)
                            if not deleteSucceeded then
                                return false, 'delete file error'
                            end
                            return true
                        end
                        function capturedValue2:GetCustomTheme(themeName)
                            if (not themeName) then
                                return
                            end
                            local themePath = self.Folder .. '/themes/' .. themeName
                            if not isfile(themePath) then
                                return nil
                            end
                            local themeJson = readfile(themePath)
                            local decodeSucceeded, decodedTheme = pcall(httpService.JSONDecode, httpService, themeJson)
                            if not decodeSucceeded then
                                return nil
                            end
                            return decodedTheme
                        end
                        function capturedValue2:SaveCustomTheme(themeName)
                            if not themeName or themeName:gsub(' ', '') == '' then
                                return self.Library:Notify('Invalid file name for theme (empty)', 3)
                            end
                            local themeSettings = {}
                            local managedSettingNames = {
                                'Contrast',
                                'Saturation',
                                'Brightness',
                                'BlurSize',
                                'FontColor',
                                'RiskColor',
                                'MainColor',
                                'AccentColor',
                                'BackgroundColor',
                                capturedCell1.current,
                                'ItemType',
                                'SwordColor',
                                'BackTransparency',
                                'BackColor',
                                'SwordTransparency',
                                'SwordReflectance',
                                'SwordMaterial',
                                'SwordSpeed',
                            }
                            for settingIndex, settingName in next, managedSettingNames do
                                if (capturedValue1[settingName]) then
                                    if not settingName:find('Color') then
                                        themeSettings[settingName] = capturedValue1[settingName].Value
                                    else
                                        themeSettings[settingName] = capturedValue1[settingName].Value:ToHex()
                                    end
                                end
                            end
                            writefile(self.Folder .. '/themes/' .. themeName, httpService:JSONEncode(themeSettings))
                        end
                        function capturedValue2:ReloadCustomThemes()
                            local themeFiles = listfiles(self.Folder .. '/themes')
                            local customThemeNames = {}
                            for fileIndex = 1, #themeFiles do
                                local themePath = themeFiles[fileIndex]
                                if themePath:sub(-5) == '.json' then
                                    local separatorIndex = themePath:find('.json', 1, true)
                                    local pathCharacter = themePath:sub(separatorIndex, separatorIndex)
                                    while pathCharacter ~= '/' and pathCharacter ~= '\\' and pathCharacter ~= '' do
                                        separatorIndex = separatorIndex - 1
                                        pathCharacter = themePath:sub(separatorIndex, separatorIndex)
                                    end
                                    if pathCharacter == '/' or pathCharacter == '\\' then
                                        table.insert(customThemeNames, themePath:sub(separatorIndex + 1))
                                    end
                                end
                            end
                            return customThemeNames
                        end
                        function capturedValue2:SetLibrary(library)
                            self.Library = library
                        end
                        function capturedValue2:BuildFolderTree()
                            local folderPaths = {}
                            local pathParts = self.Folder:split('/')
                            for pathDepth = 1, #pathParts do
                                folderPaths[#folderPaths + 1] = table.concat(pathParts, '/', 1, pathDepth)
                            end
                            table.insert(folderPaths, self.Folder .. '/themes')
                            for folderIndex = 1, #folderPaths do
                                local folderPath = folderPaths[folderIndex]
                                if not isfolder(folderPath) then
                                    makefolder(folderPath)
                                end
                            end
                        end
                        function capturedValue2:SetFolder(folder)
                            self.Folder = folder
                            self:BuildFolderTree()
                        end
                        function capturedValue2:CreateGroupBox(tab)
                            assert(self.Library, 'Must set ThemeManager.Library first!')
                            return tab:AddLeftTabbox()
                        end
                        function capturedValue2:ApplyToTab(tab)
                            assert(self.Library, 'Must set ThemeManager.Library first!')
                            local themeTabbox = self:CreateGroupBox(tab)
                            self:CreateThemeManager(themeTabbox)
                        end
                        function capturedValue2:ApplyToGroupbox(groupbox)
                            assert(self.Library, 'Must set ThemeManager.Library first!')
                            self:CreateThemeManager(groupbox)
                        end
                    end
                    getgenv().ThemeManager = capturedValue2
                end
            end)(sharedSlot1_90.current, sharedSlot1_91.current, sharedSlot1_7)
        end
        sharedSlot1_93.current()
        do
            sharedSlot1_93.current = (function(capturedValue1, capturedCell1, capturedValue2, capturedValue3)
                return function(...)
                    local httpService = cloneref(game:GetService("HttpService"))
                    local themeManagerDestination = capturedValue1
                    local optionsTable = capturedValue2
                    local saveManagerDestination = capturedValue3
                    themeManagerDestination.CreateThemeManager = function(themeManager, tabs)
                        local themesTab = tabs:AddTab("Themes")
                        themesTab:AddLabel("Main Color"):AddColorPicker("MainColor", {
                            Default = themeManager.Library.MainColor,
                        })
                        themesTab:AddLabel("Accent Color"):AddColorPicker("AccentColor", {
                            Default = themeManager.Library.AccentColor,
                        })
                        themesTab:AddLabel("Background Color"):AddColorPicker("BackgroundColor", {
                            Default = themeManager.Library.BackgroundColor,
                        })
                        local outlineColorOptionId = capturedCell1.current
                        themesTab:AddLabel("Outline Color"):AddColorPicker(outlineColorOptionId, {
                            Default = themeManager.Library.OutlineColor,
                        })
                        themesTab:AddLabel("Text Color"):AddColorPicker("FontColor", {
                            Default = themeManager.Library.FontColor,
                        })
                        themesTab:AddLabel("Risk Text Color"):AddColorPicker("RiskColor", {
                            Default = themeManager.Library.RiskColor,
                        })
                        local builtInThemeNames = {}
                        for builtInThemeName in next, themeManager.BuiltInThemes do
                            table.insert(builtInThemeNames, builtInThemeName)
                        end
                        table.sort(builtInThemeNames, function(firstName, secondName)
                            return themeManager.BuiltInThemes[firstName][1] < themeManager.BuiltInThemes[secondName][1]
                        end)
                        themesTab:AddDropdown("ThemeManager_ThemeList", {
                            Text = "Theme list",
                            Values = builtInThemeNames,
                            Default = 1,
                        })
                        themesTab:AddButton("Set Default", function()
                            themeManager:SaveDefault(optionsTable.ThemeManager_ThemeList.Value)
                            themeManager.Library:Notify(string.format(
                                "Set default theme to %q",
                                optionsTable.ThemeManager_ThemeList.Value
                            ))
                        end)
                        optionsTable.ThemeManager_ThemeList:OnChanged(function()
                            themeManager:ApplyTheme(optionsTable.ThemeManager_ThemeList.Value)
                        end)
                        themesTab:AddInput("ThemeManager_CustomThemeName", {
                            Text = "Custom theme name",
                        })
                        themesTab:AddButton("Create theme", function()
                            local themeName = optionsTable.ThemeManager_CustomThemeName.Value
                            if themeName == "" then
                                themeManager.Library:Notify("Failed to create theme: invalid name")
                                return
                            end
                            themeManager:SaveCustomTheme(themeName .. ".json")
                            optionsTable.ThemeManager_CustomThemeList:SetValues(themeManager:ReloadCustomThemes())
                            optionsTable.ThemeManager_CustomThemeList:SetValue(nil)
                            themeManager.Library:Notify(string.format("Created theme %q", themeName))
                        end)
                        themesTab:AddDropdown("ThemeManager_CustomThemeList", {
                            Text = "Custom themes",
                            Values = themeManager:ReloadCustomThemes(),
                            AllowNull = true,
                            Default = 1,
                        })
                        themesTab:AddButton("Load theme", function()
                            themeManager:ApplyTheme(optionsTable.ThemeManager_CustomThemeList.Value)
                        end)
                        themesTab:AddButton("Overwrite Theme", function()
                            themeManager:SaveCustomTheme(optionsTable.ThemeManager_CustomThemeList.Value)
                        end):AddButton("Delete Theme", function()
                            local themeName = optionsTable.ThemeManager_CustomThemeList.Value
                            local deleteSucceeded, deleteError = themeManager:Delete(themeName)
                            if not deleteSucceeded then
                                themeManager.Library:Notify("Failed to delete theme: " .. deleteError)
                                return
                            end
                            themeManager.Library:Notify(string.format("Deleted theme %q", themeName))
                            optionsTable.ThemeManager_CustomThemeList:SetValues(themeManager:ReloadCustomThemes())
                            optionsTable.ThemeManager_CustomThemeList:SetValue(nil)
                        end)
                        themesTab:AddButton("Set Default", function()
                            local themeName = optionsTable.ThemeManager_CustomThemeList.Value
                            if not themeName or themeName == "" then
                                return
                            end
                            themeManager:SaveDefault(themeName)
                            themeManager.Library:Notify(string.format("Set default theme to %q", themeName))
                        end):AddButton("Reset Default", function()
                            local deleteSucceeded = pcall(
                                delfile,
                                themeManager.Folder .. "/themes/default.txt"
                            )
                            if deleteSucceeded then
                                themeManager.Library:Notify("Removed default theme")
                            else
                                themeManager.Library:Notify("Failed to reset default: delete file error")
                            end
                        end)
                        themesTab:AddButton("Refresh", function()
                            optionsTable.ThemeManager_CustomThemeList:SetValues(themeManager:ReloadCustomThemes())
                            optionsTable.ThemeManager_CustomThemeList:SetValue(nil)
                        end)
                        local backgroundTab = tabs:AddTab("Background")
                        backgroundTab:AddLabel("Item Color"):AddColorPicker("SwordColor", {
                            Default = themeManager.Library.SwordColor,
                        })
                        backgroundTab:AddDropdown("ItemType", {
                            Values = {
                                "None",
                                "Sword",
                                "Cross",
                                "Heart",
                                "Catholic Cross",
                                "Orthodox Cross",
                                "Emblem",
                            },
                            Default = "Emblem",
                            Multi = false,
                            Text = "Item",
                        })
                        backgroundTab:AddSlider("SwordTransparency", {
                            Text = "Transparency",
                            Default = 0,
                            Min = 0,
                            Max = 1,
                            Rounding = 2,
                        }):AddSlider("SwordReflectance", {
                            Text = "Reflectance",
                            Default = 0,
                            Min = 0,
                            Max = 1,
                            Rounding = 2,
                        })
                        backgroundTab:AddSlider("SwordSpeed", {
                            Text = "Speed",
                            Default = 0.15,
                            Min = 0.1,
                            Max = 1,
                            Rounding = 2,
                        })
                        backgroundTab:AddDropdown("SwordMaterial", {
                            Values = {
                                "ForceField", "Neon", "Plastic", "SmoothPlastic", "Wood",
                                "WoodPlanks", "Marble", "Slate", "Concrete", "Granite",
                                "Brick", "Pebble", "Cobblestone", "Rock", "Sandstone",
                                "Basalt", "CrackedLava", "Limestone", "Pavement",
                                "CorrodedMetal", "DiamondPlate", "Foil", "Metal", "Grass",
                                "LeafyGrass", "Sand", "Fabric", "Snow", "Mud", "Ground",
                                "Asphalt", "Salt", "Ice", "Glacier", "Glass",
                            },
                            Default = "Neon",
                            Multi = false,
                            Text = "Material",
                        })
                        backgroundTab:AddDivider()
                        backgroundTab:AddLabel("Background Color"):AddColorPicker("BackColor", {
                            Default = themeManager.Library.BackColor,
                        })
                        backgroundTab:AddSlider("BackTransparency", {
                            Text = "Transparency",
                            Default = 0.7,
                            Min = 0,
                            Max = 1,
                            Rounding = 2,
                        }):AddSlider("BlurSize", {
                            Text = "Blur",
                            Default = 15,
                            Min = 0,
                            Max = 50,
                            Rounding = 0,
                        })
                        backgroundTab:AddSlider("Contrast", {
                            Text = "Contrast",
                            Default = 0,
