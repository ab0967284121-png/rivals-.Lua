                    local lowerBoundFunction = capturedValue2
                    local upperBoundFunction = capturedValue3
                    local floatStepInputFunction = capturedValue4
                    local floatStepRoundingFunction = capturedValue5
                    local eventClassDescriptor = capturedCell1.current
                    local alternateLibraryState = capturedValue6
                    local unwrapFrozenValue = capturedValue7
                    local replaceFrozenValue = capturedValue8
                    local utilityInstallerCapture = capturedValue9
                    local unusedMatchAxisCapture = capturedValue10
                    local cframeConstructor = capturedValue11
                    local vectorConstructor = capturedValue12
                    local executorEnvironment = capturedValue13
                    local makeRobloxParameter = capturedValue14
                    local fontDirectoryPrefix = "fonts/"
                    local drawings = libraryState.drawings
                    local gradientStrokeParents = {
                        drawings.silent._frame._stroke,
                        drawings.aimbot._frame._stroke,
                        drawings.aimbot_outline._frame._stroke,
                        drawings.silent_outline._frame._stroke,
                    }
                    for _, gradientParent in gradientStrokeParents do
                        Instance.new("UIGradient", gradientParent)
                    end
                    local gradientFrameParents = {
                        drawings.silent._frame,
                        drawings.aimbot._frame,
                    }
                    for _, gradientParent in gradientFrameParents do
                        Instance.new("UIGradient", gradientParent)
                    end
                    local utility = libraryState.utility
                    local clampWithDynamicBounds
                    clampWithDynamicBounds = function(_, value, argument3, argument4)
                        return math.clamp(
                            value,
                            lowerBoundFunction(argument3, argument4),
                            upperBoundFunction(argument3, argument4)
                        )
                    end
                    utility.clamp = clampWithDynamicBounds
                    local float32Step
                    float32Step = function(_, value)
                        return 2 ^ (floatStepRoundingFunction(math.log(floatStepInputFunction(value), 2)) - 23)
                    end
                    utility.float32step = float32Step
                    local registerOnCloseCallback
                    registerOnCloseCallback = function(_, callback)
                        table.insert(libraryState.on_close_callbacks, callback)
                    end
                    utility.on_close = registerOnCloseCallback
                    local eventClass = "BindableEvent"
                    local events = libraryState.events
                    events.force_cframe_change = Instance.new(eventClass)
                    events.local_highlight_changed = Instance.new(eventClass)
                    events.esp_effects_color_changed = Instance.new(eventClass)
                    events.gradient_option_changed = Instance.new(eventClass)
                    events.esp_effects_changed = Instance.new(eventClass)
                    events.esp_chams_changed = Instance.new(eventClass)
                    events.esp_color_changed = Instance.new(eventClass)
                    events.esp_fill_changed = Instance.new(eventClass)
                    events.esp_dueler_added = Instance.new(eventClass)
                    events.esp_dueler_removed = Instance.new(eventClass)
                    events.esp_remove_all = Instance.new(eventClass)
                    events.esp_name_changed = Instance.new(eventClass)
                    local spawnActorWatchdog
                    spawnActorWatchdog = function(actor)
                        local actorWatchdogLoop
                        actorWatchdogLoop = function()
                            while task.wait(9000000000) do
                                actor:GetActor()
                            end
                        end
                        task.spawn(actorWatchdogLoop)
                    end
                    local replaceFrozenTableEntry
                    replaceFrozenTableEntry = function(_, originalValue, key, replacementValue, runPreHook)
                        if runPreHook then
                            spawnActorWatchdog(originalValue)
                        end
                        local copiedValue = table.clone(unwrapFrozenValue(originalValue))
                        local previousValue = rawget(copiedValue, key)
                        setreadonly(copiedValue, false)
                        rawset(copiedValue, key, replacementValue)
                        table.freeze(copiedValue)
                        replaceFrozenValue(originalValue, copiedValue)
                        return previousValue
                    end
                    alternateLibraryState.utility.replace = replaceFrozenTableEntry
                    local findKeyByValue
                    findKeyByValue = function(_, sourceTable, soughtValue)
                        for key, value in pairs(sourceTable) do
                            if value == soughtValue then
                                return key
                            end
                        end
                    end
                    alternateLibraryState.utility.find = findKeyByValue
                    local installUtility = function(target, lowerArgument, upperArgument)
                        local lowerValue = lowerBoundFunction(lowerArgument, upperArgument)
                        local upperValue = upperBoundFunction(lowerArgument, upperArgument)
                        return utilityInstallerCapture(target, lowerValue, upperValue)
                    end
                    local matchAxis
                    matchAxis = function(_, part, point, cameraCFrame)
                        local lookVector = cameraCFrame.LookVector
                        local cameraPosition = cameraCFrame.Position
                        local partCFrame = part.CFrame
                        local halfSize = part.Size / 2
                        local projectedPoint = cameraPosition + lookVector * (point - cameraPosition).Magnitude
                        local minimumCorner = partCFrame * cframeConstructor(-halfSize)
                        local maximumCorner = partCFrame * cframeConstructor(halfSize)
                        return vectorConstructor(
                            installUtility(projectedPoint.X, minimumCorner.X, maximumCorner.X),
                            installUtility(projectedPoint.Y, minimumCorner.Y, maximumCorner.Y),
                            installUtility(projectedPoint.Z, minimumCorner.Z, maximumCorner.Z)
                        )
                    end
                    utility.match_axis = matchAxis
                    events.safe_call = Instance.new(eventClass)
                    local forwardCallback
                    forwardCallback = function(callback, ...)
                        callback(...)
                    end
                    trackRuntimeConnection(events.safe_call.Event:Connect(forwardCallback))
                    local desync = libraryState.desync
                    local getClientDesync
                    getClientDesync = function(...)
                        return
                    end
                    desync.get_client = getClientDesync
                    local getServerDesync
                    getServerDesync = function(...)
                        return
                    end
                    desync.get_server = getServerDesync
                    _G.FONT_PROGRESS = 0
                    local customFont
                    customFont = function(_, fontName, fontWeight, fontStyle, fontDefinition)
                        local fontWriter
                        fontWriter = function()
                            executorEnvironment.writefile(fontDirectoryPrefix .. fontDefinition.Id, fontDefinition.Font())
                            local familyFile = fontDirectoryPrefix .. fontName .. ".font"
                            if executorEnvironment.isfile(familyFile) then
                                executorEnvironment.delfile(familyFile)
                            end
                            local family = {
                                name = fontName,
                                faces = {
                                    {
                                        name = "Regular",
                                        weight = fontWeight,
                                        style = fontStyle,
                                        assetId = executorEnvironment.getcustomasset(fontDirectoryPrefix .. fontDefinition.Id),
                                    },
                                },
                            }
                            _G.FONT_PROGRESS = 1
                            executorEnvironment.writefile(
                                familyFile,
                                game:GetService("HttpService"):JSONEncode(family)
                            )
                            _G.FONT_PROGRESS = 2
                            return executorEnvironment.getcustomasset(familyFile)
                        end
                        local ok, value = pcall(fontWriter, fontDefinition, fontName, fontWeight, fontStyle)
                        if ok then
                            return value
                        end
                        return "rbxasset://fonts/families/Ubuntu.json"
                    end
                    utility.custom_font = customFont
                    local fonts = libraryState.fonts
                    local fontInfo = {
                        ubuntu = {
                            font = Font.new("rbxasset://fonts/families/Ubuntu.json"),
                            size = 12,
                        },
                    }
                    fonts.info = fontInfo
                    local registerFont
                    registerFont = function(fontName, fontSize, fontSource)
                        fontInfo[fontName] = {
                            font = Font.new(utility:custom_font(
                                fontName,
                                200,
                                "normal",
                                { Id = fontName, Font = fontSource }
                            )),
                            size = fontSize,
                        }
                    end
                    local fontSource744 = function()
                        return base64_decode(embeddedTrueTypeFont1)
                    end
                    registerFont("smallest pixel", 9, fontSource744)
                    local fontSource745 = function()
                        return base64_decode(embeddedTrueTypeFont2)
                    end
                    registerFont("proggy clean", 12, fontSource745)
                    local fontSource746 = function()
                        return base64_decode(embeddedTrueTypeFont5)
                    end
                    registerFont("pixel arial", 10, fontSource746)
                    local fontSource747 = function()
                        return base64_decode(embeddedTrueTypeFont4)
                    end
                    registerFont("proggy tiny", 9, fontSource747)
                    local fontSource748 = function()
                        return base64_decode(embeddedTrueTypeFont3)
                    end
                    registerFont("tahoma", 12, fontSource748)
                    local fontSource749 = function()
                        return base64_decode(embeddedOpenTypeFont2)
                    end
                    registerFont("monocraft", 11, fontSource749)
                    local fontSource750 = function()
                        return base64_decode(embeddedOpenTypeFont3)
                    end
                    registerFont("monocraft bold", 11, fontSource750)
                    fonts.list = {}
                    for fontName, info in pairs(fontInfo) do
                        table.insert(fonts.list, fontName)
                        game:GetService("TextService"):GetTextBoundsAsync(makeRobloxParameter(
                            "GetTextBoundsParams",
                            {
                                Text = "\\",
                                Size = info.size,
                                Font = info.font,
                                Width = math.huge,
                            }
                        ))
                    end
                    local compareFontNameLength
                    compareFontNameLength = function(left, right)
                        return #left > #right
                    end
                    table.sort(fonts.list, compareFontNameLength)
                    local applyFont = function(textObject, fontName)
                        local info = fontInfo[fontName]
                        if not info then
                            return
                        end
                        textObject.TextSize, textObject.FontFace = info.size, info.font
                    end
                    utility.apply_font = applyFont
                    return
                end
            end)(localSlot1_77, localSlot1_69, sharedSlot1_66.current, localSlot1_65, localSlot1_59, sharedSlot1_8, localSlot1_78, localSlot1_31, sharedSlot1_30.current, localSlot1_63, sharedSlot1_47.current, localSlot1_53, sharedSlot1_54.current, localSlot1_37, localSlot1_72)
        end
        sharedSlot1_89.current()
        sharedSlot1_89.current = {}
        sharedSlot1_90.current = {}
        sharedSlot1_91.current = getfenv().cloneref
        if not (sharedSlot1_91.current) then
          do
              sharedSlot1_91.current = function(localSlot435_1)
                  local localSlot435_2
                  localSlot435_2 = localSlot435_1
                  return localSlot435_2
              end
          end
        end
        sharedSlot1_92.current = sharedSlot1_91.current
        sharedSlot1_93.current = getfenv().game
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.GetService
        sharedSlot1_95.current = "UserInputService"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current))
        sharedSlot1_93.current = sharedSlot1_91.current
        sharedSlot1_94.current = getfenv().game
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.GetService
        sharedSlot1_96.current = "TextService"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current))
        sharedSlot1_94.current = getfenv().UE_GUI_HOST()
        sharedSlot1_95.current = sharedSlot1_91.current
        sharedSlot1_96.current = getfenv().game
        sharedSlot1_97.current = sharedSlot1_96.current
        sharedSlot1_96.current = sharedSlot1_96.current.GetService
        sharedSlot1_98.current = "Teams"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current))
        sharedSlot1_96.current = sharedSlot1_91.current
        sharedSlot1_97.current = getfenv().game
        sharedSlot1_98.current = sharedSlot1_97.current
        sharedSlot1_97.current = sharedSlot1_97.current.GetService
        sharedSlot1_99.current = "Players"
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current))
        sharedSlot1_97.current = (sharedSlot1_91.current)
        sharedSlot1_98.current = getfenv().game
        sharedSlot1_99.current = sharedSlot1_98.current
        sharedSlot1_98.current = sharedSlot1_98.current.GetService
        localSlot1_100 = "RunService"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100))
        sharedSlot1_98.current = sharedSlot1_91.current
        sharedSlot1_99.current = getfenv().game
        localSlot1_100 = sharedSlot1_99.current
        sharedSlot1_99.current = sharedSlot1_99.current.GetService
        sharedSlot1_101.current = "TweenService"
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current(localSlot1_100, sharedSlot1_101.current))
        sharedSlot1_99.current = sharedSlot1_97.current.RenderStepped
        localSlot1_100 = sharedSlot1_96.current.LocalPlayer
        sharedSlot1_101.current = sharedSlot1_91.current
        sharedSlot1_103.current = localSlot1_100
        sharedSlot1_102.current = localSlot1_100.GetMouse
        sharedSlot1_101.current = sharedSlot1_101.current(sharedSlot1_102.current(sharedSlot1_103.current))
        sharedSlot1_102.current = sharedSlot1_91.current
        sharedSlot1_103.current = getfenv().game
        sharedSlot1_104.current = sharedSlot1_103.current
        sharedSlot1_103.current = sharedSlot1_103.current.GetService
        localSlot1_105 = "ContextActionService"
        sharedSlot1_102.current = sharedSlot1_102.current(sharedSlot1_103.current(sharedSlot1_104.current, localSlot1_105))
        sharedSlot1_103.current = getfenv().protectgui
        if not (sharedSlot1_103.current) then
          sharedSlot1_103.current = getfenv().syn
          if not (not sharedSlot1_103.current) then
            sharedSlot1_103.current = getfenv().syn
            sharedSlot1_103.current = sharedSlot1_103.current.protect_gui
          end
        end
        if not (sharedSlot1_103.current) then
          do
              sharedSlot1_103.current = function(...)
                  return
              end
          end
        end
        sharedSlot1_104.current = getfenv().Instance
        sharedSlot1_104.current = sharedSlot1_104.current.new
        localSlot1_105 = "ScreenGui"
        sharedSlot1_104.current = sharedSlot1_104.current(localSlot1_105)
        localSlot1_105 = sharedSlot1_103.current
        localSlot1_106 = sharedSlot1_104.current
        localSlot1_105(localSlot1_106)
        localSlot1_105 = getfenv().Enum
        localSlot1_105 = localSlot1_105.ZIndexBehavior
        localSlot1_105 = localSlot1_105.Global
        sharedSlot1_104.current.ZIndexBehavior = localSlot1_105
        sharedSlot1_104.current.Parent = sharedSlot1_94.current
        sharedSlot1_104.current.ResetOnSpawn = false
        sharedSlot1_104.current.DisplayOrder = 20
        localSlot1_105 = getfenv().game
        localSlot1_106 = localSlot1_105
        localSlot1_105 = localSlot1_105.GetObjects
        sharedSlot1_107.current = "rbxassetid://93615626116769"
        localSlot1_105 = localSlot1_105(localSlot1_106, sharedSlot1_107.current)
        localSlot1_105 = localSlot1_105[1]
        localSlot1_106 = getfenv().Instance
        localSlot1_106 = localSlot1_106.new
        sharedSlot1_107.current = "BlurEffect"
        localSlot1_106 = localSlot1_106(sharedSlot1_107.current)
        sharedSlot1_107.current = getfenv().Instance
        sharedSlot1_107.current = sharedSlot1_107.current.new
        sharedSlot1_108.current = "ColorCorrectionEffect"
        sharedSlot1_107.current = sharedSlot1_107.current(sharedSlot1_108.current)
        sharedSlot1_108.current = getfenv().workspace
        sharedSlot1_108.current = sharedSlot1_108.current.CurrentCamera
        localSlot1_106.Parent = sharedSlot1_108.current
        sharedSlot1_108.current = getfenv().workspace
        sharedSlot1_108.current = sharedSlot1_108.current.CurrentCamera
        sharedSlot1_107.current.Parent = sharedSlot1_108.current
        localSlot1_105.DisplayOrder = 2
        localSlot1_105.Enabled = false
        sharedSlot1_107.current.Enabled = false
        localSlot1_106.Enabled = false
        localSlot1_105.Parent = sharedSlot1_94.current
        sharedSlot1_108.current = {}
        sharedSlot1_109.current = getfenv().getgenv
        sharedSlot1_109.current = sharedSlot1_109.current()
        sharedSlot1_109.current.Toggles = sharedSlot1_89.current
        sharedSlot1_109.current = getfenv().getgenv
        sharedSlot1_109.current = sharedSlot1_109.current()
        sharedSlot1_109.current.Options = sharedSlot1_90.current
        sharedSlot1_109.current = nil
        sharedSlot1_110.current = {}
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.Registry = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.RegistryMap = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.HudRegistry = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 255
        sharedSlot1_113.current = 255
        sharedSlot1_114.current = 255
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.FontColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 24
        sharedSlot1_113.current = 24
        sharedSlot1_114.current = 24
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.MainColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 14
        sharedSlot1_113.current = 14
        sharedSlot1_114.current = 14
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.BackgroundColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 255
        sharedSlot1_113.current = 255
        sharedSlot1_114.current = 255
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.AccentColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 31
        sharedSlot1_113.current = 31
        sharedSlot1_114.current = 31
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.OutlineColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 255
        sharedSlot1_113.current = 255
        sharedSlot1_114.current = 255
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.RiskColor = sharedSlot1_111.current
        sharedSlot1_110.current.Contrast = 0
        sharedSlot1_110.current.Saturation = 0
        sharedSlot1_110.current.Brightness = 0
        sharedSlot1_110.current[("ItemType")] = ("Emblem")
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.new
        sharedSlot1_111.current = sharedSlot1_111.current()
        sharedSlot1_110.current.BackColor = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.fromRGB
        sharedSlot1_112.current = 255
        sharedSlot1_113.current = 255
        sharedSlot1_114.current = 255
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.SwordColor = sharedSlot1_111.current
        sharedSlot1_110.current.SwordMaterial = "Neon"
        sharedSlot1_110.current.SwordTransparency = 0
        sharedSlot1_110.current.SwordReflectance = 0
        sharedSlot1_110.current.SwordSpeed = 0.15
        sharedSlot1_110.current.BlurSize = 15
        sharedSlot1_111.current = getfenv().Color3
        sharedSlot1_111.current = sharedSlot1_111.current.new
        sharedSlot1_112.current = 0
        sharedSlot1_113.current = 0
        sharedSlot1_114.current = 0
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current, sharedSlot1_114.current)
        sharedSlot1_110.current.Black = sharedSlot1_111.current
        sharedSlot1_111.current = getfenv().Enum
        sharedSlot1_111.current = sharedSlot1_111.current.Font
        sharedSlot1_111.current = sharedSlot1_111.current.RobotoMono
        sharedSlot1_110.current.Font = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.OpenedFrames = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.DependencyBoxes = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_111.current.Transparency = 0
        sharedSlot1_111.current.BarSide = "Left"
        sharedSlot1_110.current.NotificationStyle = sharedSlot1_111.current
        sharedSlot1_110.current.KeypickerListVisible = true
        sharedSlot1_110.current.KeypickerListMode = "All"
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.Events = sharedSlot1_111.current
        sharedSlot1_111.current = {}
        sharedSlot1_110.current.Signals = sharedSlot1_111.current
        sharedSlot1_110.current.ScreenGui = sharedSlot1_104.current
        sharedSlot1_110.current.ActiveTab = localSlot1_0
        sharedSlot1_110.current.Toggled = false
        sharedSlot1_111.current = getfenv().Vector2
        sharedSlot1_111.current = sharedSlot1_111.current.new
        sharedSlot1_112.current = 550
        sharedSlot1_113.current = 300
        sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current)
        sharedSlot1_110.current.MinSize = sharedSlot1_111.current
        sharedSlot1_110.current.IsMobile = false
        sharedSlot1_111.current = getfenv().Enum
        sharedSlot1_111.current = sharedSlot1_111.current.Platform
        sharedSlot1_111.current = sharedSlot1_111.current.None
        sharedSlot1_110.current.DevicePlatform = sharedSlot1_111.current
        sharedSlot1_110.current.IsDragging = false
        sharedSlot1_110.current.CanDrag = true
        sharedSlot1_110.current.CantDragForced = false
        sharedSlot1_110.current.BlockInput = false
        sharedSlot1_110.current.NotificationsDisabled = false
        sharedSlot1_110.current.ShowToggleFrameInKeybinds = false
        sharedSlot1_110.current.TotalTabs = 0
        sharedSlot1_111.current = getfenv().pcall
        do
            sharedSlot1_112.current = (function(capturedValue1, capturedValue2)
                return function(...)
                    local devicePlatform = capturedValue2:GetPlatform()
                    capturedValue1.DevicePlatform = devicePlatform
                    return
                end
            end)(sharedSlot1_110.current, sharedSlot1_92.current)
        end
        sharedSlot1_111.current(sharedSlot1_112.current)
        sharedSlot1_111.current = sharedSlot1_110.current.DevicePlatform
        sharedSlot1_112.current = getfenv().Enum
        sharedSlot1_112.current = sharedSlot1_112.current.Platform
        sharedSlot1_112.current = sharedSlot1_112.current.Android
        sharedSlot1_111.current = sharedSlot1_111.current == sharedSlot1_112.current
        if not (sharedSlot1_111.current) then
          sharedSlot1_111.current = sharedSlot1_110.current.DevicePlatform
          sharedSlot1_112.current = getfenv().Enum
          sharedSlot1_112.current = sharedSlot1_112.current.Platform
          sharedSlot1_112.current = sharedSlot1_112.current.IOS
          sharedSlot1_111.current = sharedSlot1_111.current == sharedSlot1_112.current
        end
        sharedSlot1_110.current.IsMobile = sharedSlot1_111.current
        sharedSlot1_111.current = sharedSlot1_110.current.IsMobile
        if not (not sharedSlot1_111.current) then
          sharedSlot1_111.current = getfenv().Vector2
          sharedSlot1_111.current = (sharedSlot1_111.current[("new")])
          sharedSlot1_112.current = 550
          sharedSlot1_113.current = 200
          sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current, sharedSlot1_113.current)
          sharedSlot1_110.current.MinSize = sharedSlot1_111.current
        end
        sharedSlot1_111.current = false
        sharedSlot1_112.current = nil
        sharedSlot1_113.current = nil
        sharedSlot1_114.current = {}
        sharedSlot1_115.current = {}
        do
            sharedSlot1_116.current = (function(capturedValue1, capturedCell1, capturedCell2, capturedValue2, capturedValue3, capturedValue4, capturedValue5, capturedCell3, capturedCell4, capturedValue6, capturedValue7, capturedCell5, capturedCell6, capturedValue8, capturedValue9, capturedCell7, capturedValue10, capturedValue11, capturedValue12, capturedValue13, capturedValue14, capturedValue15, capturedValue16, capturedValue17)
                return function()
                    capturedCell4.current = function()
                        local localValue1 = capturedValue16:GetPlayers()
                        for loopIndex1 = 1, #localValue1 do
                            localValue1[loopIndex1] = localValue1[loopIndex1].Name
                        end
                        table.sort(localValue1, function(argument1, argument2)
                            return argument1 < argument2
                        end)
                        return localValue1
                    end
                    capturedCell5.current = function()
                        local localValue2 = capturedValue15:GetTeams()
                        for loopIndex2 = 1, #localValue2 do
                            localValue2[loopIndex2] = localValue2[loopIndex2].Name
                        end
                        table.sort(localValue2, function(argument3, argument4)
                            return argument3 < argument4
                        end)
                        return localValue2
                    end
                    function capturedValue1:SafeCallback(argument5, ...)
                        if (not argument5) then
                            return
                        end
                        if not capturedValue1.NotifyOnError then
                            return argument5(...)
                        end
                        local localValue3, localValue4 = pcall(argument5, ...)
                        if not localValue3 then
                            local localValue5, localValue6 = localValue4:find(':%d+: ')
                            if not localValue6 then
                                return capturedValue1:Notify(localValue4)
                            end
                            return capturedValue1:Notify(localValue4:sub(localValue6 + 1), 3)
                        end
                    end
                    function capturedValue1:AttemptSave()
                        if capturedValue1.SaveManager then
                            capturedValue1.SaveManager:Save()
                        end
                    end
                    function capturedValue1:Create(argument6, argument7)
                        local localValue7 = argument6
                        if typeof(argument6) == 'string' then
                            localValue7 = Instance.new(argument6)
                        end
                        for loopKey1, loopValue1 in next, argument7 do
                            local localValue8, localValue9 = pcall(function()
                                localValue7[loopKey1] = loopValue1
                            end)
                            if (not localValue8) then
                                capturedValue11(localValue9)
                            end
                        end
                        return localValue7
                    end
                    function capturedValue1:EnableFlagCopying(argument8)
                        capturedValue1.FlagCopying = argument8
                    end
                    function capturedValue1:ApplyTextStroke(argument9)
                        argument9.TextStrokeTransparency = 1
                        return capturedValue1:Create('UIStroke', {
                            Color = Color3.new(0, 0, 0),
                            Thickness = 1,
                            LineJoinMode = Enum.LineJoinMode.Miter,
                            Parent = argument9,
                        })
                    end
                    function capturedValue1:CreateLabel(argument10, argument11)
                        local localValue10 = capturedValue1:Create('TextLabel', {
                            BackgroundTransparency = 1,
                            Font = capturedValue1.Font,
                            TextColor3 = capturedValue1.FontColor,
                            TextSize = 16,
                            TextStrokeTransparency = 0,
                        })
                        capturedValue1:ApplyTextStroke(localValue10)
                        capturedValue1:AddToRegistry(localValue10, {
                            TextColor3 = 'FontColor',
                        }, argument11)
                        return capturedValue1:Create(localValue10, argument10)
                    end
                    function capturedValue1:MakeDraggable(argument12, argument13, argument14)
                        argument12.Active = true
                        trackRuntimeConnection(argument12.InputBegan:Connect(function(argument15)
                            if argument15.UserInputType == Enum.UserInputType.MouseButton1 or argument15.UserInputType == Enum.UserInputType.Touch then
                                if argument14 == true and capturedValue1.CantDragForced == true then
                                    return
                                end
                                local localValue11 = Vector2.new(capturedValue2.X - argument12.AbsolutePosition.X, capturedValue2.Y - argument12.AbsolutePosition.Y)
                                if localValue11.Y > (argument13 or 40) then
                                    return
                                end
                                while capturedValue5:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                                    argument12.Position = UDim2.new(0, capturedValue2.X - localValue11.X + (argument12.Size.X.Offset * argument12.AnchorPoint.X), 0, capturedValue2.Y - localValue11.Y + (argument12.Size.Y.Offset * argument12.AnchorPoint.Y))
                                    capturedValue3:Wait()
                                end
                            end
                        end))
                    end
                    local screengui = Instance.new('ScreenGui', getfenv().UE_GUI_HOST())
                    screengui.ResetOnSpawn = false
                    function capturedValue1:MakeDraggableOutline(argument16, argument17, argument18)
                        argument16.Active = true
                        trackRuntimeConnection(argument16.InputBegan:Connect(function(argument19)
                            if (argument19.UserInputType == Enum.UserInputType.MouseButton1) then
                                if (argument18 == true and capturedValue1.CantDragForced == true) then
                                    return
                                end
                                local localValue12 = Vector2.new(capturedValue2.X - argument16.AbsolutePosition.X, capturedValue2.Y - argument16.AbsolutePosition.Y)
                                if (localValue12.Y > (argument17 or 40)) then
                                    return
                                end
                                local localValue13 = capturedValue1:Create(capturedCell1.current, {
                                    Parent = screengui,
                                    AnchorPoint = argument16.AnchorPoint,
                                    BackgroundTransparency = 1,
                                    Size = argument16.Size,
                                    Position = argument16.Position,
                                })
                                local localValue14 = capturedValue1:Create('UIStroke', {
                                    Parent = localValue13,
                                    Color = capturedValue1.AccentColor or Color3.new(0, 0, 0),
                                })
                                capturedValue1.IsDragging = true
                                while(capturedValue5:IsMouseButtonPressed(Enum.UserInputType.MouseButton1)) do
                                    localValue13.Position = UDim2.new(0, capturedValue2.X - localValue12.X + (argument16.Size.X.Offset * argument16.AnchorPoint.X), 0, capturedValue2.Y - localValue12.Y + (argument16.Size.Y.Offset * argument16.AnchorPoint.Y))
                                    localValue14.Color = capturedValue1.AccentColor or Color3.new(0, 0, 0)
                                    capturedValue3:Wait()
                                end
                                argument16.Position = localValue13.Position
                                localValue13:Destroy()
                                capturedValue1.IsDragging = false
                            end
                            if (argument19.UserInputType == Enum.UserInputType.Touch) then
                                if (argument18 == true and capturedValue1.CantDragForced == true) then
                                    return
                                end
                                local localValue15 = Vector2.new(argument19.Position.X - argument16.AbsolutePosition.X, argument19.Position.Y - argument16.AbsolutePosition.Y)
                                if (localValue15.Y > (argument17 or 40)) then
                                    return
                                end
                                local localValue16 = capturedValue1:Create(capturedCell1.current, {
                                    Parent = screengui,
                                    AnchorPoint = argument16.AnchorPoint,
                                    BackgroundTransparency = 1,
                                    Size = argument16.Size,
                                    Position = argument16.Position,
                                })
                                local localValue17 = capturedValue1:Create('UIStroke', {
                                    Parent = localValue16,
                                    Color = capturedValue1.AccentColor or Color3.new(0, 0, 0),
                                })
                                capturedValue1.IsDragging = true
                                local localValue18 = true
                                local localValue19
                                localValue19 = trackRuntimeConnection(argument19.Changed:Connect(function()
                                    if (argument19.UserInputState == Enum.UserInputState.End) then
                                        localValue18 = false
                                    end
                                end))
                                while(localValue18) do
                                    localValue16.Position = UDim2.new(0, argument19.Position.X - localValue15.X + (argument16.Size.X.Offset * argument16.AnchorPoint.X), 0, argument19.Position.Y - localValue15.Y + (argument16.Size.Y.Offset * argument16.AnchorPoint.Y))
                                    localValue17.Color = capturedValue1.AccentColor or Color3.new(0, 0, 0)
                                    capturedValue3:Wait()
                                end
                                argument16.Position = localValue16.Position
                                if (localValue19) then
                                    localValue19:Disconnect()
                                end
                                localValue16:Destroy()
                                capturedValue1.IsDragging = false
                            end
                        end))
                    end
                    function capturedValue1:MakeDraggableUsingParent(argument20, argument21, argument22, argument23)
                        argument20.Active = true
                        if capturedValue1.IsMobile == false then
                            trackRuntimeConnection(argument20.InputBegan:Connect(function(argument24)
                                if argument24.UserInputType == Enum.UserInputType.MouseButton1 or argument24.UserInputType == Enum.UserInputType.Touch then
                                    if argument23 == true and capturedValue1.CantDragForced == true then
                                        return
                                    end
                                    local localValue20 = Vector2.new(capturedValue2.X - argument21.AbsolutePosition.X, capturedValue2.Y - argument21.AbsolutePosition.Y)
                                    if localValue20.Y > (argument22 or 40) then
                                        return
                                    end
                                    while capturedValue5:IsMouseButtonPressed(Enum.UserInputType.MouseButton1) do
                                        argument21.Position = UDim2.new(0, capturedValue2.X - localValue20.X + (argument21.Size.X.Offset * argument21.AnchorPoint.X), 0, capturedValue2.Y - localValue20.Y + (argument21.Size.Y.Offset * argument21.AnchorPoint.Y))
                                        capturedValue3:Wait()
                                    end
                                end
                            end))
                        else
                            capturedValue1:MakeDraggable(argument21, argument22, argument23)
                        end
                    end
                    function capturedValue1:MakeResizable(argument25, argument26)
                        argument25.Active = true
                        local localValue21 = 25
                        local localValue22 = 0.5
                        local localValue23 = capturedValue1:Create(capturedCell1.current, {
                            SizeConstraint = Enum.SizeConstraint.RelativeXX,
                            BackgroundColor3 = Color3.new(0, 0, 0),
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(0, 30, 0, 30),
                            Position = UDim2.new(1, -30, 1, -30),
                            Visible = true,
                            ClipsDescendants = true,
                            ZIndex = 1,
                            Parent = argument25,
                        })
                        local localValue24 = capturedValue1:Create('ImageButton', {
                            BackgroundColor3 = capturedValue1.AccentColor,
                            BackgroundTransparency = 1,
                            BorderSizePixel = 0,
                            Size = UDim2.new(2, 0, 2, 0),
                            Position = UDim2.new(1, -30, 1, -30),
                            ZIndex = 2,
                            Parent = localValue23,
                        })
                        local localValue25 = capturedValue1:Create('UICorner', {
                            CornerRadius = UDim.new(0.5, 0),
                            Parent = localValue24,
                        })
                        capturedValue1:AddToRegistry(localValue24, {
                            BackgroundColor3 = 'AccentColor',
                        })
                        localValue23.Size = UDim2.fromOffset(localValue21, localValue21)
                        localValue23.Position = UDim2.new(1, -localValue21, 1, -localValue21)
                        argument26 = argument26 or capturedValue1.MinSize
                        local localValue26
                        local localValue27, localValue28 = nil, capturedValue1:Create('UIStroke', {
                            Color = capturedValue1.AccentColor or Color3.new(0, 0, 0),
                        })
                        localValue28.Color = capturedValue1.AccentColor or Color3.new(0, 0, 0)
                        local function localFunction1(argument27)
                            localValue24.Position = UDim2.new()
                            localValue24.Size = UDim2.new(2, 0, 2, 0)
                            localValue24.Parent = localValue23
                            localValue24.BackgroundTransparency = argument27
                            localValue25.Parent = localValue24
                            localValue26 = nil
                            if (localValue27) then
                                localValue28.Parent = nil
                                argument25.Size = localValue27.Size
                                localValue27:Destroy()
                            end
                        end
                        if (capturedValue1.IsMobile ~= true) then
                            trackRuntimeConnection(localValue24.MouseButton1Down:Connect(function()
                                if (localValue26) then
                                    return
                                end
                                localValue26 = Vector2.new(capturedValue2.X - (argument25.AbsolutePosition.X + argument25.AbsoluteSize.X), capturedValue2.Y - (argument25.AbsolutePosition.Y + argument25.AbsoluteSize.Y))
                                localValue27 = capturedValue1:Create(capturedCell1.current, {
                                    Parent = screengui,
                                    AnchorPoint = argument25.AnchorPoint,
                                    BackgroundTransparency = 1,
                                    Size = argument25.Size,
                                    Position = argument25.Position,
                                })
                                localValue28.Parent = localValue27
                                localValue24.BackgroundTransparency = 1
                                localValue24.Size = UDim2.fromOffset(capturedValue1.ScreenGui.AbsoluteSize.X, capturedValue1.ScreenGui.AbsoluteSize.Y)
                                localValue24.Position = UDim2.new()
                                localValue25.Parent = nil
                                localValue24.Parent = capturedValue1.ScreenGui
                            end))
                            trackRuntimeConnection(localValue24.MouseMoved:Connect(function()
                                if (not localValue26) then
                                    return
                                end
                                local localValue29 = Vector2.new(capturedValue2.X - localValue26.X, capturedValue2.Y - localValue26.Y)
                                local localValue30 = Vector2.new(math.clamp(localValue29.X - argument25.AbsolutePosition.X, argument26.X, math.huge), math.clamp(localValue29.Y - argument25.AbsolutePosition.Y, argument26.Y, math.huge))
                                localValue27.Size = UDim2.fromOffset(localValue30.X, localValue30.Y)
                            end))
                            trackRuntimeConnection(localValue24.MouseButton1Up:Connect(function()
                                localFunction1(localValue22)
                            end))
                        else
                            trackRuntimeConnection(localValue24.InputBegan:Connect(function(argument28)
                                if (argument28.UserInputType ~= Enum.UserInputType.Touch) then
                                    return
                                end
                                if (localValue26) then
                                    return
                                end
                                localValue26 = Vector2.new(argument28.Position.X - (argument25.AbsolutePosition.X + argument25.AbsoluteSize.X), argument28.Position.Y - (argument25.AbsolutePosition.Y + argument25.AbsoluteSize.Y))
                                localValue27 = capturedValue1:Create(capturedCell1.current, {
                                    Parent = screengui,
                                    AnchorPoint = argument25.AnchorPoint,
                                    BackgroundTransparency = 1,
                                    Size = argument25.Size,
                                    Position = argument25.Position,
                                })
                                localValue28.Parent = localValue27
                            end))
                            trackRuntimeConnection(localValue24.InputChanged:Connect(function(argument29)
                                if (argument29.UserInputType ~= Enum.UserInputType.Touch) then
                                    return
                                end
                                if (not localValue26) then
                                    return
                                end
                                local localValue31 = Vector2.new(argument29.Position.X - localValue26.X, argument29.Position.Y - localValue26.Y)
                                local localValue32 = Vector2.new(math.clamp(localValue31.X - argument25.AbsolutePosition.X, argument26.X, math.huge), math.clamp(localValue31.Y - argument25.AbsolutePosition.Y, argument26.Y, math.huge))
                                localValue27.Size = UDim2.fromOffset(localValue32.X, localValue32.Y)
                            end))
                            trackRuntimeConnection(localValue24.InputEnded:Connect(function(argument30)
                                if (argument30.UserInputType ~= Enum.UserInputType.Touch) then
                                    return
                                end
                                localFunction1(localValue22)
                            end))
                        end
                        localFunction1(localValue22)
                    end
                    function capturedValue1:AddToolTip(argument31, argument32)
                        local localValue33, localValue34 = capturedValue1:GetTextBounds(argument31, capturedValue1.Font, 14)
                        local localValue35 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.MainColor,
                            BorderColor3 = capturedValue1.OutlineColor,
                            Size = UDim2.fromOffset(localValue33 + 5, localValue34 + 4),
                            ZIndex = 100,
                            Parent = capturedValue1.ScreenGui,
                            Visible = false,
                        })
                        local localValue36 = capturedValue1:CreateLabel({
                            Position = UDim2.fromOffset(3, 1),
                            Size = UDim2.fromOffset(localValue33, localValue34),
                            TextSize = 14,
                            Text = argument31,
                            TextColor3 = capturedValue1.FontColor,
                            TextXAlignment = Enum.TextXAlignment.Left,
                            ZIndex = localValue35.ZIndex + 1,
                            Parent = localValue35,
                        })
                        capturedValue1:AddToRegistry(localValue35, {
                            BackgroundColor3 = 'MainColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        capturedValue1:AddToRegistry(localValue36, {
                            TextColor3 = 'FontColor',
                        })
                        local localValue37 = false
                        trackRuntimeConnection(argument32.MouseEnter:Connect(function()
                            if capturedValue1:MouseIsOverOpenedFrame() then
                                return
                            end
                            localValue37 = true
                            localValue35.Position = UDim2.fromOffset(capturedValue2.X + 15, capturedValue2.Y + 12)
                            localValue35.Visible = true
                            while localValue37 do
                                capturedValue13.Heartbeat:Wait()
                                localValue35.Position = UDim2.fromOffset(capturedValue2.X + 15, capturedValue2.Y + 12)
                            end
                        end))
                        trackRuntimeConnection(argument32.MouseLeave:Connect(function()
                            localValue37 = false
                            localValue35.Visible = false
                        end))
                        if capturedCell6.current then
                            trackRuntimeConnection(capturedCell6.current:GetPropertyChangedSignal('Visible'):Connect(function()
                                if capturedCell6.current.Visible == false then
                                    localValue37 = false
                                    localValue35.Visible = false
                                end
                            end))
                        end
                    end
                    function capturedValue1:OnHighlight(argument33, argument34, argument35, argument36, argument37)
                        local function localFunction2()
                            local localValue38 = capturedValue1.RegistryMap[argument34]
                            for loopKey2, loopValue2 in next, argument36 do
                                argument34[loopKey2] = capturedValue1[loopValue2] or loopValue2
                                if localValue38 and localValue38.Properties[loopKey2] then
                                    localValue38.Properties[loopKey2] = loopValue2
                                end
                            end
                        end
                        local function localFunction3()
                            if argument37 and not argument37() then
                                localFunction2()
                                return
                            end
                            local localValue39 = capturedValue1.RegistryMap[argument34]
                            for loopKey3, loopValue3 in next, argument35 do
                                argument34[loopKey3] = capturedValue1[loopValue3] or loopValue3
                                if localValue39 and localValue39.Properties[loopKey3] then
                                    localValue39.Properties[loopKey3] = loopValue3
                                end
                            end
                        end
                        trackRuntimeConnection(argument33.MouseEnter:Connect(function()
                            localFunction3()
                        end))
                        trackRuntimeConnection(argument33.MouseMoved:Connect(function()
                            localFunction3()
                        end))
                        trackRuntimeConnection(argument33.MouseLeave:Connect(function()
                            localFunction2()
                        end))
                    end
                    function capturedValue1:MouseIsOverOpenedFrame()
                        for loopKey4, loopValue4 in next, capturedValue1.OpenedFrames do
                            local localValue40, localValue41 = loopKey4.AbsolutePosition, loopKey4.AbsoluteSize
                            if capturedValue2.X >= localValue40.X and capturedValue2.X <= localValue40.X + localValue41.X and capturedValue2.Y >= localValue40.Y and capturedValue2.Y <= localValue40.Y + localValue41.Y then
                                return true
                            end
                        end
                    end
                    function capturedValue1:IsMouseOverFrame(argument38)
                        local localValue42, localValue43 = argument38.AbsolutePosition, argument38.AbsoluteSize
                        if capturedValue2.X >= localValue42.X and capturedValue2.X <= localValue42.X + localValue43.X and capturedValue2.Y >= localValue42.Y and capturedValue2.Y <= localValue42.Y + localValue43.Y then
                            return true
                        end
                    end
                    function capturedValue1:UpdateDependencyBoxes()
                        for loopKey5, loopValue5 in next, capturedValue1.DependencyBoxes do
                            loopValue5:Update()
                        end
                    end
                    function capturedValue1:MapValue(argument39, argument40, argument41, argument42, argument43)
                        return (1 - ((argument39 - argument40) / (argument41 - argument40))) * argument42 + ((argument39 - argument40) / (argument41 - argument40)) * argument43
                    end
                    function capturedValue1:GetTextBounds(argument44, argument45, argument46, argument47)
                        local localValue44 = capturedValue12:GetTextSize(argument44, argument46, argument45, argument47 or Vector2.new(1920, 1080))
                        return localValue44.X, localValue44.Y
                    end
                    function capturedValue1:GetDarkerColor(argument48)
                        local localValue45, localValue46, localValue47 = Color3.toHSV(argument48)
                        return Color3.fromHSV(localValue45, localValue46, localValue47 / 1.5)
                    end
                    capturedValue1.AccentColorDark = capturedValue1:GetDarkerColor(capturedValue1.AccentColor)
                    function capturedValue1:AddToRegistry(argument49, argument50, argument51)
                        local localValue48 = #capturedValue1.Registry + 1
                        local localValue49 = {
                            Instance = argument49,
                            Properties = argument50,
                            Idx = localValue48,
                        }
                        table.insert(capturedValue1.Registry, localValue49)
                        capturedValue1.RegistryMap[argument49] = localValue49
                        if argument51 then
                            table.insert(capturedValue1.HudRegistry, localValue49)
                        end
                    end
                    function capturedValue1:RemoveFromRegistry(argument52)
                        local localValue50 = capturedValue1.RegistryMap[argument52]
                        if localValue50 then
                            for loopIndex3 = #capturedValue1.Registry, 1, -1 do
                                if capturedValue1.Registry[loopIndex3] == localValue50 then
                                    table.remove(capturedValue1.Registry, loopIndex3)
                                end
                            end
                            for loopIndex4 = #capturedValue1.HudRegistry, 1, -1 do
                                if capturedValue1.HudRegistry[loopIndex4] == localValue50 then
                                    table.remove(capturedValue1.HudRegistry, loopIndex4)
                                end
                            end
                            capturedValue1.RegistryMap[argument52] = nil
                        end
                    end
                    function capturedValue1:UpdateColorsUsingRegistry()
                        for loopKey6, loopValue6 in next, capturedValue1.Registry do
                            for loopKey7, loopValue7 in next, loopValue6.Properties do
                                if typeof(loopValue7) == 'string' then
                                    loopValue6.Instance[loopKey7] = capturedValue1[loopValue7]
                                elseif typeof(loopValue7) == 'function' then
                                    loopValue6.Instance[loopKey7] = loopValue7()
                                end
                            end
                        end
                    end
                    function capturedValue1:GiveSignal(argument53)
                        trackRuntimeConnection(argument53)
                        table.insert(capturedValue1.Signals, argument53)
                    end
                    function capturedValue1:Unload()
                        if capturedValue1.Unloaded then return end
                        capturedValue1.Unloaded = true
                        disconnectRuntimeCallbacks()
                        for loopIndex5 = #capturedValue1.Signals, 1, -1 do
                            local localValue51 = table.remove(capturedValue1.Signals, loopIndex5)
                            localValue51:Disconnect()
                        end
                        if capturedValue1.OnUnload then
                            capturedValue1.OnUnload()
                        end
                        capturedValue8:UnbindAction('Freeze')
                        capturedValue10:Destroy()
                        capturedValue14:Destroy()
                        capturedValue4:Destroy()
                        capturedValue6:Destroy()
                    end
                    function capturedValue1:CreateEvent(argument54)
                        self.Events[argument54] = Instance.new(capturedCell2.current)
                    end
                    function capturedValue1:FireEvent(argument55, ...)
                        self.Events[argument55]:Fire(...)
                    end
                    function capturedValue1:OnEvent(argument56)
                        return self.Events[argument56].Event
                    end
                    function capturedValue1:OnUnload(argument57)
                        capturedValue1.OnUnload = argument57
                    end
                    local localValue52 = {}
                    function capturedValue1:BindToInput(argument58, argument59)
                        localValue52[argument58] = localValue52[argument58] or {}
                        table.insert(localValue52[argument58], argument59)
                    end
                    capturedValue1:GiveSignal(trackRuntimeConnection(capturedValue5.InputBegan:Connect(function(argument60, ...)
                        if (not capturedCell3.current) then
                            return
                        end
                        local localValue53 = localValue52[argument60.KeyCode] or localValue52[argument60.UserInputType]
                        if (localValue53) then
                            for loopKey8, loopValue8 in pairs(localValue53)do
                                task.spawn(loopValue8, argument60, ...)
                            end
                        end
                    end)))
                    function capturedValue1:AddContextMenu(argument61, argument62)
                        local localValue54 = {Visible = false}
                        localValue54.Options = {}
                        localValue54.Container = capturedValue1:Create('ImageButton', {
                            BorderColor3 = Color3.new(),
                            ZIndex = 14,
                            Visible = false,
                            Parent = capturedValue6,
                            Image = '',
                            Active = false,
                            AutoButtonColor = false,
                        })
                        localValue54.Inner = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.BackgroundColor,
                            BorderColor3 = capturedValue1.OutlineColor,
                            BorderMode = Enum.BorderMode.Inset,
                            Size = UDim2.fromScale(1, 1),
                            ZIndex = 15,
                            Parent = localValue54.Container,
                        })
                        capturedValue1:Create('UIListLayout', {
                            Name = 'Layout',
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            Parent = localValue54.Inner,
                        })
                        capturedValue1:Create('UIPadding', {
                            Name = 'Padding',
                            PaddingLeft = UDim.new(0, 0),
                            Parent = localValue54.Inner,
                        })
                        local function localFunction4()
                            localValue54.Container.Position = UDim2.fromOffset((argument61.AbsolutePosition.X + argument61.AbsoluteSize.X) + 4, argument61.AbsolutePosition.Y + 1)
                        end
                        local function localFunction5()
                            local localValue55 = 60
                            for loopKey9, loopValue9 in next, localValue54.Inner:GetChildren()do
                                if loopValue9:IsA('TextLabel') then
                                    localValue55 = math.max(localValue55, loopValue9.TextBounds.X)
                                end
                            end
                            localValue54.Container.Size = UDim2.fromOffset(localValue55 + 8, localValue54.Inner.Layout.AbsoluteContentSize.Y + 4)
                        end
                        local localValue56 = false
                        trackRuntimeConnection((argument62 or argument61).InputBegan:Connect(function(argument63)
                            if argument63.UserInputType == Enum.UserInputType.MouseButton1 and not capturedValue1:MouseIsOverOpenedFrame() then
                                return localValue54:Hide()
                            elseif argument63.UserInputType == Enum.UserInputType.MouseButton2 and not capturedValue1:MouseIsOverOpenedFrame() then
                                return localValue54:Show()
                            end
                        end))
                        capturedValue1:BindToInput(Enum.UserInputType.MouseButton1, function()
                            if localValue56 and not capturedValue1:IsMouseOverFrame(localValue54.Container) then
                                localValue54:Hide()
                            end
                        end)
                        capturedValue1:BindToInput(Enum.UserInputType.MouseButton2, function()
                            if localValue56 and not capturedValue1:IsMouseOverFrame(localValue54.Container) and not capturedValue1:IsMouseOverFrame(argument61) then
                                localValue54:Hide()
                            end
                        end)
                        task.spawn(localFunction4)
                        task.spawn(localFunction5)
                        capturedValue1:AddToRegistry(localValue54.Inner, {
                            BackgroundColor3 = 'BackgroundColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        function localValue54:Show()
                            localFunction4()
                            localFunction5()
                            localValue56 = true
                            for loopKey10, loopValue10 in next, capturedValue1.OpenedFrames do
                                if loopKey10.Name == 'Color' then
                                    loopKey10.Visible = false
                                    capturedValue1.OpenedFrames[loopKey10] = nil
                                end
                            end
                            self.Container.Visible = true
                            capturedValue1.OpenedFrames[localValue54.Container] = true
                        end
                        function localValue54:Hide()
                            localValue56 = false
                            self.Container.Visible = false
                            task.wait()
                            capturedValue1.OpenedFrames[localValue54.Container] = nil
                        end
                        function localValue54:AddOption(argument64, argument65)
                            if type(argument65) ~= 'function' then
                                argument65 = function() end
                            end
                            local localValue57 = capturedValue1:CreateLabel({
                                Active = false,
                                Size = UDim2.new(1, 0, 0, 15),
                                TextSize = 13,
                                Text = argument64,
                                ZIndex = 16,
                                Parent = self.Inner,
                                TextXAlignment = Enum.TextXAlignment.Center,
                            })
                            capturedValue1:OnHighlight(localValue57, localValue57, {
                                TextColor3 = 'AccentColor',
                            }, {
                                TextColor3 = 'FontColor',
                            })
                            trackRuntimeConnection(localValue57.InputBegan:Connect(function(argument66)
                                if argument66.UserInputType ~= Enum.UserInputType.MouseButton1 then
                                    return
                                end
                                argument65()
                            end))
                            return localValue57
                        end
                        return localValue54
                    end
                    capturedValue1:GiveSignal(trackRuntimeConnection(capturedValue6.DescendantRemoving:Connect(function(argument67)
                        if capturedCell3.current and capturedValue1.RegistryMap[argument67] then
                            capturedValue1:RemoveFromRegistry(argument67)
                        end
                    end)))
                    function capturedValue1:SetWatermarkVisibility(argument68)
                        capturedValue1.Watermark.Visible = argument68
                    end
                    function capturedValue1:SetWatermark(argument69)
                        local localValue58, localValue59 = capturedValue1:GetTextBounds(argument69, capturedValue1.Font, 14)
                        capturedValue1.Watermark.Size = UDim2.new(0, localValue58 + 15, 0, (localValue59 * 1.5) + 3)
                        capturedValue1.WatermarkText.Text = argument69
                    end
                    local localValue60 = {
                        BarPosition = {
                            Top = UDim2.new(0, -1, 0, 0),
                            Left = UDim2.new(0, -1, 0, -1),
                            Right = UDim2.new(1, -2, 0, -1),
                            Bottom = UDim2.new(0, -1, 1, -2),
                        },
                        BarSize = {
                            Top = UDim2.new(1, 3, 0, 2),
                            Left = UDim2.new(0, 3, 1, 2),
                            Right = UDim2.new(0, 3, 1, 2),
                            Bottom = UDim2.new(1, 3, 0, 2),
                        },
                    }
                    local localValue61 = capturedValue1.NotificationStyle
                    local localValue62, localValue63 = string.char, math.max
                    local localValue64 = function()
                        local localValue65 = localValue61.OverrideColor
                        if (localValue65) then
                            return localValue65()
                        end
                        return capturedValue1.MainColor, capturedValue1.AccentColor, capturedValue1.OutlineColor, capturedValue1.FontColor
                    end
                    local localValue66
                    do
                        local localValue67 = capturedValue1:Create(capturedCell1.current, {
                            BorderColor3 = Color3.new(0, 0, 0),
                            Position = UDim2.new(0, 100, 0, 10),
                            ClipsDescendants = true,
                            ZIndex = 100,
                        })
                        local localValue68 = capturedValue1:Create(capturedCell1.current, {
                            BorderMode = Enum.BorderMode.Inset,
                            Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 101,
                            Parent = localValue67,
                            Name = 'inner',
                        })
                        local localValue69 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = Color3.new(1, 1, 1),
                            BorderSizePixel = 0,
                            Position = UDim2.new(0, 1, 0, 1),
                            Size = UDim2.new(1, -2, 1, -2),
                            ZIndex = 102,
                            Parent = localValue68,
                            Name = 'inner',
                        })
                        local localValue70 = capturedValue1:Create('UIGradient', {
                            Rotation = -90,
                            Parent = localValue69,
                        })
                        local localValue71 = capturedValue1:CreateLabel({
                            Position = UDim2.new(0, 4, 0, 0),
                            Size = UDim2.new(1, -4, 1, 0),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextSize = 14,
                            ZIndex = 103,
                            Name = 'label',
                            Parent = localValue69,
                        })
                        local localValue72 = capturedValue1:Create(capturedCell1.current, {
                            BorderSizePixel = 0,
                            ZIndex = 104,
                            Name = 'bar',
                            Parent = localValue67,
                        })
                        localValue66 = localValue67
                    end
                    function capturedValue1:CreatePopout(argument70)
                        if type(argument70.Title) ~= 'string' then
                            argument70.Title = 'No title'
                        end
                        if typeof(argument70.Position) ~= 'UDim2' then
                            argument70.Position = UDim2.fromOffset(175, 50)
                        end
                        local screengui_2 = Instance.new('ScreenGui')
                        capturedValue17(screengui_2)
                        screengui_2.ZIndexBehavior = Enum.ZIndexBehavior.Global
                        screengui_2.Parent = getfenv().UE_GUI_HOST()
                        screengui_2.ResetOnSpawn = false
                        screengui_2.DisplayOrder = (argument70.ZIndex or 0) + 19
                        if argument70.Center then
                            argument70.AnchorPoint = Vector2.new(0.5, 0.5)
                            argument70.Position = UDim2.fromScale(0.5, 0.5)
                        end
                        local localValue73 = {}
                        local localValue74 = capturedValue1:Create(capturedCell1.current, {
                            AnchorPoint = argument70.AnchorPoint,
                            BackgroundColor3 = Color3.new(0, 0, 0),
                            BorderSizePixel = 0,
                            Position = argument70.Position,
                            Size = UDim2.fromOffset(argument70.Size.X, argument70.Size.Y),
                            Visible = argument70.AutoShow,
                            ZIndex = 1,
                            Parent = screengui_2,
                        })
                        if (not argument70.RemoveTopbar) then
                            capturedValue1:MakeDraggableOutline(localValue74, 25)
                        end
                        local localValue75 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.MainColor,
                            BorderColor3 = capturedValue1.OutlineColor,
                            BorderMode = Enum.BorderMode.Inset,
                            Position = UDim2.new(0, 1, 0, 1),
                            Size = UDim2.new(1, -2, 1, -2),
                            ZIndex = 1,
                            Parent = localValue74,
                        })
                        capturedValue1:AddToRegistry(localValue75, {
                            BackgroundColor3 = 'MainColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        if (not argument70.RemoveTopbar) then
                            local localValue76 = capturedValue1:CreateLabel({
                                Position = UDim2.new(0, 0, 0, 0),
                                Size = UDim2.new(1, 0, 0, 25),
                                Text = argument70.Title or '',
                                TextXAlignment = Enum.TextXAlignment.Center,
                                ZIndex = 1,
                                Font = capturedValue1.Font,
                                Parent = localValue75,
                            })
                            local localValue77 = capturedValue1:Create('TextLabel', {
                                BackgroundTransparency = 1,
                                Font = capturedValue1.Font,
                                TextColor3 = capturedValue1.AccentColor,
                                TextSize = 16,
                                TextStrokeTransparency = 0,
                                Position = UDim2.new(0, -8, 0, 0),
                                Size = UDim2.new(1, 0, 0, 25),
                                Text = argument70.Version or '',
                                RichText = true,
                                TextXAlignment = Enum.TextXAlignment.Right,
                                ZIndex = 1,
                                Parent = localValue75,
                            })
                            capturedValue1:AddToRegistry(localValue77, {
                                TextColor3 = 'AccentColor',
                            })
                        end
                        local localValue78 = argument70.RemoveTopbar and 8 or 25
                        local localValue79 = argument70.RemoveTopbar and -16 or -33
                        local localValue80 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.BackgroundColor,
                            BorderColor3 = capturedValue1.OutlineColor,
                            Position = UDim2.new(0, 8, 0, localValue78),
                            Size = UDim2.new(1, -16, 1, localValue79),
                            ZIndex = 1,
                            Parent = localValue75,
                        })
                        capturedValue1:AddToRegistry(localValue80, {
                            BackgroundColor3 = 'BackgroundColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        local localValue81 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.BackgroundColor,
                            BorderColor3 = Color3.new(0, 0, 0),
                            BorderMode = Enum.BorderMode.Inset,
                            Position = UDim2.new(0, 0, 0, 0),
                            Size = UDim2.new(1, 0, 1, 0),
                            ZIndex = 1,
                            Parent = localValue80,
                        })
                        capturedValue1:AddToRegistry(localValue81, {
                            BackgroundColor3 = 'BackgroundColor',
                        })
                        local localValue82 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundColor3 = capturedValue1.BackgroundColor,
                            BorderColor3 = capturedValue1.OutlineColor,
                            Position = UDim2.new(0, 8, 0, 8),
                            Size = UDim2.new(1, -16, 1, -16),
                            ZIndex = 2,
                            Visible = true,
                            Parent = localValue81,
                        })
                        local localValue83 = capturedValue1:Create(capturedCell1.current, {
                            BackgroundTransparency = 1,
                            Parent = localValue82,
                            Size = UDim2.fromScale(1, 1),
                            Position = UDim2.fromOffset(2, 2),
                        })
                        capturedValue1:Create('UIListLayout', {
                            Padding = UDim.new(0, 0),
                            FillDirection = Enum.FillDirection.Vertical,
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            Parent = localValue83,
                        })
                        capturedValue1:AddToRegistry(localValue82, {
                            BackgroundColor3 = 'BackgroundColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        capturedValue1:AddToRegistry(localValue83, {
                            BackgroundColor3 = 'MainColor',
                            BorderColor3 = capturedCell7.current,
                        })
                        localValue73.Holder = localValue74
                        localValue73.Container = localValue83
                        function localValue73:Resize()
                            local localValue84 = 0
                            for loopKey11, loopValue11 in next, localValue83:GetChildren()do
                                if (not loopValue11:IsA('UIListLayout')) and loopValue11.Visible then
                                    localValue84 = localValue84 + loopValue11.AbsoluteSize.Y
                                end
                            end
                            localValue74.Size = UDim2.fromOffset(argument70.Size.X, 16 + localValue84 + (localValue83.AbsolutePosition.Y - localValue74.AbsolutePosition.Y))
                        end
                        function localValue73:Toggle()
                            localValue74.Visible = not localValue74.Visible
                        end
                        function localValue73:GetSize()
                            return localValue83.AbsoluteSize
                        end
                        trackRuntimeConnection(localValue83:GetPropertyChangedSignal('AbsoluteSize'):Connect(function()
                            task.wait()
                            localValue73:Resize()
                        end))
                        localValue73:Resize()
                        setmetatable(localValue73, capturedValue9)
                        return localValue73
                    end
                    local localValue85, localValue86, localValue87 = UDim2.new, ColorSequence.new, ColorSequenceKeypoint.new
                    function capturedValue1:Notify(argument71, argument72)
                        local localValue88, localValue89 = capturedValue1:GetTextBounds(argument71, capturedValue1.Font, 14)
                        localValue89 = localValue89 + 7
                        local localValue90 = localValue61.Transparency
                        local localValue91, localValue92, localValue93, localValue94 = localValue64()
                        local localValue95 = localValue66:Clone()
                        localValue95.BackgroundColor3 = localValue91
                        localValue95.Name = localValue62(256 - localValue63(1, #argument71 % 256))
                        localValue95.Size = localValue85(0, 0, 0, localValue89)
                        localValue95.Transparency = localValue90
                        local localValue96 = localValue95.inner
                        localValue96.BackgroundColor3 = localValue91
                        localValue96.BorderColor3 = localValue93
                        localValue96.Transparency = localValue90
                        local localValue97 = localValue96.inner
                        localValue97.Transparency = localValue90
                        local localValue98 = localValue97.UIGradient
                        localValue98.Color = localValue86({
                            localValue87(0, capturedValue1:GetDarkerColor(localValue91)),
                            localValue87(1, localValue91),
                        })
                        local localValue99 = localValue97.label
                        localValue99.Text = argument71
                        localValue99.TextColor3 = localValue94
                        local localValue100 = localValue95.bar
                        localValue100.BackgroundColor3 = localValue92
                        localValue100.Size = localValue60.BarSize[localValue61.BarSide] or localValue85(0, 3, 1, 2)
                        localValue100.Position = localValue60.BarPosition[localValue61.BarSide]
                        localValue95.Parent = capturedValue1.NotificationArea
                        pcall(localValue95.TweenSize, localValue95, UDim2.new(0, localValue88 + 8 + 4, 0, localValue89), 'Out', 'Quad', 0.4, true)
                        task.spawn(function()
                            wait(argument72 or 5)
                            pcall(localValue95.TweenSize, localValue95, UDim2.new(0, 0, 0, localValue89), 'Out', 'Quad', 0.4, true)
                            wait(0.4)
                            localValue95:Destroy()
                        end)
                    end
                    function capturedValue1:IsVisible()
                        return capturedCell3.current
                    end
                    capturedValue1:CreateEvent('VisibilityChanged')
                end
            end)(sharedSlot1_110.current, sharedSlot1_6, sharedSlot1_8, sharedSlot1_101.current, sharedSlot1_99.current, localSlot1_105, sharedSlot1_92.current, sharedSlot1_111, sharedSlot1_112, sharedSlot1_104.current, sharedSlot1_94.current, sharedSlot1_113, sharedSlot1_109, sharedSlot1_102.current, sharedSlot1_115.current, sharedSlot1_7, localSlot1_106, sharedSlot1_35.current, sharedSlot1_93.current, sharedSlot1_97.current, sharedSlot1_107.current, sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_103.current)
        end
        sharedSlot1_116.current()
        sharedSlot1_116.current = {}
        sharedSlot1_117.current = "AddColorPicker"
        do
            sharedSlot1_118.current = (function(capturedValue1, capturedCell1, capturedValue2, capturedCell2, capturedValue3, capturedValue4, capturedValue5, capturedValue6)
                return function(localSlot367_1, localSlot367_2, localSlot367_3)
                    local localSlot367_4, localSlot367_5, localSlot367_6, localSlot367_7, localSlot367_8, localSlot367_9, localSlot367_10, localSlot367_11, localSlot367_12, localSlot367_13, localSlot367_14, localSlot367_15, localSlot367_16, localSlot367_17, localSlot367_18, localSlot367_19, localSlot367_20, localSlot367_21, localSlot367_22, localSlot367_23, localSlot367_24, localSlot367_25, localSlot367_28, localSlot367_29, localSlot367_30, localSlot367_31, localSlot367_32, localSlot367_33, localSlot367_34, localSlot367_35, localSlot367_36
                    local sharedSlot367_26 = {}
                    local sharedSlot367_27 = {}
                    localSlot367_4 = localSlot367_1
                    localSlot367_5 = localSlot367_1.TextLabel
                    localSlot367_6 = getfenv().assert
                    localSlot367_7 = localSlot367_3.Default
                    localSlot367_8 = "AddColorPicker: Missing default value."
                    localSlot367_6(localSlot367_7, localSlot367_8)
                    localSlot367_6 = {}
                    localSlot367_7 = localSlot367_3.Default
                    localSlot367_6.Value = localSlot367_7
                    localSlot367_7 = localSlot367_3.Transparency
                    if not (localSlot367_7) then
                      localSlot367_7 = 0
                    end
                    localSlot367_6.Transparency = localSlot367_7
                    localSlot367_6.Type = "ColorPicker"
                    localSlot367_7 = getfenv()["type"]
                    localSlot367_8 = localSlot367_3.Title
                    localSlot367_7 = localSlot367_7(localSlot367_8)
                    localSlot367_7 = localSlot367_7 == "string"
                    if not (not localSlot367_7) then
                      localSlot367_7 = localSlot367_3.Title
                    end
                    if not (localSlot367_7) then
                      localSlot367_7 = "Color picker"
                    end
                    localSlot367_6.Title = localSlot367_7
                    localSlot367_7 = localSlot367_3.Transparency
                    localSlot367_7 = not localSlot367_7
                    localSlot367_7 = not localSlot367_7
                    localSlot367_6.HasTransparency = localSlot367_7
                    localSlot367_7 = localSlot367_3.Callback
                    if not (localSlot367_7) then
                      do
                          localSlot367_7 = function(localSlot703_1)
                              return
                          end
                      end
                    end
                    localSlot367_6.Callback = localSlot367_7
                    localSlot367_6.Parent = localSlot367_4
                    localSlot367_6.Idx = localSlot367_2
                    localSlot367_7 = "SetHSVFromRGB"
                    do
                        localSlot367_8 = (function(capturedValue746_1)
                            return function(localSlot704_1, localSlot704_2)
                                local localSlot704_3, localSlot704_4, localSlot704_5
                                localSlot704_3 = getfenv().Color3
                                localSlot704_3 = localSlot704_3.toHSV
                                localSlot704_4 = localSlot704_2
                                localSlot704_3, localSlot704_4, localSlot704_5 = localSlot704_3(localSlot704_4)
                                capturedValue746_1.Hue = localSlot704_3
                                capturedValue746_1.Sat = localSlot704_4
                                capturedValue746_1.Vib = localSlot704_5
                                return
                            end
                        end)(localSlot367_6)
                    end
                    localSlot367_6[localSlot367_7] = localSlot367_8
                    localSlot367_8 = localSlot367_6
                    localSlot367_7 = localSlot367_6.SetHSVFromRGB
                    localSlot367_9 = localSlot367_6.Value
                    localSlot367_7(localSlot367_8, localSlot367_9)
                    localSlot367_7 = capturedValue1
                    localSlot367_8 = localSlot367_7
                    localSlot367_7 = localSlot367_7.Create
                    localSlot367_9 = capturedCell1.current
                    localSlot367_10 = {}
                    localSlot367_11 = localSlot367_6.Value
                    localSlot367_10.BackgroundColor3 = localSlot367_11
                    localSlot367_11 = capturedValue1
                    localSlot367_12 = localSlot367_11
                    localSlot367_11 = localSlot367_11.GetDarkerColor
                    localSlot367_13 = localSlot367_6.Value
                    localSlot367_11 = localSlot367_11(localSlot367_12, localSlot367_13)
                    localSlot367_10.BorderColor3 = localSlot367_11
                    localSlot367_11 = getfenv().Enum
                    localSlot367_11 = localSlot367_11.BorderMode
                    localSlot367_11 = localSlot367_11.Inset
                    localSlot367_10.BorderMode = localSlot367_11
                    localSlot367_11 = getfenv().UDim2
                    localSlot367_11 = localSlot367_11.new
                    localSlot367_12 = 0
                    localSlot367_13 = 28
                    localSlot367_14 = 0
                    localSlot367_15 = 14
                    localSlot367_11 = localSlot367_11(localSlot367_12, localSlot367_13, localSlot367_14, localSlot367_15)
                    localSlot367_10.Size = localSlot367_11
                    localSlot367_10.ZIndex = 6
                    localSlot367_10.Parent = localSlot367_5
                    localSlot367_7 = localSlot367_7(localSlot367_8, localSlot367_9, localSlot367_10)
                    localSlot367_8 = capturedValue1
                    localSlot367_9 = localSlot367_8
                    localSlot367_8 = localSlot367_8.Create
                    localSlot367_10 = "ImageLabel"
                    localSlot367_11 = {}
                    localSlot367_11.BorderSizePixel = 0
                    localSlot367_12 = getfenv().UDim2
                    localSlot367_12 = localSlot367_12.new
                    localSlot367_13 = 0
                    localSlot367_14 = 27
                    localSlot367_15 = 0
                    localSlot367_16 = 13
                    localSlot367_12 = localSlot367_12(localSlot367_13, localSlot367_14, localSlot367_15, localSlot367_16)
                    localSlot367_11.Size = localSlot367_12
                    localSlot367_11.ZIndex = 5
                    localSlot367_11.Image = "http://www.roblox.com/asset/?id=12977615774"
                    localSlot367_12 = localSlot367_3.Transparency
                    localSlot367_12 = not localSlot367_12
                    localSlot367_12 = not localSlot367_12
                    localSlot367_11.Visible = localSlot367_12
                    localSlot367_11.Parent = localSlot367_7
                    localSlot367_8 = localSlot367_8(localSlot367_9, localSlot367_10, localSlot367_11)
                    localSlot367_9 = capturedValue1
                    localSlot367_10 = localSlot367_9
                    localSlot367_9 = localSlot367_9.Create
                    localSlot367_11 = "ImageButton"
                    localSlot367_12 = {}
                    localSlot367_12.Name = "Color"
                    localSlot367_13 = getfenv().Color3
                    localSlot367_13 = localSlot367_13.new
                    localSlot367_14 = 1
                    localSlot367_15 = 1
                    localSlot367_16 = 1
                    localSlot367_13 = localSlot367_13(localSlot367_14, localSlot367_15, localSlot367_16)
                    localSlot367_12.BackgroundColor3 = localSlot367_13
                    localSlot367_13 = getfenv().Color3
                    localSlot367_13 = localSlot367_13.new
                    localSlot367_14 = 0
                    localSlot367_15 = 0
                    localSlot367_16 = 0
                    localSlot367_13 = localSlot367_13(localSlot367_14, localSlot367_15, localSlot367_16)
                    localSlot367_12.BorderColor3 = localSlot367_13
                    localSlot367_13 = getfenv().UDim2
                    localSlot367_13 = localSlot367_13.fromOffset
                    localSlot367_14 = localSlot367_7.AbsolutePosition
                    localSlot367_14 = localSlot367_14.X
                    localSlot367_15 = localSlot367_7.AbsolutePosition
                    localSlot367_15 = localSlot367_15.Y
