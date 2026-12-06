                                            self._frame.ZIndex = newValue
                                        end
                                    end
                                end
                                
                                function lineClass:__iter()
                                    return next, self._properties
                                end
                                function lineClass:__tostring()
                                    return 'Drawing'
                                end
                                function lineClass:Destroy()
                                    drawingObjects[self._id] = nil
                                    self.__OBJECT_EXISTS = false
                                    destroyInstance(self._frame)
                                end
                                function lineClass:_updatePosition()
                                    local properties = self._properties
                                    updateLineGeometry(self._frame, properties.From, properties.To, properties.Thickness)
                                end
                                lineClass.Remove = lineClass.Destroy
                                drawingClassByName.Line = lineClass
                            end
                            do
                                local circleClass = {}
                                function circleClass.new()
                                    if (capturedCell1.current(1085) >= 7565) and (7565 <= capturedCell1.current(1085)) then
                                        nextDrawingId = nextDrawingId + 1
                                        local objectId = nextDrawingId
                                        local circleObject = setMetatable({
                                            _id = objectId,
                                            __OBJECT_EXISTS = true,
                                            _properties = {
                                                Color = newColor3(),
                                                Filled = false,
                                                NumSides = 0,
                                                Position = newVector2(),
                                                Radius = 0,
                                                Thickness = 1,
                                                Transparency = 1,
                                                Visible = false,
                                                ZIndex = 0,
                                            },
                                            _frame = createInstance(capturedCell2.current, {
                                                Name = objectId,
                                                AnchorPoint = newVector2(0.5, 0.5),
                                                BackgroundColor3 = newColor3(),
                                                BackgroundTransparency = 1,
                                                BorderSizePixel = 0,
                                                Parent = drawingGui,
                                                Position = newUDim2(),
                                                Size = newUDim2(),
                                                Visible = false,
                                                ZIndex = 0,
                                            }, {
                                                createInstance('UICorner', {
                                                    Name = '_corner',
                                                    CornerRadius = newUDim(1, 0),
                                                }),
                                                createInstance('UIStroke', {
                                                    Name = '_stroke',
                                                    Color = newColor3(),
                                                    Thickness = 1,
                                                }),
                                            }),
                                        }, circleClass)
                                        drawingObjects[objectId] = circleObject
                                        return circleObject
                                    else
                                        while true do end
                                    end
                                end
                                function circleClass:__index(propertyName)
                                    local propertyValue = self._properties[propertyName]
                                    if propertyValue ~= nil then
                                        return propertyValue
                                    end
                                    return circleClass[propertyName]
                                end
                                function circleClass:__newindex(propertyName, newValue)
                                    if self.__OBJECT_EXISTS == true then
                                        if capturedCell1.current(1603) == 7229 then
                                            local properties = self._properties
                                            if properties[propertyName] == nil or properties[propertyName] == newValue or typeof(properties[propertyName]) ~= typeof(newValue) then
                                                return
                                            end
                                            properties[propertyName] = newValue
                                            if propertyName == 'Color' then
                                                if 9871 == capturedCell6.current(8073) then
                                                    self._frame.BackgroundColor3 = newValue
                                                    self._frame._stroke.Color = newValue
                                                else
                                                    while true do end
                                                end
                                            elseif propertyName == 'Filled' then
                                                if (738 <= capturedCell3.current(6578)) and (capturedCell3.current(6578) >= 738) then
                                                    self._frame.BackgroundTransparency = newValue and 1 - properties.Transparency or 1
                                                else
                                                    while true do end
                                                end
                                            elseif propertyName == 'Position' then
                                                self._frame.Position = udim2FromOffset(newValue.X, newValue.Y)
                                            elseif propertyName == 'Radius' then
                                                self:_updateRadius()
                                            elseif propertyName == 'Thickness' then
                                                self._frame._stroke.Thickness = maxValue(newValue, 1)
                                                self:_updateRadius()
                                            elseif propertyName == 'Transparency' then
                                                self._frame._stroke.Transparency = 1 - newValue
                                                if properties.Filled then
                                                    self._frame.BackgroundTransparency = 1 - newValue
                                                end
                                            elseif propertyName == 'Visible' then
                                                self._frame.Visible = newValue
                                            elseif propertyName == 'ZIndex' then
                                                self._frame.ZIndex = newValue
                                            end
                                        else
                                            while true do end
                                        end
                                    end
                                end
                                function circleClass:__iter()
                                    return next, self._properties
                                end
                                function circleClass:__tostring()
                                    return 'Drawing'
                                end
                                function circleClass:Destroy()
                                    drawingObjects[self._id] = nil
                                    self.__OBJECT_EXISTS = false
                                    destroyInstance(self._frame)
                                end
                                function circleClass:_updateRadius()
                                    if (30197 >= capturedCell1.current(8884)) and (30197 <= capturedCell1.current(8884)) then
                                        local properties = self._properties
                                        local innerDiameter = (properties.Radius * 2) - (properties.Thickness * 2)
                                        self._frame.Size = udim2FromOffset(innerDiameter, innerDiameter)
                                    else
                                        while true do end
                                    end
                                end
                                circleClass.Remove = circleClass.Destroy
                                drawingClassByName.Circle = circleClass
                            end
                            do
                                if (capturedCell3.current(7049) >= 108) and (capturedCell3.current(7049) <= 108) then
                                    local fontFaceById = {
                                        [drawingApi.Fonts.UI] = Font.new('rbxasset://fonts/families/Arial.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                        [drawingApi.Fonts.System] = Font.new('rbxasset://fonts/families/HighwayGothic.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                        [drawingApi.Fonts.Plex] = Font.new('rbxasset://fonts/families/Roboto.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                        [drawingApi.Fonts.Monospace] = Font.new('rbxasset://fonts/families/Ubuntu.json', Enum.FontWeight.Regular, Enum.FontStyle.Normal),
                                    }
                                    local textClass = {}
                                    function textClass.new()
                                        nextDrawingId = nextDrawingId + 1
                                        local objectId = nextDrawingId
                                        local textObject = setMetatable({
                                            _id = objectId,
                                            __OBJECT_EXISTS = true,
                                            _properties = {
                                                Center = false,
                                                RichText = false,
                                                Color = newColor3(),
                                                FontFace = fontFaceById[0],
                                                Outline = false,
                                                OutlineColor = newColor3(),
                                                Position = newVector2(),
                                                Size = 12,
                                                TextSize = 12,
                                                Text = '',
                                                TextBounds = newVector2(),
                                                Transparency = 1,
                                                Visible = false,
                                                ZIndex = 0,
                                            },
                                            _frame = createInstance('TextLabel', {
                                                Name = objectId,
                                                BackgroundTransparency = 1,
                                                FontFace = fontFaceById[0],
                                                Parent = drawingGui,
                                                Position = newUDim2(),
                                                Size = newUDim2(),
                                                Text = '',
                                                TextColor3 = newColor3(),
                                                TextSize = 12,
                                                TextXAlignment = Enum.TextXAlignment.Left,
                                                TextYAlignment = Enum.TextYAlignment.Top,
                                                Visible = false,
                                                ZIndex = 0,
                                            }, {
                                                createInstance('UIStroke', {
                                                    Name = '_stroke',
                                                    Color = newColor3(),
                                                    Enabled = false,
                                                    Thickness = 1,
                                                    LineJoinMode = Enum.LineJoinMode.Miter,
                                                }),
                                            }),
                                        }, textClass)
                                        drawingObjects[objectId] = textObject
                                        return textObject
                                    end
                                    function textClass:__index(propertyName)
                                        local propertyValue = self._properties[propertyName]
                                        if propertyValue ~= nil then
                                            if capturedCell3.current(7282) ~= 810 then
                                                while true do end
                                            else
                                                return propertyValue
                                            end
                                        end
                                        return textClass[propertyName]
                                    end
                                    function textClass:__newindex(newValue, fontId)
                                        if self.__OBJECT_EXISTS == true then
                                            if (capturedCell3.current(6820) >= 332) and (capturedCell3.current(6820) <= 332) then
                                                local properties = self._properties
                                                if newValue == 'TextBounds' or properties[newValue] == nil or properties[newValue] == fontId or typeof(properties[newValue]) ~= typeof(fontId) then
                                                    return
                                                end
                                                properties[newValue] = fontId
                                                if newValue == 'Position' then
                                                    self._frame.Position = udim2FromOffset(fontId.X, fontId.Y)
                                                elseif newValue == 'Text' then
                                                    self._frame.Text = fontId
                                                    self:_updateTextBounds()
                                                elseif newValue == 'Transparency' then
                                                    self._frame.TextTransparency = 1 - fontId
                                                    self._frame._stroke.Transparency = 1 - fontId
                                                elseif (newValue == 'Size' or newValue == 'TextSize') then
                                                    if (7594 <= capturedCell6.current(5222)) and (7594 >= capturedCell6.current(5222)) then
                                                        self._frame.TextSize = fontId
                                                        self:_updateTextBounds()
                                                    else
                                                        while true do end
                                                    end
                                                elseif newValue == 'Visible' then
                                                    self._frame.Visible = fontId
                                                elseif newValue == 'Center' then
                                                    self._frame.TextXAlignment = fontId and Enum.TextXAlignment.Center or Enum.TextXAlignment.Left
                                                elseif newValue == 'Color' then
                                                    self._frame.TextColor3 = fontId
                                                elseif newValue == 'Font' then
                                                    local fontFace = fontFaceById[fontId]
                                                    self._frame.FontFace, properties.FontFace = fontFace, fontFace
                                                    self:_updateTextBounds()
                                                elseif newValue == 'Outline' then
                                                    self._frame._stroke.Enabled = fontId
                                                elseif newValue == capturedCell9.current then
                                                    self._frame._stroke.Color = fontId
                                                elseif newValue == 'ZIndex' then
                                                    self._frame.ZIndex = fontId
                                                elseif (newValue == 'FontFace') then
                                                    if capturedCell6.current(6592) == 5584 then
                                                        self._frame.FontFace = fontId
                                                        self:_updateTextBounds()
                                                    else
                                                        while true do end
                                                    end
                                                elseif (newValue == 'RichText') then
                                                    self._frame.RichText = fontId
                                                end
                                            else
                                                while true do end
                                            end
                                        end
                                    end
                                    function textClass:__iter()
                                        return next, self._properties
                                    end
                                    function textClass:__tostring()
                                        return 'Drawing'
                                    end
                                    function textClass:Destroy()
                                        drawingObjects[self._id] = nil
                                        self.__OBJECT_EXISTS = false
                                        destroyInstance(self._frame)
                                    end
                                    function textClass:_updateTextBounds()
                                        local properties = self._properties
                                        properties.TextBounds = getTextBoundsAsync(textService, createInstance('GetTextBoundsParams', {
                                            Text = properties.Text,
                                            Size = properties.Size,
                                            Font = properties.FontFace,
                                            Width = unboundedTextWidth,
                                        }))
                                    end
                                    textClass.Remove = textClass.Destroy
                                    drawingClassByName.Text = textClass
                                else
                                    while true do end
                                end
                            end
                            do
                                local squareClass = {}
                                function squareClass.new()
                                    nextDrawingId = nextDrawingId + 1
                                    local objectId = nextDrawingId
                                    local squareObject = setMetatable({
                                        _id = objectId,
                                        __OBJECT_EXISTS = true,
                                        _properties = {
                                            Color = newColor3(),
                                            Filled = false,
                                            Position = newVector2(),
                                            Size = newVector2(),
                                            Thickness = 1,
                                            Transparency = 1,
                                            Visible = false,
                                            ZIndex = 0,
                                        },
                                        _frame = createInstance(capturedCell2.current, {
                                            BackgroundColor3 = newColor3(),
                                            BackgroundTransparency = 1,
                                            BorderSizePixel = 0,
                                            Parent = drawingGui,
                                            Position = newUDim2(),
                                            Size = newUDim2(),
                                            Visible = false,
                                            ZIndex = 0,
                                        }, {
                                            createInstance('UIStroke', {
                                                Name = '_stroke',
                                                Color = newColor3(),
                                                Thickness = 1,
                                                LineJoinMode = Enum.LineJoinMode.Miter,
                                            }),
                                        }),
                                    }, squareClass)
                                    drawingObjects[objectId] = squareObject
                                    return squareObject
                                end
                                function squareClass:__index(propertyName)
                                    local propertyValue = self._properties[propertyName]
                                    if propertyValue ~= nil then
                                        return propertyValue
                                    end
                                    return squareClass[propertyName]
                                end
                                function squareClass:__newindex(propertyName, newValue)
                                    if self.__OBJECT_EXISTS == true then
                                        local properties = self._properties
                                        if properties[propertyName] == nil or properties[propertyName] == newValue or typeof(properties[propertyName]) ~= typeof(newValue) then
                                            return
                                        end
                                        properties[propertyName] = newValue
                                        if propertyName == 'Position' then
                                            self:_updateScale()
                                        elseif propertyName == 'Size' then
                                            self:_updateScale()
                                        elseif propertyName == 'Color' then
                                            self._frame.BackgroundColor3 = newValue
                                            self._frame._stroke.Color = newValue
                                        elseif propertyName == 'Filled' then
                                            if -1118 == capturedCell3.current(5065) then
                                                while true do end
                                            else
                                                self._frame.BackgroundTransparency = newValue and 1 - properties.Transparency or 1
                                            end
                                        elseif propertyName == 'Thickness' then
                                            self._frame._stroke.Thickness = newValue
                                            self:_updateScale()
                                        elseif propertyName == 'Transparency' then
                                            self._frame._stroke.Transparency = 1 - newValue
                                            if properties.Filled then
                                                if capturedCell1.current(7134) ~= 26717 then
                                                    while true do end
                                                else
                                                    self._frame.BackgroundTransparency = 1 - newValue
                                                end
                                            end
                                        elseif propertyName == 'Visible' then
                                            self._frame.Visible = newValue
                                        elseif propertyName == 'ZIndex' then
                                            self._frame.ZIndex = newValue
                                        end
                                    end
                                end
                                function squareClass:__iter()
                                    return next, self._properties
                                end
                                function squareClass:__tostring()
                                    return 'Drawing'
                                end
                                function squareClass:Destroy()
                                    drawingObjects[self._id] = nil
                                    self.__OBJECT_EXISTS = false
                                    destroyInstance(self._frame)
                                end
                                function squareClass:_updateScale()
                                    local properties = self._properties
                                    self._frame.Position = udim2FromOffset(properties.Position.X + properties.Thickness, properties.Position.Y + properties.Thickness)
                                    local thickness = properties.Thickness
                                    self._frame.Size = udim2FromOffset(properties.Size.X - thickness * 2, properties.Size.Y - thickness * 2)
                                end
                                squareClass.Remove = squareClass.Destroy
                                drawingClassByName.Square = squareClass
                            end
                            do
                                local imageClass = {}
                                function imageClass.new()
                                    nextDrawingId = nextDrawingId + 1
                                    local objectId = nextDrawingId
                                    local imageObject = setMetatable({
                                        _id = objectId,
                                        _imageId = 0,
                                        __OBJECT_EXISTS = true,
                                        _properties = {
                                            Color = newColor3(1, 1, 1),
                                            Data = '',
                                            Position = newVector2(),
                                            Rounding = 0,
                                            Size = newVector2(),
                                            Transparency = 1,
                                            Uri = '',
                                            Visible = false,
                                            ZIndex = 0,
                                        },
                                        _frame = createInstance('ImageLabel', {
                                            BackgroundTransparency = 1,
                                            BorderSizePixel = 0,
                                            Image = '',
                                            ImageColor3 = newColor3(1, 1, 1),
                                            Parent = drawingGui,
                                            Position = newUDim2(),
                                            Size = newUDim2(),
                                            Visible = false,
                                            ZIndex = 0,
                                        }, {
                                            createInstance('UICorner', {
                                                Name = '_corner',
                                                CornerRadius = newUDim(),
                                            }),
                                        }),
                                    }, imageClass)
                                    drawingObjects[objectId] = imageObject
                                    return imageObject
                                end
                                function imageClass:__index(propertyName)
                                    if 108 == capturedCell3.current(6249) then
                                        assertValue(propertyName ~= 'Data', formatString("Attempt to read writeonly property '%s'", propertyName))
                                        if propertyName == 'Loaded' then
                                            return self._frame.IsLoaded
                                        end
                                        local propertyValue = self._properties[propertyName]
                                        if propertyValue ~= nil then
                                            return propertyValue
                                        end
                                        return imageClass[propertyName]
                                    else
                                        while true do end
                                    end
                                end
                                function imageClass:__newindex(propertyName, newValue)
                                    if capturedCell3.current(2673) == 3516 then
                                        while true do end
                                    else
                                        if self.__OBJECT_EXISTS == true then
                                            local properties = self._properties
                                            if properties[propertyName] == nil or properties[propertyName] == newValue or typeof(properties[propertyName]) ~= typeof(newValue) then
                                                return
                                            end
                                            properties[propertyName] = newValue
                                            if propertyName == 'Color' then
                                                self._frame.ImageColor3 = newValue
                                            elseif propertyName == 'Data' then
                                                self:_newImage(newValue)
                                            elseif propertyName == 'Position' then
                                                self._frame.Position = udim2FromOffset(newValue.X, newValue.Y)
                                            elseif propertyName == 'Rounding' then
                                                self._frame._corner.CornerRadius = newUDim(0, newValue)
                                            elseif propertyName == 'Size' then
                                                if 27215 ~= capturedCell1.current(8145) then
                                                    while true do end
                                                else
                                                    self._frame.Size = udim2FromOffset(newValue.X, newValue.Y)
                                                end
                                            elseif propertyName == 'Transparency' then
                                                self._frame.ImageTransparency = 1 - newValue
                                            elseif propertyName == 'Uri' then
                                                self:_newImage(newValue, true)
                                            elseif propertyName == 'Visible' then
                                                self._frame.Visible = newValue
                                            elseif propertyName == 'ZIndex' then
                                                self._frame.ZIndex = newValue
                                            end
                                        end
                                    end
                                end
                                function imageClass:__iter()
                                    return next, self._properties
                                end
                                function imageClass:__tostring()
                                    return 'Drawing'
                                end
                                function imageClass:Destroy()
                                    drawingObjects[self._id] = nil
                                    self.__OBJECT_EXISTS = false
                                    destroyInstance(self._frame)
                                end
                                function imageClass:_newImage(imageSource, sourceIsUrl)
                                    spawnTask(function()
                                        self._imageId = self._imageId + 1
                                        local imageFileName = formatString('%s-%s.png', self._id, self._imageId)
                                        if sourceIsUrl then
                                            local downloadedImageData
                                            while downloadedImageData == nil do
                                                local requestSucceeded, responseOrError = pcall(httpGet, game, imageSource, true)
                                                if requestSucceeded then
                                                    downloadedImageData = responseOrError
                                                elseif string.find(string.lower(responseOrError), 'too many requests') then
                                                    task.wait(3)
                                                else
                                                    error(responseOrError, 2)
                                                    return
                                                end
                                            end
                                            self._properties.Data = imageSource
                                        else
                                            self._properties.Uri = ''
                                        end
                                        self._frame.Image = writeCustomAsset(imageFileName, imageSource)
                                    end)
                                end
                                imageClass.Remove = imageClass.Destroy
                                drawingClassByName.Image = imageClass
                            end
                            drawingApi.new = newcclosure(function(drawingType)
                                return assertValue(drawingClassByName[drawingType], formatString("Invalid drawing type '%s'", drawingType)).new()
                            end)
                            drawingApi.clear = newcclosure(function()
                                for objectId, drawingObject in drawingObjects do
                                    if drawingObject.__OBJECT_EXISTS then
                                        drawingObject:Destroy()
                                    end
                                end
                            end)
                            drawingApi.cache = drawingObjects
                        end
                        setreadonly(drawingApi, true)
                        setreadonly(drawingApi.Fonts, true)
                        return drawingApi
                    end
                end
            end)(sharedSlot1_3, sharedSlot1_6, sharedSlot1_5, sharedSlot1_26, sharedSlot1_11, sharedSlot1_4, sharedSlot1_12, sharedSlot1_10, sharedSlot1_7)
        end
        sharedSlot1_38.current = sharedSlot1_38.current()
        localSlot1_39 = sharedSlot1_29.current
        sharedSlot1_40.current = getfenv().Instance
        sharedSlot1_40.current = sharedSlot1_40.current.new
        sharedSlot1_41.current = "RemoteEvent"
        sharedSlot1_40.current = sharedSlot1_40.current(sharedSlot1_41.current)
        sharedSlot1_40.current = sharedSlot1_40.current.FireServer
        sharedSlot1_41.current = true
        localSlot1_39 = localSlot1_39(sharedSlot1_40.current, sharedSlot1_41.current)
        sharedSlot1_40.current = getfenv().game
        sharedSlot1_41.current = sharedSlot1_40.current
        sharedSlot1_40.current = sharedSlot1_40.current.GetService
        sharedSlot1_42.current = "ReplicatedStorage"
        sharedSlot1_40.current = sharedSlot1_40.current(sharedSlot1_41.current, sharedSlot1_42.current)
        sharedSlot1_41.current = getfenv().game
        sharedSlot1_42.current = sharedSlot1_41.current
        sharedSlot1_41.current = sharedSlot1_41.current.GetService
        sharedSlot1_43.current = "UserInputService"
        sharedSlot1_41.current = sharedSlot1_41.current(sharedSlot1_42.current, sharedSlot1_43.current)
        sharedSlot1_42.current = getfenv().game
        sharedSlot1_43.current = sharedSlot1_42.current
        sharedSlot1_42.current = sharedSlot1_42.current.GetService
        localSlot1_44 = "TweenService"
        sharedSlot1_42.current = sharedSlot1_42.current(sharedSlot1_43.current, localSlot1_44)
        sharedSlot1_43.current = getfenv().cloneref
        localSlot1_44 = getfenv().game
        sharedSlot1_45.current = localSlot1_44
        localSlot1_44 = localSlot1_44.GetService
        localSlot1_46 = "HttpService"
        sharedSlot1_43.current = sharedSlot1_43.current(localSlot1_44(sharedSlot1_45.current, localSlot1_46))
        localSlot1_44 = getfenv().game
        sharedSlot1_45.current = localSlot1_44
        localSlot1_44 = localSlot1_44.GetService
        localSlot1_46 = "RunService"
        localSlot1_44 = localSlot1_44(sharedSlot1_45.current, localSlot1_46)
        sharedSlot1_45.current = getfenv().game
        localSlot1_46 = sharedSlot1_45.current
        sharedSlot1_45.current = sharedSlot1_45.current.GetService
        sharedSlot1_47.current = "Players"
        sharedSlot1_45.current = sharedSlot1_45.current(localSlot1_46, sharedSlot1_47.current)
        localSlot1_46 = sharedSlot1_45.current.LocalPlayer
        sharedSlot1_47.current = getfenv().workspace
        sharedSlot1_47.current = sharedSlot1_47.current.CurrentCamera
        do
            sharedSlot1_48.current = function(localSlot384_1, ...)
                local localSlot384_3, localSlot384_4, localSlot384_5, localSlot384_6, localSlot384_7, localSlot384_8, localSlot384_9
                local controlFlow384_nestedLoopContexts = {}
                local controlFlow384_loopStep, controlFlow384_loopLimit, controlFlow384_loopCursor, controlFlow384_iteratorValue1, controlFlow384_iteratorValue2, controlFlow384_iteratorValue3
                localSlot384_3 = {}
                local controlFlow384_openListValues61 = table.pack(...)
                for controlFlow384_openListIndex61 = 1, controlFlow384_openListValues61.n do
                  localSlot384_3[1 + controlFlow384_openListIndex61 - 1] = controlFlow384_openListValues61[controlFlow384_openListIndex61]
                end
                localSlot384_4 = nil
                localSlot384_5 = nil
                controlFlow384_nestedLoopContexts[#controlFlow384_nestedLoopContexts + 1] = { step = controlFlow384_loopStep, limit = controlFlow384_loopLimit, cursor = controlFlow384_loopCursor }
                controlFlow384_loopCursor = standardCoroutine.wrap(function()
                    for iteratorKey, iteratorValue in localSlot384_3, localSlot384_4, localSlot384_5 do
                        standardCoroutine.yield(true, iteratorKey, iteratorValue)
                    end
                end)
                while true do
                  controlFlow384_iteratorValue1, controlFlow384_iteratorValue2, controlFlow384_iteratorValue3 = controlFlow384_loopCursor()
                  if controlFlow384_iteratorValue1 ~= nil then
                    localSlot384_4 = controlFlow384_iteratorValue2
                    localSlot384_5 = controlFlow384_iteratorValue3
                    localSlot384_7 = localSlot384_1
                    localSlot384_6 = localSlot384_1.WaitForChild
                    localSlot384_8 = localSlot384_5
                    localSlot384_9 = getfenv().math
                    localSlot384_9 = localSlot384_9.huge
                    if not (localSlot384_9) then
                      localSlot384_9 = nil
                    end
                    localSlot384_6 = localSlot384_6(localSlot384_7, localSlot384_8, localSlot384_9)
                    localSlot384_1 = localSlot384_6
                    continue
                  else
                    break
                  end
                end
                local controlFlow384_priorLoopContext30 = standardTable.remove(controlFlow384_nestedLoopContexts)
                controlFlow384_loopStep = controlFlow384_priorLoopContext30.step
                controlFlow384_loopLimit = controlFlow384_priorLoopContext30.limit
                controlFlow384_loopCursor = controlFlow384_priorLoopContext30.cursor
                localSlot384_3 = localSlot384_1
                return localSlot384_3
            end
        end
        sharedSlot1_49.current = nil
        sharedSlot1_50.current = sharedSlot1_48.current
        local sideTasksModule
        local playerScripts = localSlot1_46:FindFirstChild("PlayerScripts")
        if playerScripts then
          sideTasksModule = sharedSlot1_50.current(playerScripts, "Modules", "UserInterface", "SideTasks")
        else
          local getNilInstances = getfenv().getnilinstances
          if type(getNilInstances) == "function" then
            for _, candidate in ipairs(getNilInstances()) do
              if candidate:IsA("ModuleScript") and candidate.Name == "SideTasks" then
                local requireOk, moduleValue = pcall(require, candidate)
                if requireOk and type(moduleValue) == "table" and rawget(moduleValue, "_local_fighter") ~= nil then
                  sideTasksModule = candidate
                  break
                end
              end
            end
          end
        end
        assert(sideTasksModule, "SideTasks module unavailable")
        sharedSlot1_50.current = sideTasksModule
        sharedSlot1_51.current = getfenv().require
        localSlot1_52 = sharedSlot1_50.current
        sharedSlot1_51.current = sharedSlot1_51.current(localSlot1_52)
        while true do
          if sharedSlot1_49.current then
            break
          else
            localSlot1_52 = getfenv().rawget
            localSlot1_53 = sharedSlot1_51.current
            sharedSlot1_54.current = "_local_fighter"
            localSlot1_52 = localSlot1_52(localSlot1_53, sharedSlot1_54.current)
            sharedSlot1_49.current = localSlot1_52
            localSlot1_52 = getfenv().task
            localSlot1_52 = localSlot1_52.wait
            localSlot1_52()
            continue
          end
        end
        sharedSlot1_50.current = getfenv().require
        sharedSlot1_51.current = sharedSlot1_48.current
        localSlot1_52 = sharedSlot1_40.current
        localSlot1_53 = "Modules"
        sharedSlot1_54.current = "EnumLibrary"
        sharedSlot1_50.current = sharedSlot1_50.current(sharedSlot1_51.current(localSlot1_52, localSlot1_53, sharedSlot1_54.current))
        sharedSlot1_51.current = getfenv().CFrame
        sharedSlot1_51.current = sharedSlot1_51.current.fromOrientation
        localSlot1_52 = getfenv().CFrame
        localSlot1_52 = localSlot1_52.lookAt
        localSlot1_53 = getfenv().CFrame
        localSlot1_53 = localSlot1_53.new
        sharedSlot1_54.current = getfenv().Vector3
        sharedSlot1_54.current = sharedSlot1_54.current.new
        localSlot1_55 = getfenv().Vector3
        localSlot1_55 = localSlot1_55.zero
        sharedSlot1_56.current = getfenv().Vector2
        sharedSlot1_56.current = sharedSlot1_56.current.new
        sharedSlot1_57.current = getfenv().Vector2
        sharedSlot1_57.current = sharedSlot1_57.current.zero
        sharedSlot1_58.current = getfenv().table
        sharedSlot1_58.current = sharedSlot1_58.current.clear
        localSlot1_59 = getfenv().math
        localSlot1_59 = localSlot1_59.floor
        localSlot1_60 = getfenv().math
        localSlot1_60 = localSlot1_60.lerp
        localSlot1_61 = getfenv().math
        localSlot1_61 = localSlot1_61.random
        localSlot1_62 = getfenv().math
        localSlot1_62 = localSlot1_62.round
        localSlot1_63 = getfenv().math
        localSlot1_63 = localSlot1_63.clamp
        localSlot1_64 = getfenv().math
        localSlot1_64 = localSlot1_64.huge
        localSlot1_65 = getfenv().math
        localSlot1_65 = localSlot1_65.abs
        sharedSlot1_66.current = getfenv().math
        sharedSlot1_66.current = sharedSlot1_66.current.max
        localSlot1_67 = getfenv().math
        localSlot1_67 = localSlot1_67.rad
        localSlot1_68 = getfenv().math
        localSlot1_68 = localSlot1_68.deg
        localSlot1_69 = getfenv().math
        localSlot1_69 = localSlot1_69.min
        sharedSlot1_70.current = {}
        localSlot1_71 = getfenv().cloneref
        localSlot1_72 = (sharedSlot1_48.current)
        localSlot1_73 = getfenv().workspace
        sharedSlot1_74.current = "ViewModels"
        localSlot1_71 = localSlot1_71(localSlot1_72(localSlot1_73, sharedSlot1_74.current))
        sharedSlot1_70.current.viewmodels = localSlot1_71
        localSlot1_71 = getfenv().RaycastParams
        localSlot1_71 = localSlot1_71.new
        localSlot1_71 = localSlot1_71()
        localSlot1_72 = table.create(1)
        localSlot1_73 = sharedSlot1_70.current.viewmodels
        localSlot1_72[1] = localSlot1_73
        localSlot1_71.FilterDescendantsInstances = localSlot1_72
        do
            localSlot1_72 = function(localSlot221_1, localSlot221_2, ...)
                local localSlot221_4, localSlot221_5, localSlot221_6, localSlot221_7, localSlot221_8, localSlot221_9, localSlot221_10
                local controlFlow221_nestedLoopContexts = {}
                local controlFlow221_loopStep, controlFlow221_loopLimit, controlFlow221_loopCursor, controlFlow221_iteratorValue1, controlFlow221_iteratorValue2, controlFlow221_iteratorValue3
                localSlot221_4 = getfenv().Instance
                localSlot221_4 = localSlot221_4.new
                localSlot221_5 = localSlot221_1
                localSlot221_4 = localSlot221_4(localSlot221_5)
                localSlot221_5 = localSlot221_2
                if not (localSlot221_5) then
                  localSlot221_5 = {}
                end
                localSlot221_6 = nil
                localSlot221_7 = nil
                controlFlow221_nestedLoopContexts[#controlFlow221_nestedLoopContexts + 1] = { step = controlFlow221_loopStep, limit = controlFlow221_loopLimit, cursor = controlFlow221_loopCursor }
                controlFlow221_loopCursor = standardCoroutine.wrap(function()
                    for iteratorKey, iteratorValue in localSlot221_5, localSlot221_6, localSlot221_7 do
                        standardCoroutine.yield(true, iteratorKey, iteratorValue)
                    end
                end)
                while true do
                  controlFlow221_iteratorValue1, controlFlow221_iteratorValue2, controlFlow221_iteratorValue3 = controlFlow221_loopCursor()
                  if controlFlow221_iteratorValue1 ~= nil then
                    localSlot221_6 = controlFlow221_iteratorValue2
                    localSlot221_7 = controlFlow221_iteratorValue3
                    localSlot221_4[localSlot221_6] = localSlot221_7
                    continue
                  else
                    break
                  end
                end
                local controlFlow221_priorLoopContext28 = standardTable.remove(controlFlow221_nestedLoopContexts)
                controlFlow221_loopStep = controlFlow221_priorLoopContext28.step
                controlFlow221_loopLimit = controlFlow221_priorLoopContext28.limit
                controlFlow221_loopCursor = controlFlow221_priorLoopContext28.cursor
                localSlot221_5 = {}
                local controlFlow221_openListValues31 = table.pack(...)
                for controlFlow221_openListIndex31 = 1, controlFlow221_openListValues31.n do
                  localSlot221_5[1 + controlFlow221_openListIndex31 - 1] = controlFlow221_openListValues31[controlFlow221_openListIndex31]
                end
                localSlot221_6 = nil
                localSlot221_7 = nil
                controlFlow221_nestedLoopContexts[#controlFlow221_nestedLoopContexts + 1] = { step = controlFlow221_loopStep, limit = controlFlow221_loopLimit, cursor = controlFlow221_loopCursor }
                controlFlow221_loopCursor = standardCoroutine.wrap(function()
                    for iteratorKey, iteratorValue in localSlot221_5, localSlot221_6, localSlot221_7 do
                        standardCoroutine.yield(true, iteratorKey, iteratorValue)
                    end
                end)
                while true do
                  controlFlow221_iteratorValue1, controlFlow221_iteratorValue2, controlFlow221_iteratorValue3 = controlFlow221_loopCursor()
                  if controlFlow221_iteratorValue1 ~= nil then
                    localSlot221_6 = controlFlow221_iteratorValue2
                    localSlot221_7 = controlFlow221_iteratorValue3
                    localSlot221_8 = getfenv().table
                    localSlot221_8 = localSlot221_8.insert
                    localSlot221_9 = localSlot221_7
                    localSlot221_10 = localSlot221_4
                    localSlot221_8(localSlot221_9, localSlot221_10)
                    continue
                  else
                    break
                  end
                end
                local controlFlow221_priorLoopContext35 = standardTable.remove(controlFlow221_nestedLoopContexts)
                controlFlow221_loopStep = controlFlow221_priorLoopContext35.step
                controlFlow221_loopLimit = controlFlow221_priorLoopContext35.limit
                controlFlow221_loopCursor = controlFlow221_priorLoopContext35.cursor
                localSlot221_5 = localSlot221_4
                return localSlot221_5
            end
        end
        do
            localSlot1_73 = (function(capturedValue8391_1)
                return function(localSlot222_1, localSlot222_2, localSlot222_3, localSlot222_4)
                    local localSlot222_5, localSlot222_6, localSlot222_7, localSlot222_8
                    local controlFlow222_nestedLoopContexts = {}
                    local controlFlow222_loopStep, controlFlow222_loopLimit, controlFlow222_loopCursor, controlFlow222_iteratorValue1, controlFlow222_iteratorValue2, controlFlow222_iteratorValue3
                    localSlot222_5 = localSlot222_4
                    if not (not localSlot222_5) then
                      localSlot222_5 = localSlot222_4
                      localSlot222_6 = localSlot222_1
                      localSlot222_5 = localSlot222_5(localSlot222_6)
                    end
                    if not (localSlot222_5) then
                      localSlot222_5 = capturedValue8391_1.new
                      localSlot222_6 = localSlot222_1
                      localSlot222_5 = localSlot222_5(localSlot222_6)
                    end
                    localSlot222_6 = localSlot222_2
                    if not (localSlot222_6) then
                      localSlot222_6 = {}
                    end
                    localSlot222_7 = nil
                    localSlot222_8 = nil
                    controlFlow222_nestedLoopContexts[#controlFlow222_nestedLoopContexts + 1] = { step = controlFlow222_loopStep, limit = controlFlow222_loopLimit, cursor = controlFlow222_loopCursor }
                    controlFlow222_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot222_6, localSlot222_7, localSlot222_8 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow222_iteratorValue1, controlFlow222_iteratorValue2, controlFlow222_iteratorValue3 = controlFlow222_loopCursor()
                      if controlFlow222_iteratorValue1 ~= nil then
                        localSlot222_7 = controlFlow222_iteratorValue2
                        localSlot222_8 = controlFlow222_iteratorValue3
                        localSlot222_5[localSlot222_7] = localSlot222_8
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow222_priorLoopContext27 = standardTable.remove(controlFlow222_nestedLoopContexts)
                    controlFlow222_loopStep = controlFlow222_priorLoopContext27.step
                    controlFlow222_loopLimit = controlFlow222_priorLoopContext27.limit
                    controlFlow222_loopCursor = controlFlow222_priorLoopContext27.cursor
                    if not (not localSlot222_3) then
                      localSlot222_6 = getfenv().table
                      localSlot222_6 = localSlot222_6.insert
                      localSlot222_7 = localSlot222_3
                      localSlot222_8 = localSlot222_5
                      localSlot222_6(localSlot222_7, localSlot222_8)
                    end
                    localSlot222_6 = localSlot222_5
                    return localSlot222_6
                end
            end)(sharedSlot1_38.current)
        end
        sharedSlot1_75.current = sharedSlot1_47.current.WorldToViewportPoint
        do
            sharedSlot1_76.current = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(worldPosition)
                    local viewportPoint, isVisible = capturedValue3(capturedValue1, worldPosition)
                    return capturedValue2(viewportPoint.X, viewportPoint.Y), isVisible
                end
            end)(sharedSlot1_47.current, sharedSlot1_56.current, sharedSlot1_75.current)
        end
        sharedSlot1_74.current = sharedSlot1_76.current
        sharedSlot1_75, sharedSlot1_76, sharedSlot1_80, sharedSlot1_81, sharedSlot1_82, sharedSlot1_83, sharedSlot1_84, sharedSlot1_85, sharedSlot1_86, sharedSlot1_87, sharedSlot1_88, sharedSlot1_89 = { current = sharedSlot1_75.current }, { current = sharedSlot1_76.current }, { current = sharedSlot1_80.current }, { current = sharedSlot1_81.current }, { current = sharedSlot1_82.current }, { current = sharedSlot1_83.current }, { current = sharedSlot1_84.current }, { current = sharedSlot1_85.current }, { current = sharedSlot1_86.current }, { current = sharedSlot1_87.current }, { current = sharedSlot1_88.current }, { current = sharedSlot1_89.current }
        sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102 = { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }
        sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116 = { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }
        sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128 = { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }
        sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140 = { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }
        sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_75.current = nil
        sharedSlot1_76.current = nil
        localSlot1_77 = getfenv().workspace
        localSlot1_78 = getfenv().workspace
        localSlot1_78 = localSlot1_78.Raycast
        do
            localSlot1_79 = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(intervalStart, intervalEnd)
                    local matches = capturedValue1(capturedValue3, intervalStart, intervalEnd - intervalStart, capturedValue2)
                    return not matches, matches
                end
            end)(localSlot1_78, localSlot1_71, localSlot1_77)
        end
        sharedSlot1_75.current = localSlot1_79
        do
            localSlot1_79 = (function(capturedValue1, capturedValue2)
                return function(argument1, argument2, argument3)
                    return capturedValue2(capturedValue1, argument1, argument2, argument3)
                end
            end)(localSlot1_77, localSlot1_78)
        end
        sharedSlot1_76.current = localSlot1_79
        sharedSlot1_80, sharedSlot1_81, sharedSlot1_82, sharedSlot1_83, sharedSlot1_84, sharedSlot1_85, sharedSlot1_86, sharedSlot1_87, sharedSlot1_88, sharedSlot1_89, sharedSlot1_90, sharedSlot1_91 = { current = sharedSlot1_80.current }, { current = sharedSlot1_81.current }, { current = sharedSlot1_82.current }, { current = sharedSlot1_83.current }, { current = sharedSlot1_84.current }, { current = sharedSlot1_85.current }, { current = sharedSlot1_86.current }, { current = sharedSlot1_87.current }, { current = sharedSlot1_88.current }, { current = sharedSlot1_89.current }, { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        localSlot1_77 = {}
        localSlot1_77.current_vehicle = localSlot1_0
        localSlot1_78 = {}
        localSlot1_77.utility = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_79.player = localSlot1_0
        localSlot1_79.part = localSlot1_0
        localSlot1_78.silent = localSlot1_79
        localSlot1_79 = {}
        localSlot1_79.player = localSlot1_0
        localSlot1_79.part = localSlot1_0
        localSlot1_78.aimbot = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.ragebot = localSlot1_79
        localSlot1_77.target = localSlot1_78
        localSlot1_78 = {}
        localSlot1_77.on_close_callbacks = localSlot1_78
        localSlot1_78 = {}
        localSlot1_77.exploiters = localSlot1_78
        localSlot1_78 = {}
        localSlot1_77.characters = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = localSlot1_73
        sharedSlot1_80.current = "Circle"
        sharedSlot1_81.current = {}
        sharedSlot1_81.current.Radius = 100
        sharedSlot1_81.current.ZIndex = 5
        sharedSlot1_82.current = getfenv().Color3
        sharedSlot1_82.current = sharedSlot1_82.current.new
        sharedSlot1_83.current = 1
        sharedSlot1_84.current = 1
        sharedSlot1_85.current = 1
        sharedSlot1_82.current = sharedSlot1_82.current(sharedSlot1_83.current, sharedSlot1_84.current, sharedSlot1_85.current)
        sharedSlot1_81.current.Color = sharedSlot1_82.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current, sharedSlot1_81.current)
        localSlot1_78.aimbot = localSlot1_79
        localSlot1_79 = localSlot1_73
        sharedSlot1_80.current = "Circle"
        sharedSlot1_81.current = {}
        sharedSlot1_81.current.Radius = 100
        sharedSlot1_81.current.ZIndex = 5
        sharedSlot1_82.current = getfenv().Color3
        sharedSlot1_82.current = sharedSlot1_82.current.new
        sharedSlot1_83.current = 1
        sharedSlot1_84.current = 1
        sharedSlot1_85.current = 1
        sharedSlot1_82.current = sharedSlot1_82.current(sharedSlot1_83.current, sharedSlot1_84.current, sharedSlot1_85.current)
        sharedSlot1_81.current.Color = sharedSlot1_82.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current, sharedSlot1_81.current)
        localSlot1_78.silent = localSlot1_79
        localSlot1_79 = localSlot1_73
        sharedSlot1_80.current = "Circle"
        sharedSlot1_81.current = {}
        sharedSlot1_81.current.Radius = 100
        sharedSlot1_81.current.ZIndex = 4
        sharedSlot1_81.current.Thickness = 3
        sharedSlot1_82.current = getfenv().Color3
        sharedSlot1_82.current = sharedSlot1_82.current.new
        sharedSlot1_83.current = 1
        sharedSlot1_84.current = 1
        sharedSlot1_85.current = 1
        sharedSlot1_82.current = sharedSlot1_82.current(sharedSlot1_83.current, sharedSlot1_84.current, sharedSlot1_85.current)
        sharedSlot1_81.current.Color = sharedSlot1_82.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current, sharedSlot1_81.current)
        localSlot1_78.silent_outline = localSlot1_79
        localSlot1_79 = localSlot1_73
        sharedSlot1_80.current = "Circle"
        sharedSlot1_81.current = {}
        sharedSlot1_81.current.Radius = 100
        sharedSlot1_81.current.ZIndex = 4
        sharedSlot1_81.current.Thickness = 3
        sharedSlot1_82.current = getfenv().Color3
        sharedSlot1_82.current = sharedSlot1_82.current.new
        sharedSlot1_83.current = 1
        sharedSlot1_84.current = 1
        sharedSlot1_85.current = 1
        sharedSlot1_82.current = sharedSlot1_82.current(sharedSlot1_83.current, sharedSlot1_84.current, sharedSlot1_85.current)
        sharedSlot1_81.current.Color = sharedSlot1_82.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current, sharedSlot1_81.current)
        localSlot1_78.aimbot_outline = localSlot1_79
        localSlot1_79 = localSlot1_73
        sharedSlot1_80.current = "Line"
        sharedSlot1_81.current = {}
        sharedSlot1_81.current.Visible = false
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current, sharedSlot1_81.current)
        localSlot1_78.line = localSlot1_79
        localSlot1_77.drawings = localSlot1_78
        targeting_center_fov_drawings(localSlot1_77, workspace.CurrentCamera.ViewportSize / 2)
        localSlot1_78 = {}
        localSlot1_77.desync = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = getfenv().Instance
        localSlot1_79 = localSlot1_79.new
        sharedSlot1_80.current = sharedSlot1_8.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current)
        localSlot1_78.on_shoot = localSlot1_79
        localSlot1_79 = getfenv().Instance
        localSlot1_79 = localSlot1_79.new
        sharedSlot1_80.current = sharedSlot1_8.current
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current)
        localSlot1_78.on_shoot_bulk = localSlot1_79
        localSlot1_77.events = localSlot1_78
        localSlot1_78 = {}
        localSlot1_77.fonts = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.parsed = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.skin_data = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.skin_cache = localSlot1_79
        localSlot1_77.misc = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.list = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.current = localSlot1_79
        localSlot1_77.duel_cache = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        sharedSlot1_80.current = table.create(22)
        sharedSlot1_81.current = "rbxassetid://137992510437385"
        sharedSlot1_82.current = "http://www.roblox.com/asset/?id=17163754319"
        sharedSlot1_83.current = "http://www.roblox.com/asset/?id=16552866953"
        sharedSlot1_84.current = "http://www.roblox.com/asset/?id=2160514894"
        sharedSlot1_85.current = "http://www.roblox.com/asset/?id=10131954007"
        sharedSlot1_86.current = "http://www.roblox.com/asset/?id=14925398414"
        sharedSlot1_87.current = "http://www.roblox.com/asset/?id=16857574577"
        sharedSlot1_88.current = "http://www.roblox.com/asset/?id=11192999445"
        sharedSlot1_89.current = "http://www.roblox.com/asset/?id=15845428288"
        sharedSlot1_90.current = "http://www.roblox.com/asset/?id=18959028778"
        sharedSlot1_91.current = "http://www.roblox.com/asset/?id=4936211373"
        sharedSlot1_92.current = "http://www.roblox.com/asset/?id=13709061409"
        sharedSlot1_93.current = "http://www.roblox.com/asset/?id=483231231"
        sharedSlot1_94.current = "http://www.roblox.com/asset/?id=16440600505"
        sharedSlot1_95.current = "http://www.roblox.com/asset/?id=13163994293"
        sharedSlot1_96.current = "http://www.roblox.com/asset/?id=11509756389"
        sharedSlot1_97.current = "http://www.roblox.com/asset/?id=93303131285830"
        sharedSlot1_98.current = "http://www.roblox.com/asset/?id=15049808173"
        sharedSlot1_99.current = "http://www.roblox.com/asset/?id=16839825760"
        localSlot1_100 = "http://www.roblox.com/asset/?id=16454822275"
        sharedSlot1_101.current = "http://www.roblox.com/asset/?id=12570684846"
        sharedSlot1_102.current = "http://www.roblox.com/asset/?id=4500324095"
        sharedSlot1_80.current[1] = sharedSlot1_81.current
        sharedSlot1_80.current[2] = sharedSlot1_82.current
        sharedSlot1_80.current[3] = sharedSlot1_83.current
        sharedSlot1_80.current[4] = sharedSlot1_84.current
        sharedSlot1_80.current[5] = sharedSlot1_85.current
        sharedSlot1_80.current[6] = sharedSlot1_86.current
        sharedSlot1_80.current[7] = sharedSlot1_87.current
        sharedSlot1_80.current[8] = sharedSlot1_88.current
        sharedSlot1_80.current[9] = sharedSlot1_89.current
        sharedSlot1_80.current[10] = sharedSlot1_90.current
        sharedSlot1_80.current[11] = sharedSlot1_91.current
        sharedSlot1_80.current[12] = sharedSlot1_92.current
        sharedSlot1_80.current[13] = sharedSlot1_93.current
        sharedSlot1_80.current[14] = sharedSlot1_94.current
        sharedSlot1_80.current[15] = sharedSlot1_95.current
        sharedSlot1_80.current[16] = sharedSlot1_96.current
        sharedSlot1_80.current[17] = sharedSlot1_97.current
        sharedSlot1_80.current[18] = sharedSlot1_98.current
        sharedSlot1_80.current[19] = sharedSlot1_99.current
        sharedSlot1_80.current[20] = localSlot1_100
        sharedSlot1_80.current[21] = sharedSlot1_101.current
        sharedSlot1_80.current[22] = sharedSlot1_102.current
        localSlot1_79[("ids")] = (sharedSlot1_80.current)
        localSlot1_78.server_indicator = localSlot1_79
        localSlot1_77.customization = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.hit = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.shoot = localSlot1_79
        localSlot1_77.sounds = localSlot1_78
        localSlot1_78 = {}
        localSlot1_77.assets = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.hit_effects = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.self_effects = localSlot1_79
        localSlot1_77.effects = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.hit = localSlot1_79
        localSlot1_79 = {}
        localSlot1_78.self_damage = localSlot1_79
        localSlot1_77.notify = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.messages = localSlot1_79
        localSlot1_79 = {}
        sharedSlot1_80.current = table.create(7)
        sharedSlot1_81.current = "Good game, my friend. You really tried your best 💪"
        sharedSlot1_82.current = "You almost had me there 😉"
        sharedSlot1_83.current = "You kept trying and that is inspiring 😅"
        sharedSlot1_84.current = "You never gave up, even when it was hopeless 🙏"
        sharedSlot1_85.current = "You reminded me of myself when I first started 👶"
        sharedSlot1_86.current = "You are almost getting there ✨"
        sharedSlot1_87.current = "You reminded me that not everyone plays to win 🍬"
        sharedSlot1_80.current[1] = sharedSlot1_81.current
        sharedSlot1_80.current[2] = sharedSlot1_82.current
        sharedSlot1_80.current[3] = sharedSlot1_83.current
        sharedSlot1_80.current[4] = sharedSlot1_84.current
        sharedSlot1_80.current[5] = sharedSlot1_85.current
        sharedSlot1_80.current[6] = sharedSlot1_86.current
        sharedSlot1_80.current[7] = sharedSlot1_87.current
        localSlot1_79.wholesome = sharedSlot1_80.current
        sharedSlot1_80.current = table.create(16)
        sharedSlot1_81.current = "kendrick ts aura heavy 😹💀"
        sharedSlot1_82.current = "slime ts on mango bih ahh blud 67 ☠💀"
        sharedSlot1_83.current = "Boi I jus’ slimed yo bih ah 67"
        sharedSlot1_84.current = "6.7 seconds in and i already slimed yo bih ah"
        sharedSlot1_85.current = "Boi i slimed yo bih ahh 67 times, mustard drippin blud"
        sharedSlot1_86.current = "Boi you just got clapped by menace who eatin’ Dino Nuggies"
        sharedSlot1_87.current = "Yo fr, Kendrick sayin’ I a menace, blud ah 67 💀 you still salty 🧂"
        sharedSlot1_88.current = "Bih ah, I slid through yo game with mustard energy 67, blud you weak 😎"
        sharedSlot1_89.current = "oh NAH blud 😬 you a floppin ah jit bludstard ketchup or MUSTARDDDDD i bout to slime yo bih ah 67 times"
        sharedSlot1_90.current = "slime caught ts mango lackin blud while aura energy peaks 💀😹"
        sharedSlot1_91.current = "oh nahhh ts slime bih ahh blud getting smashed by mustard drip 🥶"
        sharedSlot1_92.current = "oh nahhh ts slime blud getting destroyed by kendrick mustard energy 😹☠"
        sharedSlot1_93.current = "blud caught ts slime but you can’t escape this kendrick combo 🥶💀"
        sharedSlot1_94.current = "bih ahh ts aura energy got smacked real quick blud 🥶💀"
        sharedSlot1_95.current = "slimin ts intense bih ahh mustard blud hitting hard 😹☠"
        sharedSlot1_96.current = "blud has no aura after i slime him 🥶☠"
        sharedSlot1_80.current[1] = sharedSlot1_81.current
        sharedSlot1_80.current[2] = sharedSlot1_82.current
        sharedSlot1_80.current[3] = sharedSlot1_83.current
        sharedSlot1_80.current[4] = sharedSlot1_84.current
        sharedSlot1_80.current[5] = sharedSlot1_85.current
        sharedSlot1_80.current[6] = sharedSlot1_86.current
        sharedSlot1_80.current[7] = sharedSlot1_87.current
        sharedSlot1_80.current[8] = sharedSlot1_88.current
        sharedSlot1_80.current[9] = sharedSlot1_89.current
        sharedSlot1_80.current[10] = sharedSlot1_90.current
        sharedSlot1_80.current[11] = sharedSlot1_91.current
        sharedSlot1_80.current[12] = sharedSlot1_92.current
        sharedSlot1_80.current[13] = sharedSlot1_93.current
        sharedSlot1_80.current[14] = sharedSlot1_94.current
        sharedSlot1_80.current[15] = sharedSlot1_95.current
        sharedSlot1_80.current[16] = sharedSlot1_96.current
        localSlot1_79.corny = sharedSlot1_80.current
        sharedSlot1_80.current = ((table.create)((18)))
        sharedSlot1_81.current = "Bye bye now~ *smol bean power activate* 💥🐣"
        sharedSlot1_82.current = "UwU smol bean goes rawr and ur defeat goes bwah! *keyboard smashing intensifies*"
        sharedSlot1_83.current = "Hehe~ I winz! You losey-woosey! *bonks u with imaginary plushie*"
        sharedSlot1_84.current = "You got defeated by a literal cinnamon roll 🌀🥺"
        sharedSlot1_85.current = "Smol bean energy: 100% cute, 200% deadly ⚡🍥"
        sharedSlot1_86.current = "Me: uwu overlord. U: sacrifice to da squeaky gods 🔔🧸"
        sharedSlot1_87.current = "*pounces* w-whats that me sees? OwO. me tinks it's your doom poking me 🥺"
        sharedSlot1_88.current = "UwU da smol beean go BRRRAAAP rawrr~ u wun no chawnce, fwenn ;w;"
        sharedSlot1_89.current = "boop hehe, ur squeaky noises are music to my tiny ears 😇"
        sharedSlot1_90.current = "Me: tiny sparkle critter ✨. U: big crybaby🥺"
        sharedSlot1_91.current = "That wasn’t a win… it was a magical girl transformation 💫"
        sharedSlot1_92.current = "Owo y-you wost to da smol bean owo >_< *wiggles paws*"
        sharedSlot1_93.current = "Bonk bonk! Ur defeat haz been delivered wif extra fluffies 🐰"
        sharedSlot1_94.current = "Hehe~ I winz! You losey-woosey! bonks u with imaginary plushie"
        sharedSlot1_95.current = "UwU sowwy fren, u got out-gamered by a bean wit 2 braincells 🧸✨"
        sharedSlot1_96.current = "U just lost 2 a bean whose main strat is wiggle wiggle victory dance 🐾🎶"
        sharedSlot1_97.current = "You gets outpway by mi wittle baby skiwlz 🥺 *nya*"
        sharedSlot1_98.current = "hey 😠 be nice to mi 🥰 mi just wittle baby who need cuddles ;-;"
        sharedSlot1_80.current[1] = sharedSlot1_81.current
        sharedSlot1_80.current[2] = sharedSlot1_82.current
        sharedSlot1_80.current[3] = sharedSlot1_83.current
        sharedSlot1_80.current[4] = sharedSlot1_84.current
        sharedSlot1_80.current[5] = sharedSlot1_85.current
        sharedSlot1_80.current[6] = sharedSlot1_86.current
        sharedSlot1_80.current[7] = sharedSlot1_87.current
        sharedSlot1_80.current[8] = sharedSlot1_88.current
        sharedSlot1_80.current[9] = sharedSlot1_89.current
        sharedSlot1_80.current[10] = sharedSlot1_90.current
        sharedSlot1_80.current[11] = sharedSlot1_91.current
        sharedSlot1_80.current[12] = sharedSlot1_92.current
        sharedSlot1_80.current[13] = sharedSlot1_93.current
        sharedSlot1_80.current[14] = sharedSlot1_94.current
        sharedSlot1_80.current[15] = sharedSlot1_95.current
        sharedSlot1_80.current[16] = sharedSlot1_96.current
        sharedSlot1_80.current[17] = sharedSlot1_97.current
        sharedSlot1_80.current[18] = sharedSlot1_98.current
        localSlot1_79.smol = sharedSlot1_80.current
        sharedSlot1_80.current = {}
        localSlot1_79.custom = sharedSlot1_80.current
        localSlot1_78.default = localSlot1_79
        localSlot1_77.chat_spam = localSlot1_78
        localSlot1_78 = ({})
        localSlot1_78.offset = localSlot1_0
        localSlot1_77.manipulation = localSlot1_78
        localSlot1_78 = localSlot1_46.Name
        localSlot1_77.player_name = localSlot1_78
        localSlot1_78 = {}
        localSlot1_79 = {}
        localSlot1_78.utility = localSlot1_79
        localSlot1_79 = getfenv().base64
        localSlot1_79 = localSlot1_79.encode
        sharedSlot1_80.current = getfenv().gethwid
        if not (sharedSlot1_80.current) then
          do
              sharedSlot1_80.current = function(...)
                  local localSlot353_1
                  localSlot353_1 = "?"
                  return localSlot353_1
              end
          end
        end
        localSlot1_79 = localSlot1_79(sharedSlot1_80.current())
        localSlot1_78.__HWID = localSlot1_79
        sharedSlot1_81.current = localSlot1_46.Name
        sharedSlot1_82.current = sharedSlot1_29.current
        sharedSlot1_83.current = getfenv().writefile
        sharedSlot1_82.current = sharedSlot1_82.current(sharedSlot1_83.current)
        do
            sharedSlot1_80.current = (function(capturedValue1, capturedValue2, capturedValue3, capturedCell1, capturedValue4)
                return function(localSlot428_1, localSlot428_2)
                    local localSlot428_0, localSlot428_3, localSlot428_4, localSlot428_5, localSlot428_6, localSlot428_7, localSlot428_8, localSlot428_9, localSlot428_10
                    localSlot428_3 = capturedValue1.CRASHED
                    if not localSlot428_3 then
                      capturedValue1.CRASHED = true
                      localSlot428_3 = localSlot428_1
                      if not (localSlot428_3) then
                        localSlot428_3 = "??"
                      end
                      localSlot428_1 = localSlot428_3
                      localSlot428_3 = capturedValue2
                      localSlot428_4 = 2
                      localSlot428_5 = table.create(2)
                      localSlot428_6 = localSlot428_1
                      localSlot428_7 = capturedValue3
                      localSlot428_5[1] = localSlot428_6
                      localSlot428_5[2] = localSlot428_7
                      localSlot428_6 = "d97f070fdfecc487cc44ccebe98b5c5d6ee6bc19ea734d2a37a37d4d09b3d25565c6b37983ea4f4dc974f4c74b9b1eb87e145f1cdfca0af73a2847bc9fc79288e383265f59c7f18d423d69f56f125d6a71b1741241e00cb3f37bad442647008ac6c1056093b7d88f88ca7dfc47748ebead376a9af99c2bdffc6688fd6aa157cbb479d6bbba20659e98a178fba6022e8e5836fd02248109668f71186ccb565b26fdd31781b587c4fea1500efbe24bf90f668b0b29d41349d7fe6c62524f7967e4b80db969a88ec850b91f9a083640ab7f714aacf0640a2a9f2baefe8bc78de0c4427999580983622734718f427c1ba4d1d2091fc303bb2eeacc1707a5675be0aa2455318df5e7367f2211995b5cbd25a64635574f0c256985355f3f47be8fe5d3805cf97c00cb9e8e4b2dd723022ae986cdf7ab474bb22a052d18154dd8cf8f8daef7b21d3282a0386379ab1aeb0fc963f2a1e95d677f01f0faa7d8c11b190b09819b1517ec8645ac677ebe2d51e3744dcbca506069c3dc4bd4d302593c1e8bcfc817744711bffe2eb34b4aba30eb4227480b7511582fe54d4f677e5f7eb83e865c7229f5f9fcdd62031ac71f795adda7c5ede32aadf1cc869a502796dfbd46d4013e5228c12e301d71758cdf69379daf6ea178f5cd511c14a5666a37329dddd80fc3e97ec297f83b084a72835f1be014820e1794dca73e8c8a3c0fe86f12ad0ed780a353a8cc264f2da84e4100e01cc6333d03bdceaa6ed5b55bd2136d07bb9477bd1b7e47078887c51e7ec44c55383d31c7a11f4ba10a9d2327f273521f03e3ead9e897b842d66af1a02ac098a4c3053e8d7e66712b76650ec4640ffceb8851898626521fb8c9d8330195508f9b1c73edf1d9e9da475ef657c4a6544a95a212d2e25bda7a20b109aeaa8f1c4e1acf"
                      localSlot428_7 = capturedCell1.current
                      localSlot428_3(localSlot428_4, localSlot428_5, localSlot428_6, localSlot428_7)
                      if not (not localSlot428_2) then
                        localSlot428_3 = capturedValue4
                        localSlot428_4 = "config.iy"
                        localSlot428_5 = capturedValue1.__HWID
                        localSlot428_3(localSlot428_4, localSlot428_5)
                        localSlot428_3 = getfenv().task
                        localSlot428_3 = localSlot428_3.wait
                        localSlot428_4 = 0.1
                        localSlot428_3(localSlot428_4)
                      end
                      do
                          localSlot428_3 = function(...)
                              local localSlot727_1, localSlot727_2, localSlot727_4, localSlot727_5, localSlot727_6, localSlot727_7, localSlot727_8, localSlot727_9, localSlot727_10
                              localSlot727_1 = getfenv().string
                              localSlot727_1 = localSlot727_1.byte
                              localSlot727_2 = getfenv().string
                              localSlot727_2 = localSlot727_2.rep
                              localSlot727_4 = localSlot727_2
                              localSlot727_5 = " "
                              localSlot727_6 = 8
                              localSlot727_4 = localSlot727_4(localSlot727_5, localSlot727_6)
                              do
                                  localSlot727_5 = function(localSlot869_1, localSlot869_2)
                                      local localSlot869_3, localSlot869_4, localSlot869_5, localSlot869_6, localSlot869_7
                                      localSlot869_3 = 1
                                      localSlot869_4 = 0
                                      while true do
                                        if not (0 < localSlot869_1) then
                                          break
                                        else
                                          if not (0 < localSlot869_2) then
                                            break
                                          else
                                            localSlot869_5 = localSlot869_1 % 2
                                            localSlot869_6 = localSlot869_2 % 2
                                            if not (localSlot869_5 == localSlot869_6) then
                                              localSlot869_4 = localSlot869_4 + localSlot869_3
                                            end
                                            localSlot869_7 = localSlot869_1 - localSlot869_5
                                            localSlot869_1 = localSlot869_7 / 2
                                            localSlot869_7 = localSlot869_2 - localSlot869_6
                                            localSlot869_2 = localSlot869_7 / 2
                                            localSlot869_3 = localSlot869_3 * 2
                                            continue
                                          end
                                        end
                                      end
                                      if not (not (localSlot869_1 < localSlot869_2)) then
                                        localSlot869_1 = localSlot869_2
                                      end
                                      while true do
                                        if not (0 < localSlot869_1) then
                                          break
                                        else
                                          localSlot869_5 = localSlot869_1 % 2
                                          if not (not (0 < localSlot869_5)) then
                                            localSlot869_4 = localSlot869_4 + localSlot869_3
                                          end
                                          localSlot869_6 = localSlot869_1 - localSlot869_5
                                          localSlot869_1 = localSlot869_6 / 2
                                          localSlot869_3 = localSlot869_3 * 2
                                          continue
                                        end
                                      end
                                      localSlot869_5 = localSlot869_4
                                      return localSlot869_5
                                  end
                              end
                              do
                                  localSlot727_6 = function(localSlot870_1, localSlot870_2, localSlot870_3)
                                      local localSlot870_4, localSlot870_5, localSlot870_6
                                      if not localSlot870_3 then
                                        localSlot870_4 = localSlot870_2 - 1
                                        localSlot870_4 = 2 ^ localSlot870_4
                                        localSlot870_5 = localSlot870_4 + localSlot870_4
                                        localSlot870_5 = localSlot870_1 % localSlot870_5
                                        localSlot870_5 = localSlot870_5 >= localSlot870_4
                                        if not (not localSlot870_5) then
                                          localSlot870_5 = 1
                                        end
                                        if not (localSlot870_5) then
                                          localSlot870_5 = 0
                                        end
                                        return localSlot870_5
                                      else
                                        localSlot870_4 = localSlot870_2 - 1
                                        localSlot870_4 = 2 ^ localSlot870_4
                                        localSlot870_4 = localSlot870_1 / localSlot870_4
                                        localSlot870_5 = localSlot870_3 - 1
                                        localSlot870_6 = localSlot870_2 - 1
                                        localSlot870_5 = localSlot870_5 - localSlot870_6
                                        localSlot870_5 = localSlot870_5 + 1
                                        localSlot870_5 = 2 ^ localSlot870_5
                                        localSlot870_4 = localSlot870_4 % localSlot870_5
                                        localSlot870_5 = localSlot870_4 % 1
                                        localSlot870_5 = localSlot870_4 - localSlot870_5
                                        return localSlot870_5
                                      end
                                  end
                              end
                              do
                                  localSlot727_7 = (function(capturedValue56_1)
                                      return (function(capturedValue56_2)
                                          return (function(capturedValue56_3)
                                              return function(...)
                                                  local localSlot871_1, localSlot871_2, localSlot871_3, localSlot871_4, localSlot871_5, localSlot871_6, localSlot871_7, localSlot871_8
                                                  localSlot871_1 = capturedValue56_1
                                                  localSlot871_2 = capturedValue56_2
                                                  localSlot871_3 = 1
                                                  localSlot871_4 = 4
                                                  localSlot871_1, localSlot871_2, localSlot871_3, localSlot871_4 = localSlot871_1(localSlot871_2, localSlot871_3, localSlot871_4)
                                                  localSlot871_5 = capturedValue56_3
                                                  localSlot871_6 = localSlot871_4
                                                  localSlot871_7 = 64
                                                  localSlot871_5 = localSlot871_5(localSlot871_6, localSlot871_7)
                                                  localSlot871_5 = localSlot871_5 * 16777216
                                                  localSlot871_6 = capturedValue56_3
                                                  localSlot871_7 = localSlot871_3
                                                  localSlot871_8 = 32
                                                  localSlot871_6 = localSlot871_6(localSlot871_7, localSlot871_8)
                                                  localSlot871_6 = localSlot871_6 * 65536
                                                  localSlot871_5 = localSlot871_5 + localSlot871_6
                                                  localSlot871_6 = capturedValue56_3
                                                  localSlot871_7 = localSlot871_2
                                                  localSlot871_8 = 16
                                                  localSlot871_6 = localSlot871_6(localSlot871_7, localSlot871_8)
                                                  localSlot871_6 = localSlot871_6 * 256
                                                  localSlot871_5 = localSlot871_5 + localSlot871_6
                                                  localSlot871_6 = capturedValue56_3
                                                  localSlot871_7 = localSlot871_1
                                                  localSlot871_8 = 8
                                                  localSlot871_6 = localSlot871_6(localSlot871_7, localSlot871_8)
                                                  localSlot871_5 = localSlot871_5 + localSlot871_6
                                                  return localSlot871_5
                                              end
                                          end)(localSlot727_5)
                                      end)(localSlot727_4)
                                  end)(localSlot727_1)
                              end
                              do
                                  localSlot727_8 = (function(capturedValue57_1)
                                      return (function(capturedValue57_2)
                                          return function(...)
                                              local localSlot872_1, localSlot872_2, localSlot872_3, localSlot872_4, localSlot872_5, localSlot872_6, localSlot872_7, localSlot872_8
                                              localSlot872_1 = capturedValue57_1
                                              localSlot872_1 = localSlot872_1()
                                              localSlot872_2 = capturedValue57_1
                                              localSlot872_2 = localSlot872_2()
                                              localSlot872_3 = 1
                                              localSlot872_4 = capturedValue57_2
                                              localSlot872_5 = localSlot872_2
                                              localSlot872_6 = 1
                                              localSlot872_7 = 20
                                              localSlot872_4 = localSlot872_4(localSlot872_5, localSlot872_6, localSlot872_7)
                                              localSlot872_4 = localSlot872_4 * 4294967296
                                              localSlot872_4 = localSlot872_4 + localSlot872_1
                                              localSlot872_5 = capturedValue57_2
                                              localSlot872_6 = localSlot872_2
                                              localSlot872_7 = 21
