                                    localSlot278_15 = localSlot278_14.ClassName
                                    localSlot278_16 = localSlot278_15
                                    localSlot278_15 = localSlot278_15.find
                                    localSlot278_17 = "Light"
                                    localSlot278_18 = 1
                                    localSlot278_19 = true
                                    localSlot278_15 = localSlot278_15(localSlot278_16, localSlot278_17, localSlot278_18, localSlot278_19)
                                    if not (not localSlot278_15) then
                                      localSlot278_14.Color = localSlot278_5
                                    end
                                  else
                                    localSlot278_14.Color = localSlot278_7
                                  end
                                end
                                continue
                              else
                                break
                              end
                            end
                            local controlFlow278_priorLoopContext130 = standardTable.remove(controlFlow278_nestedLoopContexts)
                            controlFlow278_loopStep = controlFlow278_priorLoopContext130.step
                            controlFlow278_loopLimit = controlFlow278_priorLoopContext130.limit
                            controlFlow278_loopCursor = controlFlow278_priorLoopContext130.cursor
                            continue
                          else
                            break
                          end
                        end
                        local controlFlow278_priorLoopContext175 = standardTable.remove(controlFlow278_nestedLoopContexts)
                        controlFlow278_loopStep = controlFlow278_priorLoopContext175.step
                        controlFlow278_loopLimit = controlFlow278_priorLoopContext175.limit
                        controlFlow278_loopCursor = controlFlow278_priorLoopContext175.cursor
                        return
                    end
                end
                sharedSlot1_90.current[sharedSlot1_95.current] = sharedSlot1_96.current
                sharedSlot1_95.current = localSlot1_77.assets
                sharedSlot1_95.current = sharedSlot1_95.current.main
                sharedSlot1_95.current = sharedSlot1_95.current.effects
                sharedSlot1_96.current = sharedSlot1_90.current.new
                sharedSlot1_97.current = "self"
                sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current)
                sharedSlot1_98.current = sharedSlot1_95.current
                sharedSlot1_97.current = sharedSlot1_95.current.GetChildren
                sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current = sharedSlot1_97.current(sharedSlot1_98.current)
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
                    sharedSlot1_101.current = sharedSlot1_99.current
                    localSlot1_100 = sharedSlot1_99.current.GetChildren
                    localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current = localSlot1_100(sharedSlot1_101.current)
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
                        sharedSlot1_104.current = sharedSlot1_96.current
                        sharedSlot1_103.current = sharedSlot1_96.current.register
                        localSlot1_105 = sharedSlot1_99.current.Name
                        localSlot1_106 = sharedSlot1_102.current.Name
                        sharedSlot1_107.current = sharedSlot1_102.current
                        sharedSlot1_103.current(sharedSlot1_104.current, localSlot1_105, localSlot1_106, sharedSlot1_107.current)
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow1_priorLoopContext14821 = standardTable.remove(controlFlow1_nestedLoopContexts)
                    controlFlow1_loopStep = controlFlow1_priorLoopContext14821.step
                    controlFlow1_loopLimit = controlFlow1_priorLoopContext14821.limit
                    controlFlow1_loopCursor = controlFlow1_priorLoopContext14821.cursor
                    continue
                  else
                    break
                  end
                end
                local controlFlow1_priorLoopContext19962 = standardTable.remove(controlFlow1_nestedLoopContexts)
                controlFlow1_loopStep = controlFlow1_priorLoopContext19962.step
                controlFlow1_loopLimit = controlFlow1_priorLoopContext19962.limit
                controlFlow1_loopCursor = controlFlow1_priorLoopContext19962.cursor
                sharedSlot1_98.current = sharedSlot1_95.current
                sharedSlot1_97.current = sharedSlot1_95.current.Destroy
                sharedSlot1_97.current(sharedSlot1_98.current)
                sharedSlot1_97.current = localSlot1_77.effects
                sharedSlot1_97.current.self_effects = sharedSlot1_96.current
                sharedSlot1_97.current = localSlot1_77.events
                sharedSlot1_98.current = getfenv().Instance
                sharedSlot1_98.current = sharedSlot1_98.current.new
                sharedSlot1_99.current = sharedSlot1_8.current
                sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current)
                sharedSlot1_97.current[("self_effects_changed")] = (sharedSlot1_98.current)
                sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102 = { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }
                sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116 = { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }
                sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128 = { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }
                sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140 = { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }
                sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
                do
                    sharedSlot1_90.current = (function(capturedValue3669_1)
                        return function()
                            local overrideAppearanceModule = {}
                            local classProperties = {
                                Decal = "Clothes",
                                ShirtGraphic = "Clothes",
                                Shirt = "Clothes",
                                Pants = "Clothes",
                                MeshPart = "BasePart",
                                UnionOperation = "BasePart",
                                Part = "BasePart",
                            }
                            overrideAppearanceModule.new = (function(overrideAppearanceMethods)
                                return function(options)
                                    options = options or {}
                                    options.instance = options.instance or function(instance)
                                        if instance.Name == "HumanoidRootPart" and instance:IsA("BasePart") then
                                            return
                                        end
                                        return true
                                    end
                                    options.changed = options.changed or function()
                                        return true
                                    end
                                    local forceFieldMaterial = Enum.Material.ForceField
                                    local handlers = {}
                                    local propertiesToCache = {}
                                    if not options.override_only then
                                        handlers.SpecialMesh = function(settings, target, cachedProperties)
                                            target.TextureId = settings.material and "" or cachedProperties.TextureId
                                        end
                                        handlers.BasePart = function(settings, target, cachedProperties, instanceClass)
                                            if instanceClass == "MeshPart" then
                                                if settings.material and settings.material ~= forceFieldMaterial then
                                                    target.TextureID = ""
                                                else
                                                    target.TextureID = cachedProperties.TextureID
                                                end
                                            elseif instanceClass == "UnionOperation" then
                                                if settings.color ~= nil then
                                                    target.UsePartColor = true
                                                else
                                                    target.UsePartColor = cachedProperties.UsePartColor
                                                end
                                            end
                                            target.Color = settings.color or cachedProperties.Color
                                            if cachedProperties.Transparency <= 0.95 then
                                                target.Transparency = settings.transparency or cachedProperties.Transparency
                                            else
                                                target.Transparency = cachedProperties.Transparency
                                            end
                                            target.Material = settings.material or cachedProperties.Material
                                        end
                                        handlers.Decal = function(settings, target, cachedProperties)
                                            target.Texture = settings.decals and "" or cachedProperties.Texture
                                        end
                                        handlers.Clothes = function(settings, target, cachedProperties)
                                            local removeTexture = settings.clothes
                                            if not removeTexture and settings.material then
                                                removeTexture = settings.material ~= forceFieldMaterial
                                            end
                                            for propertyName, propertyValue in cachedProperties do
                                                target[propertyName] = removeTexture and "" or propertyValue
                                            end
                                        end
                                        propertiesToCache.MeshPart = { "TextureID", "Color", "Material", "Transparency" }
                                        propertiesToCache.SpecialMesh = { "TextureId" }
                                        propertiesToCache.Part = { "Color", "Material", "Transparency" }
                                        propertiesToCache.UnionOperation = { "UsePartColor", "Color", "Material", "Transparency" }
                                        propertiesToCache.Shirt = { "ShirtTemplate" }
                                        propertiesToCache.Pants = { "PantsTemplate" }
                                        propertiesToCache.Decal = { "Texture" }
                                        propertiesToCache.ShirtGraphic = { "Graphic" }
                                    end
                                    if options.override then
                                        for instanceClass, override in options.override do
                                            handlers[instanceClass] = override.handle
                                            propertiesToCache[instanceClass] = override.cache
                                        end
                                    end
                                    return setmetatable({
                                        _cache = {},
                                        whitelist = {
                                            instance = options.instance,
                                            changed = options.changed,
                                        },
                                        to_cache = propertiesToCache,
                                        property_update = options.property_update,
                                        handler = handlers,
                                        settings = options.settings,
                                    }, {
                                        __index = overrideAppearanceMethods,
                                    })
                                end
                            end)(overrideAppearanceModule)
                            overrideAppearanceModule.change = (function(classProperties)
                                return function(owner, target)
                                    local settingsValue = owner.settings()
                                    local cachedRecord = owner:exists(target)
                                    if not settingsValue and not cachedRecord then
                                        return
                                    end
                                    if not cachedRecord then
                                        cachedRecord = owner:cache(target)
                                    end
                                    if not cachedRecord then
                                        return
                                    end
                                    if cachedRecord.changing then
                                        cachedRecord.needs_reupdated = true
                                        return
                                    end
                                    if not settingsValue then
                                        return owner:restore(target)
                                    end
                                    cachedRecord.changing = true
                                    cachedRecord.modified = true
                                    local handlers = owner.handler
                                    for instanceClass, properties in cachedRecord.instances do
                                        local handler = handlers[classProperties[instanceClass]] or handlers[instanceClass]
                                        for propertyName, propertyValue in properties do
                                            handler(settingsValue, propertyName, propertyValue, instanceClass)
                                        end
                                    end
                                    cachedRecord.changing = false
                                    if cachedRecord.needs_reupdated and not cachedRecord._destroyed then
                                        cachedRecord.needs_reupdated = false
                                        owner:change(target)
                                    end
                                end
                            end)(classProperties)
                            overrideAppearanceModule.restore = (function()
                                return function(owner, target)
                                    local cachedRecord = owner:cache(target)
                                    if not cachedRecord or not cachedRecord.modified then
                                        return
                                    end
                                    cachedRecord.changing = true
                                    cachedRecord.modified = false
                                    for _, instancesByObject in cachedRecord.instances do
                                        for object, savedProperties in instancesByObject do
                                            for propertyName, propertyValue in savedProperties do
                                                object[propertyName] = propertyValue
                                            end
                                        end
                                    end
                                    cachedRecord.changing = false
                                end
                            end)()
                            overrideAppearanceModule.exists = function(owner, key)
                                return owner._cache[key]
                            end
                            overrideAppearanceModule.cache = function(appearanceController, rootInstance)
                                if not rootInstance then
                                    return
                                end
                                local existingCache = appearanceController:exists(rootInstance)
                                if existingCache then
                                    return existingCache
                                end
                                local cacheEntry = {
                                    instances = {},
                                    changing = false,
                                }
                                local whitelistInstance = appearanceController.whitelist.instance
                                local whitelistChanged = appearanceController.whitelist.changed
                                local propertiesByClass = appearanceController.to_cache
                                local pendingUpdate
                                local function cacheInstance(instance)
                                    local className = instance.ClassName
                                    local propertyNames = propertiesByClass[className]
                                    if not propertyNames then
                                        return
                                    end
                                    if not whitelistInstance(instance, className) then
                                        return
                                    end
                                    local originalProperties = {}
                                    for _, propertyName in propertyNames do
                                        local function updateOriginalProperty()
                                            local useCurrentValue, replacementValue = whitelistChanged(instance, propertyName, className)
                                            if useCurrentValue then
                                                originalProperties[propertyName] = instance[propertyName]
                                            elseif replacementValue then
                                                originalProperties[propertyName] = replacementValue
                                            end
                                        end
                                        if appearanceController.property_update then
                                            trackRuntimeConnection(instance:GetPropertyChangedSignal(propertyName):Connect(function()
                                                if cacheEntry.changing then
                                                    return
                                                end
                                                updateOriginalProperty()
                                                pcall(task.cancel, pendingUpdate)
                                                pendingUpdate = task.delay(0, function()
                                                    if cacheEntry._destroyed then
                                                        return
                                                    end
                                                    appearanceController:change(rootInstance)
                                                end)
                                            end))
                                        end
                                        updateOriginalProperty()
                                    end
                                    if not cacheEntry.instances[className] then
                                        cacheEntry.instances[className] = {}
                                    end
                                    cacheEntry.instances[className][instance] = originalProperties
                                    trackRuntimeConnection(instance.Destroying:Connect(function()
                                        cacheEntry.instances[className][instance] = nil
                                    end))
                                end
                                trackRuntimeConnection(rootInstance.DescendantAdded:Connect(cacheInstance))
                                for _, instance in rootInstance:GetDescendants() do
                                    cacheInstance(instance)
                                end
                                trackRuntimeConnection(rootInstance.Destroying:Connect(function()
                                    cacheEntry._destroyed = true
                                    appearanceController._cache[rootInstance] = nil
                                end))
                                appearanceController._cache[rootInstance] = cacheEntry
                                return cacheEntry
                            end
                            overrideAppearanceModule.get = overrideAppearanceModule.exists
                            capturedValue3669_1.customization.override_appearance = overrideAppearanceModule
                        end
                    end)(localSlot1_77)
                end
                sharedSlot1_90.current()
                sharedSlot1_90.current = getfenv().cloneref
                sharedSlot1_91.current = getfenv().game
                sharedSlot1_92.current = sharedSlot1_91.current
                sharedSlot1_91.current = sharedSlot1_91.current.GetService
                sharedSlot1_93.current = "Lighting"
                sharedSlot1_90.current = sharedSlot1_90.current(sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current))
                sharedSlot1_91.current = {}
                sharedSlot1_92.current = "new"
                do
                    sharedSlot1_93.current = (function(capturedValue1547_1)
                        return function(...)
                            local localSlot75_0, localSlot75_1, localSlot75_2, localSlot75_3, localSlot75_4
                            localSlot75_1 = getfenv().setmetatable
                            localSlot75_2 = {}
                            localSlot75_2._current = localSlot75_0
                            localSlot75_3 = {}
                            localSlot75_2.storage = localSlot75_3
                            localSlot75_3 = {}
                            localSlot75_4 = capturedValue1547_1
                            localSlot75_3.__index = localSlot75_4
                            return localSlot75_1(localSlot75_2, localSlot75_3)
                        end
                    end)(sharedSlot1_91.current)
                end
                sharedSlot1_91.current[sharedSlot1_92.current] = sharedSlot1_93.current
                sharedSlot1_92.current = "create"
                do
                    sharedSlot1_93.current = (function(capturedValue1550_1)
                        return function(localSlot76_1, localSlot76_2)
                            local localSlot76_3, localSlot76_4, localSlot76_5
                            localSlot76_4 = localSlot76_1
                            localSlot76_3 = localSlot76_1.remove
                            localSlot76_3(localSlot76_4)
                            localSlot76_3 = localSlot76_1.storage
                            localSlot76_3 = localSlot76_3[localSlot76_2]
                            localSlot76_4 = localSlot76_3
                            localSlot76_3 = localSlot76_3.Clone
                            localSlot76_3 = localSlot76_3(localSlot76_4)
                            localSlot76_4 = getfenv().Options
                            localSlot76_4 = localSlot76_4.skybox_disable
                            localSlot76_4 = localSlot76_4.Value
                            localSlot76_5 = localSlot76_4.sun
                            if not (not localSlot76_5) then
                              localSlot76_3.SunAngularSize = 0
                            end
                            localSlot76_5 = localSlot76_4.moon
                            if not (not localSlot76_5) then
                              localSlot76_3.MoonAngularSize = 0
                            end
                            localSlot76_5 = localSlot76_4.stars
                            if not (not localSlot76_5) then
                              localSlot76_3.StarCount = 0
                            end
                            localSlot76_1._current = localSlot76_3
                            localSlot76_5 = capturedValue1550_1
                            localSlot76_3.Parent = localSlot76_5
                            return
                        end
                    end)(sharedSlot1_90.current)
                end
                sharedSlot1_91.current[sharedSlot1_92.current] = sharedSlot1_93.current
                sharedSlot1_92.current = "remove"
                do
                    sharedSlot1_93.current = function(localSlot77_1)
                        local localSlot77_2, localSlot77_3
                        localSlot77_2 = localSlot77_1._current
                        if not (not localSlot77_2) then
                          localSlot77_2 = localSlot77_1._current
                          localSlot77_3 = localSlot77_2
                          localSlot77_2 = localSlot77_2.Destroy
                          localSlot77_2 = localSlot77_2(localSlot77_3)
                          localSlot77_1._current = localSlot77_2
                        end
                        return
                    end
                end
                sharedSlot1_91.current[sharedSlot1_92.current] = sharedSlot1_93.current
                sharedSlot1_92.current = getfenv().Options
                sharedSlot1_92.current = sharedSlot1_92.current.skybox_value
                sharedSlot1_93.current = "register"
                do
                    sharedSlot1_94.current = (function(capturedValue5806_1)
                        return function(localSlot177_1, localSlot177_2, localSlot177_3)
                            local localSlot177_4, localSlot177_5, localSlot177_6
                            localSlot177_4 = getfenv().table
                            localSlot177_4 = localSlot177_4.find
                            localSlot177_5 = capturedValue5806_1.Values
                            localSlot177_6 = localSlot177_2
                            localSlot177_4 = localSlot177_4(localSlot177_5, localSlot177_6)
                            if not (localSlot177_4) then
                              localSlot177_4 = getfenv().table
                              localSlot177_4 = localSlot177_4.insert
                              localSlot177_5 = capturedValue5806_1.Values
                              localSlot177_6 = localSlot177_2
                              localSlot177_4(localSlot177_5, localSlot177_6)
                              localSlot177_4 = getfenv().table
                              localSlot177_4 = localSlot177_4.sort
                              localSlot177_5 = capturedValue5806_1.Values
                              do
                                  localSlot177_6 = function(localSlot526_1, localSlot526_2)
                                      local localSlot526_3, localSlot526_4, localSlot526_5, localSlot526_6, localSlot526_7, localSlot526_8
                                      localSlot526_3 = getfenv().string
                                      localSlot526_3 = localSlot526_3.byte
                                      localSlot526_5 = localSlot526_1
                                      localSlot526_4 = localSlot526_1.sub
                                      localSlot526_6 = 1
                                      localSlot526_7 = 1
                                      localSlot526_3 = localSlot526_3(localSlot526_4(localSlot526_5, localSlot526_6, localSlot526_7))
                                      localSlot526_4 = getfenv().string
                                      localSlot526_4 = localSlot526_4.byte
                                      localSlot526_6 = localSlot526_2
                                      localSlot526_5 = localSlot526_2.sub
                                      localSlot526_7 = 1
                                      localSlot526_8 = 1
                                      localSlot526_4 = localSlot526_4(localSlot526_5(localSlot526_6, localSlot526_7, localSlot526_8))
                                      localSlot526_3 = localSlot526_3 < localSlot526_4
                                      return localSlot526_3
                                  end
                              end
                              localSlot177_4(localSlot177_5, localSlot177_6)
                              localSlot177_4 = capturedValue5806_1
                              localSlot177_5 = localSlot177_4
                              localSlot177_4 = localSlot177_4.SetValues
                              localSlot177_6 = capturedValue5806_1.Values
                              localSlot177_4(localSlot177_5, localSlot177_6)
                            end
                            localSlot177_4 = localSlot177_1.storage
                            localSlot177_6 = localSlot177_3
                            localSlot177_5 = localSlot177_3.Clone
                            localSlot177_5 = localSlot177_5(localSlot177_6)
                            localSlot177_4[localSlot177_2] = localSlot177_5
                            return
                        end
                    end)(sharedSlot1_92.current)
                end
                sharedSlot1_91.current[sharedSlot1_93.current] = sharedSlot1_94.current
                sharedSlot1_93.current = sharedSlot1_91.current.register
                sharedSlot1_91.current.Register = sharedSlot1_93.current
                sharedSlot1_93.current = localSlot1_77.customization
                sharedSlot1_94.current = sharedSlot1_91.current.new
                sharedSlot1_94.current = sharedSlot1_94.current()
                sharedSlot1_93.current.skybox = sharedSlot1_94.current
                sharedSlot1_93.current = localSlot1_77.events
                sharedSlot1_94.current = getfenv().Instance
                sharedSlot1_94.current = sharedSlot1_94.current.new
                sharedSlot1_95.current = sharedSlot1_8.current
                sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
                sharedSlot1_93.current.skybox_changed = sharedSlot1_94.current
                sharedSlot1_93.current = localSlot1_77.assets
                sharedSlot1_93.current = sharedSlot1_93.current.main
                sharedSlot1_93.current = sharedSlot1_93.current.skies
                sharedSlot1_95.current = sharedSlot1_93.current
                sharedSlot1_94.current = sharedSlot1_93.current.GetChildren
                sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current = sharedSlot1_94.current(sharedSlot1_95.current)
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
                    sharedSlot1_97.current = sharedSlot1_96.current.Name
                    if not (sharedSlot1_97.current == "sillybob") then
                      sharedSlot1_97.current = localSlot1_77.customization
                      sharedSlot1_97.current = sharedSlot1_97.current.skybox
                      sharedSlot1_98.current = sharedSlot1_97.current
                      sharedSlot1_97.current = sharedSlot1_97.current.register
                      sharedSlot1_99.current = sharedSlot1_96.current.Name
                      localSlot1_100 = sharedSlot1_96.current
                      sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
                    end
                    continue
                  else
                    break
                  end
                end
                local controlFlow1_priorLoopContext15728 = standardTable.remove(controlFlow1_nestedLoopContexts)
                controlFlow1_loopStep = controlFlow1_priorLoopContext15728.step
                controlFlow1_loopLimit = controlFlow1_priorLoopContext15728.limit
                controlFlow1_loopCursor = controlFlow1_priorLoopContext15728.cursor
                sharedSlot1_95.current = sharedSlot1_92.current
                sharedSlot1_94.current = sharedSlot1_92.current.SetValue
                sharedSlot1_96.current = sharedSlot1_92.current.Values
                sharedSlot1_96.current = sharedSlot1_96.current[1]
                sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
                sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102 = { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }
                sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116 = { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }
                sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128 = { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }
                sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140 = { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }
                sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
                sharedSlot1_90.current = {}
                sharedSlot1_91.current = {}
                sharedSlot1_91.current.gun = "rbxassetid://107728954756412"
                sharedSlot1_91.current["hip bounce"] = "rbxassetid://103606174140721"
                sharedSlot1_91.current["gangnam style"] = "rbxassetid://129764254213842"
                sharedSlot1_91.current["ghost floating"] = "rbxassetid://112082806790047"
                sharedSlot1_91.current["lay floating"] = "rbxassetid://110835852737455"
                sharedSlot1_91.current["zesty sturdy"] = "rbxassetid://135352615099208"
                sharedSlot1_91.current["french confidence"] = "rbxassetid://126275747804327"
                sharedSlot1_91.current["crawing in a circle"] = "rbxassetid://73171328255147"
                sharedSlot1_91.current["long legs"] = "rbxassetid://136418721245851"
                sharedSlot1_91.current["solar system"] = "rbxassetid://86806707642727"
                sharedSlot1_91.current.spiral = "rbxassetid://117500772997394"
                sharedSlot1_91.current["full wiggle"] = "rbxassetid://118493257042591"
                sharedSlot1_91.current["the worm"] = "rbxassetid://112024753958948"
                sharedSlot1_91.current["take the l"] = "rbxassetid://84744842499780"
                sharedSlot1_91.current["kicking feet"] = "rbxassetid://80754582835479"
                sharedSlot1_91.current.floss = "http://www.roblox.com/asset/?id=10714340543"
                sharedSlot1_91.current["hype dance"] = "http://www.roblox.com/asset/?id=10714369624"
                sharedSlot1_91.current["frosty flair"] = "http://www.roblox.com/asset/?id=10214311282"
                sharedSlot1_91.current["rock out"] = "http://www.roblox.com/asset/?id=18225053113"
                sharedSlot1_91.current["dolphin dance"] = "http://www.roblox.com/asset/?id=10714068222"
                sharedSlot1_91.current["lets drive"] = "http://www.roblox.com/asset/?id=17360699557"
                sharedSlot1_91.current["dance break"] = "http://www.roblox.com/asset/?id=15963314052"
                sharedSlot1_91.current["still standing"] = "http://www.roblox.com/asset/?id=11444443576"
                sharedSlot1_91.current.twirl = "http://www.roblox.com/asset/?id=10714293450"
                sharedSlot1_91.current.samba = "http://www.roblox.com/asset/?id=10714386947"
                sharedSlot1_91.current["take me under"] = "http://www.roblox.com/asset/?id=10714345459"
                sharedSlot1_91.current["line dance"] = "http://www.roblox.com/asset/?id=10714383856"
                sharedSlot1_91.current.bodybuilder = "http://www.roblox.com/asset/?id=10713990381"
                sharedSlot1_90.current.animations = sharedSlot1_91.current
                sharedSlot1_91.current = "register"
                do
                    sharedSlot1_92.current = function(localSlot271_1, localSlot271_2, localSlot271_3)
                        local localSlot271_4, localSlot271_5, localSlot271_6
                        localSlot271_4 = localSlot271_1.animations
                        localSlot271_4[localSlot271_2] = localSlot271_3
                        localSlot271_4 = getfenv().table
                        localSlot271_4 = localSlot271_4.find
                        localSlot271_5 = getfenv().Options
                        localSlot271_5 = localSlot271_5.animation_player_value
                        localSlot271_5 = localSlot271_5.Values
                        localSlot271_6 = localSlot271_2
                        localSlot271_4 = localSlot271_4(localSlot271_5, localSlot271_6)
                        if not (localSlot271_4) then
                          localSlot271_4 = getfenv().table
                          localSlot271_4 = localSlot271_4.insert
                          localSlot271_5 = getfenv().Options
                          localSlot271_5 = localSlot271_5.animation_player_value
                          localSlot271_5 = localSlot271_5.Values
                          localSlot271_6 = localSlot271_2
                          localSlot271_4(localSlot271_5, localSlot271_6)
                        end
                        localSlot271_4 = getfenv().table
                        localSlot271_4 = localSlot271_4.sort
                        localSlot271_5 = getfenv().Options
                        localSlot271_5 = localSlot271_5.animation_player_value
                        localSlot271_5 = localSlot271_5.Values
                        do
                            localSlot271_6 = function(localSlot648_1, localSlot648_2)
                                local localSlot648_3, localSlot648_4, localSlot648_5, localSlot648_6, localSlot648_7, localSlot648_8
                                localSlot648_3 = getfenv().string
                                localSlot648_3 = localSlot648_3.byte
                                localSlot648_5 = localSlot648_1
                                localSlot648_4 = localSlot648_1.sub
                                localSlot648_6 = 1
                                localSlot648_7 = 1
                                localSlot648_3 = localSlot648_3(localSlot648_4(localSlot648_5, localSlot648_6, localSlot648_7))
                                localSlot648_4 = getfenv().string
                                localSlot648_4 = localSlot648_4.byte
                                localSlot648_6 = localSlot648_2
                                localSlot648_5 = localSlot648_2.sub
                                localSlot648_7 = 1
                                localSlot648_8 = 1
                                localSlot648_4 = localSlot648_4(localSlot648_5(localSlot648_6, localSlot648_7, localSlot648_8))
                                localSlot648_3 = localSlot648_3 < localSlot648_4
                                return localSlot648_3
                            end
                        end
                        localSlot271_4(localSlot271_5, localSlot271_6)
                        localSlot271_4 = getfenv().Options
                        localSlot271_4 = localSlot271_4.animation_player_value
                        localSlot271_5 = localSlot271_4
                        localSlot271_4 = localSlot271_4.SetValues
                        localSlot271_6 = getfenv().Options
                        localSlot271_6 = localSlot271_6.animation_player_value
                        localSlot271_6 = localSlot271_6.Values
                        localSlot271_4(localSlot271_5, localSlot271_6)
                        return
                    end
                end
                sharedSlot1_90.current[sharedSlot1_91.current] = sharedSlot1_92.current
                sharedSlot1_91.current = sharedSlot1_90.current.register
                sharedSlot1_90.current.Register = sharedSlot1_91.current
                sharedSlot1_91.current = sharedSlot1_90.current.animations
                sharedSlot1_92.current = nil
                sharedSlot1_93.current = nil
                controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
                controlFlow1_loopCursor = standardCoroutine.wrap(function()
                    for iteratorKey, iteratorValue in sharedSlot1_91.current, sharedSlot1_92.current, sharedSlot1_93.current do
                        standardCoroutine.yield(true, iteratorKey, iteratorValue)
                    end
                end)
                while true do
                  controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
                  if controlFlow1_iteratorValue1 ~= nil then
                    sharedSlot1_92.current = controlFlow1_iteratorValue2
                    sharedSlot1_93.current = controlFlow1_iteratorValue3
                    sharedSlot1_95.current = sharedSlot1_90.current
                    sharedSlot1_94.current = sharedSlot1_90.current.register
                    sharedSlot1_96.current = sharedSlot1_92.current
                    sharedSlot1_97.current = sharedSlot1_93.current
                    sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
                    continue
                  else
                    break
                  end
                end
                local controlFlow1_priorLoopContext14919 = standardTable.remove(controlFlow1_nestedLoopContexts)
                controlFlow1_loopStep = controlFlow1_priorLoopContext14919.step
                controlFlow1_loopLimit = controlFlow1_priorLoopContext14919.limit
                controlFlow1_loopCursor = controlFlow1_priorLoopContext14919.cursor
                sharedSlot1_91.current = getfenv().Options
                sharedSlot1_91.current = sharedSlot1_91.current.animation_player_value
                sharedSlot1_92.current = sharedSlot1_91.current
                sharedSlot1_91.current = sharedSlot1_91.current.SetValue
                sharedSlot1_93.current = "floss"
                sharedSlot1_91.current(sharedSlot1_92.current, sharedSlot1_93.current)
                sharedSlot1_91.current = localSlot1_77.customization
                sharedSlot1_91.current.animation_player = sharedSlot1_90.current
                sharedSlot1_91.current = localSlot1_77.events
                sharedSlot1_92.current = getfenv().Instance
                sharedSlot1_92.current = sharedSlot1_92.current.new
                sharedSlot1_93.current = sharedSlot1_8.current
                sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
                sharedSlot1_91.current.animation_player_changed = sharedSlot1_92.current
                sharedSlot1_90.current = localSlot1_77.events
                sharedSlot1_91.current = getfenv().Instance
                sharedSlot1_91.current = sharedSlot1_91.current.new
                sharedSlot1_92.current = sharedSlot1_8.current
                sharedSlot1_91.current = sharedSlot1_91.current(sharedSlot1_92.current)
                sharedSlot1_90.current.skin_changed = sharedSlot1_91.current
                sharedSlot1_90.current = {}
                sharedSlot1_91.current = "new"
                do
                    sharedSlot1_92.current = (function(capturedValue12406_1)
                        return function(...)
                            local localSlot302_0, localSlot302_1, localSlot302_2, localSlot302_3, localSlot302_4
                            localSlot302_1 = getfenv().setmetatable
                            localSlot302_2 = {}
                            localSlot302_2._current = localSlot302_0
                            localSlot302_3 = {}
                            localSlot302_2._storage = localSlot302_3
                            localSlot302_3 = {}
                            localSlot302_4 = capturedValue12406_1
                            localSlot302_3.__index = localSlot302_4
                            return localSlot302_1(localSlot302_2, localSlot302_3)
                        end
                    end)(sharedSlot1_90.current)
                end
                sharedSlot1_90.current[sharedSlot1_91.current] = sharedSlot1_92.current
                sharedSlot1_91.current = "change"
                do
                    sharedSlot1_92.current = function(localSlot432_1, localSlot432_2)
                        local localSlot432_3, localSlot432_4, localSlot432_5, localSlot432_7, localSlot432_8, localSlot432_9, localSlot432_10
                        localSlot432_4 = localSlot432_1
                        localSlot432_3 = localSlot432_1.remove
                        localSlot432_3(localSlot432_4)
                        localSlot432_3 = localSlot432_1._storage
                        localSlot432_3 = localSlot432_3[localSlot432_2]
                        localSlot432_4 = localSlot432_3
                        localSlot432_3 = localSlot432_3.Clone
                        localSlot432_3 = localSlot432_3(localSlot432_4)
                        localSlot432_1._current = localSlot432_3
                        localSlot432_3 = localSlot432_1._current
                        localSlot432_3.Name = ""
                        localSlot432_3 = localSlot432_1._current
                        localSlot432_3.Archivable = false
                        localSlot432_3 = localSlot432_1._current
                        localSlot432_4 = localSlot432_1._current
                        localSlot432_5 = getfenv().workspace
                        localSlot432_7 = getfenv().Vector3
                        localSlot432_7 = localSlot432_7.new
                        localSlot432_8 = 50
                        localSlot432_9 = 1
                        localSlot432_10 = 50
                        localSlot432_7 = localSlot432_7(localSlot432_8, localSlot432_9, localSlot432_10)
                        localSlot432_3.Parent = localSlot432_5
                        localSlot432_4.Size = localSlot432_7
                        localSlot432_4 = localSlot432_1
                        localSlot432_3 = localSlot432_1.init
                        localSlot432_3(localSlot432_4)
                        localSlot432_4 = localSlot432_1
                        localSlot432_3 = localSlot432_1.update
                        localSlot432_5 = localSlot432_2
                        localSlot432_3(localSlot432_4, localSlot432_5)
                        return
                    end
                end
                sharedSlot1_90.current[sharedSlot1_91.current] = sharedSlot1_92.current
                sharedSlot1_91.current = getfenv().Options
                sharedSlot1_91.current = sharedSlot1_91.current.weather_rate_multiplier
                sharedSlot1_92.current = getfenv().Options
                sharedSlot1_92.current = sharedSlot1_92.current.weather_lifetime_multiplier
                sharedSlot1_93.current = getfenv().Options
                sharedSlot1_93.current = sharedSlot1_93.current.weather_timescale_multiplier
                sharedSlot1_94.current = "update"
                do
                    sharedSlot1_95.current = (function(capturedValue1, capturedValue2, capturedValue3)
                        return function(localSlot102_1, localSlot102_2)
                            local localSlot102_3, localSlot102_4, localSlot102_5, localSlot102_6, localSlot102_7, localSlot102_8, localSlot102_9, localSlot102_10, localSlot102_11, localSlot102_12, localSlot102_13
                            local controlFlow102_nestedLoopContexts = {}
                            local controlFlow102_loopStep, controlFlow102_loopLimit, controlFlow102_loopCursor, controlFlow102_iteratorValue1, controlFlow102_iteratorValue2, controlFlow102_iteratorValue3
                            localSlot102_3 = localSlot102_1._current
                            if localSlot102_3 then
                              localSlot102_4 = getfenv().ColorSequence
                              localSlot102_4 = localSlot102_4.new
                              localSlot102_5 = table.create(2)
                              localSlot102_6 = getfenv().ColorSequenceKeypoint
                              localSlot102_6 = localSlot102_6.new
                              localSlot102_7 = 0
                              localSlot102_8 = getfenv().Options
                              localSlot102_8 = localSlot102_8.weather_color_1
                              localSlot102_8 = localSlot102_8.Value
                              localSlot102_6 = localSlot102_6(localSlot102_7, localSlot102_8)
                              localSlot102_7 = getfenv().ColorSequenceKeypoint
                              localSlot102_7 = localSlot102_7.new
                              localSlot102_8 = 0.5
                              localSlot102_9 = getfenv().Options
                              localSlot102_9 = localSlot102_9.weather_color_2
                              localSlot102_9 = localSlot102_9.Value
                              localSlot102_7 = localSlot102_7(localSlot102_8, localSlot102_9)
                              localSlot102_8 = getfenv().ColorSequenceKeypoint
                              localSlot102_8 = localSlot102_8.new
                              localSlot102_9 = 1
                              localSlot102_10 = getfenv().Options
                              localSlot102_10 = localSlot102_10.weather_color_3
                              localSlot102_10 = localSlot102_10.Value
                              local controlFlow102_openListValues96 = table.pack(localSlot102_6, localSlot102_7, localSlot102_8(localSlot102_9, localSlot102_10))
                              for controlFlow102_openListIndex96 = 1, controlFlow102_openListValues96.n do
                                localSlot102_5[1 + controlFlow102_openListIndex96 - 1] = controlFlow102_openListValues96[controlFlow102_openListIndex96]
                              end
                              localSlot102_4 = localSlot102_4(localSlot102_5)
                              localSlot102_5 = localSlot102_1._storage
                              localSlot102_5 = localSlot102_5[localSlot102_2]
                              localSlot102_6 = localSlot102_5
                              localSlot102_5 = localSlot102_5.GetDescendants
                              localSlot102_5 = localSlot102_5(localSlot102_6)
                              localSlot102_7 = localSlot102_3
                              localSlot102_6 = localSlot102_3.GetDescendants
                              localSlot102_6, localSlot102_7, localSlot102_8 = localSlot102_6(localSlot102_7)
                              controlFlow102_nestedLoopContexts[#controlFlow102_nestedLoopContexts + 1] = { step = controlFlow102_loopStep, limit = controlFlow102_loopLimit, cursor = controlFlow102_loopCursor }
                              controlFlow102_loopCursor = standardCoroutine.wrap(function()
                                  for iteratorKey, iteratorValue in localSlot102_6, localSlot102_7, localSlot102_8 do
                                      standardCoroutine.yield(true, iteratorKey, iteratorValue)
                                  end
                              end)
                              while true do
                                controlFlow102_iteratorValue1, controlFlow102_iteratorValue2, controlFlow102_iteratorValue3 = controlFlow102_loopCursor()
                                if controlFlow102_iteratorValue1 ~= nil then
                                  localSlot102_7 = controlFlow102_iteratorValue2
                                  localSlot102_8 = controlFlow102_iteratorValue3
                                  localSlot102_9 = localSlot102_8.ClassName
                                  if not (localSlot102_9 ~= "ParticleEmitter") then
                                    localSlot102_9 = localSlot102_5[localSlot102_7]
                                    localSlot102_9 = localSlot102_9.Rate
                                    localSlot102_10 = capturedValue1.Value
                                    localSlot102_9 = localSlot102_9 * localSlot102_10
                                    localSlot102_8.Rate = localSlot102_9
                                    localSlot102_9 = localSlot102_5[localSlot102_7]
                                    localSlot102_9 = localSlot102_9.Lifetime
                                    localSlot102_10 = capturedValue2.Value
                                    localSlot102_10 = localSlot102_10 / 100
                                    localSlot102_11 = getfenv().NumberRange
                                    localSlot102_11 = localSlot102_11.new
                                    localSlot102_12 = localSlot102_9.Min
                                    localSlot102_12 = localSlot102_12 * localSlot102_10
                                    localSlot102_13 = localSlot102_9.Max
                                    localSlot102_13 = localSlot102_13 * localSlot102_10
                                    localSlot102_11 = localSlot102_11(localSlot102_12, localSlot102_13)
                                    localSlot102_8.Lifetime = localSlot102_11
                                    localSlot102_11 = capturedValue3.Value
                                    localSlot102_8.Color = localSlot102_4
                                    localSlot102_8.TimeScale = localSlot102_11
                                  end
                                  continue
                                else
                                  break
                                end
                              end
                              local controlFlow102_priorLoopContext90 = standardTable.remove(controlFlow102_nestedLoopContexts)
                              controlFlow102_loopStep = controlFlow102_priorLoopContext90.step
                              controlFlow102_loopLimit = controlFlow102_priorLoopContext90.limit
                              controlFlow102_loopCursor = controlFlow102_priorLoopContext90.cursor
                              return
                            else
                              return
                            end
                        end
                    end)(sharedSlot1_91.current, sharedSlot1_92.current, sharedSlot1_93.current)
                end
                sharedSlot1_90.current[sharedSlot1_94.current] = sharedSlot1_95.current
                sharedSlot1_94.current = getfenv().checkcaller
                sharedSlot1_95.current = getfenv().newcclosure
                sharedSlot1_96.current = false
                sharedSlot1_97.current = "init"
                do
                    sharedSlot1_98.current = (function(capturedValue1, capturedValue2, capturedValue3, capturedCell1, capturedCell2)
                        return function(localSlot430_1)
                            local localSlot430_2, localSlot430_3, localSlot430_4, localSlot430_5, localSlot430_7, localSlot430_8, localSlot430_9, localSlot430_10, localSlot430_11, localSlot430_12
                            local controlFlow430_nestedLoopContexts = {}
                            local controlFlow430_loopStep, controlFlow430_loopLimit, controlFlow430_loopCursor, controlFlow430_iteratorValue1, controlFlow430_iteratorValue2, controlFlow430_iteratorValue3
                            local sharedSlot430_6 = {}
                            localSlot430_2 = localSlot430_1._current
                            if localSlot430_2 then
                              localSlot430_4 = localSlot430_2
                              localSlot430_3 = localSlot430_2.GetDescendants
                              localSlot430_3, localSlot430_4, localSlot430_5 = localSlot430_3(localSlot430_4)
                              controlFlow430_nestedLoopContexts[#controlFlow430_nestedLoopContexts + 1] = { step = controlFlow430_loopStep, limit = controlFlow430_loopLimit, cursor = controlFlow430_loopCursor }
                              controlFlow430_loopCursor = standardCoroutine.wrap(function()
                                  for iteratorKey, iteratorValue in localSlot430_3, localSlot430_4, localSlot430_5 do
                                      standardCoroutine.yield(true, iteratorKey, iteratorValue)
                                  end
                              end)
                              while true do
                                controlFlow430_iteratorValue1, controlFlow430_iteratorValue2, controlFlow430_iteratorValue3 = controlFlow430_loopCursor()
                                if controlFlow430_iteratorValue1 ~= nil then
                                  localSlot430_4 = controlFlow430_iteratorValue2
                                  localSlot430_5 = controlFlow430_iteratorValue3
                                  localSlot430_5.Name = ""
                                  localSlot430_5.Archivable = false
                                  sharedSlot430_6.current = localSlot430_5.ClassName
                                  if sharedSlot430_6.current == "ParticleEmitter" then
                                    sharedSlot430_6.current = nil
                                  end
                                  continue
                                else
                                  break
                                end
                              end
                              local controlFlow430_priorLoopContext6 = standardTable.remove(controlFlow430_nestedLoopContexts)
                              controlFlow430_loopStep = controlFlow430_priorLoopContext6.step
                              controlFlow430_loopLimit = controlFlow430_priorLoopContext6.limit
                              controlFlow430_loopCursor = controlFlow430_priorLoopContext6.cursor
                              return
                            else
                              return
                            end
                        end
                    end)(localSlot1_78, sharedSlot1_95.current, sharedSlot1_94.current, sharedSlot1_96, sharedSlot1_80)
                end
                sharedSlot1_90.current[sharedSlot1_97.current] = sharedSlot1_98.current
                sharedSlot1_97.current = "register"
                do
                    sharedSlot1_98.current = function(localSlot431_1, localSlot431_2, localSlot431_3)
                        local localSlot431_4, localSlot431_5, localSlot431_6, localSlot431_7
                        localSlot431_4 = getfenv().assert
                        localSlot431_5 = getfenv()["type"]
                        localSlot431_6 = localSlot431_2
                        localSlot431_5 = localSlot431_5(localSlot431_6)
                        localSlot431_5 = localSlot431_5 == "string"
                        localSlot431_6 = getfenv().typeof
                        localSlot431_7 = localSlot431_2
                        localSlot431_6 = localSlot431_6(localSlot431_7)
                        localSlot431_6 = localSlot431_6 .. ")"
                        localSlot431_6 = "invalid argument #1, expected (string) got (" .. localSlot431_6
                        localSlot431_4(localSlot431_5, localSlot431_6)
                        localSlot431_4 = getfenv().assert
                        localSlot431_5 = getfenv().typeof
                        localSlot431_6 = localSlot431_3
                        localSlot431_5 = localSlot431_5(localSlot431_6)
                        localSlot431_5 = localSlot431_5 == "Instance"
                        if not (not localSlot431_5) then
                          localSlot431_6 = localSlot431_3
                          localSlot431_5 = localSlot431_3.IsA
                          localSlot431_7 = "BasePart"
                          localSlot431_5 = localSlot431_5(localSlot431_6, localSlot431_7)
                        end
                        localSlot431_6 = getfenv().typeof
                        localSlot431_7 = localSlot431_3
                        localSlot431_6 = localSlot431_6(localSlot431_7)
                        localSlot431_6 = localSlot431_6 .. ")"
                        localSlot431_6 = "invalid argument #2, expected (BasePart) got (" .. localSlot431_6
                        localSlot431_4(localSlot431_5, localSlot431_6)
                        localSlot431_4 = localSlot431_1._storage
                        localSlot431_6 = localSlot431_3
                        localSlot431_5 = localSlot431_3.Clone
                        localSlot431_5 = localSlot431_5(localSlot431_6)
                        localSlot431_4[localSlot431_2] = localSlot431_5
                        localSlot431_4 = getfenv().table
                        localSlot431_4 = localSlot431_4.find
                        localSlot431_5 = getfenv().Options
                        localSlot431_5 = localSlot431_5.weather_value
                        localSlot431_5 = localSlot431_5.Values
                        localSlot431_6 = localSlot431_2
                        localSlot431_4 = localSlot431_4(localSlot431_5, localSlot431_6)
                        if not (localSlot431_4) then
                          localSlot431_4 = getfenv().table
                          localSlot431_4 = localSlot431_4.insert
                          localSlot431_5 = getfenv().Options
                          localSlot431_5 = localSlot431_5.weather_value
                          localSlot431_5 = localSlot431_5.Values
                          localSlot431_6 = localSlot431_2
                          localSlot431_4(localSlot431_5, localSlot431_6)
                        end
                        localSlot431_4 = getfenv().table
                        localSlot431_4 = localSlot431_4.sort
                        localSlot431_5 = getfenv().Options
                        localSlot431_5 = localSlot431_5.weather_value
                        localSlot431_5 = localSlot431_5.Values
                        do
                            localSlot431_6 = function(localSlot729_1, localSlot729_2)
                                local localSlot729_3, localSlot729_4, localSlot729_5, localSlot729_6, localSlot729_7, localSlot729_8
                                localSlot729_3 = getfenv().string
                                localSlot729_3 = localSlot729_3.byte
                                localSlot729_5 = localSlot729_1
                                localSlot729_4 = localSlot729_1.sub
                                localSlot729_6 = 1
                                localSlot729_7 = 1
                                localSlot729_3 = localSlot729_3(localSlot729_4(localSlot729_5, localSlot729_6, localSlot729_7))
                                localSlot729_4 = getfenv().string
                                localSlot729_4 = localSlot729_4.byte
                                localSlot729_6 = localSlot729_2
                                localSlot729_5 = localSlot729_2.sub
                                localSlot729_7 = 1
                                localSlot729_8 = 1
                                localSlot729_4 = localSlot729_4(localSlot729_5(localSlot729_6, localSlot729_7, localSlot729_8))
                                localSlot729_3 = localSlot729_3 < localSlot729_4
                                return localSlot729_3
                            end
                        end
                        localSlot431_4(localSlot431_5, localSlot431_6)
                        localSlot431_4 = getfenv().Options
                        localSlot431_4 = localSlot431_4.weather_value
                        localSlot431_5 = localSlot431_4
                        localSlot431_4 = localSlot431_4.SetValue
                        localSlot431_6 = getfenv().Options
                        localSlot431_6 = localSlot431_6.weather_value
                        localSlot431_6 = localSlot431_6.Value
                        localSlot431_4(localSlot431_5, localSlot431_6)
                        localSlot431_5 = localSlot431_3
                        localSlot431_4 = localSlot431_3.Destroy
                        localSlot431_4(localSlot431_5)
                        return
                    end
                end
                sharedSlot1_90.current[sharedSlot1_97.current] = sharedSlot1_98.current
                sharedSlot1_97.current = sharedSlot1_90.current.register
                sharedSlot1_90.current.Register = sharedSlot1_97.current
                sharedSlot1_97.current = "remove"
                do
                    sharedSlot1_98.current = function(localSlot70_1)
                        local localSlot70_2, localSlot70_3
                        localSlot70_2 = localSlot70_1._current
                        if not (not localSlot70_2) then
                          localSlot70_2 = localSlot70_1._current
                          localSlot70_3 = localSlot70_2
                          localSlot70_2 = localSlot70_2.Destroy
                          localSlot70_2 = localSlot70_2(localSlot70_3)
                          localSlot70_1._current = localSlot70_2
                        end
                        return
                    end
                end
                sharedSlot1_90.current[sharedSlot1_97.current] = sharedSlot1_98.current
                sharedSlot1_97.current = localSlot1_77.customization
                sharedSlot1_98.current = (sharedSlot1_90.current[("new")])
                sharedSlot1_98.current = sharedSlot1_98.current()
                sharedSlot1_97.current.weather = sharedSlot1_98.current
                sharedSlot1_97.current = getfenv().Toggles
                sharedSlot1_97.current = sharedSlot1_97.current.weather_enabled
                sharedSlot1_98.current = getfenv().Options
                sharedSlot1_98.current = sharedSlot1_98.current.weather_value
                sharedSlot1_99.current = localSlot1_77.assets
                sharedSlot1_99.current = sharedSlot1_99.current.main
                sharedSlot1_99.current = sharedSlot1_99.current.weather
                sharedSlot1_101.current = sharedSlot1_99.current
                localSlot1_100 = sharedSlot1_99.current.GetChildren
                localSlot1_100, sharedSlot1_101.current, sharedSlot1_102.current = localSlot1_100(sharedSlot1_101.current)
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
                    sharedSlot1_103.current = localSlot1_77.customization
                    sharedSlot1_103.current = sharedSlot1_103.current.weather
                    sharedSlot1_104.current = sharedSlot1_103.current
                    sharedSlot1_103.current = sharedSlot1_103.current.register
                    localSlot1_105 = sharedSlot1_102.current.Name
                    localSlot1_106 = sharedSlot1_102.current
                    sharedSlot1_103.current(sharedSlot1_104.current, localSlot1_105, localSlot1_106)
                    continue
                  else
                    break
                  end
                end
                local controlFlow1_priorLoopContext2970 = standardTable.remove(controlFlow1_nestedLoopContexts)
                controlFlow1_loopStep = controlFlow1_priorLoopContext2970.step
                controlFlow1_loopLimit = controlFlow1_priorLoopContext2970.limit
                controlFlow1_loopCursor = controlFlow1_priorLoopContext2970.cursor
                localSlot1_100 = getfenv().Options
                localSlot1_100 = localSlot1_100.weather_value
                sharedSlot1_101.current = localSlot1_100
                localSlot1_100 = localSlot1_100.SetValue
                sharedSlot1_102.current = getfenv().Options
                sharedSlot1_102.current = sharedSlot1_102.current.weather_value
                sharedSlot1_102.current = sharedSlot1_102.current.Values
                sharedSlot1_102.current = sharedSlot1_102.current[1]
                localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current)
                localSlot1_100 = localSlot1_77.events
                sharedSlot1_101.current = getfenv().Instance
                sharedSlot1_101.current = sharedSlot1_101.current.new
                sharedSlot1_102.current = sharedSlot1_8.current
                sharedSlot1_101.current = sharedSlot1_101.current(sharedSlot1_102.current)
                localSlot1_100.weather_changed = sharedSlot1_101.current
                sharedSlot1_90, sharedSlot1_91, sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102 = { current = sharedSlot1_90.current }, { current = sharedSlot1_91.current }, { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }
                sharedSlot1_103, sharedSlot1_104, sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116 = { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }
                sharedSlot1_117, sharedSlot1_118, sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128 = { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }
                sharedSlot1_129, sharedSlot1_130, sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140 = { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }
                sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
                do
                    sharedSlot1_90.current = (function(capturedCell3568_1)
                        return (function(capturedValue3568_2)
                            return (function(capturedValue3568_3)
                                return (function(capturedValue3568_4)
                                    return (function(capturedValue3568_5)
                                        return (function(capturedValue3568_6)
                                            return (function(capturedValue3568_7)
                                                return (function(capturedValue3568_8)
                                                    return (function(capturedValue3568_9)
                                                        return (function(capturedValue3568_10)
                                                            return (function(capturedCell3568_11)
                                                                return (function(capture0, capture1, capture2, capture3, capture4, capture5, capture6, capture7, capture8, capture9, capture10)
                                                                    return function(...)
                                                                        return (function()
                                                                            local function makeP466ToP471(
                                                                                readColor1,
                                                                                writeColor1,
                                                                                readColor2,
                                                                                writeColor2,
                                                                                readColor3,
                                                                                writeColor3,
                                                                                writeColorSequence
                                                                            )
                                                                                local function rebuildColorSequence()
                                                                                    writeColorSequence(ColorSequence.new({
                                                                                        ColorSequenceKeypoint.new(0, readColor1()),
                                                                                        ColorSequenceKeypoint.new(0.5, readColor2()),
                                                                                        ColorSequenceKeypoint.new(1, readColor3()),
                                                                                    }))
                                                                                end
                                                                                local function setColor1(newColor)
                                                                                    writeColor1(newColor)
                                                                                    rebuildColorSequence()
                                                                                end
                                                                                local function setColor2(newColor)
                                                                                    writeColor2(newColor)
                                                                                    rebuildColorSequence()
                                                                                end
                                                                                local function setColor3(newColor)
                                                                                    writeColor3(newColor)
                                                                                    rebuildColorSequence()
                                                                                end
                                                                                return rebuildColorSequence, setColor1, setColor2, setColor3
                                                                            end
                                                                            local function makeP896RenderStep(
                                                                                textLabel,
                                                                                direction,
                                                                                vector2New,
                                                                                runService
                                                                            )
                                                                                local elapsed = 0
                                                                                local position = vector2New(
                                                                                    textLabel.Position.X.Offset,
                                                                                    textLabel.Position.Y.Offset
                                                                                )
                                                                                local velocity = vector2New(direction * 75, 0)
                                                                                local gravity = 130
                                                                                local drag = 0.93
                                                                                local connection
                                                                                connection = trackRuntimeConnection(runService.RenderStepped:Connect(function(deltaTime)
                                                                                    if elapsed > 1 then
                                                                                        connection:Disconnect()
                                                                                        return
                                                                                    end
                                                                                    velocity = vector2New(
                                                                                        velocity.X - velocity.X * drag * deltaTime,
                                                                                        velocity.Y + gravity * deltaTime
                                                                                    )
                                                                                    position += velocity * deltaTime
                                                                                    textLabel.Position = UDim2.new(0.5, position.X, 0.5, position.Y)
                                                                                    textLabel.TextTransparency = elapsed
                                                                                    textLabel.Rotation = direction * 360 * math.exp(elapsed)
                                                                                    elapsed += deltaTime
                                                                                end))
                                                                            end
                                                                            local function makeP472DamageEffect(
                                                                                hitEffectSettings,
                                                                                activeDamageByTarget,
                                                                                udim2FromOffset,
                                                                                randomNumber,
                                                                                hitPositionOffset,
                                                                                damageBillboardTemplate,
                                                                                initialColorCycleIndex,
                                                                                damageDigitTemplate,
                                                                                tweenService,
                                                                                scaleTweenInfo,
                                                                                vector2New,
                                                                                runService
                                                                            )
                                                                                local colorCycleIndex = initialColorCycleIndex
                                                                                local function displayDamageText(
                                                                                    targetModel,
                                                                                    damage,
                                                                                    anchorPart,
                                                                                    randomOffset,
                                                                                    stackDamage,
                                                                                    previousDamage
                                                                                )
                                                                                    local billboard = damageBillboardTemplate:Clone()
                                                                                    billboard.Parent = anchorPart
                                                                                    billboard.Adornee = anchorPart
                                                                                    local characters = tostring(damage):split("")
                                                                                    local textLabels = {}
                                                                                    if not hitEffectSettings.Value["cycle colors for text"] then
                                                                                        colorCycleIndex = 0
                                                                                    end
                                                                                    local widthOffset
                                                                                    for _, character in characters do
                                                                                        colorCycleIndex = colorCycleIndex % 3 + 1
                                                                                        local digit = damageDigitTemplate:Clone()
                                                                                        local textLabel = digit.TextLabel
                                                                                        textLabel.TextColor3 = Options[
                                                                                            "hit_effects_col_" .. colorCycleIndex
                                                                                        ].Value
                                                                                        textLabel.Text = character
                                                                                        digit.Parent = billboard
                                                                                        textLabel.Rotation = randomNumber(-2, 2)
                                                                                        if widthOffset then
                                                                                            widthOffset += textLabel.TextBounds.X
                                                                                        else
                                                                                            widthOffset = -textLabel.TextBounds.X
                                                                                        end
                                                                                        digit.Position += randomOffset
                                                                                        digit.Position += udim2FromOffset(widthOffset, 0)
                                                                                        table.insert(textLabels, textLabel)
                                                                                    end
                                                                                    local uiScale = billboard.UIScale
                                                                                    if stackDamage and previousDamage then
                                                                                        uiScale.Scale = 0.75
                                                                                    else
                                                                                        uiScale.Scale = 0
                                                                                    end
                                                                                    tweenService:Create(uiScale, scaleTweenInfo, { Scale = 1 }):Play()
                                                                                    task.wait(randomNumber() * 0.5 + 0.7)
                                                                                    for index, textLabel in textLabels do
                                                                                        local direction
                                                                                        if index / #textLabels > 0.5 then
                                                                                            direction = 1
                                                                                        else
                                                                                            direction = -1
                                                                                        end
                                                                                        makeP896RenderStep(textLabel, direction, vector2New, runService)
                                                                                    end
                                                                                    task.wait(1)
                                                                                    anchorPart:Destroy()
                                                                                    local activeDamage = activeDamageByTarget[targetModel]
                                                                                    if activeDamage and activeDamage[3] == anchorPart then
