        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "crosshair_settings"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "position on target"
        localSlot1_100 = "position on barrel"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.AllowNull = true
        sharedSlot1_97.current.Multi = true
        sharedSlot1_97.current.Text = "position"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.SetupDependencies
        sharedSlot1_96.current = ((table.create)((1)))
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = getfenv().Toggles
        sharedSlot1_98.current = sharedSlot1_98.current.crosshair_enabled
        sharedSlot1_99.current = true
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "crosshair_disable_game"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "disable game crosshair"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.visuals
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightGroupbox
        sharedSlot1_94.current = "target"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "target_tracer"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "tracer"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddColorPicker
        sharedSlot1_95.current = "target_tracer_customization"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = getfenv().Color3
        sharedSlot1_97.current = sharedSlot1_97.current.new
        sharedSlot1_98.current = 1
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_96.current.Default = sharedSlot1_97.current
        sharedSlot1_96.current.Title = "tracer customization"
        sharedSlot1_96.current.Transparency = 0
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "target_highlight"
        sharedSlot1_96.current = ({})
        sharedSlot1_96.current.Text = "highlight"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddColorPicker
        sharedSlot1_95.current = "target_highlight_outline"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = getfenv().Color3
        sharedSlot1_97.current = sharedSlot1_97.current.new
        sharedSlot1_98.current = 1
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_96.current.Default = sharedSlot1_97.current
        sharedSlot1_96.current.Title = "outline customization"
        sharedSlot1_96.current.Transparency = 0
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddColorPicker
        sharedSlot1_95.current = "target_highlight_fill"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = getfenv().Color3
        sharedSlot1_97.current = sharedSlot1_97.current.new
        sharedSlot1_98.current = 1
        sharedSlot1_99.current = 1
        localSlot1_100 = 1
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_96.current.Default = sharedSlot1_97.current
        sharedSlot1_96.current.Title = "fill customization"
        sharedSlot1_96.current.Transparency = 0
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDependencyBox
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "target_highlight_type"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = "Occluded"
        localSlot1_100 = "AlwaysOnTop"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Default = 2
        sharedSlot1_97.current.Multi = false
        sharedSlot1_97.current.Text = "culling mode"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.SetupDependencies
        sharedSlot1_96.current = table.create(1)
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = getfenv().Toggles
        sharedSlot1_98.current = sharedSlot1_98.current.target_highlight
        sharedSlot1_99.current = true
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.character
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftGroupbox
        sharedSlot1_94.current = "movement"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = ("movement_velocity")
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "velocity"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddKeyPicker
        sharedSlot1_95.current = "movement_velocitykeybind"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.NoUI = false
        sharedSlot1_96.current.Text = "velocity"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "movement_velocityvalue"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "velocity speed"
        sharedSlot1_96.current.Default = 50
        sharedSlot1_96.current.Min = 10
        sharedSlot1_97.current = localSlot1_77.is_macro_server
        if not (not sharedSlot1_97.current) then
          sharedSlot1_97.current = 1500
        end
        if not (sharedSlot1_97.current) then
          sharedSlot1_97.current = 85
        end
        sharedSlot1_96.current.Max = sharedSlot1_97.current
        sharedSlot1_96.current.Suffix = "s"
        sharedSlot1_96.current.Rounding = 0
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_slideboost"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "slide boost"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "movement_slideboostvalue"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "slide boost"
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Min = 1
        sharedSlot1_96.current.Max = 5
        sharedSlot1_96.current.Suffix = "x"
        sharedSlot1_96.current.Rounding = 1
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_double_jump_height"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "double jump height"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "movement_double_jump_height_multiplier"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "double jump height"
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Min = 1
        sharedSlot1_96.current.Max = 10
        sharedSlot1_96.current.Suffix = "x"
        sharedSlot1_96.current.Rounding = 1
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_maul_slam"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "maul slam multiplier"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "movement_maul_slam_multiplier"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "maul slam multiplier"
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Min = 1
        sharedSlot1_96.current.Max = 3.5
        sharedSlot1_96.current.Suffix = "x"
        sharedSlot1_96.current.Rounding = 1
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_infinite_double_jump"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "infinite double jump"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
do
    local sevenxMoveBox = sharedSlot1_92.current

    pcall(function()
        sevenxMoveBox:AddToggle("sevenx_move_wall", {
            Text = "wall walk",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_MOVE_WALL

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOVE_WALL end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })

        sevenxMoveBox:AddSlider("sevenx_wall_speed", {
            Text = "wall walk speed",
            Default = 50,
            Min = 10,
            Max = 200,
            Suffix = "s",
            Rounding = 0,
            Compact = true,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_MOVE_WALL_SPEED

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOVE_WALL_SPEED end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })

        sevenxMoveBox:AddToggle("sevenx_move_airslide", {
            Text = "infinite double jump (mode 2)",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_MOVE_AIRSLIDE

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOVE_AIRSLIDE end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })

        sevenxMoveBox:AddToggle("sevenx_move_infjump", {
            Text = "infinite jump",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_MOVE_INFJUMP

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOVE_INFJUMP end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })

        sevenxMoveBox:AddToggle("sevenx_move_upside", {
            Text = "upside down",
            Default = false,
            Callback = function(sevenxV)
                local sevenxFn = getfenv().SEVENX_MOVE_UPSIDE

                if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOVE_UPSIDE end
                if sevenxFn then sevenxFn(sevenxV) end
            end,
        })
    end)
end
        sharedSlot1_92.current = sharedSlot1_90.current.character
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightGroupbox
        sharedSlot1_94.current = "character"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_noclip"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "noclip"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddKeyPicker
        sharedSlot1_95.current = "movement_noclipkeybind"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.NoUI = false
        sharedSlot1_96.current.Text = "noclip"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "movement_fly"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "fly"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddKeyPicker
        sharedSlot1_95.current = "movement_flykeybind"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.NoUI = false
        sharedSlot1_96.current.Text = "fly"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = ("movement_flyvalue")
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "fly speed"
        sharedSlot1_96.current.Default = 50
        sharedSlot1_96.current.Min = 50
        sharedSlot1_97.current = localSlot1_77.is_macro_server
        if not (not sharedSlot1_97.current) then
          sharedSlot1_97.current = 5000
        end
        if not (sharedSlot1_97.current) then
          sharedSlot1_97.current = 200
        end
        sharedSlot1_96.current.Max = sharedSlot1_97.current
        sharedSlot1_96.current.Suffix = "s"
        sharedSlot1_96.current.Rounding = 0
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        do
            local sevenxOkMf, sevenxErrMf = pcall(function()
                local sevenxGrp = sharedSlot1_94.current
                local sevenxMth = sevenxGrp and sevenxGrp.AddToggle
                if type(sevenxMth) == "function" then
                    sevenxMth(sevenxGrp, "movement_mobile_fly", {
                        Text = "mobile fly",
                        Default = false,
                        Callback = function(sevenxV)
                            local sevenxFn = getfenv().SEVENX_MOBILEFLY_SET

                            if not sevenxFn and getgenv then sevenxFn = getgenv().SEVENX_MOBILEFLY_SET end
                            if sevenxFn then pcall(sevenxFn, sevenxV) end
                        end,
                    })
                end
            end)
            if not sevenxOkMf then
                warn("[7Xwin] mobile fly row error: " .. tostring(sevenxErrMf))
            end
        end
        sharedSlot1_92.current = sharedSlot1_90.current.character
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightGroupbox
        sharedSlot1_94.current = "third person"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "third_person_enabled"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "enabled"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddKeyPicker
        sharedSlot1_95.current = "third_person_keybind"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.NoUI = false
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = "Toggle"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_96.current.Modes = sharedSlot1_97.current
        sharedSlot1_96.current.Text = "third person"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.character
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightGroupbox
        sharedSlot1_94.current = "anti aim"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "anti_aim_enabled"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "enabled"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDropdown
        sharedSlot1_95.current = "anti_aim_pitch"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = table.create(8)
        sharedSlot1_98.current = "disabled"
        sharedSlot1_99.current = "offset"
        localSlot1_100 = "random"
        sharedSlot1_101.current = "look up"
        sharedSlot1_102.current = "look down"
        sharedSlot1_103.current = "custom"
        sharedSlot1_104.current = "extended custom"
        localSlot1_105 = "extended random"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_97.current[3] = localSlot1_100
        sharedSlot1_97.current[4] = sharedSlot1_101.current
        sharedSlot1_97.current[5] = sharedSlot1_102.current
        sharedSlot1_97.current[6] = sharedSlot1_103.current
        sharedSlot1_97.current[7] = sharedSlot1_104.current
        sharedSlot1_97.current[8] = localSlot1_105
        sharedSlot1_96.current.Values = sharedSlot1_97.current
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Text = "pitch"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDependencyBox
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.SetupDependencies
        sharedSlot1_96.current = table.create(4)
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = getfenv().Options
        sharedSlot1_98.current = sharedSlot1_98.current.anti_aim_pitch
        sharedSlot1_99.current = "custom"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Options
        sharedSlot1_99.current = sharedSlot1_99.current.anti_aim_pitch
        localSlot1_100 = "offset"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = getfenv().Options
        localSlot1_100 = localSlot1_100.anti_aim_pitch
        sharedSlot1_101.current = "extended custom"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        localSlot1_100 = table.create(2)
        sharedSlot1_101.current = getfenv().Options
        sharedSlot1_101.current = sharedSlot1_101.current.anti_aim_pitch
        sharedSlot1_102.current = "extended random"
        localSlot1_100[1] = sharedSlot1_101.current
        localSlot1_100[2] = sharedSlot1_102.current
        sharedSlot1_96.current[1] = sharedSlot1_97.current
        sharedSlot1_96.current[2] = sharedSlot1_98.current
        sharedSlot1_96.current[3] = sharedSlot1_99.current
        sharedSlot1_96.current[4] = localSlot1_100
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "anti_aim_custom_pitch"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "pitch angle"
        sharedSlot1_97.current.Default = 0
        sharedSlot1_97.current.Min = -180
        sharedSlot1_97.current.Max = 180
        sharedSlot1_97.current.Increment = 5
        sharedSlot1_97.current.Suffix = "°"
        sharedSlot1_97.current.Rounding = 0
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddDropdown
        sharedSlot1_96.current = "anti_aim_yaw"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(5)
        sharedSlot1_99.current = "disabled"
        localSlot1_100 = ("offset")
        sharedSlot1_101.current = "backwards"
        sharedSlot1_102.current = "random"
        sharedSlot1_103.current = "custom"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_98.current[4] = sharedSlot1_102.current
        sharedSlot1_98.current[5] = sharedSlot1_103.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Text = "yaw"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_92.current
        sharedSlot1_94.current = sharedSlot1_92.current.AddDependencyBox
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.SetupDependencies
        sharedSlot1_97.current = table.create(2)
        sharedSlot1_98.current = table.create(2)
        sharedSlot1_99.current = getfenv().Options
        sharedSlot1_99.current = (sharedSlot1_99.current[("anti_aim_yaw")])
        localSlot1_100 = "custom"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_99.current = table.create(2)
        localSlot1_100 = getfenv().Options
        localSlot1_100 = localSlot1_100.anti_aim_yaw
        sharedSlot1_101.current = "offset"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_99.current[2] = sharedSlot1_101.current
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_97.current[2] = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_97.current = "anti_aim_custom_yaw"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "yaw angle"
        sharedSlot1_98.current.Default = 0
        sharedSlot1_98.current.Min = -180
        sharedSlot1_98.current.Max = 180
        sharedSlot1_98.current.Increment = 5
        sharedSlot1_98.current.Suffix = "°"
        sharedSlot1_98.current.Rounding = 0
        sharedSlot1_98.current.Compact = true
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_92.current
        sharedSlot1_95.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_97.current = "anti_aim_floor_hide"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "underground"
        sharedSlot1_98.current.Tooltip = "hides you in the floor"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_95.current = sharedSlot1_95.current.AddKeyPicker
        sharedSlot1_97.current = "anti_aim_floor_hide_keybind"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.NoUI = false
        sharedSlot1_98.current.Text = "underground"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_92.current = sharedSlot1_90.current.character
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftGroupbox
        sharedSlot1_94.current = "animation player"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "animation_player_enabled"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "enabled"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddKeyPicker
        sharedSlot1_95.current = "animation_player_keybind"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.NoUI = false
        sharedSlot1_96.current.Text = "animation player"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddDropdown
        sharedSlot1_95.current = "animation_player_value"
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = table.create(1)
        sharedSlot1_98.current = "custom"
        sharedSlot1_97.current[1] = sharedSlot1_98.current
        sharedSlot1_96.current.Values = sharedSlot1_97.current
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Multi = false
        sharedSlot1_96.current.Text = "animation"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddInput
        sharedSlot1_95.current = "animation_player_custom_input"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "custom animation"
        sharedSlot1_96.current.Clear = true
        sharedSlot1_96.current.Finished = true
        sharedSlot1_96.current.Tooltip = "get the id from the url in roblox marketplace"
        sharedSlot1_96.current.Placeholder = "id... (ex: 4049646104)"
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "animation_player_speed"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "speed"
        sharedSlot1_96.current.Default = 1
        sharedSlot1_96.current.Min = 0
        sharedSlot1_96.current.Max = 10
        sharedSlot1_96.current.Suffix = ""
        sharedSlot1_96.current.Rounding = 1
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddSlider
        sharedSlot1_95.current = "animation_player_start_position"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "start"
        sharedSlot1_96.current.Default = 0
        sharedSlot1_96.current.Min = 0
        sharedSlot1_96.current.Max = 100
        sharedSlot1_96.current.Tooltip = "start position of the animation"
        sharedSlot1_96.current.Suffix = "%"
        sharedSlot1_96.current.Rounding = 0
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_95.current = "animation_player_end_position"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "end"
        sharedSlot1_96.current.Default = 100
        sharedSlot1_96.current.Min = 0
        sharedSlot1_96.current.Max = 100
        sharedSlot1_96.current.Tooltip = "end position of the animation"
        sharedSlot1_96.current.Suffix = "%"
        sharedSlot1_96.current.Rounding = 0
        sharedSlot1_96.current.Compact = true
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftGroupbox
        sharedSlot1_94.current = "auto load"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "auto_load_enabled"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "enabled"
        sharedSlot1_96.current.Tooltip = "the script persists"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.OnChanged
        do
            sharedSlot1_95.current = function(localSlot247_1)
                local localSlot247_2, localSlot247_3, localSlot247_4
                if not localSlot247_1 then
                  localSlot247_2 = getfenv().pcall
                  localSlot247_3 = getfenv().delfile
                  localSlot247_4 = "LOAD_PERSISTENT"
                  localSlot247_2(localSlot247_3, localSlot247_4)
                else
                  localSlot247_2 = getfenv().writefile
                  localSlot247_3 = "LOAD_PERSISTENT"
                  localSlot247_4 = ""
                  localSlot247_2(localSlot247_3, localSlot247_4)
                end
                return
            end
        end
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "auto_load_silent"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "silent mode"
        sharedSlot1_96.current.Tooltip = "ui/notifications dont show on load"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = sharedSlot1_93.current
        sharedSlot1_93.current = sharedSlot1_93.current.OnChanged
        do
            sharedSlot1_95.current = function(localSlot266_1)
                local localSlot266_2, localSlot266_3, localSlot266_4
                if not localSlot266_1 then
                  localSlot266_2 = getfenv().pcall
                  localSlot266_3 = getfenv().delfile
                  localSlot266_4 = "LOAD_SILENTLY"
                  localSlot266_2(localSlot266_3, localSlot266_4)
                else
                  localSlot266_2 = getfenv().writefile
                  localSlot266_3 = "LOAD_SILENTLY"
                  localSlot266_4 = ""
                  localSlot266_2(localSlot266_3, localSlot266_4)
                end
                return
            end
        end
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftGroupbox
        sharedSlot1_94.current = "loadout"
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current, sharedSlot1_94.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddToggle
        sharedSlot1_95.current = "auto_select_enabled"
        sharedSlot1_96.current = {}
        sharedSlot1_96.current.Text = "auto select"
        sharedSlot1_96.current.Default = false
        sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_93.current = sharedSlot1_48.current
        sharedSlot1_94.current = sharedSlot1_40.current
        sharedSlot1_95.current = "Modules"
        sharedSlot1_96.current = "CONSTANTS"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current, sharedSlot1_96.current)
        sharedSlot1_94.current = getfenv().require
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_48.current
        sharedSlot1_96.current = sharedSlot1_40.current
        sharedSlot1_97.current = "Modules"
        sharedSlot1_98.current = "ItemLibrary"
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = getfenv().require
        sharedSlot1_97.current = (sharedSlot1_95.current)
        sharedSlot1_96.current = sharedSlot1_96.current(sharedSlot1_97.current)
        sharedSlot1_97.current = getfenv().require
        sharedSlot1_98.current = sharedSlot1_48.current
        sharedSlot1_99.current = sharedSlot1_40.current
        localSlot1_100 = "Modules"
        sharedSlot1_101.current = "ShopLibrary"
        sharedSlot1_97.current = sharedSlot1_97.current(sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current))
        sharedSlot1_98.current = sharedSlot1_83.current
        sharedSlot1_99.current = sharedSlot1_97.current.GetReleasedOwnableWeapons
        localSlot1_100 = sharedSlot1_97.current
        sharedSlot1_101.current = sharedSlot1_94.current.WEAPON_EARLY_ACCESS_TIME_OFFSET
        sharedSlot1_98.current = sharedSlot1_98.current(sharedSlot1_99.current, localSlot1_100, sharedSlot1_101.current)
        do
            sharedSlot1_99.current = (function(capturedValue1, capturedValue2, capturedValue3)
                return function(localSlot201_1)
                    local localSlot201_2, localSlot201_3, localSlot201_4, localSlot201_5, localSlot201_6, localSlot201_7, localSlot201_8, localSlot201_9, localSlot201_10
                    local controlFlow201_nestedLoopContexts = {}
                    local controlFlow201_loopStep, controlFlow201_loopLimit, controlFlow201_loopCursor, controlFlow201_iteratorValue1, controlFlow201_iteratorValue2, controlFlow201_iteratorValue3
                    localSlot201_2 = {}
                    localSlot201_3 = localSlot201_1
                    if not (not localSlot201_3) then
                      localSlot201_3 = localSlot201_1.class
                    end
                    localSlot201_4 = capturedValue1.Items
                    localSlot201_5 = nil
                    localSlot201_6 = nil
                    controlFlow201_nestedLoopContexts[#controlFlow201_nestedLoopContexts + 1] = { step = controlFlow201_loopStep, limit = controlFlow201_loopLimit, cursor = controlFlow201_loopCursor }
                    controlFlow201_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot201_4, localSlot201_5, localSlot201_6 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow201_iteratorValue1, controlFlow201_iteratorValue2, controlFlow201_iteratorValue3 = controlFlow201_loopCursor()
                      if controlFlow201_iteratorValue1 ~= nil then
                        localSlot201_5 = controlFlow201_iteratorValue2
                        localSlot201_6 = controlFlow201_iteratorValue3
                        localSlot201_7 = getfenv().table
                        localSlot201_7 = localSlot201_7.find
                        localSlot201_8 = capturedValue2
                        localSlot201_9 = localSlot201_5
                        localSlot201_7 = localSlot201_7(localSlot201_8, localSlot201_9)
                        if not (not localSlot201_7) then
                          if not localSlot201_3 then
                            localSlot201_7 = getfenv().table
                            localSlot201_7 = localSlot201_7.insert
                            localSlot201_8 = localSlot201_2
                            localSlot201_9 = localSlot201_5
                            localSlot201_7(localSlot201_8, localSlot201_9)
                          else
                            localSlot201_7 = localSlot201_6.Class
                            if not (localSlot201_7 ~= localSlot201_3) then
                              localSlot201_7 = getfenv().table
                              localSlot201_7 = localSlot201_7.insert
                              localSlot201_8 = localSlot201_2
                              localSlot201_9 = localSlot201_5
                              localSlot201_7(localSlot201_8, localSlot201_9)
                            end
                          end
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow201_priorLoopContext68 = standardTable.remove(controlFlow201_nestedLoopContexts)
                    controlFlow201_loopStep = controlFlow201_priorLoopContext68.step
                    controlFlow201_loopLimit = controlFlow201_priorLoopContext68.limit
                    controlFlow201_loopCursor = controlFlow201_priorLoopContext68.cursor
                    localSlot201_4 = getfenv().table
                    localSlot201_4 = localSlot201_4.sort
                    localSlot201_5 = localSlot201_2
                    do
                        localSlot201_6 = function(localSlot529_1, localSlot529_2)
                            local localSlot529_3, localSlot529_4
                            localSlot529_3 = #localSlot529_1
                            localSlot529_4 = #localSlot529_2
                            localSlot529_3 = localSlot529_3 > localSlot529_4
                            return localSlot529_3
                        end
                    end
                    localSlot201_4(localSlot201_5, localSlot201_6)
                    if localSlot201_3 then
                      localSlot201_4 = nil
                      localSlot201_5 = localSlot201_2
                      localSlot201_6 = nil
                      localSlot201_7 = nil
                      controlFlow201_nestedLoopContexts[#controlFlow201_nestedLoopContexts + 1] = { step = controlFlow201_loopStep, limit = controlFlow201_loopLimit, cursor = controlFlow201_loopCursor }
                      controlFlow201_loopCursor = standardCoroutine.wrap(function()
                          for iteratorKey, iteratorValue in localSlot201_5, localSlot201_6, localSlot201_7 do
                              standardCoroutine.yield(true, iteratorKey, iteratorValue)
                          end
                      end)
                      while true do
                        controlFlow201_iteratorValue1, controlFlow201_iteratorValue2, controlFlow201_iteratorValue3 = controlFlow201_loopCursor()
                        if controlFlow201_iteratorValue1 ~= nil then
                          localSlot201_6 = controlFlow201_iteratorValue2
                          localSlot201_7 = controlFlow201_iteratorValue3
                          localSlot201_8 = getfenv().table
                          localSlot201_8 = localSlot201_8.find
                          localSlot201_9 = capturedValue3.DEFAULT_WEAPONS
                          localSlot201_10 = localSlot201_7
                          localSlot201_8 = localSlot201_8(localSlot201_9, localSlot201_10)
                          if not (not localSlot201_8) then
                            localSlot201_4 = localSlot201_7
                          end
                          continue
                        else
                          break
                        end
                      end
                      local controlFlow201_priorLoopContext59 = standardTable.remove(controlFlow201_nestedLoopContexts)
                      controlFlow201_loopStep = controlFlow201_priorLoopContext59.step
                      controlFlow201_loopLimit = controlFlow201_priorLoopContext59.limit
                      controlFlow201_loopCursor = controlFlow201_priorLoopContext59.cursor
                      localSlot201_5 = localSlot201_2
                      localSlot201_6 = localSlot201_4
                      return localSlot201_5, localSlot201_6
                    else
                      localSlot201_4 = localSlot201_2
                      localSlot201_5 = nil
                      return localSlot201_4, localSlot201_5
                    end
                end
            end)(sharedSlot1_96.current, sharedSlot1_98.current, sharedSlot1_94.current)
        end
        localSlot1_100 = {}
        sharedSlot1_101.current = table.create(4)
        sharedSlot1_102.current = "Primary"
        sharedSlot1_103.current = "Secondary"
        sharedSlot1_104.current = "Melee"
        localSlot1_105 = "Utility"
        sharedSlot1_101.current[1] = sharedSlot1_102.current
        sharedSlot1_101.current[2] = sharedSlot1_103.current
        sharedSlot1_101.current[3] = sharedSlot1_104.current
        sharedSlot1_101.current[4] = localSlot1_105
        sharedSlot1_102.current = nil
        sharedSlot1_103.current = nil
        controlFlow1_nestedLoopContexts[#controlFlow1_nestedLoopContexts + 1] = { step = controlFlow1_loopStep, limit = controlFlow1_loopLimit, cursor = controlFlow1_loopCursor }
        controlFlow1_loopCursor = standardCoroutine.wrap(function()
            for iteratorKey, iteratorValue in sharedSlot1_101.current, sharedSlot1_102.current, sharedSlot1_103.current do
                standardCoroutine.yield(true, iteratorKey, iteratorValue)
            end
        end)
        while true do
          controlFlow1_iteratorValue1, controlFlow1_iteratorValue2, controlFlow1_iteratorValue3 = controlFlow1_loopCursor()
          if controlFlow1_iteratorValue1 ~= nil then
            sharedSlot1_102.current = controlFlow1_iteratorValue2
            sharedSlot1_103.current = controlFlow1_iteratorValue3
            sharedSlot1_104.current = sharedSlot1_99.current
            localSlot1_105 = {}
            localSlot1_105.class = sharedSlot1_103.current
            sharedSlot1_104.current, localSlot1_105 = sharedSlot1_104.current(localSlot1_105)
            localSlot1_106 = "auto_select_" .. sharedSlot1_103.current
            sharedSlot1_108.current = sharedSlot1_92.current
            sharedSlot1_107.current = sharedSlot1_92.current.AddDropdown
            sharedSlot1_109.current = localSlot1_106
            sharedSlot1_110.current = {}
            sharedSlot1_110.current.Values = sharedSlot1_104.current
            sharedSlot1_110.current.Default = localSlot1_105
            sharedSlot1_112.current = sharedSlot1_103.current
            sharedSlot1_111.current = sharedSlot1_103.current.lower
            sharedSlot1_111.current = sharedSlot1_111.current(sharedSlot1_112.current)
            sharedSlot1_110.current.Text = sharedSlot1_111.current
            sharedSlot1_110.current.Illegal = true
            sharedSlot1_107.current(sharedSlot1_108.current, sharedSlot1_109.current, sharedSlot1_110.current)
            sharedSlot1_107.current = getfenv().table
            sharedSlot1_107.current = sharedSlot1_107.current.insert
            sharedSlot1_108.current = localSlot1_100
            sharedSlot1_109.current = localSlot1_106
            sharedSlot1_107.current(sharedSlot1_108.current, sharedSlot1_109.current)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext5613 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext5613.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext5613.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext5613.cursor
        sharedSlot1_92, sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104 = { current = sharedSlot1_92.current }, { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }
        sharedSlot1_107, sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118 = { current = sharedSlot1_107.current }, { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }
        sharedSlot1_119, sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130 = { current = sharedSlot1_119.current }, { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }
        sharedSlot1_131, sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142 = { current = sharedSlot1_131.current }, { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }
        sharedSlot1_143 = { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "auto queue"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "auto_queue_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "auto_queue_mode"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(10)
        sharedSlot1_99.current = "1v1"
        localSlot1_100 = "ranked 1v1"
        sharedSlot1_101.current = "2v2"
        sharedSlot1_102.current = "ranked 2v2"
        sharedSlot1_103.current = "3v3"
        sharedSlot1_104.current = "ranked 3v3"
        localSlot1_105 = "4v4"
        localSlot1_106 = "5v5"
        sharedSlot1_107.current = "1v1v1"
        sharedSlot1_108.current = "2v2v2"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_98.current[4] = sharedSlot1_102.current
        sharedSlot1_98.current[5] = sharedSlot1_103.current
        sharedSlot1_98.current[6] = sharedSlot1_104.current
        sharedSlot1_98.current[7] = localSlot1_105
        sharedSlot1_98.current[8] = localSlot1_106
        sharedSlot1_98.current[9] = sharedSlot1_107.current
        sharedSlot1_98.current[10] = sharedSlot1_108.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Default = "1v1"
        sharedSlot1_97.current.Text = "Game Mode"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = ("auto ban")
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "autoban_maps"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "ban random map"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "autoban_map_delay"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "map ban delay"
        sharedSlot1_97.current.Default = 0
        sharedSlot1_97.current.Min = 0
        sharedSlot1_97.current.Max = 5
        sharedSlot1_97.current.Suffix = "s"
        sharedSlot1_97.current.Rounding = 1
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "autoban_weapons"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "ban weapons"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "autoban_first_delay"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "first ban"
        sharedSlot1_97.current.Default = 0
        sharedSlot1_97.current.Min = 0
        sharedSlot1_97.current.Max = 5
        sharedSlot1_97.current.Suffix = "s"
        sharedSlot1_97.current.Rounding = 1
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_94.current
        sharedSlot1_94.current = sharedSlot1_94.current.AddSlider
        sharedSlot1_96.current = "autoban_second_delay"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "second ban"
        sharedSlot1_97.current.Default = 0
        sharedSlot1_97.current.Min = 0
        sharedSlot1_97.current.Max = 5
        sharedSlot1_97.current.Suffix = "s"
        sharedSlot1_97.current.Rounding = 1
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_48.current
        sharedSlot1_95.current = sharedSlot1_40.current
        sharedSlot1_96.current = "Modules"
        sharedSlot1_97.current = "ItemLibrary"
        sharedSlot1_94.current = sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = getfenv().require
        sharedSlot1_96.current = sharedSlot1_94.current
        sharedSlot1_95.current = sharedSlot1_95.current(sharedSlot1_96.current)
        sharedSlot1_96.current = {}
        sharedSlot1_97.current = getfenv().pairs
        sharedSlot1_98.current = sharedSlot1_95.current.Items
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
            localSlot1_100 = getfenv().table
            localSlot1_100 = (localSlot1_100[("insert")])
            sharedSlot1_101.current = sharedSlot1_96.current
            sharedSlot1_102.current = sharedSlot1_98.current
            localSlot1_100(sharedSlot1_101.current, sharedSlot1_102.current)
            continue
          else
            break
          end
        end
        local controlFlow1_priorLoopContext19577 = standardTable.remove(controlFlow1_nestedLoopContexts)
        controlFlow1_loopStep = controlFlow1_priorLoopContext19577.step
        controlFlow1_loopLimit = controlFlow1_priorLoopContext19577.limit
        controlFlow1_loopCursor = controlFlow1_priorLoopContext19577.cursor
        sharedSlot1_98.current = sharedSlot1_93.current
        sharedSlot1_97.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_99.current = "autoban_first"
        localSlot1_100 = {}
        localSlot1_100.Values = sharedSlot1_96.current
        localSlot1_100.Default = "Riot Shield"
        localSlot1_100.Text = "first ban"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_98.current = sharedSlot1_93.current
        sharedSlot1_97.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_99.current = "autoban_second"
        localSlot1_100 = {}
        localSlot1_100.Values = sharedSlot1_96.current
        localSlot1_100.Default = "Katana"
        localSlot1_100.Text = "second ban"
        sharedSlot1_97.current(sharedSlot1_98.current, sharedSlot1_99.current, localSlot1_100)
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "name spoofer"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "name_spoofer"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "local"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddInput
        sharedSlot1_96.current = "name_spoofer_name"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "name"
        sharedSlot1_97.current.Placeholder = "nosniy..."
        sharedSlot1_97.current.Clear = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = ("name_spoof_others")
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "other"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddInput
        sharedSlot1_96.current = "name_spoof_others_name"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "name"
        sharedSlot1_97.current.Placeholder = "sensei..."
        sharedSlot1_97.current.Clear = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "info spoofer"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "spoof_device_enabled"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "spoof device"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "spoof_device_type"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(4)
        sharedSlot1_99.current = "mobile"
        localSlot1_100 = "computer"
        sharedSlot1_101.current = "controller"
        sharedSlot1_102.current = "virtual reality"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_98.current[2] = localSlot1_100
        sharedSlot1_98.current[3] = sharedSlot1_101.current
        sharedSlot1_98.current[4] = sharedSlot1_102.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.AllowNull = false
        sharedSlot1_97.current.Default = "computer"
        sharedSlot1_97.current.Text = "device"
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "arcade servers"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "arcade_auto_ammo"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "automatically grab drops"
        sharedSlot1_97.current.Tooltip = "grabs ammo/health drops automatically"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "arcade_auto_respawn"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "auto respawn"
        sharedSlot1_97.current.Tooltip = "automatically respawns when you die"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddLeftTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "chat spam"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_94.current = localSlot1_77.chat_spam
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_97.current = "chat_spam_enabled"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "enabled"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_97.current = "chat_spam_order"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Text = "in order"
        sharedSlot1_98.current.Tooltip = "chats go in order of creation, not randomly"
        sharedSlot1_98.current.Default = false
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_97.current = "chat_spam_mode"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = table.create(1)
        localSlot1_100 = "custom"
        sharedSlot1_99.current[1] = localSlot1_100
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Default = "custom"
        sharedSlot1_98.current.Text = "chat mode"
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_97.current = "chat_spam_text"
        sharedSlot1_98.current = {}
        sharedSlot1_99.current = {}
        sharedSlot1_98.current.Values = sharedSlot1_99.current
        sharedSlot1_98.current.Multi = true
        sharedSlot1_98.current.Illegal = true
        sharedSlot1_98.current.Text = "random custom text"
        sharedSlot1_98.current.AllowNull = true
        do
            sharedSlot1_99.current = (function(capturedValue13615_1)
                return function(localSlot321_1)
                    local localSlot321_2, localSlot321_3, localSlot321_4, localSlot321_5, localSlot321_6, localSlot321_7, localSlot321_8
                    local controlFlow321_nestedLoopContexts = {}
                    local controlFlow321_loopStep, controlFlow321_loopLimit, controlFlow321_loopCursor, controlFlow321_iteratorValue1, controlFlow321_iteratorValue2, controlFlow321_iteratorValue3
                    localSlot321_2 = {}
                    localSlot321_3 = localSlot321_1
                    localSlot321_4 = nil
                    localSlot321_5 = nil
                    controlFlow321_nestedLoopContexts[#controlFlow321_nestedLoopContexts + 1] = { step = controlFlow321_loopStep, limit = controlFlow321_loopLimit, cursor = controlFlow321_loopCursor }
                    controlFlow321_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot321_3, localSlot321_4, localSlot321_5 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow321_iteratorValue1, controlFlow321_iteratorValue2, controlFlow321_iteratorValue3 = controlFlow321_loopCursor()
                      if controlFlow321_iteratorValue1 ~= nil then
                        localSlot321_4 = controlFlow321_iteratorValue2
                        localSlot321_5 = controlFlow321_iteratorValue3
                        if localSlot321_5 then
                          localSlot321_6 = getfenv().table
                          localSlot321_6 = localSlot321_6.insert
                          localSlot321_7 = localSlot321_2
                          localSlot321_8 = localSlot321_4
                          localSlot321_6(localSlot321_7, localSlot321_8)
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow321_priorLoopContext12 = standardTable.remove(controlFlow321_nestedLoopContexts)
                    controlFlow321_loopStep = controlFlow321_priorLoopContext12.step
                    controlFlow321_loopLimit = controlFlow321_priorLoopContext12.limit
                    controlFlow321_loopCursor = controlFlow321_priorLoopContext12.cursor
                    localSlot321_3 = capturedValue13615_1.default
                    localSlot321_3.custom = localSlot321_2
                    localSlot321_3 = getfenv().Options
                    localSlot321_3 = localSlot321_3.chat_spam_text
                    localSlot321_4 = localSlot321_3
                    localSlot321_3 = localSlot321_3.SetValues
                    localSlot321_5 = localSlot321_2
                    localSlot321_3(localSlot321_4, localSlot321_5)
                    return
                end
            end)(sharedSlot1_94.current)
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        sharedSlot1_96.current = sharedSlot1_93.current
        sharedSlot1_95.current = sharedSlot1_93.current.AddInput
        sharedSlot1_97.current = "chat_spam_input"
        sharedSlot1_98.current = {}
        sharedSlot1_98.current.Numeric = false
        sharedSlot1_98.current.Finished = true
        sharedSlot1_98.current.Text = "add custom text"
        sharedSlot1_98.current.Placeholder = "message..."
        do
            sharedSlot1_99.current = function(localSlot433_1)
                local localSlot433_2, localSlot433_3, localSlot433_4
                localSlot433_2 = #localSlot433_1
                if localSlot433_2 ~= 0 then
                  localSlot433_2 = getfenv().Options
                  localSlot433_2 = localSlot433_2.chat_spam_text
                  localSlot433_2 = localSlot433_2.Value
                  localSlot433_2 = localSlot433_2[localSlot433_1]
                  if not localSlot433_2 then
                    localSlot433_2 = getfenv().table
                    localSlot433_2 = localSlot433_2.insert
                    localSlot433_3 = getfenv().Options
                    localSlot433_3 = localSlot433_3.chat_spam_text
                    localSlot433_3 = localSlot433_3.Values
                    localSlot433_4 = localSlot433_1
                    localSlot433_2(localSlot433_3, localSlot433_4)
                    localSlot433_2 = getfenv().Options
                    localSlot433_2 = localSlot433_2.chat_spam_text
                    localSlot433_2 = localSlot433_2.Value
                    localSlot433_2[localSlot433_1] = true
                    localSlot433_2 = getfenv().Options
                    localSlot433_2 = localSlot433_2.chat_spam_text
                    localSlot433_3 = localSlot433_2
                    localSlot433_2 = localSlot433_2.SetValue
                    localSlot433_4 = getfenv().Options
                    localSlot433_4 = localSlot433_4.chat_spam_text
                    localSlot433_4 = localSlot433_4.Value
                    localSlot433_2(localSlot433_3, localSlot433_4)
                    localSlot433_2 = getfenv().Options
                    localSlot433_2 = localSlot433_2.chat_spam_text
                    localSlot433_3 = localSlot433_2
                    localSlot433_2 = localSlot433_2.SetValues
                    localSlot433_4 = getfenv().Options
                    localSlot433_4 = localSlot433_4.chat_spam_text
                    localSlot433_4 = localSlot433_4.Values
                    localSlot433_2(localSlot433_3, localSlot433_4)
                    return
                  else
                    return
                  end
                else
                  return
                end
            end
        end
        sharedSlot1_98.current.Callback = sharedSlot1_99.current
        sharedSlot1_95.current(sharedSlot1_96.current, sharedSlot1_97.current, sharedSlot1_98.current)
        do
            sharedSlot1_95.current = (function(capturedValue1, capturedValue2)
                return function(...)
                    local localSlot434_0, localSlot434_1, localSlot434_2, localSlot434_3, localSlot434_4, localSlot434_5, localSlot434_6, localSlot434_7, localSlot434_8, localSlot434_9, localSlot434_10, localSlot434_11
                    local controlFlow434_nestedLoopContexts = {}
                    local controlFlow434_loopStep, controlFlow434_loopLimit, controlFlow434_loopCursor, controlFlow434_iteratorValue1, controlFlow434_iteratorValue2, controlFlow434_iteratorValue3
                    localSlot434_1 = {}
                    localSlot434_2 = capturedValue1.listfiles
                    localSlot434_3 = "chat"
                    localSlot434_2, localSlot434_3, localSlot434_4 = localSlot434_2(localSlot434_3)
                    controlFlow434_nestedLoopContexts[#controlFlow434_nestedLoopContexts + 1] = { step = controlFlow434_loopStep, limit = controlFlow434_loopLimit, cursor = controlFlow434_loopCursor }
                    controlFlow434_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot434_2, localSlot434_3, localSlot434_4 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow434_iteratorValue1, controlFlow434_iteratorValue2, controlFlow434_iteratorValue3 = controlFlow434_loopCursor()
                      if controlFlow434_iteratorValue1 ~= nil then
                        localSlot434_3 = controlFlow434_iteratorValue2
                        localSlot434_4 = controlFlow434_iteratorValue3
                        localSlot434_5 = getfenv().readfile
                        localSlot434_6 = localSlot434_4
                        localSlot434_5 = localSlot434_5(localSlot434_6)
                        localSlot434_6 = localSlot434_5
                        localSlot434_5 = localSlot434_5.split
                        localSlot434_7 = "\n"
                        localSlot434_5 = localSlot434_5(localSlot434_6, localSlot434_7)
                        localSlot434_6 = #localSlot434_5
                        if localSlot434_6 ~= 0 then
                          localSlot434_7 = localSlot434_4
                          localSlot434_6 = localSlot434_4.split
                          localSlot434_8 = "\\"
                          localSlot434_6 = localSlot434_6(localSlot434_7, localSlot434_8)
                          localSlot434_7 = #localSlot434_6
                          localSlot434_7 = localSlot434_6[localSlot434_7]
                          localSlot434_1[localSlot434_7] = localSlot434_5
                        else
                          localSlot434_6 = getfenv().Library
                          localSlot434_7 = localSlot434_6
                          localSlot434_6 = localSlot434_6.Notify
                          localSlot434_8 = "invalid file for chat spam:" .. localSlot434_4
                          localSlot434_6(localSlot434_7, localSlot434_8)
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow434_priorLoopContext57 = standardTable.remove(controlFlow434_nestedLoopContexts)
                    controlFlow434_loopStep = controlFlow434_priorLoopContext57.step
                    controlFlow434_loopLimit = controlFlow434_priorLoopContext57.limit
                    controlFlow434_loopCursor = controlFlow434_priorLoopContext57.cursor
                    localSlot434_2 = {}
                    localSlot434_3 = getfenv().Options
                    localSlot434_3 = localSlot434_3.chat_spam_mode
                    localSlot434_3 = localSlot434_3.Values
                    localSlot434_4 = localSlot434_3
                    localSlot434_5 = nil
                    localSlot434_6 = nil
                    controlFlow434_nestedLoopContexts[#controlFlow434_nestedLoopContexts + 1] = { step = controlFlow434_loopStep, limit = controlFlow434_loopLimit, cursor = controlFlow434_loopCursor }
                    controlFlow434_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot434_4, localSlot434_5, localSlot434_6 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow434_iteratorValue1, controlFlow434_iteratorValue2, controlFlow434_iteratorValue3 = controlFlow434_loopCursor()
                      if controlFlow434_iteratorValue1 ~= nil then
                        localSlot434_5 = controlFlow434_iteratorValue2
                        localSlot434_6 = controlFlow434_iteratorValue3
                        localSlot434_7 = localSlot434_1[localSlot434_6]
                        if not (localSlot434_7) then
                          localSlot434_7 = capturedValue2.default
                          localSlot434_7 = localSlot434_7[localSlot434_6]
                          if not (localSlot434_7) then
                            localSlot434_7 = getfenv().table
                            localSlot434_7 = localSlot434_7.remove
                            localSlot434_8 = localSlot434_3
                            localSlot434_9 = getfenv().table
                            localSlot434_9 = localSlot434_9.find
                            localSlot434_10 = localSlot434_3
                            localSlot434_11 = localSlot434_6
                            localSlot434_7(localSlot434_8, localSlot434_9(localSlot434_10, localSlot434_11))
                            localSlot434_7 = capturedValue2.messages
                            localSlot434_7[localSlot434_6] = localSlot434_0
                          end
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow434_priorLoopContext229 = standardTable.remove(controlFlow434_nestedLoopContexts)
                    controlFlow434_loopStep = controlFlow434_priorLoopContext229.step
                    controlFlow434_loopLimit = controlFlow434_priorLoopContext229.limit
                    controlFlow434_loopCursor = controlFlow434_priorLoopContext229.cursor
                    localSlot434_4 = localSlot434_1
                    localSlot434_5 = nil
                    localSlot434_6 = nil
                    controlFlow434_nestedLoopContexts[#controlFlow434_nestedLoopContexts + 1] = { step = controlFlow434_loopStep, limit = controlFlow434_loopLimit, cursor = controlFlow434_loopCursor }
                    controlFlow434_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot434_4, localSlot434_5, localSlot434_6 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow434_iteratorValue1, controlFlow434_iteratorValue2, controlFlow434_iteratorValue3 = controlFlow434_loopCursor()
                      if controlFlow434_iteratorValue1 ~= nil then
                        localSlot434_5 = controlFlow434_iteratorValue2
                        localSlot434_6 = controlFlow434_iteratorValue3
                        localSlot434_7 = getfenv().table
                        localSlot434_7 = localSlot434_7.find
                        localSlot434_8 = localSlot434_3
                        localSlot434_9 = localSlot434_5
                        localSlot434_7 = localSlot434_7(localSlot434_8, localSlot434_9)
                        if not (localSlot434_7) then
                          localSlot434_7 = getfenv().table
                          localSlot434_7 = localSlot434_7.insert
                          localSlot434_8 = localSlot434_3
                          localSlot434_9 = localSlot434_5
                          localSlot434_7(localSlot434_8, localSlot434_9)
                        end
                        localSlot434_7 = capturedValue2.messages
                        localSlot434_7[localSlot434_5] = localSlot434_6
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow434_priorLoopContext65 = standardTable.remove(controlFlow434_nestedLoopContexts)
                    controlFlow434_loopStep = controlFlow434_priorLoopContext65.step
                    controlFlow434_loopLimit = controlFlow434_priorLoopContext65.limit
                    controlFlow434_loopCursor = controlFlow434_priorLoopContext65.cursor
                    localSlot434_4 = capturedValue2.default
                    localSlot434_5 = nil
                    localSlot434_6 = nil
                    controlFlow434_nestedLoopContexts[#controlFlow434_nestedLoopContexts + 1] = { step = controlFlow434_loopStep, limit = controlFlow434_loopLimit, cursor = controlFlow434_loopCursor }
                    controlFlow434_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot434_4, localSlot434_5, localSlot434_6 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow434_iteratorValue1, controlFlow434_iteratorValue2, controlFlow434_iteratorValue3 = controlFlow434_loopCursor()
                      if controlFlow434_iteratorValue1 ~= nil then
                        localSlot434_5 = controlFlow434_iteratorValue2
                        localSlot434_6 = controlFlow434_iteratorValue3
                        localSlot434_6 = getfenv().table
                        localSlot434_6 = localSlot434_6.find
                        localSlot434_7 = localSlot434_3
                        localSlot434_8 = localSlot434_5
                        localSlot434_6 = localSlot434_6(localSlot434_7, localSlot434_8)
                        if not (localSlot434_6) then
                          localSlot434_6 = getfenv().table
                          localSlot434_6 = localSlot434_6.insert
                          localSlot434_7 = localSlot434_3
                          localSlot434_8 = localSlot434_5
                          localSlot434_6(localSlot434_7, localSlot434_8)
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow434_priorLoopContext174 = standardTable.remove(controlFlow434_nestedLoopContexts)
                    controlFlow434_loopStep = controlFlow434_priorLoopContext174.step
                    controlFlow434_loopLimit = controlFlow434_priorLoopContext174.limit
                    controlFlow434_loopCursor = controlFlow434_priorLoopContext174.cursor
                    localSlot434_4 = getfenv().Options
                    localSlot434_4 = localSlot434_4.chat_spam_mode
                    localSlot434_5 = localSlot434_4
                    localSlot434_4 = localSlot434_4.SetValues
                    localSlot434_6 = localSlot434_3
                    localSlot434_4(localSlot434_5, localSlot434_6)
                    return
                end
            end)(localSlot1_37, sharedSlot1_94.current)
        end
        sharedSlot1_96.current = sharedSlot1_95.current
        sharedSlot1_96.current()
        sharedSlot1_97.current = sharedSlot1_93.current
        sharedSlot1_96.current = sharedSlot1_93.current.AddButton
        sharedSlot1_98.current = "refresh modes"
        sharedSlot1_99.current = sharedSlot1_95.current
        sharedSlot1_96.current(sharedSlot1_97.current, sharedSlot1_98.current, sharedSlot1_99.current)
        sharedSlot1_93, sharedSlot1_94, sharedSlot1_95, sharedSlot1_96, sharedSlot1_97, sharedSlot1_98, sharedSlot1_99, sharedSlot1_101, sharedSlot1_102, sharedSlot1_103, sharedSlot1_104, sharedSlot1_107 = { current = sharedSlot1_93.current }, { current = sharedSlot1_94.current }, { current = sharedSlot1_95.current }, { current = sharedSlot1_96.current }, { current = sharedSlot1_97.current }, { current = sharedSlot1_98.current }, { current = sharedSlot1_99.current }, { current = sharedSlot1_101.current }, { current = sharedSlot1_102.current }, { current = sharedSlot1_103.current }, { current = sharedSlot1_104.current }, { current = sharedSlot1_107.current }
        sharedSlot1_108, sharedSlot1_109, sharedSlot1_110, sharedSlot1_111, sharedSlot1_112, sharedSlot1_113, sharedSlot1_114, sharedSlot1_115, sharedSlot1_116, sharedSlot1_117, sharedSlot1_118, sharedSlot1_119 = { current = sharedSlot1_108.current }, { current = sharedSlot1_109.current }, { current = sharedSlot1_110.current }, { current = sharedSlot1_111.current }, { current = sharedSlot1_112.current }, { current = sharedSlot1_113.current }, { current = sharedSlot1_114.current }, { current = sharedSlot1_115.current }, { current = sharedSlot1_116.current }, { current = sharedSlot1_117.current }, { current = sharedSlot1_118.current }, { current = sharedSlot1_119.current }
        sharedSlot1_120, sharedSlot1_121, sharedSlot1_122, sharedSlot1_123, sharedSlot1_124, sharedSlot1_125, sharedSlot1_126, sharedSlot1_127, sharedSlot1_128, sharedSlot1_129, sharedSlot1_130, sharedSlot1_131 = { current = sharedSlot1_120.current }, { current = sharedSlot1_121.current }, { current = sharedSlot1_122.current }, { current = sharedSlot1_123.current }, { current = sharedSlot1_124.current }, { current = sharedSlot1_125.current }, { current = sharedSlot1_126.current }, { current = sharedSlot1_127.current }, { current = sharedSlot1_128.current }, { current = sharedSlot1_129.current }, { current = sharedSlot1_130.current }, { current = sharedSlot1_131.current }
        sharedSlot1_132, sharedSlot1_133, sharedSlot1_134, sharedSlot1_135, sharedSlot1_136, sharedSlot1_137, sharedSlot1_138, sharedSlot1_139, sharedSlot1_140, sharedSlot1_141, sharedSlot1_142, sharedSlot1_143 = { current = sharedSlot1_132.current }, { current = sharedSlot1_133.current }, { current = sharedSlot1_134.current }, { current = sharedSlot1_135.current }, { current = sharedSlot1_136.current }, { current = sharedSlot1_137.current }, { current = sharedSlot1_138.current }, { current = sharedSlot1_139.current }, { current = sharedSlot1_140.current }, { current = sharedSlot1_141.current }, { current = sharedSlot1_142.current }, { current = sharedSlot1_143.current }
        sharedSlot1_92.current = sharedSlot1_90.current.misc
        sharedSlot1_93.current = sharedSlot1_92.current
        sharedSlot1_92.current = sharedSlot1_92.current.AddRightTabbox
        sharedSlot1_92.current = sharedSlot1_92.current(sharedSlot1_93.current)
        sharedSlot1_94.current = sharedSlot1_92.current
        sharedSlot1_93.current = sharedSlot1_92.current.AddTab
        sharedSlot1_95.current = "notify hit"
        sharedSlot1_93.current = sharedSlot1_93.current(sharedSlot1_94.current, sharedSlot1_95.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddToggle
        sharedSlot1_96.current = "target_hit_notify"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "enabled"
        sharedSlot1_97.current.Default = false
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddSlider
        sharedSlot1_96.current = "target_hit_notify_duration"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Text = "notify duration"
        sharedSlot1_97.current.Default = 1
        sharedSlot1_97.current.Min = 0.1
        sharedSlot1_97.current.Max = 3
        sharedSlot1_97.current.Suffix = "s"
        sharedSlot1_97.current.Rounding = 1
        sharedSlot1_97.current.Compact = true
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddDropdown
        sharedSlot1_96.current = "target_hit_notify_text"
        sharedSlot1_97.current = {}
        sharedSlot1_98.current = table.create(1)
        sharedSlot1_99.current = "Hit {NAME} for {DMG} in the {PART}"
        sharedSlot1_98.current[1] = sharedSlot1_99.current
        sharedSlot1_97.current.Values = sharedSlot1_98.current
        sharedSlot1_97.current.Default = "Hit {NAME} for {DMG} in the {PART}"
        sharedSlot1_97.current.Multi = true
        sharedSlot1_97.current.Illegal = true
        sharedSlot1_97.current.Text = "random notify text"
        sharedSlot1_97.current.AllowNull = true
        do
            sharedSlot1_98.current = (function(capturedValue4268_1)
                return function(localSlot141_1)
                    local localSlot141_2, localSlot141_3, localSlot141_4, localSlot141_5, localSlot141_6, localSlot141_7, localSlot141_8
                    local controlFlow141_nestedLoopContexts = {}
                    local controlFlow141_loopStep, controlFlow141_loopLimit, controlFlow141_loopCursor, controlFlow141_iteratorValue1, controlFlow141_iteratorValue2, controlFlow141_iteratorValue3
                    localSlot141_2 = {}
                    localSlot141_3 = localSlot141_1
                    localSlot141_4 = nil
                    localSlot141_5 = nil
                    controlFlow141_nestedLoopContexts[#controlFlow141_nestedLoopContexts + 1] = { step = controlFlow141_loopStep, limit = controlFlow141_loopLimit, cursor = controlFlow141_loopCursor }
                    controlFlow141_loopCursor = standardCoroutine.wrap(function()
                        for iteratorKey, iteratorValue in localSlot141_3, localSlot141_4, localSlot141_5 do
                            standardCoroutine.yield(true, iteratorKey, iteratorValue)
                        end
                    end)
                    while true do
                      controlFlow141_iteratorValue1, controlFlow141_iteratorValue2, controlFlow141_iteratorValue3 = controlFlow141_loopCursor()
                      if controlFlow141_iteratorValue1 ~= nil then
                        localSlot141_4 = controlFlow141_iteratorValue2
                        localSlot141_5 = controlFlow141_iteratorValue3
                        if localSlot141_5 then
                          localSlot141_6 = getfenv().table
                          localSlot141_6 = localSlot141_6.insert
                          localSlot141_7 = localSlot141_2
                          localSlot141_8 = localSlot141_4
                          localSlot141_6(localSlot141_7, localSlot141_8)
                        end
                        continue
                      else
                        break
                      end
                    end
                    local controlFlow141_priorLoopContext36 = standardTable.remove(controlFlow141_nestedLoopContexts)
                    controlFlow141_loopStep = controlFlow141_priorLoopContext36.step
                    controlFlow141_loopLimit = controlFlow141_priorLoopContext36.limit
                    controlFlow141_loopCursor = controlFlow141_priorLoopContext36.cursor
                    localSlot141_3 = capturedValue4268_1.notify
                    localSlot141_3.hit = localSlot141_2
                    localSlot141_3 = getfenv().Options
                    localSlot141_3 = localSlot141_3.target_hit_notify_text
                    localSlot141_4 = localSlot141_3
                    localSlot141_3 = localSlot141_3.SetValues
                    localSlot141_5 = localSlot141_2
                    localSlot141_3(localSlot141_4, localSlot141_5)
                    return
                end
            end)(localSlot1_77)
        end
        sharedSlot1_97.current.Callback = sharedSlot1_98.current
        sharedSlot1_94.current(sharedSlot1_95.current, sharedSlot1_96.current, sharedSlot1_97.current)
        sharedSlot1_95.current = sharedSlot1_93.current
        sharedSlot1_94.current = sharedSlot1_93.current.AddInput
        sharedSlot1_96.current = "target_hit_notify_input"
        sharedSlot1_97.current = {}
        sharedSlot1_97.current.Numeric = false
        sharedSlot1_97.current.Finished = true
        sharedSlot1_97.current.Text = "add custom text"
        sharedSlot1_97.current.Placeholder = "ex: {NAME}, {DMG}, {PART}"
        do
            sharedSlot1_98.current = function(localSlot268_1)
                local localSlot268_2, localSlot268_3, localSlot268_4
                localSlot268_2 = #localSlot268_1
                if localSlot268_2 ~= 0 then
                  localSlot268_2 = getfenv().Options
                  localSlot268_2 = localSlot268_2.target_hit_notify_text
                  localSlot268_2 = localSlot268_2.Value
                  localSlot268_2 = localSlot268_2[localSlot268_1]
                  if not localSlot268_2 then
                    localSlot268_2 = getfenv().table
                    localSlot268_2 = localSlot268_2.insert
                    localSlot268_3 = getfenv().Options
                    localSlot268_3 = localSlot268_3.target_hit_notify_text
                    localSlot268_3 = localSlot268_3.Values
                    localSlot268_4 = localSlot268_1
                    localSlot268_2(localSlot268_3, localSlot268_4)
                    localSlot268_2 = getfenv().Options
                    localSlot268_2 = localSlot268_2.target_hit_notify_text
                    localSlot268_2 = localSlot268_2.Value
                    localSlot268_2[localSlot268_1] = true
                    localSlot268_2 = getfenv().Options
                    localSlot268_2 = localSlot268_2.target_hit_notify_text
                    localSlot268_3 = localSlot268_2
                    localSlot268_2 = localSlot268_2.SetValue
                    localSlot268_4 = getfenv().Options
