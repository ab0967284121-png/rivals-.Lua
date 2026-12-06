
scanDir(getgenv().ScanWholeWorkspace and "" or BASE, 0)

local lastSong
for _, s in songs do
    if s.path == State.lastSong then
        lastSong = s
        break
    end
end

local function asset(p)
    local ok, r = pcall(getcustomasset, p)
    return ok and r or ""
end
local defaultCover = isfile(FALLBACK) and asset(FALLBACK) or ""

local function audioOf(s)
    if not s.audio then s.audio = getcustomasset(s.path) end
    return s.audio
end

local function coverOf(s)
    if not s.playlistImages then
        for _, cat in categories do
            if cat.dir == s.dir then
                s.playlistImages = cat.covers
                break
            end
        end
    end
    local images = s.playlistImages
    if images and #images > 0 then
        local p = images[math.random(#images)]
        return isfile(p) and asset(p) or defaultCover
    end
    return defaultCover
end

local AudioPlayer = make("AudioPlayer", workspace, { Looping = false })
AudioPlayer.Volume = Cfg.volume
local Analyzer = make("AudioAnalyzer", workspace, { SpectrumEnabled = true, WindowSize = Enum.AudioWindowSize.Medium })
make("Wire", Analyzer, { SourceInstance = AudioPlayer, TargetInstance = Analyzer })
local Equalizer = make("AudioEqualizer", workspace)
make("Wire", Equalizer, { SourceInstance = AudioPlayer, TargetInstance = Equalizer })
local Output = make("AudioDeviceOutput", workspace)
make("Wire", Output, { SourceInstance = Equalizer, TargetInstance = Output })

local Gui = make("ScreenGui", Player:WaitForChild("PlayerGui"), { Name = "7xMusic", IgnoreGuiInset = true, ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling })
local Holder = make("Frame", Gui, {
    Name = "Holder", Size = UDim2.fromOffset(360, 360), Position = UDim2.fromScale(.5, .5),
    AnchorPoint = Vector2.new(.5, .5), BackgroundTransparency = 1,
})
local HolderScale = make("UIScale", Holder, { Scale = Cfg.scale })

local Circle = make("Frame", Holder, {
    Name = "Circle", Size = UDim2.fromOffset(150, 150), Position = UDim2.fromScale(.5, .5),
    AnchorPoint = Vector2.new(.5, .5), BackgroundColor3 = Color3.fromRGB(18, 18, 18),
    BorderSizePixel = 0, ClipsDescendants = true,
})
make("UICorner", Circle, { CornerRadius = UDim.new(1, 0) })
make("UIStroke", Circle, { Thickness = 2, Color = Color3.new(1, 1, 1), Transparency = .8, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })

local osu = make("ImageLabel", Circle, {
    Name = "Cover", Image = lastSong and coverOf(lastSong) or defaultCover, AnchorPoint = Vector2.new(.5, .5),
    Position = UDim2.fromScale(.5, .5), Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
})
make("UICorner", osu, { CornerRadius = UDim.new(1, 0) })

local BarsFolder = make("Frame", Holder, { Name = "Bars", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })
local Bars = {}

local function setBar(b, len)
    local c = b.Dir * (INNER + len / 2)
    b.Frame.Size = UDim2.fromOffset(BARW, len)
    b.Frame.Position = UDim2.new(.5, c.X, .5, c.Y)
end

for i = 1, COUNT do
    local ang = math.rad(30 - (-30 + (i - 1) / (COUNT - 1) * 300))
    local f = make("Frame", BarsFolder, {
        Name = "Bar" .. i, AnchorPoint = Vector2.new(.5, .5), Rotation = math.deg(ang) + 90,
        BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0,
    })
    make("UICorner", f, { CornerRadius = UDim.new(1, 0) })
    Bars[i] = { Frame = f, Dir = Vector2.new(math.cos(ang), math.sin(ang)) }
    setBar(Bars[i], MINL)
end

task.spawn(function()
    local sm, rnd = table.create(COUNT, 0), table.create(COUNT, 0)
    local t, dt, nextRnd, wasRainbow = 0, .016, 0, false
    while Gui.Parent do
        t += dt
        local mode = Cfg.mode
        local sp = mode == "頻譜" and Analyzer:GetSpectrum() or nil
        local n = sp and #sp or 0
        local lv = mode == "響度" and math.clamp(Analyzer.RmsLevel * 3.5, 0, 1) or 0
        if mode == "隨機" and t >= nextRnd then
            nextRnd = t + .09
            local amp = playing and 1 or 0
            for i = 1, COUNT do rnd[i] = math.random() * amp end
        end
        local rainbow = Cfg.rainbow
        for i, b in Bars do
            local v
            if mode == "頻譜" then
                v = n > 0 and math.clamp((sp[math.floor((i - 1) / COUNT * n) + 1] or 0) * SENS, 0, 1) or 0
            elseif mode == "響度" then
                v = lv * (.8 + .2 * math.sin(t * 6 + i * .3))
            else
                v = rnd[i]
            end
            sm[i] += (v - sm[i]) * .16
            setBar(b, MINL + (MAXL - MINL) * sm[i])
            if rainbow then
                b.Frame.BackgroundColor3 = Color3.fromHSV((t * .15 + i / COUNT) % 1, .75, 1)
            end
        end
        if wasRainbow and not rainbow then
            for _, b in Bars do b.Frame.BackgroundColor3 = Color3.new(1, 1, 1) end
        end
        wasRainbow = rainbow
        osu.Rotation = math.sin(t * .3)
        dt = task.wait()
    end
end)

local listOpen, ready, dragMoved = false, false, false
local dragging, dragStart, startPos

connect(Circle.InputBegan, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or (input.UserInputType == Enum.UserInputType.Touch and not listOpen) then
        dragging, dragStart, startPos = true, input.Position, Holder.Position
    end
end)
connect(UIS.InputEnded, function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)
connect(UIS.InputChanged, function(input)
    if not dragging then return end
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        local d = input.Position - dragStart
        Holder.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + d.X, startPos.Y.Scale, startPos.Y.Offset + d.Y)
    end
end)

local R = 75
local Ri = R * .92
local D = Ri * .62
local BORDER, GAP = 2, 2
local cx, cy = R, R

local ACCENT_A = Color3.fromRGB(200, 200, 200)
local ACCENT_B = Color3.fromRGB(255, 255, 255)
local BTN_IDLE = Color3.fromRGB(10, 10, 10)
local BTN_HOVER = Color3.fromRGB(40, 40, 40)
local BTN_PRESS = Color3.fromRGB(30, 30, 30)
local TEXT_IDLE = Color3.fromRGB(230, 230, 230)
local TEXT_HOVER = Color3.new(1, 1, 1)
local SONG_ON = Color3.fromRGB(200, 200, 200)
local A_IDLE, A_HOVER, A_PRESS = 1, 1, 1

local function disc(parent, size, pos, color, z)
    local f = make("Frame", parent, {
        Size = UDim2.fromOffset(size, size), Position = pos, BackgroundColor3 = color, BorderSizePixel = 0, ZIndex = z,
    })
    make("UICorner", f, { CornerRadius = UDim.new(1, 0) })
    return f
end

local IslandFolder = make("Frame", Circle, { Name = "Island", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 3 })
local island = make("Frame", IslandFolder, {
    Name = "Body", BackgroundTransparency = 1, ClipsDescendants = true,
    Position = UDim2.fromOffset(cx - Ri, cy - Ri), Size = UDim2.fromOffset(Ri * 2, Ri - D), ZIndex = 2,
})
local islandDisc = disc(island, Ri * 2, UDim2.fromOffset(0, 0), Color3.new(1, 1, 1), 2)
islandDisc.BackgroundTransparency = 1
make("UIGradient", islandDisc, { Color = ColorSequence.new(ACCENT_A, ACCENT_B) })

local Ri2, D2 = Ri - BORDER, D + BORDER
local btnW, btnH = Ri2 - GAP / 2, Ri2 - D2

local function icon(parent, key, glyph, size, box)
    local t = make("TextLabel", parent, {
        AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(box or size + 8, box or size + 8), BackgroundTransparency = 1,
        TextColor3 = TEXT_IDLE, Font = Enum.Font.BuilderSans, TextSize = size,
    })
    local img = make("ImageLabel", t, {
        AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5),
        Size = UDim2.fromScale(ICON_SCALE, ICON_SCALE), BackgroundTransparency = 1,
    })
    local function set(k, g)
        local id = ICON[k] or ""
        img.Image = id
        img.Visible = id ~= ""
        t.Text = id ~= "" and "" or g
    end
    set(key, glyph)
    return t, set, img
end

local function makeButton(name, left, circleX, key, text, size, callback, shift)
    local b = make("TextButton", IslandFolder, {
        Name = name, BackgroundTransparency = 1, ClipsDescendants = true, AutoButtonColor = false, Text = "",
        Position = UDim2.fromOffset(left, cy - Ri2), Size = UDim2.fromOffset(btnW, btnH), ZIndex = 3,
    })
    local c = disc(b, Ri2 * 2, UDim2.fromOffset(circleX, 0), BTN_IDLE, 3)
    c.BackgroundTransparency = A_IDLE
    local l, _, img = icon(b, key, text, size, 34)
    l.Position = UDim2.new(.5, shift, .5, 0)
    l.TextTransparency = .15
    l.TextStrokeColor3 = Color3.new(0, 0, 0)
    l.TextStrokeTransparency = .7
    l.ZIndex = 4
    img.ZIndex = 5
    img.ImageTransparency = .15
    local ls = make("UIScale", l)
    local hov, prs = false, false
    local function refresh()
        if prs then
            tween(c, .08, { BackgroundColor3 = BTN_PRESS, BackgroundTransparency = A_PRESS })
            tween(ls, .08, { Scale = .9 })
            tween(l, .08, { Position = UDim2.new(.5, shift, .5, 1), TextTransparency = 0 })
            tween(img, .08, { ImageTransparency = 0 })
        elseif hov then
            tween(c, .2, { BackgroundColor3 = BTN_HOVER, BackgroundTransparency = A_HOVER })
            tween(ls, .2, { Scale = 1.01 }, Enum.EasingStyle.Back)
            tween(l, .2, { Position = UDim2.new(.5, shift, .5, -1), TextColor3 = TEXT_HOVER, TextTransparency = 0 })
            tween(img, .2, { ImageTransparency = 0 })
        else
            tween(c, .25, { BackgroundColor3 = BTN_IDLE, BackgroundTransparency = A_IDLE })
            tween(ls, .25, { Scale = 1 })
            tween(l, .25, { Position = UDim2.new(.5, shift, .5, 0), TextColor3 = TEXT_IDLE, TextTransparency = .15 })
            tween(img, .25, { ImageTransparency = .15 })
        end
    end
    connect(b.MouseEnter, function() hov = true; refresh() end)
    connect(b.MouseLeave, function() hov, prs = false, false; refresh() end)
    connect(b.MouseButton1Down, function() prs = true; refresh() end)
    connect(b.MouseButton1Up, function() prs = false; refresh() end)
    connect(b.Activated, callback)
end

local BASE_W, PAD, MAIN_H, OPT_H = 126, 4, 28, 24
local MIN_S, S0, FY, COVER_T = .38, 48, cy, .9
local ITEM_BG = Color3.fromRGB(26, 26, 26)
local ITEM_HL = Color3.fromRGB(64, 64, 64)

local Lists = {}

local function newList()
    local L = { entries = {}, scroll = 0, st = 0, alpha = 0, target = 0, lastWheel = 0 }
    local E = L.entries
    local frame = make("Frame", Circle, { Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 6, Visible = false })
    Lists[#Lists + 1] = L

    local function centers()
        local t, out = 0, {}
        for i, e in E do
            out[i] = t + e.tgtH / 2
            t += e.tgtH
        end
        return out
    end

    function L.clamp(v)
        local tc = centers()
        if #tc == 0 then return 0 end
        local hi = tc[1]
        for i, e in E do
            if e.tgtH > 0 then hi = tc[i] end
        end
        return math.clamp(v, tc[1], hi)
    end

    function L.focus(e) L.st = L.clamp(centers()[e.idx]) end

    function L.snap()
        local tc = centers()
        L.scroll, L.st = tc[1] or 0, tc[1] or 0
    end

    function L.add(kind, text, h, indent, ts, color)
        local b = make("TextButton", frame, {
            AnchorPoint = Vector2.new(.5, .5), Size = UDim2.fromOffset(BASE_W, h), Position = UDim2.fromOffset(cx, FY),
            BackgroundColor3 = ITEM_BG, BorderSizePixel = 0, AutoButtonColor = false, Text = "",
            ClipsDescendants = true, Visible = false,
        })
        make("UICorner", b, { CornerRadius = UDim.new(0, 9) })
        local stroke = make("UIStroke", b, { Thickness = 1, Color = Color3.new(1, 1, 1), Transparency = .9, ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
        local scale = make("UIScale", b)
        local label = make("TextLabel", b, {
            AnchorPoint = Vector2.new(0, .5), Position = UDim2.new(0, indent, .5, 0), Size = UDim2.new(1, -(indent + 26), 0, h),
            BackgroundTransparency = 1, Text = text, TextColor3 = color or TEXT_IDLE, Font = Enum.Font.BuilderSans,
            TextSize = ts or 13, TextXAlignment = Enum.TextXAlignment.Left, TextTruncate = Enum.TextTruncate.AtEnd,
        })
        local e = {
            idx = #E + 1, kind = kind, frame = b, stroke = stroke, scale = scale, label = label,
            baseH = h, slot = h + PAD, curH = h + PAD, tgtH = h + PAD,
            hover = 0, hoverT = 0, press = 0, pressT = 0, flash = 0, fill = 0, state = false,
        }
        connect(b.MouseEnter, function() e.hoverT = 1 end)
        connect(b.MouseLeave, function() e.hoverT, e.pressT = 0, 0 end)
        connect(b.MouseButton1Down, function() e.pressT = 1 end)
        connect(b.MouseButton1Up, function() e.pressT = 0 end)
        E[#E + 1] = e
        return e
    end

    local function tap(e, fn)
        connect(e.frame.Activated, function()
            if dragMoved then return end
            fn()
        end)
    end
    L.tap = tap

    local function indicator(e, round, size)
        e.ind = make("Frame", e.frame, {
            AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -10, .5, 0), Size = UDim2.fromOffset(size, size),
            BackgroundColor3 = ACCENT_B, BackgroundTransparency = 1, BorderSizePixel = 0,
        })
        make("UICorner", e.ind, { CornerRadius = round and UDim.new(1, 0) or UDim.new(.32, 0) })
        e.indStroke = make("UIStroke", e.ind, { Thickness = 1.5, Color = Color3.new(1, 1, 1), ApplyStrokeMode = Enum.ApplyStrokeMode.Border })
    end

    function L.toggle(text, default, cb)
        local e = L.add("toggle", text, MAIN_H, 12, 11)
        e.state = default and true or false
        e.fill = e.state and 1 or 0
        indicator(e, false, 14)
        tap(e, function()
            e.state = not e.state
            L.focus(e)
            if cb then cb(e.state) else print(text, e.state) end
        end)
        return e
    end

    function L.button(text, cb, ts)
        local e = L.add("button", text, MAIN_H, 0, ts)
        e.label.TextXAlignment = Enum.TextXAlignment.Center
        e.label.Position = UDim2.new(0, 0, .5, 0)
        e.label.Size = UDim2.new(1, 0, 0, MAIN_H)
        tap(e, function()
            e.flash = 1
            L.focus(e)
            if cb then cb() else print(text) end
        end)
        return e
    end

    function L.textbox(text, default, cb)
        local e = L.add("textbox", text, MAIN_H, 12, 11)
        e.label.Size = UDim2.new(1, -(12 + 62), 0, MAIN_H)
        e.last = tostring(default)
        local box = make("TextBox", e.frame, {
            AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -8, .5, 0), Size = UDim2.fromOffset(46, 18),
            BackgroundColor3 = Color3.fromRGB(12, 12, 12), BorderSizePixel = 0, Text = e.last, TextColor3 = TEXT_HOVER,
            PlaceholderText = "0-10", Font = Enum.Font.BuilderSans, TextSize = 11, ClearTextOnFocus = false,
        })
        make("UICorner", box, { CornerRadius = UDim.new(0, 6) })
        connect(box.FocusLost, function()
            local n = tonumber(box.Text)
            if n then
                n = math.clamp(n, 0, 10)
                e.last = tostring(math.floor(n * 100 + .5) / 100)
                box.Text = e.last
                if cb then cb(n) end
            else
                box.Text = e.last
            end
        end)
        e.box = box
        e.tick = function(_, vis)
            box.TextTransparency = 1 - vis
            box.BackgroundTransparency = 1 - .8 * vis
        end
        return e
    end

    function L.header(text)
        local e = L.add("header", text, 18, 0, 10, ACCENT_B)
        e.flat = true
        e.label.Font = Enum.Font.BuilderSans
        e.label.TextXAlignment = Enum.TextXAlignment.Center
        e.label.Position = UDim2.new(0, 0, .5, 0)
        e.label.Size = UDim2.new(1, 0, 0, 18)
        return e
    end

    local function setOpen(h, open)
        h.open = open
        h.arrowT = open and 180 or 0
        for _, o in h.options do o.tgtH = open and o.slot or 0 end
        local tc = centers()
        L.st = L.clamp(open and tc[h.idx] + #h.options * (OPT_H + PAD) / 2 or tc[h.idx])
    end

    function L.dropdown(text, multi, opts, cb, def)
        local h = L.add("dropdown", text, MAIN_H, 12, 11)
        h.arrow = make("TextLabel", h.frame, {
            AnchorPoint = Vector2.new(1, .5), Position = UDim2.new(1, -10, .5, 0), Size = UDim2.fromOffset(14, 14),
            BackgroundTransparency = 1, Text = "▼", TextColor3 = TEXT_IDLE, Font = Enum.Font.BuilderSans, TextSize = 9,
        })
        h.arrowRot, h.arrowT, h.open, h.options = 0, 0, false, {}
        for i, name in opts do
            local o = L.add("option", name, OPT_H, 20, 11)
            o.curH, o.tgtH = 0, 0
            o.state = (not multi) and i == (def or 1)
            o.fill = o.state and 1 or 0
            indicator(o, not multi, 10)
            h.options[#h.options + 1] = o
            tap(o, function()
                if multi then
                    o.state = not o.state
                else
                    for _, s in h.options do s.state = (s == o) end
                    setOpen(h, false)
                end
                if cb then cb(name, o.state) else print(text, name, o.state) end
            end)
        end
        tap(h, function() setOpen(h, not h.open) end)
        return h
    end

    connect(RS.RenderStepped, function(dt)
        local k = 1 - math.exp(-dt * 14)
        if L.alpha < L.target then
            L.alpha = math.min(L.target, L.alpha + dt * 2.4)
        elseif L.alpha > L.target then
            L.alpha = math.max(L.target, L.alpha - dt * 2.4)
        end
        local alpha = L.alpha
        frame.Visible = alpha > .001
        if not frame.Visible then return end

        if L.lastWheel > 0 and os.clock() - L.lastWheel > .15 then
            L.lastWheel = 0
            local tc, best, bd = centers(), L.st, math.huge
            for i, e in E do
                if e.tgtH > 0 then
                    local d = math.abs(tc[i] - L.st)
                    if d < bd then best, bd = tc[i], d end
                end
            end
            L.st = best
        end
        L.scroll += (L.st - L.scroll) * k

        local top = 0
        for _, e in E do
            e.curH += (e.tgtH - e.curH) * k
            if math.abs(e.tgtH - e.curH) < .05 then e.curH = e.tgtH end
            e.c = top + e.curH / 2
            top += e.curH

            local frac, f = e.curH / e.slot, e.frame
            if frac < .02 then
                f.Visible = false
                continue
            end

            local p = e.c - L.scroll
            local a = math.abs(p)
            local s0 = MIN_S + (1 - MIN_S) / (1 + (a / S0) ^ 2)
            local off = MIN_S * a + (1 - MIN_S) * S0 * math.atan(a / S0)
            local y = FY + (p < 0 and -off or off)

            local lag = math.min(a / 32, 7) * .07
            local en = ease(math.clamp((alpha - lag) / .5, 0, 1))
            y += (1 - en) * 70

            local h = e.baseH * frac
            local dyEff = math.abs(y - cy) + h * .5 * s0
            local allowed = 2 * math.sqrt(math.max(0, (R - 4) ^ 2 - dyEff ^ 2))
            local s = math.min(s0, allowed / BASE_W)
            local edge = math.clamp((y - 34) / 16, 0, 1) * math.clamp((146 - y) / 16, 0, 1)
            local vis = en * edge * frac

            if vis < .02 or s < .08 then
                f.Visible = false
                continue
            end
            f.Visible = true

            e.hover += (e.hoverT - e.hover) * k
            e.press += (e.pressT - e.press) * k
            e.flash *= 1 - math.min(1, dt * 6)
            local focus = (s0 - MIN_S) / (1 - MIN_S)

            f.Position = UDim2.fromOffset(cx, y)
            f.Size = UDim2.fromOffset(BASE_W, h)
            e.scale.Scale = s * (1 - .05 * e.press)
            if e.flat then
                f.BackgroundTransparency = 1
                e.stroke.Transparency = 1
            else
                f.BackgroundColor3 = ITEM_BG:Lerp(ITEM_HL, math.clamp(e.hover * .7 + e.flash, 0, 1))
                f.BackgroundTransparency = 1 - (.3 + .4 * focus) * vis
                e.stroke.Transparency = 1 - (.1 + .25 * focus) * vis
                e.label.TextColor3 = TEXT_IDLE:Lerp(TEXT_HOVER, e.hover)
            end
            e.label.TextTransparency = 1 - (1 - .55 * (1 - focus)) * vis

            if e.ind then
                e.fill += ((e.state and 1 or 0) - e.fill) * k
                e.ind.BackgroundTransparency = 1 - e.fill * vis
                e.indStroke.Transparency = 1 - .8 * vis
            end
            if e.arrow then
                e.arrowRot += (e.arrowT - e.arrowRot) * k
                e.arrow.Rotation = e.arrowRot
                e.arrow.TextTransparency = 1 - .8 * vis
            end
            if e.tick then e.tick(e, vis, focus) end
        end
    end)

    return L
end

local function activeList()
    for _, L in Lists do
        if L.target == 1 then return L end
    end
end

local function toggleList(L)
    if not ready then return end
    local was = L.target == 1
    for _, o in Lists do o.target = 0 end
    if not was then
        L.target = 1
        if L.onOpen then L.onOpen() end
    end
    listOpen = not was
end

local Settings, Playlist = newList(), newList()

makeButton("ButtonLeft", cx - Ri2, 0, "settings", "∙∙∙", 18, function() toggleList(Settings) end, 20)
makeButton("ButtonRight", cx + GAP / 2, -(Ri2 + GAP / 2), "playlist", "♪", 18, function() toggleList(Playlist) end, -20)

local Zone = make("Frame", Circle, { Name = "Zone", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 10 })
local zoneHover, lastWheelAt = false, 0
connect(Zone.MouseEnter, function() zoneHover = true end)
connect(Zone.MouseLeave, function() zoneHover = false end)

local function wheelScroll(z)
    local L = activeList()
    if not L then return false end
    local over = zoneHover
    if not over then
        for _, e in L.entries do
            if e.hoverT == 1 then over = true break end
        end
    end
    if not over then return false end
    if os.clock() - lastWheelAt > .02 then
        lastWheelAt = os.clock()
        L.st = L.clamp(L.st - z * (MAIN_H + PAD))
        L.lastWheel = os.clock()
    end
    return true
end

CAS:BindActionAtPriority("7xMusicWheel", function(_, _, input)
    return wheelScroll(input.Position.Z) and Enum.ContextActionResult.Sink or Enum.ContextActionResult.Pass
end, false, Enum.ContextActionPriority.High.Value, Enum.UserInputType.MouseWheel)
connections[#connections + 1] = { Disconnect = function() CAS:UnbindAction("7xMusicWheel") end }

connect(UIS.InputChanged, function(input)
    if input.UserInputType == Enum.UserInputType.MouseWheel then wheelScroll(input.Position.Z) end
end)

local touchInput, touchY0, touchS0
connect(Zone.InputBegan, function(input)
    local L = activeList()
    if input.UserInputType ~= Enum.UserInputType.Touch or not L then return end
    touchInput, touchY0, touchS0 = input, input.Position.Y, L.st
    dragMoved = false
    L.lastWheel = 0
end)
connect(UIS.InputChanged, function(input)
    local L = activeList()
    if input ~= touchInput or not L then return end
    local dy = (input.Position.Y - touchY0) / HolderScale.Scale
    if math.abs(dy) > 6 then dragMoved = true end
    if dragMoved then L.st = L.clamp(touchS0 - dy) end
end)
connect(UIS.InputEnded, function(input)
    if input ~= touchInput then return end
    touchInput = nil
    local L = activeList()
    if dragMoved and L then L.lastWheel = os.clock() end
    task.delay(.1, function() dragMoved = false end)
end)

local function openAlpha()
    local m = 0
    for _, L in Lists do m = math.max(m, L.alpha) end
    return m
end

connect(RS.RenderStepped, function()
    osu.ImageTransparency = COVER_T * ease(openAlpha())
end)

local closing = false
local function unload()
    if not ready or closing then return end
    closing = true
    tween(AudioPlayer, .5, { Volume = 0 }, Enum.EasingStyle.Linear)
    tween(HolderScale, .4, { Scale = 0 }, Enum.EasingStyle.Cubic).Completed:Wait()
    cleanup()
    pcall(function()
        if getgenv then
            local sevenxG = getgenv()
            if sevenxG then sevenxG.SEVENX_MUSIC_LOADED = false end
        end
    end)
end

local Controls = make("Frame", Holder, { Name = "Controls", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, ZIndex = 8, Visible = false })
local pops = {}
local playSong, step, toggle

local Cluster = make("Frame", Controls, { Name = "Cluster", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1 })
local TimeLabel = make("TextLabel", Cluster, {
    Name = "Time", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(180, 245), Size = UDim2.fromOffset(64, 8),
    BackgroundTransparency = 1, Text = "0:00 / 0:00", TextColor3 = Color3.fromRGB(205, 205, 205), TextTransparency = .2,
    TextStrokeTransparency = .6, Font = Enum.Font.BuilderSans, TextSize = 8,
})

local function ctrl(dx, dy, size, key, glyph, gsize, cb)
    local b = make("TextButton", Cluster, {
        AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(180 + dx, 180 + dy), Size = UDim2.fromOffset(size, size),
        BackgroundColor3 = BTN_IDLE, BackgroundTransparency = .25, BorderSizePixel = 0, AutoButtonColor = false, Text = "",
    })
    make("UICorner", b, { CornerRadius = UDim.new(1, 0) })
    make("UIStroke", b, { Thickness = 1.5, Color = Color3.new(1, 1, 1), Transparency = .8 })
    local sc = make("UIScale", b, { Scale = 0 })
    pops[#pops + 1] = sc
    local t, set = icon(b, key, glyph, gsize)
    t.Position = UDim2.fromScale(.5, .5)
    connect(b.MouseEnter, function()
        tween(sc, .15, { Scale = 1.1 })
        tween(b, .15, { BackgroundColor3 = BTN_HOVER })
    end)
    connect(b.MouseLeave, function()
        tween(sc, .15, { Scale = 1 })
        tween(b, .15, { BackgroundColor3 = BTN_IDLE })
    end)
    connect(b.MouseButton1Down, function() tween(sc, .08, { Scale = .88 }) end)
    connect(b.MouseButton1Up, function() tween(sc, .12, { Scale = 1.1 }) end)
    connect(b.Activated, cb)
    return b, set
end

ctrl(-27, 84, 24, "prev", "◀◀", 10, function() step(-1) end)
local _, setPlay = ctrl(0, 94, 27, "play", "▶", 13, function() toggle() end)
_.Position += UDim2.fromOffset(0,-4) 
ctrl(27, 84, 24, "next", "▶▶", 10, function() step(1) end)

local NAME_W = 116
local NameTint = make("Frame", Controls, {
    AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(180, 299), Size = UDim2.fromOffset(NAME_W + 14, 20),
    BackgroundColor3 = Color3.fromRGB(8, 8, 8), BackgroundTransparency = .45, BorderSizePixel = 0,
})
make("UICorner", NameTint, { CornerRadius = UDim.new(1, 0) })
NameTint.Active = true
local NameFrame = make("Frame", Holder, {
    Name = "NameBox", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromOffset(180, 119 + 180),
    Size = UDim2.fromOffset(NAME_W, 16), BackgroundTransparency = 1, ClipsDescendants = true, ZIndex = 8,
})
local NameLabel = make("TextLabel", NameFrame, {
    Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Text = "", TextTransparency = 1,
    TextColor3 = Color3.fromRGB(205, 205, 205), Font = Enum.Font.BuilderSans, TextSize = 12,
})
local nameToken = 0

local function setName(str, dim)
    nameToken += 1
    local my = nameToken
    local function w(t) return TXT:GetTextSize(t, 12, Enum.Font.BuilderSans, Vector2.new(1e5, 20)).X end
    NameLabel.Text = str
    if w(str) <= NAME_W then
        tween(NameLabel, .25, { TextTransparency = dim or .1 })
        return
    end
    local n = utf8.len(str) or #str
    local function head(k) return str:sub(1, (utf8.offset(str, k + 1) or #str + 1) - 1) end
    local function tail(k) return str:sub(utf8.offset(str, k) or 1) end
    local hk, tk = n, 1
    while hk > 1 and w(head(hk) .. "...") > NAME_W do hk -= 1 end
    while tk < n and w("..." .. tail(tk)) > NAME_W do tk += 1 end
    local a, b = head(hk) .. "...", "..." .. tail(tk)
    task.spawn(function()
        local i = 0
        while nameToken == my and Gui.Parent do
            NameLabel.Text = i % 2 == 0 and a or b
            i += 1
            NameLabel.TextTransparency = 1
            tween(NameLabel, .25, { TextTransparency = .1 })
            task.wait(2.2)
            if nameToken ~= my then break end
            tween(NameLabel, .25, { TextTransparency = 1 })
            task.wait(.3)
        end
    end)
end

cur, playing, startedAt, pausedAt = nil, false, 0, 0

do
    local ProgFill = make("Frame", NameTint, {
        Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BackgroundTransparency = .6, BorderSizePixel = 0,
    })
    make("UICorner", ProgFill, { CornerRadius = UDim.new(1, 0) })
    make("UIGradient", ProgFill, { Color = ColorSequence.new(ACCENT_A, ACCENT_B) })

    local function fmt(s)
        s = math.max(0, math.floor(s))
        return string.format("%d:%02d", s // 60, s % 60)
    end
    local function curPos()
        if not cur then return 0 end
        return playing and AudioPlayer.TimePosition or pausedAt
    end

    local seeking, seekFrac, seekInput = false, 0, nil
    local function fracAt(x)
        return math.clamp((x - NameTint.AbsolutePosition.X) / math.max(NameTint.AbsoluteSize.X, 1), 0, 1)
    end

    connect(NameTint.InputBegan, function(input)
        local ut = input.UserInputType
        if (ut == Enum.UserInputType.MouseButton1 or ut == Enum.UserInputType.Touch) and cur then
            seeking, seekInput, seekFrac = true, input, fracAt(input.Position.X)
        end
    end)
    connect(UIS.InputChanged, function(input)
        if not seeking then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input == seekInput then
            seekFrac = fracAt(input.Position.X)
        end
    end)
    connect(UIS.InputEnded, function(input)
        if not seeking then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input == seekInput then
            seeking = false
            local len = AudioPlayer.TimeLength
            if cur and len > 0 then
                local t = math.min(seekFrac * len, len - .05)
                if playing then AudioPlayer.TimePosition = t else pausedAt = t end
            end
        end
    end)

    local lastTxt = ""
    connect(RS.RenderStepped, function()
        local len = cur and AudioPlayer.TimeLength or 0
        local pos = seeking and seekFrac * len or curPos()
        ProgFill.Size = UDim2.fromScale(len > 0 and math.clamp(pos / len, 0, 1) or 0, 1)
        if Cfg.showTime then
            local txt = fmt(pos) .. " / " .. fmt(len)
            if txt ~= lastTxt then
                lastTxt = txt
                TimeLabel.Text = txt
            end
        end
    end)

    function Cfg.applyLayout()
        NameTint.Visible, NameFrame.Visible = Cfg.showName, Cfg.showName
        TimeLabel.Visible = Cfg.showTime
    end
end

local function refreshPlay()
    setPlay(playing and "pause" or "play", playing and "❚❚" or "▶")
end

playSong = function(s)
    if not s then return end
    cur, playing, startedAt = s, true, os.clock()
    pausedAt = 0
    State.lastSong = s.path
    saveState()
    AudioPlayer:Stop()
    AudioPlayer.Asset = audioOf(s)
    AudioPlayer.TimePosition = 0
    AudioPlayer:Play()
    osu.Image = coverOf(s)
    setName(s.name)
    refreshPlay()
    local nx = songs[s.idx % #songs + 1]
    task.spawn(function() pcall(audioOf, nx) end)
end

step = function(d)
    local n = #songs
    if n == 0 then return end
    local i = cur and cur.idx or (d > 0 and 0 or 1)
    playSong(songs[(i - 1 + d) % n + 1])
end

toggle = function()
    if #songs == 0 then return end
    if not cur then return playSong(lastSong or songs[1]) end
    if playing then
        pausedAt = AudioPlayer.TimePosition
        playing = false
        AudioPlayer:Stop()
    else
        AudioPlayer.TimePosition = pausedAt
        AudioPlayer:Play()
        playing = true
    end
    refreshPlay()
end

connect(AudioPlayer.Ended, function()
    if playing and os.clock() - startedAt > .5 then step(1) end
end)

do
    local SCALES = { ["70%"] = .7, ["80%"] = .8, ["100%"] = 1, ["120%"] = 1.2, ["140%"] = 1.4 }

    local EQ_PRESETS = {
        ["低音增強"] = { low = 8 },
        ["人聲增強"] = { low = -2, mid = 5 },
        ["高音增強"] = { high = 6 },
        ["溫暖"] = { low = 3, high = -3 },
        ["V型曲線"] = { low = 6, mid = -3, high = 5 },
        ["Lo-Fi"] = { low = 2, high = -18 },
    }
    local eqActive = type(State.eq) == "table" and State.eq or {}
    local function applyEQ()
        local lo, mi, hi = 0, 0, 0
        for name, on in eqActive do
            local p = on and EQ_PRESETS[name]
            if p then
                lo += p.low or 0
                mi += p.mid or 0
                hi += p.high or 0
            end
        end
        Equalizer.LowGain = math.clamp(lo, -80, 10)
        Equalizer.MidGain = math.clamp(mi, -80, 10)
        Equalizer.HighGain = math.clamp(hi, -80, 10)
    end

    local hideKey = State.hideKey and Enum.KeyCode[State.hideKey] or nil
    local listening, hideBtn = false, nil
    local function keyName(k)
        return (k.Name:gsub("Right", "R"):gsub("Left", "L"):gsub("Control", "Ctrl"))
    end

    local scaleNames = { "70%", "80%", "100%", "120%", "140%" }
    local scaleDef = 3
    for i, name in scaleNames do if SCALES[name] == Cfg.scale then scaleDef = i break end end
    Settings.toggle("彩虹頻譜條", Cfg.rainbow, function(v)
        Cfg.rainbow = v
        State.rainbow = v
        saveState()
    end)
    Settings.dropdown("反應模式", false, { "頻譜", "響度", "隨機" }, function(name)
        Cfg.mode = name
        State.mode = name
        saveState()
    end, table.find({ "頻譜", "響度", "隨機" }, Cfg.mode) or 1)
    Settings.toggle("顯示歌名", Cfg.showName, function(v)
        Cfg.showName = v
        State.showName = v
        Cfg.applyLayout()
        saveState()
    end)
    Settings.toggle("顯示時間", Cfg.showTime, function(v)
        Cfg.showTime = v
        State.showTime = v
        Cfg.applyLayout()
        saveState()
    end)
    Settings.dropdown("介面縮放", false, scaleNames, function(name)
        Cfg.scale = SCALES[name]
        State.scale = Cfg.scale
        tween(HolderScale, .3, { Scale = Cfg.scale }, Enum.EasingStyle.Cubic)
        saveState()
    end, scaleDef)
    Settings.textbox("音量", Cfg.volume, function(v)
        Cfg.volume = v
        State.volume = v
        AudioPlayer.Volume = v
        saveState()
    end)
    local sfxDropdown = Settings.dropdown("音效", true, { "低音增強", "人聲增強", "高音增強", "溫暖", "V型曲線", "Lo-Fi" }, function(name, on)
        eqActive[name] = on
        State.eq = eqActive
        applyEQ()
        saveState()
    end)
    for _, o in sfxDropdown.options do
        o.state = eqActive[o.label.Text] == true
        o.fill = o.state and 1 or 0
    end
    applyEQ()
    Settings.button("隨機播放", function()
        local n = #songs
        if n == 0 then return end
        local s = songs[math.random(n)]
        if n > 1 then
            while s == cur do s = songs[math.random(n)] end
        end
        playSong(s)
    end)
    hideBtn = Settings.button("隱藏快捷鍵 [" .. (hideKey and keyName(hideKey) or "無") .. "]", function()
        listening = true
        hideBtn.label.Text = "請按任意鍵"
    end, 11)
    Settings.button("關閉介面", unload)
    Settings.snap()
    State.rainbow = Cfg.rainbow
    State.mode = Cfg.mode
    State.showName = Cfg.showName
    State.showTime = Cfg.showTime
    State.scale = Cfg.scale
    State.volume = Cfg.volume
    State.eq = eqActive
    State.hideKey = hideKey and hideKey.Name or nil
    Cfg.applyLayout()
    saveState()

    connect(UIS.InputBegan, function(input, gp)
        if listening then
            if input.UserInputType ~= Enum.UserInputType.Keyboard then return end
            listening = false
            hideKey = input.KeyCode ~= Enum.KeyCode.Escape and input.KeyCode or nil
            State.hideKey = hideKey and hideKey.Name or nil
            saveState()
            hideBtn.label.Text = "隱藏快捷鍵 [" .. (hideKey and keyName(hideKey) or "無") .. "]"
            return
        end
        if gp or not hideKey or input.KeyCode ~= hideKey or UIS:GetFocusedTextBox() then return end
        Gui.Enabled = not Gui.Enabled
        if not Gui.Enabled then
            for _, L in Lists do L.target = 0 end
            listOpen, zoneHover = false, false
        end
    end)
end

if #songs == 0 then Playlist.header("找不到歌曲") end
for _, cat in categories do
    Playlist.header(cat.label)
    for _, s in cat.songs do
        local e = Playlist.add("song", s.name, OPT_H, 26, 12)
        s.entry = e
        local rec, _, img = icon(e.frame, "record", "◉", 13)
        rec.Position = UDim2.new(0, 14, .5, 0)
        rec.TextColor3 = SONG_ON
        e.tick = function(_, vis)
            local on = cur == s
            local tr = 1 - (on and vis or 0)
            rec.TextTransparency, img.ImageTransparency = tr, tr
            if on then
                e.label.TextColor3 = SONG_ON
                if playing then rec.Rotation = (os.clock() * 220) % 360 end
            end
        end
        Playlist.tap(e, function()
            e.flash = 1
            playSong(s)
        end)
    end
end
Playlist.snap()
Playlist.onOpen = function()
    local s = cur or lastSong or songs[1]
    if s and s.entry then Playlist.focus(s.entry) end
end

local Card = make("Frame", Circle, {
    Name = "Intro", AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .5), Size = UDim2.fromScale(1, 1),
    BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 20,
})
local CardScale = make("UIScale", Card)
local texts = {}
make("UICorner", Card, { CornerRadius = UDim.new(1, 0) })
make("UIGradient", Card, { Color = ColorSequence.new(Color3.fromRGB(24, 24, 24), Color3.fromRGB(12, 12, 12)), Rotation = 45 })

local function lbl(text, y, w, h, size, font, color, tr)
    local t = make("TextLabel", Card, {
        AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, y), Size = UDim2.fromOffset(w, h),
        BackgroundTransparency = 1, Text = text, TextColor3 = color, TextTransparency = tr or 0,
        Font = font, TextSize = size, TextWrapped = true, ZIndex = 21,
    })
    texts[#texts + 1] = t
    return t
end

local infoText = #songs == 0 and "找不到歌曲" or ("已找到 " .. #songs .. " 首歌曲！")
lbl(infoText, .3, 120, 16, 12, Enum.Font.BuilderSans, Color3.fromRGB(170, 170, 170))
lbl("感謝使用此腳本！", .5, 112, 34, 13, Enum.Font.BuilderSans, Color3.fromRGB(200, 200, 200))
local preText = lbl("正在預載歌曲…", .72, 120, 12, 10, Enum.Font.BuilderSans, Color3.fromRGB(150, 150, 150), .45)
local track = make("Frame", Card, {
    AnchorPoint = Vector2.new(.5, .5), Position = UDim2.fromScale(.5, .8), Size = UDim2.fromOffset(56, 3),
    BackgroundColor3 = Color3.fromRGB(40, 40, 40), BorderSizePixel = 0, ZIndex = 21,
})
make("UICorner", track, { CornerRadius = UDim.new(1, 0) })
local fill = make("Frame", track, { Size = UDim2.fromScale(0, 1), BackgroundColor3 = Color3.new(1, 1, 1), BorderSizePixel = 0, ZIndex = 22 })
make("UICorner", fill, { CornerRadius = UDim.new(1, 0) })
make("UIGradient", fill, { Color = ColorSequence.new(ACCENT_A, ACCENT_B) })

local function dismiss()
    tween(CardScale, .6, { Scale = 1.15 }, Enum.EasingStyle.Cubic)
    tween(Card, .6, { BackgroundTransparency = 1 }, Enum.EasingStyle.Cubic)
    for _, t in texts do tween(t, .45, { TextTransparency = 1 }) end
    tween(track, .45, { BackgroundTransparency = 1 })
    tween(fill, .45, { BackgroundTransparency = 1 })
    task.wait(.6)
    Card.Visible = false
end

task.spawn(function()
    local t0 = os.clock()
    for i, s in songs do
        preText.Text = "正在預載歌曲 " .. i .. "/" .. #songs
        tween(fill, .15, { Size = UDim2.fromScale(i / #songs, 1) })
        if i % 3 == 0 then task.wait() end
    end
    if #songs == 0 then tween(fill, .3, { Size = UDim2.fromScale(1, 1) }) end
    task.wait(math.max(.3, 2.6 - (os.clock() - t0)))
    preText.Text = "準備就緒"
    task.wait(.25)
    dismiss()
    Controls.Visible = true
    for i, sc in pops do
        task.delay(.08 * i, function() tween(sc, .4, { Scale = 1 }, Enum.EasingStyle.Back) end)
    end
    setName(#songs > 0 and "尚未播放" or "找不到歌曲", .55)
    ready = true
end)

tween(HolderScale, .45, { Scale = Cfg.scale }, Enum.EasingStyle.Cubic)
Cluster.Position = UDim2.fromOffset(0,3)
]==]

local function sevenxMusicLaunch()
    local sevenxG = nil
    pcall(function()
        if getgenv then sevenxG = getgenv() end
    end)
    if not sevenxG then sevenxG = getfenv() end
    if sevenxG and sevenxG.SEVENX_MUSIC_LOADED then
        return true, "7xMusic is already running"
    end
    local sevenxFn = nil
    pcall(function()
        if loadstring then sevenxFn = loadstring(SEVENX_MUSIC_SRC) end
    end)
    if type(sevenxFn) ~= "function" then
        return false, "7xMusic loadstring failed"
    end
    if sevenxG then sevenxG.SEVENX_MUSIC_LOADED = true end
    local sevenxOk, sevenxErr = pcall(sevenxFn)
    if not sevenxOk then
        if sevenxG then sevenxG.SEVENX_MUSIC_LOADED = false end
        return false, sevenxErr
    end
    return true
end

local function sevenxRegisterMusic(env)
    env.SEVENX_MUSIC_LAUNCH = sevenxMusicLaunch
end
sevenxRegisterMusic(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterMusic(sevenxG) end
    end
end)

local sevenxAngelState = {
    halo = false,
    wings = false,
    haloColor = { 133, 220, 255 },
    wingsColor = { 133, 220, 255 },
    charConn = nil,
}

local function sevenxAngelColor3(kind)
    local c = sevenxAngelState[(kind == "wings" and "wingsColor") or "haloColor"]
    return Color3.new(c[1] / 255, c[2] / 255, c[3] / 255)
end

local function sevenxAngelSeq(kind)
    return ColorSequence.new(sevenxAngelColor3(kind))
end

local function sevenxAngelLayer(att, sizeMin, sizeMax)
    local e = Instance.new("ParticleEmitter")
    e.Texture = "rbxassetid://8819682608"
    e.Color = sevenxAngelSeq("halo")
    e.Brightness = 2
    e.LightEmission = 1
    e.LockedToPart = true
    e.Lifetime = NumberRange.new(1)
    e.Rate = 7
    e.Speed = NumberRange.new(0.001)
    e.Size = NumberSequence.new(sizeMin, sizeMax)
    e.Rotation = NumberRange.new(0, 360)
    e.RotSpeed = NumberRange.new(-400, 400)
    e.SpreadAngle = Vector2.new(5, 5)
    e.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    e.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.2, 0),
        NumberSequenceKeypoint.new(0.8, 0),
        NumberSequenceKeypoint.new(1, 1),
    })
    e.Parent = att
    return e
end

local function sevenxAngelWing(att, dir)
    local e = Instance.new("ParticleEmitter")
    e.Texture = "rbxassetid://13267054240"
    e.Color = sevenxAngelSeq("wings")
    e.LightEmission = 1
    e.LockedToPart = true
    e.Lifetime = NumberRange.new(1)
    e.Rate = 4
    e.Speed = NumberRange.new(0.05)
    e.Size = NumberSequence.new(2.75, 3.5)
    e.Rotation = NumberRange.new(-15)
    e.EmissionDirection = dir
    e.Orientation = Enum.ParticleOrientation.VelocityPerpendicular
    e.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 0.944),
        NumberSequenceKeypoint.new(0.2, 0),
        NumberSequenceKeypoint.new(0.8, 0),
        NumberSequenceKeypoint.new(1, 1),
    })
    e.Parent = att
    return e
end

local function sevenxAngelGlow(att)
    local e = Instance.new("ParticleEmitter")
    e.Texture = "rbxassetid://11402221943"
    e.Color = sevenxAngelSeq("wings")
    e.Brightness = 2
    e.LightEmission = 1
    e.LockedToPart = true
    e.Lifetime = NumberRange.new(2)
    e.Rate = 5
    e.Speed = NumberRange.new(0.5)
    e.Size = NumberSequence.new(3, 4)
    e.Rotation = NumberRange.new(0, 360)
    e.SpreadAngle = Vector2.new(180, 180)
    e.FlipbookLayout = Enum.ParticleFlipbookLayout.Grid4x4
    e.FlipbookMode = Enum.ParticleFlipbookMode.OneShot
    e.Transparency = NumberSequence.new({
        NumberSequenceKeypoint.new(0, 1),
        NumberSequenceKeypoint.new(0.5, 0.3),
        NumberSequenceKeypoint.new(1, 1),
    })
    e.Parent = att
    return e
end

local function sevenxAngelClear(character)
    if not character then return end
    local parts = { character:FindFirstChild("Head"), character:FindFirstChild("UpperTorso"), character:FindFirstChild("Torso") }
    for _, part in ipairs(parts) do
        if part then
            for _, name in ipairs({ "SevenXHalo", "SevenXWingLeft", "SevenXWingRight", "SevenXWingGlow" }) do
                local obj = part:FindFirstChild(name)
                if obj then obj:Destroy() end
            end
        end
    end
end

local function sevenxAngelApply(character)
    if not character then return end
    if sevenxAngelState.halo then
        local head = character:FindFirstChild("Head")
        if head and not head:FindFirstChild("SevenXHalo") then
            local att = Instance.new("Attachment")
            att.Name = "SevenXHalo"
            att.CFrame = CFrame.new(-0.25, 0.933, 0.259, 0.469, -0.25, -0.847, -0.117, 0.933, -0.34, 0.875, 0.259, 0.408)
            att.Parent = head
            sevenxAngelLayer(att, 2.5, 3)
            sevenxAngelLayer(att, 2, 3)
        end
    end
    if sevenxAngelState.wings then
        local torso = character:FindFirstChild("UpperTorso") or character:FindFirstChild("Torso")
        if torso and not torso:FindFirstChild("SevenXWingLeft") then
            local aL = Instance.new("Attachment")
            aL.Name = "SevenXWingLeft"
            aL.CFrame = CFrame.new(-1.012, 0.5, 0.852, 0.966, 0, 0.259, 0, 1, 0, -0.259, 0, 0.966)
            aL.Parent = torso
            sevenxAngelWing(aL, Enum.NormalId.Back)
            local aR = Instance.new("Attachment")
            aR.Name = "SevenXWingRight"
            aR.CFrame = CFrame.new(1.167, 0.5, 0.852, 0.966, 0, -0.259, 0, 1, 0, 0.259, 0, 0.966)
            aR.Parent = torso
            sevenxAngelWing(aR, Enum.NormalId.Front)
            local aG = Instance.new("Attachment")
            aG.Name = "SevenXWingGlow"
            aG.CFrame = CFrame.new(0, 0.3, 0)
            aG.Parent = torso
            sevenxAngelGlow(aG)
        end
    end
end

local function sevenxAngelNormalizeColor(value)
    if value == nil then return nil end
    local r, g, b
    if type(value) == "userdata" then
        local ok, rr, gg, bb = pcall(function() return value.R, value.G, value.B end)
        if ok and type(rr) == "number" then
            r, g, b = (rr or 0) * 255, (gg or 0) * 255, (bb or 0) * 255
        end
    elseif type(value) == "table" then
        if type(value[1]) == "number" and type(value[2]) == "number" and type(value[3]) == "number" then
            r, g, b = value[1], value[2], value[3]
        elseif type(value.R) == "number" and type(value.G) == "number" and type(value.B) == "number" then
            r, g, b = value.R * 255, value.G * 255, value.B * 255
        end
    end
    if type(r) ~= "number" or type(g) ~= "number" or type(b) ~= "number" then return nil end
    r = math.clamp(math.floor(r + 0.5), 0, 255)
    g = math.clamp(math.floor(g + 0.5), 0, 255)
    b = math.clamp(math.floor(b + 0.5), 0, 255)
    return { r, g, b }
end

local function sevenxAngelRefresh()
    local players = game:GetService("Players")
    local lp = players.LocalPlayer
    if not lp or not lp.Character then return end
    local char = lp.Character
    pcall(function()
        pcall(sevenxAngelApply, char)
        local haloSeq = sevenxAngelSeq("halo")
        local wingSeq = sevenxAngelSeq("wings")
        for _, d in ipairs(char:GetDescendants()) do
            if d:IsA("ParticleEmitter") and d.Parent then
                local pname = d.Parent.Name
                if pname == "SevenXHalo" then
                    if d.Color.Keypoints[1].Value ~= haloSeq.Keypoints[1].Value then
                        d.Color = haloSeq
                    end
                elseif pname == "SevenXWingLeft" or pname == "SevenXWingRight" or pname == "SevenXWingGlow" then
                    if d.Color.Keypoints[1].Value ~= wingSeq.Keypoints[1].Value then
                        d.Color = wingSeq
                    end
                end
            end
        end
    end)
end

local function sevenxAngelSet(kind, value)
    if kind == "halo" then
        sevenxAngelState.halo = value and true or false
    elseif kind == "wings" then
        sevenxAngelState.wings = value and true or false
    end
    sevenxAngelState.gen = (sevenxAngelState.gen or 0) + 1
    if sevenxAngelState.charConn then
        pcall(function() sevenxAngelState.charConn:Disconnect() end)
        sevenxAngelState.charConn = nil
    end
    local players = game:GetService("Players")
    local lp = players.LocalPlayer
    local function onChar(char)
        pcall(sevenxAngelClear, char)
        pcall(sevenxAngelApply, char)
    end
    if sevenxAngelState.halo or sevenxAngelState.wings then
        sevenxAngelState.charConn = lp.CharacterAdded:Connect(onChar)
        if lp.Character then pcall(onChar, lp.Character) end
        local gen = sevenxAngelState.gen
        task.spawn(function()
            while sevenxAngelState.gen == gen and (sevenxAngelState.halo or sevenxAngelState.wings) do
                task.wait(0.75)
                if sevenxAngelState.gen ~= gen then break end
                pcall(sevenxAngelRefresh)
            end
        end)
    elseif lp and lp.Character then
        pcall(sevenxAngelClear, lp.Character)
    end
end

local function sevenxAngelSetColor(c, kind)
    local norm = sevenxAngelNormalizeColor(c)
    if not norm then return end
    local key = (kind == "wings" and "wingsColor") or "haloColor"
    sevenxAngelState[key] = norm
    pcall(sevenxAngelRefresh)
end

local function sevenxRegisterAngel(env)
    env.SEVENX_ANGEL_HALO = sevenxAngelSet
    env.SEVENX_ANGEL_COLOR = sevenxAngelSetColor
end
sevenxRegisterAngel(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterAngel(sevenxG) end
    end
end)


local KH = { conns = {}, t = 0 }
KH.vg = {
    enabled = false,
    voidtoggle = false,
    voidmethod = "Quantum",
    speed = 1,
    chaos = 98,
    basex = 0,
    basey = 0,
    basez = 0,
    voidymin = -50000,
    voidymax = 50000,
    radius = 200,
}
KH.og = {
    enabled = false,
    orbittoggle = false,
    orbitmode = "Circle",
    orbittarget = "Closest",
    orbitaxis = "XZ",
    orbitspeed = 90,
    orbitdist = 8,
    orbitheight = 0,
    orbitlerp = 30,
    orbitoffx = 0,
    orbitoffz = 0,
    orbitreverse = false,
    orbitrandrad = false,
    orbitrandmin = 5,
    orbitrandmax = 20,
}
KH.pg = {
    enabled = false,
    predtoggle = false,
    predradius = 120,
    preddodge = 80,
    predcooldown = 30,
    predthreshold = 300,
    predmult = 1,
    predleadtime = 22,
    predshootdot = 80,
    predshootdist = 100,
    predbulletspd = 200,
    predreacttime = 6,
    predshootdetect = true,
    predraycast = true,
    predmultipoint = true,
    predbackstep = true,
    predreactionladder = true,
    predthreatscore = true,
    predpredictiveaim = true,
    predpredictivelead = 25,
    predanimdetect = true,
    predinfiniterange = true,
    prednotifyanywhere = true,
    predrivalsmode = true,
    predrivalshitbox = true,
    predrivalshitboxsize = 150,
    prednoclip = true,
    predmassless = true,
    predautoshoot = true,
    predbypassanticheat = true,
    predantikick = true,
    prednetworkown = true,
    predvelzero = true,
    predautoaim = true,
    predaimstrength = 1,
    predfasttp = true,
    predfasttpcount = 20,
    predfasttpinterval = 0.001,
    predsticktotarget = true,
    predstickoffset = 2,
    predphasethrough = true,
    predignorecollide = true,
}
KH.ab = {
    enabled = false,
    antibaittoggle = false,
    antibaitdodgemode = "Perpendicular",
    antibaitbaitenabled = true,
    antibaithookactivate = true,
    antibaitvel = true,
    antibaitflicker = true,
    antibaitnotify = true,
    antibaitnotifylabel = true,
    antibaitshoot = true,
    antibaitgunpredict = true,
    antibaitstall = true,
    antibaitinfiniterange = true,
    antibaitrivalsmode = true,
    antibaitnoclip = true,
    antibaitmassless = true,
    antibaitvelzero = true,
    antibaitnetworkown = true,
    antibaitbypassanticheat = true,
    antibaitantikick = true,
    antibaitfasttp = true,
    antibaitfasttpcount = 20,
    antibaitfasttpinterval = 0.001,
    antibaitsticktotarget = true,
    antibaitstickoffset = 2,
    antibaitphasethrough = true,
    antibaitignorecollide = true,
    antibaitautoaim = true,
    antibaitaimstrength = 1,
    antibaitautoshoot = true,
    antibaitautoshootrange = 50000,
    antibaituniversalaim = true,
    antibaituniversalanimation = true,
    antibaituniversalvelocity = true,
    antibaitinfiniteradius = 50000,
    antibaitreactionwindow = 180,
    antibaitstalltime = 80,
    antibaitfakelock = 60,
    antibaitgundot = 80,
    antibaitgundodge = 100,
    antibaitguncd = 20,
    antibaitgunlead = 18,
    antibaitvelthresh = 200,
    antibaitdodgedist = 100,
    antibaitcooldown = 2,
    antibaittpcount = 2,
    antibaitwindow = 3,
    antibaittpdist = 10,
    antibaitrescan = 2,
}
KH.aa = {
    enabled = false,
    aatoggle = false,
    aamode = "RandomSpin",
    aaspeed = 5000,
    aapitchangle = 45,
    aayawangle = 45,
    aastaticyaw = 90,
    aastaticpitch = 0,
    aacustomyaw = 180,
    aacustompitch = 0,
    aarandomspeed = true,
    aajitterpitch = true,
    aajitteryaw = true,
    aafakeangle = false,
    aafakeyaw = 45,
    aafakepitch = 0,
    aamicrojitter = false,
    aamicrojitteramp = 5,
    aamicrojitterspd = 30,
    aadesyncmode = false,
    aadesyncoffset = 180,
    aarollenabled = false,
    aarollspeed = 360,
    aabreathe = false,
    aabreatheamp = 3,
    aabreathespeed = 1,
    aarandomflip = false,
    aaflipchance = 5,
    aaenhancedmode = true,
    aamultiaxisspin = true,
    aamultiaxisx = true,
    aamultiaxisy = true,
    aamultiaxisz = true,
    aamultiaxisspeedx = 3600,
    aamultiaxisspeedy = 5400,
    aamultiaxisspeedz = 2700,
    aachaosmode = true,
    aachaosinterval = 0.05,
    aachaosmaxangle = 180,
    aalookatrandom = true,
    aalookatrandominterval = 0.1,
    aanoclip = true,
    aamassless = true,
    aaantifling = true,
    aavelzero = true,
    aanetworkown = true,
    aaphasethrough = true,
    aaignorecollide = true,
    aabypassanticheat = true,
    aaantikick = true,
    aafasttp = true,
    aafasttpcount = 20,
    aafasttpinterval = 0.001,
    aasticktotarget = true,
    aastickoffset = 2,
    aaautoaim = true,
    aaaimstrength = 1,
    aaautoshoot = true,
    aaautoshootrange = 50000,
    aainfiniterange = true,
}
KH.tl = {
    enabled = false,
    transloctoggle = false,
    translocmode = "Ahead",
    translocfreq = 512,
    translocdist = 50000,
    translocoffy = 0,
    transloclayers = 10,
    translocsnapback = true,
    translocfakevel = true,
    translocfakevelmag = 50000,
    translocjitter = true,
    translocjitteramp = 50000,
    translocrandfreq = false,
    translocfreqmin = 50,
    translocfreqmax = 500,
    translocburst = false,
    translocburstcount = 10,
    translocburstinterval = 1,
    translocrivalsmode = true,
    translocrivalsfreq = 2048,
    translocrivalsdist = 50000,
    translocrivalslayers = 20,
    translocspinfake = false,
    translocspinspeed = 720,
    translocmirrorx = false,
    translocmirrorz = false,
    translocwave = false,
    translocwavefreq = 2,
    translocwaveamp = 50000,
    translocpingpong = false,
    translocpingpongdist = 50000,
    transloccascade = false,
    transloccascadestep = 50000,
    translocpulse = false,
    translocpulseamp = 50000,
    translocpulsespeed = 1,
    translocdiagonal = false,
    translocdiagangle = 45,
    translocaltvert = false,
    translocaltvertamp = 50000,
    translocorbitfake = false,
    translocorbitspeed = 90,
    translocorbitradius = 50000,
    translocscreenedge = false,
    transloczoneescape = false,
    transloczoneescrad = 200,
    translocautododge = false,
    translocautododgerad = 60,
    translocsticktarget = false,
    translocstickoff = 2,
    translocfasttp = true,
    translocfasttpcount = 20,
    translocnoclip = true,
    translocvelzero = true,
    translocnetowner = true,
    translocautoshoot = true,
    translocautoaim = true,
}
KH.sb = {
    enabled = false,
    slingtoggle = false,
    slingmode = "Follow",
    slingtargetmode = "Closest",
    slingnotpmode = true,
    slingnotprange = 50000,
    slingnotphitboxsize = 2000,
    slingnotpautoshoot = true,
    slingnotpaimassist = true,
    slingnotpnetworkowner = true,
    slingnotpsilentaim = true,
    slingnotporiginspoof = true,
    slingnotpraycastpatch = true,
    slingnotpweaponrange = 50000,
    slingnotppingcomp = true,
    slingnotptargetlock = true,
    slingnotpshotredirect = true,
    slingnotplookvector = true,
    slingnotpspread = 0,
    slingnotprecoil = 0,
    slingnotpvelocitycomp = true,
    slingnotpgravitycomp = true,
    slingnotpinfiniterange = true,
    slingnotpinstanthit = true,
    slingnotphitscanoverride = true,
    slingnotpwallbang = true,
    slingnotpprojectilefollow = true,
    slingnotpspoofself = true,
    slinghideavatar = true,
    slingautoshoot = true,
    slingusetargetvel = true,
    slingstickheight = 2,
    slingattackrange = 50000,
    slingshotcd = 0.01,
    slingorbitradius = 5,
    slingorbitspeed = 200,
    slingorbitheight = 0,
    slingrandradius = 8,
    slingfollowpredict = true,
    slingfollowlead = 15,
    slingfollowlerp = 50,
    slingfollowdist = 2,
    slingfollowheight = 2,
    slingstalkbehind = true,
    slingstalkdist = 6,
    slingstalkheight = 3,
    slinghoverheight = 8,
    slinghoverbob = true,
    slinghoverbobamp = 1,
    slinghoverbobspeed = 2,
    slinghidetransparency = 1,
    slinghideaccessories = true,
    slingfasttpspeed = 0.005,
    slingfasttpoffset = 1.5,
    slingfasttpjitter = 1,
    slingfasttpmulti = true,
    slingfasttpcount = 5,
    slingfasttppen = true,
    slingfasttprandang = true,
    slingrushcd = 10,
}
KH.rg = {
    enabled = false,
    riotgodmodetoggle = false,
    rgspeed = 0.03,
    rgminjump = 10,
    rgmaxjump = 200,
    rgevaderange = 30,
    rgbulletdodge = 40,
    rgheightvar = 10,
    rgspinspeed = 180,
    rgspinaxis = "Y",
    rgrandaxis = false,
    rgavoidbullet = true,
    rggroundsnap = false,
    rgmultitp = false,
    rgmultitpcount = 3,
    rgmultitpdelay = 10,
    rgphasemode = false,
    rgphaseinterval = 20,
    rgautoshoot = true,
    rgattackrange = 50000,
    rgshootcooldown = 0.01,
    rgnoclip = true,
    rgmassless = true,
    rgantifling = true,
    rgvelzero = true,
    rgnetworkown = true,
    rgphasethrough = true,
    rgignorecollide = true,
    rgautoshootaccurate = true,
    rgbypassanticheat = true,
    rgantikick = true,
    rgfasttp = true,
    rgfasttpcount = 20,
    rgfasttpinterval = 0.001,
    rgsticktotarget = true,
    rgstickoffset = 2,
    rgautoaim = true,
    rgaimstrength = 1,
    rginfiniterange = true,
}
KH.ra = {
    enabled = false,
    riotabusertoggle = false,
    ramode = "Stick",
    raheight = 3,
    raforward = 0,
    raright = 0,
    radown = 0,
    rabounceh = 5,
    rabouncespd = 8,
    raorbradius = 5,
    raorbspeed = 200,
    raorbheight = 2,
    raphaseoff = 3,
    rarandoffamp = 2,
    raattackrange = 50000,
    rashootcd = 0.01,
    raspinspeed = 360,
    raautoshoot = true,
    raspinontarget = false,
    ramultitarget = false,
    rarandoffset = false,
    rapredict = false,
    raforceface = true,
    ranoclip = true,
    ramassless = true,
    raantifling = true,
    ravelzero = true,
    ranetworkown = true,
    raphasethrough = true,
    raignorecollide = true,
    raautoshootaccurate = true,
    rabypassanticheat = true,
    raantikick = true,
    rafasttp = true,
    rafasttpcount = 20,
    rafasttpinterval = 0.001,
    rasticktotarget = true,
    rastickoffset = 2,
    raautoaim = true,
    raaimstrength = 1,
    rainfiniterange = true,
}