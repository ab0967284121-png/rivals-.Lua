local function khRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function khCam()
    return workspace.CurrentCamera
end

local khVIM = nil
pcall(function()
    khVIM = game:GetService("VirtualInputManager")
end)

local function khFire()
    if khVIM then
        pcall(function() khVIM:SendMouseButtonEvent(1, 0, true, game, 0) end)
        pcall(function() khVIM:SendMouseButtonEvent(1, 0, false, game, 0) end)
    end
end

local function khNotify(msg)
    pcall(function()
        local lib = getfenv().Library
        if lib and lib.Notify then
            lib:Notify(msg, 3)
        end
    end)
end

local function khEnemies()
    local list = {}
    local me = khRoot()
    if not me then return list end
    for _, pl in ipairs(Players:GetPlayers()) do
        if pl ~= LocalPlayer then
            local ok, char = pcall(function() return pl.Character end)
            char = (ok and char) or nil
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hrp and hum and hum.Health > 0 then
                local sameTeam = false
                pcall(function() sameTeam = pl.Team ~= nil and pl.Team == LocalPlayer.Team end)
                if not sameTeam then
                    local head = char:FindFirstChild("Head")
                    local vel = Vector3.zero
                    pcall(function() vel = hrp.AssemblyLinearVelocity or Vector3.zero end)
                    table.insert(list, { plr = pl, hrp = hrp, head = head, hum = hum, vel = vel, name = pl.Name })
                end
            end
        end
    end
    return list
end

local function khPick(kind)
    local me = khRoot()
    local list = khEnemies()
    if #list == 0 or not me then return nil end
    if kind == "Random" then
        return list[math.random(#list)]
    end
    local cam = khCam()
    local best, bestScore = nil, nil
    for _, e in ipairs(list) do
        local d = (e.hrp.Position - me.Position).Magnitude
        local score
        if kind == "Lowest HP" or kind == "Weakest" then
            score = -e.hum.Health
        elseif kind == "Strongest" then
            score = e.hum.Health
        elseif kind == "Crosshair" and cam then
            local dir = e.hrp.Position - cam.CFrame.Position
            if dir.Magnitude > 0.1 then
                score = dir.Unit:Dot(cam.CFrame.LookVector)
            else
                score = 1
            end
        else
            score = -d
        end
        if bestScore == nil or score > bestScore then
            best, bestScore = e, score
        end
    end
    return best
end

local function khAimCamera(aimPos, dt, smoothing)
    local cam = khCam()
    if not cam then return end
    local cpos = cam.CFrame.Position
    if (aimPos - cpos).Magnitude < 0.5 then return end
    local look = CFrame.lookAt(cpos, aimPos)
    local alpha = math.clamp(dt / math.max(smoothing or 0.1, 0.02), 0.05, 1)
    cam.CFrame = cam.CFrame:Lerp(look, alpha)
end



                                                         
local function khVoidStep(dt)
    local V = KH.vg
    local hrp = khRoot()
    if not hrp then return end
    if not V.vbase then
        V.vbase = hrp.Position
    end
    V.vt = (V.vt or 0) + dt
    local rate = math.clamp(V.speed or 1, 1, 100)
    if V.vt < (1 / rate) then return end
    V.vt = 0
    local r = math.clamp(V.radius or 200, 1, 50000)
    local chaos = math.clamp(V.chaos or 98, 1, 100) / 100
    local ox, oy, oz = 0, 0, 0
    local m = V.voidmethod
    local t = os.clock()
    if m == "Drift" then
        ox = math.noise(t * 0.2, 1.1) * 2 * r
        oy = math.noise(2.2, t * 0.15) * 2 * r
        oz = math.noise(t * 0.18, t * 0.12) * 2 * r
    elseif m == "Chaos" then
        ox = (math.random() * 2 - 1) * r * chaos
        oy = (math.random() * 2 - 1) * r * chaos
        oz = (math.random() * 2 - 1) * r * chaos
    elseif m == "Loop" then
        local a = t * 3
        ox = math.cos(a) * r
        oy = math.sin(a * 1.5) * r * 0.3
        oz = math.sin(a) * r
    elseif m == "Spiral" then
        local a = t * 4
        local rr = r * (0.25 + 0.75 * math.abs(math.sin(a * 0.5)))
        ox = math.cos(a) * rr
        oy = math.sin(a * 0.8) * r * 0.3
        oz = math.sin(a) * rr
    elseif m == "Quantum" then
        local s = 1
        if math.random(0, 1) == 0 then s = -1 end
        ox = s * r * (0.7 + math.random() * 0.3)
        oy = (math.random() * 2 - 1) * r * 0.5
        oz = s * r * (0.7 + math.random() * 0.3)
    elseif m == "TP Everywhere" then
        ox = (math.random() * 2 - 1) * r
        oy = (math.random() * 2 - 1) * r
        oz = (math.random() * 2 - 1) * r
    elseif m == "OrbitTarget" then
        local tg = khPick("Closest")
        if tg then
            local a = t * 2
            hrp.CFrame = CFrame.new(tg.hrp.Position + Vector3.new(math.cos(a) * r, 0, math.sin(a) * r))
            return
        end
    end
    local base = V.vbase
    local y = base.Y + (V.basey or 0) + oy
    if V.voidymin and y < V.voidymin then y = V.voidymin end
    if V.voidymax and y > V.voidymax then y = V.voidymax end
    hrp.CFrame = CFrame.new(base.X + (V.basex or 0) + ox, y, base.Z + (V.basez or 0) + oz)
end

                                                   
local function khOrbitStep(dt)
    local O = KH.og
    local hrp = khRoot()
    if not hrp then return end
    local target = khPick(O.orbittarget or "Closest")
    if not target then return end
    O.oangle = (O.oangle or 0) + math.rad(math.clamp(O.orbitspeed or 90, 5, 720)) * dt * ((O.orbitreverse and -1) or 1)
    if O.orbitrandrad then
        if not O.onextr or os.clock() > O.onextr then
            O.onextr = os.clock() + 1.5
            local lo = math.floor(math.clamp(O.orbitrandmin or 5, 1, 50))
            local hi = math.floor(math.clamp(O.orbitrandmax or 20, 1, 50))
            if hi <= lo then hi = lo + 1 end
            O.ocurrad = math.random(lo, hi)
        end
    else
        O.ocurrad = O.orbitdist or 8
    end
    local r = O.ocurrad or 8
    local a = O.oangle or 0
    local off
    local mode = O.orbitmode
    if mode == "Figure 8" or mode == "Lemniscate" or mode == "Infinity" then
        off = Vector3.new(math.sin(a) * r, 0, math.sin(a * 2) * r * 0.5)
    elseif mode == "Ellipse" then
        off = Vector3.new(math.cos(a) * r, 0, math.sin(a) * r * 0.6)
    elseif mode == "Spiral In" then
        local rr = r * math.abs(math.sin(a * 0.35))
        off = Vector3.new(math.cos(a) * rr, 0, math.sin(a) * rr)
    elseif mode == "Spiral Out" then
        local rr = r * (0.3 + 0.7 * math.abs(math.sin(a * 0.35)))
        off = Vector3.new(math.cos(a) * rr, 0, math.sin(a) * rr)
    elseif mode == "Bounce" then
        off = Vector3.new(math.cos(a) * r, math.abs(math.sin(a * 2)) * r * 0.5, math.sin(a) * r)
    elseif mode == "RandomOrbit" then
        if not O.orand or os.clock() > (O.orandat or 0) then
            O.orandat = os.clock() + 0.5
            O.orand = Vector3.new((math.random() * 2 - 1) * r, 0, (math.random() * 2 - 1) * r)
        end
        off = O.orand or Vector3.zero
    else
        off = Vector3.new(math.cos(a) * r, 0, math.sin(a) * r)
    end
    local axis = O.orbitaxis
    if axis == "XY" then
        off = Vector3.new(off.X, off.Z, 0)
    elseif axis == "YZ" then
        off = Vector3.new(0, off.Z, off.X)
    end
    local desired = target.hrp.Position + off + Vector3.new(O.orbitoffx or 0, O.orbitheight or 0, O.orbitoffz or 0)
    local alpha = math.clamp(dt * ((O.orbitlerp or 30) / 30), 0, 1)
    local pos = hrp.Position:Lerp(desired, alpha)
    hrp.CFrame = CFrame.new(pos)
end

                                                      
local function khPredStep(dt)
    local P = KH.pg
    local hrp = khRoot()
    if not hrp then return end
    local now = os.clock()
    local cooldown = math.max((P.predcooldown or 30) / 1000, 0.01)
    if now - (P.plastdodge or 0) < cooldown then return end
    local danger = math.clamp(P.predradius or 120, 5, 5000)
    for _, e in ipairs(khEnemies()) do
        local rel = hrp.Position - e.hrp.Position
        local dist = rel.Magnitude
        if dist <= danger or P.predinfiniterange then
            local closing = 0
            if e.vel.Magnitude > 0.1 and dist > 0.1 then
                closing = e.vel:Dot(rel.Unit)
            end
            local aiming = false
            if P.predshootdetect and dist > 0.1 then
                local look = e.hrp.CFrame.LookVector
                aiming = look:Dot(rel.Unit) > math.clamp((P.predshootdot or 80) / 100, 0.5, 0.99)
            end
            if closing >= (P.predthreshold or 300) or (aiming and dist <= math.max(P.predshootdist or 100, 10)) then
                P.plastdodge = now
                local v = e.vel
                if v.Magnitude < 1 then v = rel end
                local dir
                if P.predbackstep then
                    dir = -v.Unit
                else
                    dir = Vector3.new(-v.Unit.Z, 0, v.Unit.X)
                end
                local jump = dir * math.clamp((P.preddodge or 80) * (P.predmult or 1), 5, 500)
                if P.predfasttp then
                    hrp.CFrame = CFrame.new(hrp.Position + jump)
                else
                    pcall(function() hrp.AssemblyLinearVelocity = jump * 4 end)
                end
                if P.prednotifyanywhere then
                    khNotify("預測 V2 已閃避 " .. tostring(e.name))
                end
                break
            end
        end
    end
end

                                                          
local function khAntiBaitStep(dt)
    local B = KH.ab
    local hrp = khRoot()
    if not hrp then return end
    local now = os.clock()
    local cd = math.max((B.antibaitcooldown or 2) * 0.1, 0.1)
    if now - (B.ablast or 0) >= cd then
        local range = 500
        if B.antibaitinfiniterange then
            range = math.huge
        elseif B.antibaitinfiniteradius then
            range = math.clamp(B.antibaitinfiniteradius, 100, 50000)
        end
        for _, e in ipairs(khEnemies()) do
            local rel = hrp.Position - e.hrp.Position
            local dist = rel.Magnitude
            if dist <= range and dist > 0.1 then
                local spike = e.vel.Magnitude >= (B.antibaitvelthresh or 200)
                local aiming = false
                if B.antibaitgunpredict then
                    aiming = e.hrp.CFrame.LookVector:Dot(rel.Unit) > math.clamp((B.antibaitgundot or 80) / 100, 0.5, 0.99)
                end
                if spike or aiming then
                    B.ablast = now
                    local mode = B.antibaitdodgemode
                    local v = e.vel
                    if v.Magnitude < 1 then v = rel end
                    local dir
                    if mode == "Away" then
                        dir = rel.Unit
                    elseif mode == "Random" then
                        local a = math.random() * math.pi * 2
                        dir = Vector3.new(math.cos(a), 0, math.sin(a))
                    else
                        dir = Vector3.new(-v.Unit.Z, 0, v.Unit.X)
                    end
                    local jump = dir * math.clamp(B.antibaitdodgedist or 100, 5, 500)
                    hrp.CFrame = CFrame.new(hrp.Position + jump)
                    if B.antibaitnotify then
                        khNotify("反誘餌 V2 已閃避 " .. tostring(e.name))
                    end
                    break
                end
            end
        end
    end
    if B.antibaitbaitenabled then
        if not B.bstallnext or now > B.bstallnext then
            B.bstallnext = now + math.random(2, 5)
            B.bstalluntil = now + ((B.antibaitstalltime or 80) / 1000)
        end
        if B.bstalluntil and now < B.bstalluntil then
            pcall(function() hrp.AssemblyLinearVelocity = Vector3.zero end)
        end
    end
end

                                                            
local function khAAStep(dt)
    local A = KH.aa
    local hrp = khRoot()
    if not hrp then return end
    local now = os.clock()
    local yaw, pitch, roll = 0, 0, 0
    local mode = A.aamode
    if mode == "Spin" then
        A.aangle = (A.aangle or 0) + math.rad(math.clamp(A.aaspeed or 5000, 100, 10000)) * dt
        yaw = math.deg(A.aangle) % 360
    elseif mode == "Jitter" then
        if now - (A.alastj or 0) > 0.06 then
            A.alastj = now
            A.ajy = (math.random() * 2 - 1) * (A.aayawangle or 45)
            A.ajp = (math.random() * 2 - 1) * (A.aapitchangle or 45)
        end
        yaw = A.ajy or 0
        pitch = A.ajp or 0
    elseif mode == "Static" then
        yaw = A.aastaticyaw or 90
        pitch = A.aastaticpitch or 0
    elseif mode == "Up" then
        pitch = -(A.aapitchangle or 45)
    elseif mode == "Down" then
        pitch = A.aapitchangle or 45
    elseif mode == "Side" then
        yaw = A.aayawangle or 45
    elseif mode == "Custom" then
        yaw = A.aacustomyaw or 180
        pitch = A.aacustompitch or 0
    else
        if A.aarandomspeed and now - (A.alastsp or 0) > 0.3 then
            A.alastsp = now
            A.acurrspeed = math.random(100, 5000)
        end
        A.aangle = (A.aangle or 0) + math.rad(A.acurrspeed or A.aaspeed or 5000) * dt
        yaw = math.deg(A.aangle) % 360
    end
    if A.aafakeangle then
        yaw = yaw + (A.aafakeyaw or 45)
        pitch = pitch + (A.aafakepitch or 0)
    end
    if A.aamicrojitter then
        local spd = math.clamp(A.aamicrojitterspd or 30, 1, 120)
        local amp = math.clamp(A.aamicrojitteramp or 5, 0, 45)
        yaw = yaw + math.sin(now * spd) * amp
        pitch = pitch + math.cos(now * spd * 1.3) * amp * 0.5
    end
    if A.aadesyncmode then
        A.adsync = not A.adsync
        local off = A.aadesyncoffset or 180
        yaw = yaw + ((A.adsync and off) or -off)
    end
    if A.aabreathe then
        pitch = pitch + math.sin(now * math.clamp(A.aabreathespeed or 1, 0.1, 10)) * (A.aabreatheamp or 3)
    end
    if A.aarandomflip and math.random() < ((A.aaflipchance or 5) / 100) / 60 then
        A.aflip = not A.aflip
    end
    if A.aflip then
        yaw = yaw + 180
    end
    if A.aarollenabled then
        A.aroll = (A.aroll or 0) + math.rad(math.clamp(A.aarollspeed or 360, 10, 720)) * dt
        roll = math.deg(A.aroll) % 360
    end
    if A.aamultiaxisspin then
        if A.aamultiaxisy then
            A.axy = (A.axy or 0) + math.rad(math.clamp(A.aamultiaxisspeedy or 5400, 100, 10000)) * dt
            yaw = yaw + (math.deg(A.axy) % 360)
        end
        if A.aamultiaxisx then
            A.axx = (A.axx or 0) + math.rad(math.clamp(A.aamultiaxisspeedx or 3600, 100, 10000)) * dt
            pitch = pitch + (math.deg(A.axx) % 360) * 0.2
        end
        if A.aamultiaxisz then
            A.axz = (A.axz or 0) + math.rad(math.clamp(A.aamultiaxisspeedz or 2700, 100, 10000)) * dt
            roll = roll + (math.deg(A.axz) % 360)
        end
    end
    if A.aachaosmode then
        if now - (A.alastc or 0) > math.clamp(A.aachaosinterval or 0.05, 0.01, 1) then
            A.alastc = now
            A.acyaw = (math.random() * 2 - 1) * math.clamp(A.aachaosmaxangle or 180, 10, 360)
        end
        yaw = yaw + (A.acyaw or 0)
    end
    if A.aalookatrandom then
        if now - (A.alastl or 0) > math.clamp(A.aalookatrandominterval or 0.1, 0.01, 1) then
            A.alastl = now
            A.alyaw = math.random(-180, 180)
        end
        yaw = A.alyaw or yaw
    end
    if pitch > 89 then
        pitch = 89
    elseif pitch < -89 then
        pitch = -89
    end
    local pos = hrp.Position
    hrp.CFrame = CFrame.new(pos) * CFrame.Angles(math.rad(pitch), math.rad(yaw), math.rad(roll))
end

                                                               
local function khTransStep(dt)
    local T = KH.tl
    local hrp = khRoot()
    if not hrp then return end
    local now = os.clock()
    if T.translocautododge then
        local rad = math.clamp(T.translocautododgerad or 60, 5, 500)
        for _, e in ipairs(khEnemies()) do
            local rel = hrp.Position - e.hrp.Position
            if rel.Magnitude <= rad and rel.Magnitude > 0.1 then
                hrp.CFrame = CFrame.new(hrp.Position + rel.Unit * rad)
                return
            end
        end
    end
    if T.translocsticktarget then
        local tg = khPick("Closest")
        if tg then
            hrp.CFrame = CFrame.new(tg.hrp.Position + Vector3.new(0, math.clamp(T.translocstickoff or 2, 0, 50), 0))
            return
        end
    end
    local freq = T.translocfreq or 512
    if T.translocrandfreq then
        local lo = math.clamp(T.translocfreqmin or 50, 1, 10000)
        local hi = math.clamp(T.translocfreqmax or 500, 1, 10000)
        if hi < lo then hi = lo end
        freq = math.random(lo, hi)
    end
    freq = math.clamp(freq, 1, 10000)
    T.tt = (T.tt or 0) + dt
    local interval = 1 / freq
    if T.tt < interval then return end
    T.tt = 0
    local dist = math.clamp(T.translocdist or 50000, 1, 50000)
    local lv = hrp.CFrame.LookVector
    local rv = hrp.CFrame.RightVector
    local mode = T.translocmode
    local off = Vector3.zero
    if mode == "Behind" then
        off = -lv * dist
    elseif mode == "Perpendicular" then
        off = rv * dist
    elseif mode == "Above" then
        off = Vector3.new(0, dist, 0)
    elseif mode == "Below" then
        off = Vector3.new(0, -dist, 0)
    elseif mode == "AboveBelow" then
        off = Vector3.new(0, ((math.random(0, 1) == 0) and dist) or -dist, 0)
    elseif mode == "MirrorX" then
        off = Vector3.new(-rv.X, rv.Y, rv.Z) * dist
    elseif mode == "MirrorZ" then
        off = Vector3.new(lv.X, lv.Y, -lv.Z) * dist
    elseif mode == "Diagonal" then
        local a = math.rad(math.clamp(T.translocdiagangle or 45, 0, 360))
        off = (rv * math.cos(a) + lv * math.sin(a)) * dist
    elseif mode == "ScreenEdge" then
        local cam = khCam()
        local vx = (cam and cam.ViewportSize.X) or 1920
        off = rv * ((math.random() < 0.5 and (-vx / 2)) or (vx / 2))
    elseif mode == "Orbit" then
        T.toangle = (T.toangle or 0) + math.rad(math.clamp(T.translocorbitspeed or 90, 1, 1000)) * interval
        local rr = math.clamp(T.translocorbitradius or 50000, 1, 50000)
        off = Vector3.new(math.cos(T.toangle) * rr, 0, math.sin(T.toangle) * rr)
    elseif mode == "ZoneEscape" then
        local rr = math.clamp(T.transloczoneescrad or 200, 1, 5000)
        local a = math.random() * math.pi * 2
        off = Vector3.new(math.cos(a) * rr, 0, math.sin(a) * rr)
    else
        off = lv * dist
    end
    if T.translocmirrorx then
        off = Vector3.new(-off.X, off.Y, off.Z)
    end
    if T.translocmirrorz then
        off = Vector3.new(off.X, off.Y, -off.Z)
    end
    if T.translocwave then
        off = off + Vector3.new(0, math.sin(now * math.clamp(T.translocwavefreq or 2, 0.1, 50)) * math.clamp(T.translocwaveamp or 50000, 1, 50000), 0)
    end
    if T.translocpingpong then
        T.tsign = T.tsign or 1
        if not T.tlastpp or now - T.tlastpp > 0.5 then
            T.tlastpp = now
            T.tsign = -T.tsign
        end
        off = off + lv * math.clamp(T.translocpingpongdist or 50000, 1, 50000) * T.tsign
    end
    if T.transloccascade then
        T.tcasc = (T.tcasc or 0) + 1
        if T.tcasc > 10 then T.tcasc = 0 end
        off = off + Vector3.new(0, T.tcasc * math.clamp(T.transloccascadestep or 50000, 1, 50000), 0)
    end
    if T.translocpulse then
        off = off * (1 + math.sin(now * math.clamp(T.translocpulsespeed or 1, 0.1, 50)) * 0.5)
    end
    if T.translocaltvert then
        T.tav = not T.tav
        off = off + Vector3.new(0, ((T.tav and 1) or -1) * math.clamp(T.translocaltvertamp or 50000, 1, 50000), 0)
    end
    if T.translocjitter then
        off = off + Vector3.new(math.random() - 0.5, math.random() - 0.5, math.random() - 0.5) * math.clamp(T.translocjitteramp or 50000, 0, 50000)
    end
    off = off + Vector3.new(0, math.clamp(T.translocoffy or 0, -50000, 50000), 0)
    local pre = hrp.Position
    local layers = math.floor(math.clamp((T.translocburst and T.translocburstcount) or T.transloclayers or 10, 1, 50))
    for i = 1, layers do
        hrp.CFrame = CFrame.new(pre + off * (i / layers))
    end
    if T.translocfakevel then
        pcall(function()
            hrp.AssemblyLinearVelocity = lv * math.clamp(T.translocfakevelmag or 50000, 1, 50000)
        end)
    end
    if T.translocspinfake then
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, math.rad(math.clamp(T.translocspinspeed or 720, 1, 3600)), 0)
    end
    if T.translocsnapback then
        task.delay(0.03, function()
            local r2 = khRoot()
            if r2 then
                r2.CFrame = CFrame.new(pre)
            end
        end)
    end
end

                                                                
local function khSlingStep(dt)
    local S = KH.sb
    local hrp = khRoot()
    if not hrp then return end
    local target = khPick(S.slingtargetmode or "Closest")
    if not target then return end
    local now = os.clock()
    local mode = S.slingmode
    local tp = target.hrp.Position
    if S.slingusetargetvel then
        tp = tp + target.vel * ((S.slingfollowlead or 15) / 100)
    end
    if mode == "FastTp" then
        local intv = math.max(S.slingfasttpspeed or 0.005, 0.001)
        if now - (S.sftlast or 0) >= intv then
            S.sftlast = now
            local base = math.max(S.slingfasttpoffset or 1.5, 0)
            local jit = S.slingfasttpjitter or 1
            local hgt = math.clamp(S.slingstickheight or 2, 0, 20)
            local a = math.random() * math.pi * 2
            base = base * (0.5 + math.random())
            hrp.CFrame = CFrame.new(tp + Vector3.new(math.cos(a) * base + (math.random() - 0.5) * jit, hgt, math.sin(a) * base + (math.random() - 0.5) * jit))
        end
    else
        local desired = nil
        if mode == "Follow" then
            local lv = hrp.CFrame.LookVector
            local dist = math.clamp(S.slingfollowdist or 2, 0, 30)
            local d2 = tp - lv * dist + Vector3.new(0, S.slingfollowheight or 2, 0)
            local alpha = math.clamp(dt * ((S.slingfollowlerp or 50) / 50), 0, 1)
            desired = hrp.Position:Lerp(d2, alpha)
        elseif mode == "Stalk" then
            local behind = -target.hrp.CFrame.LookVector
            desired = tp + behind * math.clamp(S.slingstalldist or 6, 1, 30) + Vector3.new(0, S.slingstalkheight or 3, 0)
        elseif mode == "Hover" then
            local bob = 0
            if S.slinghoverbob then
                bob = math.sin(now * (S.slinghoverbobspeed or 2)) * (S.slinghoverbobamp or 1)
            end
            desired = tp + Vector3.new(0, (S.slinghoverheight or 8) + bob, 0)
        elseif mode == "TargetStick" then
            desired = tp + Vector3.new(0, math.clamp(S.slingstickheight or 2, 0, 20), 0)
        elseif mode == "OrbitTarget" then
            S.soangle = (S.soangle or 0) + math.rad(math.clamp(S.slingorbitspeed or 200, 1, 1000)) * dt
            local r = math.clamp(S.slingorbitradius or 5, 1, 50)
            desired = tp + Vector3.new(math.cos(S.soangle) * r, S.slingorbitheight or 0, math.sin(S.soangle) * r)
        else
            if not S.sran or now - (S.sranat or 0) > 0.4 then
                S.sranat = now
                local r = math.clamp(S.slingrandradius or 8, 1, 100)
                local a = math.random() * math.pi * 2
                S.sran = tp + Vector3.new(math.cos(a) * r, math.random() * 3, math.sin(a) * r)
            end
            desired = S.sran or tp
        end
        if desired then
            hrp.CFrame = CFrame.new(desired)
        end
    end
    if S.slinghideavatar then
        local tr = math.clamp(S.slinghidetransparency or 1, 0, 1)
        pcall(function()
            local char = LocalPlayer.Character
            if char then
                for _, p in ipairs(char:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.LocalTransparencyModifier = tr
                    end
                end
            end
        end)
    end
    if S.slingautoshoot then
        khAimCamera(tp + Vector3.new(0, 1, 0), dt, 0.08)
        if now - (S.slastshot or 0) >= math.max(S.slingshotcd or 0.01, 0.01) then
            S.slastshot = now
            khFire()
        end
    end
end

                                                        
local function khRiotStep(dt)
    local G = KH.rg
    local hrp = khRoot()
    if not hrp then return end
    local now = os.clock()
    local delay = math.clamp(G.rgspeed or 0.03, 0.01, 0.5)
    if now - (G.rglast or 0) >= delay then
        G.rglast = now
        local lo = math.clamp(G.rgminjump or 10, 1, 100)
        local hi = math.clamp(G.rgmaxjump or 200, 10, 2000)
        if hi < lo then hi = lo + 1 end
        local a = math.random() * math.pi * 2
        local r = lo + math.random() * (hi - lo)
        local hgt = math.random() * math.clamp(G.rgheightvar or 10, 0, 100)
        local pos = hrp.Position + Vector3.new(math.cos(a) * r, hgt, math.sin(a) * r)
        if G.rgmultitp then
            local n = math.floor(math.clamp(G.rgmultitpcount or 3, 2, 10))
            for _ = 1, n do
                hrp.CFrame = CFrame.new(pos + Vector3.new(math.random(-3, 3), 0, math.random(-3, 3)))
            end
        else
            hrp.CFrame = CFrame.new(pos)
        end
        if G.rggroundsnap then
            pcall(function()
                local ray = workspace:Raycast(pos, Vector3.new(0, -500, 0))
                if ray then
                    hrp.CFrame = CFrame.new(ray.Position + Vector3.new(0, 1, 0))
                end
            end)
        end
    end
    if G.rgavoidbullet then
        local bd = math.clamp(G.rgbulletdodge or 40, 5, 200)
        local evade = math.clamp(G.rgevaderange or 30, 0, 100)
        for _, e in ipairs(khEnemies()) do
            local rel = hrp.Position - e.hrp.Position
            if rel.Magnitude <= evade + 60 and rel.Magnitude > 0.1 then
                if e.hrp.CFrame.LookVector:Dot(rel.Unit) > 0.9 then
                    hrp.CFrame = CFrame.new(hrp.Position + rel.Unit * bd)
                    break
                end
            end
        end
    end
    if G.rgphasemode then
        local pi = math.max((G.rgphaseinterval or 20) / 1000, 0.005)
        if now - (G.rgplast or 0) >= pi then
            G.rgplast = now
            hrp.CFrame = CFrame.new(hrp.Position + Vector3.new((math.random() - 0.5) * 20, (math.random() - 0.5) * 20, (math.random() - 0.5) * 20))
        end
    end
    local spin = math.clamp(G.rgspinspeed or 180, 0, 720)
    local axis = G.rgspinaxis or "Y"
    if G.rgrandaxis then
        if not G.rgaxisnext or now > G.rgaxisnext then
            G.rgaxisnext = now + 0.5
            local axes = { "X", "Y", "Z" }
            G.rgaxiscur = axes[math.random(3)]
        end
        axis = G.rgaxiscur or "Y"
    end
    G.rgangle = (G.rgangle or 0) + math.rad(spin) * dt
    local rot
    if axis == "X" then
        rot = CFrame.Angles(G.rgangle, 0, 0)
    elseif axis == "Z" then
        rot = CFrame.Angles(0, 0, G.rgangle)
    else
        rot = CFrame.Angles(0, G.rgangle, 0)
    end
    hrp.CFrame = CFrame.new(hrp.Position) * rot
    if G.rgautoshoot then
        local t = khPick("Crosshair") or khPick("Closest")
        if t then
            khAimCamera(t.hrp.Position + Vector3.new(0, 1, 0), dt, 0.1)
            if now - (G.rgslastshot or 0) >= math.max(G.rgshootcooldown or 0.01, 0.01) then
                G.rgslastshot = now
                khFire()
            end
        end
    end
end

                                                           
local function khRiotAbuserStep(dt)
    local L = KH.ra
    local hrp = khRoot()
    if not hrp then return end
    local target = khPick("Closest")
    if not target then return end
    local now = os.clock()
    local mode = L.ramode or "Stick"
    local tp = target.hrp.Position
    if L.rapredict then
        tp = tp + target.vel * 0.15
    end
    local desired
    if mode == "Bounce" then
        local h = math.abs(math.sin(now * (L.rabouncespd or 8))) * (L.rabounceh or 5)
        desired = tp + Vector3.new(0, h, 0)
    elseif mode == "Orbit" then
        L.raangle = (L.raangle or 0) + math.rad(math.clamp(L.raorbspeed or 200, 10, 1000)) * dt
        local r = math.clamp(L.raorbradius or 5, 1, 50)
        desired = tp + Vector3.new(math.cos(L.raangle) * r, L.raorbheight or 2, math.sin(L.raangle) * r)
    elseif mode == "Phase" then
        local po = math.clamp(L.raphaseoff or 3, 0, 20)
        L.rasign = not L.rasign
        desired = tp + Vector3.new(((L.rasign and po) or -po), L.raheight or 3, 0)
    else
        local cf = target.hrp.CFrame
        desired = cf * CFrame.new(L.raforward or 0, L.raheight or 3, L.raright or 0)
        desired = desired.Position - Vector3.new(0, L.radown or 0, 0)
    end
    if L.rarandoffset then
        desired = desired + Vector3.new((math.random() * 2 - 1) * (L.rarandoffamp or 2), 0, (math.random() * 2 - 1) * (L.rarandoffamp or 2))
    end
    hrp.CFrame = CFrame.new(desired)
    if L.raforceface then
        local cf = target.hrp.CFrame
        hrp.CFrame = CFrame.new(hrp.Position, Vector3.new(cf.Position.X, hrp.Position.Y, cf.Position.Z))
    end
    if L.raspinontarget then
        L.rasangle = (L.rasangle or 0) + math.rad(math.clamp(L.raspinspeed or 360, 10, 720)) * dt
        hrp.CFrame = hrp.CFrame * CFrame.Angles(0, L.rasangle, 0)
    end
    if L.raautoshoot then
        khAimCamera(tp + Vector3.new(0, 1, 0), dt, 0.1)
        if now - (L.ralastshot or 0) >= math.max(L.rashootcd or 0.01, 0.01) then
            L.ralastshot = now
            khFire()
        end
    end
end

                                                   
local function khTick(dt)
    if KH.vg.enabled then pcall(khVoidStep, dt) end
    if KH.og.enabled then pcall(khOrbitStep, dt) end
    if KH.pg.enabled then pcall(khPredStep, dt) end
    if KH.ab.enabled then pcall(khAntiBaitStep, dt) end
    if KH.aa.enabled then pcall(khAAStep, dt) end
    if KH.tl.enabled then pcall(khTransStep, dt) end
    if KH.sb.enabled then pcall(khSlingStep, dt) end
    if KH.rg.enabled then pcall(khRiotStep, dt) end
    if KH.ra.enabled then pcall(khRiotAbuserStep, dt) end
end

local function khAnyEnabled()
    return KH.vg.enabled or KH.og.enabled or KH.pg.enabled
        or KH.ab.enabled or KH.aa.enabled or KH.tl.enabled or KH.sb.enabled
        or KH.rg.enabled or KH.ra.enabled
end

local function khSync()
    if khAnyEnabled() then
        if not KH.conns.main then
            KH.conns.main = RunService.RenderStepped:Connect(khTick)
        end
    else
        if KH.conns.main then
            pcall(function() KH.conns.main:Disconnect() end)
            KH.conns.main = nil
        end
    end
end

local khPanels = {
    VG = KH.vg, OG = KH.og, PG = KH.pg, AB = KH.ab,
    AA = KH.aa, TL = KH.tl, SB = KH.sb, RG = KH.rg, RA = KH.ra,
}

local function khSetPanel(name, on)
    local p = khPanels[name]
    if not p then return end
    p.enabled = on and true or false
    if not p.enabled then
        KH.vg.vbase = nil
    end
    khSync()
end

local function khCfg(name, field, value)
    local p = khPanels[name]
    if not p or field == nil then return end
    p[string.lower(tostring(field))] = value
end

LocalPlayer.CharacterAdded:Connect(function()
    KH.vg.vbase = nil
end)

local function sevenxRegisterKH(env)
    env.SEVENX_KH_SET = khSetPanel
    env.SEVENX_KH_CFG = khCfg
end
sevenxRegisterKH(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterKH(sevenxG) end
    end
end)

local MoveState = {
    wallConn = nil,
    wallSpeed = 50,
    airHeart = nil,
    airCharConn = nil,
    airHum = nil,
    airRoot = nil,
    airPlatform = nil,
    infConn = nil,
    upsideConn = nil,
}

local function moveStopWall()
    if MoveState.wallConn then
        MoveState.wallConn:Disconnect()
        MoveState.wallConn = nil
    end
end

local function moveWallStep()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (root and hum) or hum.Health <= 0 then return end
    local dir = hum.MoveDirection
    if dir.Magnitude < 0.05 then return end
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = { char }
    params.FilterType = Enum.RaycastFilterType.Exclude
    local ok, hit = pcall(function()
        return workspace:Raycast(root.Position, dir.Unit * 3, params)
    end)
    if ok and hit then
        local v = root.AssemblyLinearVelocity
        root.AssemblyLinearVelocity = Vector3.new(v.X, MoveState.wallSpeed, v.Z)
    end
end

local function moveSetWall(on)
    moveStopWall()
    if on then
        MoveState.wallConn = RunService.Heartbeat:Connect(function()
            pcall(moveWallStep)
        end)
    end
end

local function moveSetWallSpeed(value)
    value = tonumber(value)
    if value then
        MoveState.wallSpeed = math.clamp(value, 1, 500)
    end
end

local function airDestroyPlatform()
    if MoveState.airPlatform then
        pcall(function() MoveState.airPlatform:Destroy() end)
        MoveState.airPlatform = nil
    end
end

local function airStop()
    if MoveState.airHeart then
        MoveState.airHeart:Disconnect()
        MoveState.airHeart = nil
    end
    if MoveState.airCharConn then
        MoveState.airCharConn:Disconnect()
        MoveState.airCharConn = nil
    end
    MoveState.airHum = nil
    MoveState.airRoot = nil
    airDestroyPlatform()
end

local function airStart(char)
    airStop()
    char = char or LocalPlayer.Character
    if not char then return end
    MoveState.airHum = char:WaitForChild("Humanoid", 5)
    MoveState.airRoot = char:WaitForChild("HumanoidRootPart", 5)
    if not (MoveState.airHum and MoveState.airRoot) then return end
    MoveState.airCharConn = LocalPlayer.CharacterAdded:Connect(function(newChar)
        task.delay(0.3, function()
            if MoveState.airHeart then
                airStart(newChar)
            end
        end)
    end)
    MoveState.airHeart = RunService.Heartbeat:Connect(function()
        local root = MoveState.airRoot
        local hum = MoveState.airHum
        if not root or not root.Parent or not hum or hum.Health <= 0 then return end
        local d = hum.MoveDirection
        if d.Magnitude < 0.05 then
            airDestroyPlatform()
            return
        end
        if not MoveState.airPlatform then
            local b = Instance.new("Part")
            b.Name = "SevenXAirSlide"
            b.Size = Vector3.new(4, 0.4, 4)
            b.Transparency = 1
            b.Anchored = true
            b.CanCollide = true
            b.CanTouch = false
            b.CanQuery = false
            b.Parent = workspace
            MoveState.airPlatform = b
        end
        MoveState.airPlatform.CFrame = CFrame.new(root.Position - Vector3.new(0, hum.HipHeight + root.Size.Y / 2 + 0.25, 0))
        local v = root.AssemblyLinearVelocity
        local y = v.Y
        if hum.FloorMaterial == Enum.Material.Air then
            y = math.max(y, -90)
        end
        root.AssemblyLinearVelocity = Vector3.new(d.Unit.X * 35, y, d.Unit.Z * 35)
    end)
end

local function moveSetAirSlide(on)
    if on then
        airStart(LocalPlayer.Character)
    else
        airStop()
    end
end

local function moveSetInfJump(on)
    if MoveState.infConn then
        MoveState.infConn:Disconnect()
        MoveState.infConn = nil
    end
    if on then
        MoveState.infConn = UserInputService.JumpRequest:Connect(function()
            local char = LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                hum:ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    end
end

local function moveSetUpside(on)
    if MoveState.upsideConn then
        MoveState.upsideConn:Disconnect()
        MoveState.upsideConn = nil
    end
    if on then
        MoveState.upsideConn = RunService.RenderStepped:Connect(function()
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                root.CFrame = root.CFrame * CFrame.Angles(math.pi, 0, 0)
            end
        end)
    end
end

local function sevenxRegisterMove(env)
    env.SEVENX_MOVE_WALL = moveSetWall
    env.SEVENX_MOVE_WALL_SPEED = moveSetWallSpeed
    env.SEVENX_MOVE_AIRSLIDE = moveSetAirSlide
    env.SEVENX_MOVE_INFJUMP = moveSetInfJump
    env.SEVENX_MOVE_UPSIDE = moveSetUpside
end
sevenxRegisterMove(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterMove(sevenxG) end
    end
end)

local BW = {
    conns = {},
    elapsed = 0,
    riotEnabled = false,
    aaEnabled = false,
    riotCFG = { BEHIND = 10, HEIGHT = 0, RATE = 0.5 },
    aaCFG = { PITCH = "None", ROTATE = 45, TYPE = "None", SPEED = 1500 },
    riotTarget = nil,
    riotLast = 0,
    aaAngle = 0,
    aaSway = 1,
}

local function bwKillConn(key)
    if BW.conns[key] then
        BW.conns[key]:Disconnect()
        BW.conns[key] = nil
    end
end

local function bwGetRoot()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

local function bwGetHum()
    local char = LocalPlayer.Character
    return char and char:FindFirstChildOfClass("Humanoid")
end

local function bwGetClosestEnemy()
    local hrp = bwGetRoot()
    if not hrp then return nil end
    local best, bestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local thrp = plr.Character:FindFirstChild("HumanoidRootPart")
            local thum = plr.Character:FindFirstChildOfClass("Humanoid")
            if thrp and thum and thum.Health > 0 then
                local d = (hrp.Position - thrp.Position).Magnitude
                if d < bestDist then
                    bestDist = d
                    best = plr
                end
            end
        end
    end
    return best
end

local function bwRiotStep()
    if not BW.riotEnabled then return end
    local hrp = bwGetRoot()
    if not hrp then return end

    local now = tick()
    if (now - BW.riotLast) >= BW.riotCFG.RATE or not BW.riotTarget or not BW.riotTarget.Parent then
        BW.riotTarget = bwGetClosestEnemy()
        BW.riotLast = now
    end

    if not BW.riotTarget then return end
    local tchar = BW.riotTarget.Character
    if not tchar then return end
    local thrp = tchar:FindFirstChild("HumanoidRootPart")
    local thum = tchar:FindFirstChildOfClass("Humanoid")
    if not thrp or not thum or thum.Health <= 0 then
        BW.riotTarget = nil
        return
    end

    local look = thrp.CFrame.LookVector
    local behind = Vector3.new(-look.X, 0, -look.Z)
    if behind.Magnitude < 0.05 then
        behind = Vector3.new(0, 0, -1)
    else
        behind = behind.Unit
    end

    local targetPos = thrp.Position + behind * BW.riotCFG.BEHIND + Vector3.new(0, BW.riotCFG.HEIGHT, 0)

    hrp.CFrame = CFrame.new(targetPos, thrp.Position)
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero

    local hum = bwGetHum()
    if hum then
        hum.WalkSpeed = 0
        hum.JumpPower = 0
        hum.JumpHeight = 0
    end
end

local function bwStartRiot()
    bwKillConn("riot")
    BW.riotLast = 0
    BW.riotTarget = nil
    BW.conns.riot = RunService.RenderStepped:Connect(function()
        if not BW.riotEnabled then
            bwKillConn("riot")
            local hum = bwGetHum()
            if hum then hum.WalkSpeed = 16 end
            return
        end
        if BW.voidEnabled then return end
        bwRiotStep()
    end)
end

local function bwStopRiot()
    bwKillConn("riot")
    BW.riotTarget = nil
    local hum = bwGetHum()
    if hum then
        hum.WalkSpeed = 16
        hum.JumpPower = 50
        hum.JumpHeight = 7.2
    end
end

local function bwSetRiot(on)
    BW.riotEnabled = on
    if on then
        bwStartRiot()
    else
        bwStopRiot()
    end
end

local function bwRiotCfg(key, value)
    if key == "BEHIND" then
        value = tonumber(value) or 10
        BW.riotCFG.BEHIND = math.clamp(value, 0, 50)
    elseif key == "HEIGHT" then
        value = tonumber(value) or 0
        BW.riotCFG.HEIGHT = math.clamp(value, 0, 20)
    elseif key == "RATE" then
        value = tonumber(value) or 0.5
        BW.riotCFG.RATE = math.clamp(value, 0.1, 5)
    end
end

local function bwAAStep(dt)
    if not BW.aaEnabled then return end
    local hrp = bwGetRoot()
    if not hrp then return end
    if BW.voidEnabled or BW.riotEnabled then return end

    local pitch = 0
    local p = BW.aaCFG.PITCH
    if p == "Up" then
        pitch = math.rad(-89)
    elseif p == "Down" then
        pitch = math.rad(89)
    elseif p == "Flip" then
        if math.random() > 0.5 then
            pitch = math.rad(-89)
        else
            pitch = math.rad(89)
        end
    end

    local yaw = 0
    local typ = BW.aaCFG.TYPE
    local spd = BW.aaCFG.SPEED
    local rot = BW.aaCFG.ROTATE

    if typ == "Spin" then
        BW.aaAngle = (BW.aaAngle + spd * dt * 0.1) % 360
        yaw = math.rad(BW.aaAngle)
    elseif typ == "Jitter" then
        if math.random() > 0.5 then
            yaw = math.rad(rot)
        else
            yaw = math.rad(-rot)
        end
    elseif typ == "Pixelated" then
        local steps = math.max(math.floor(360 / math.max(rot, 1)), 1)
        BW.aaAngle = (BW.aaAngle + spd * dt * 0.05) % steps
        yaw = math.rad(BW.aaAngle * (360 / steps))
    elseif typ == "Sway" then
        BW.aaAngle = BW.aaAngle + spd * dt * 0.05 * BW.aaSway
        if BW.aaAngle >= rot then
            BW.aaAngle = rot
            BW.aaSway = -1
        elseif BW.aaAngle <= -rot then
            BW.aaAngle = -rot
            BW.aaSway = 1
        end
        yaw = math.rad(BW.aaAngle)
    elseif typ == "Inverter" then
        BW.aaAngle = (BW.aaAngle + spd * dt * 0.08)
        if BW.aaAngle % 2 < 1 then
            yaw = math.rad(rot)
        else
            yaw = math.rad(rot + 180)
        end
    end

    local pos = hrp.Position
    hrp.CFrame = CFrame.new(pos) * CFrame.Angles(pitch, yaw, 0)
end

local function bwStartAA()
    bwKillConn("aa")
    BW.aaAngle = 0
    BW.aaSway = 1
    BW.conns.aa = RunService.RenderStepped:Connect(function(dt)
        if not BW.aaEnabled then
            bwKillConn("aa")
            return
        end
        bwAAStep(dt)
    end)
end

local function bwStopAA()
    bwKillConn("aa")
end

local function bwSetAA(on)
    BW.aaEnabled = on
    if on then
        bwStartAA()
    else
        bwStopAA()
    end
end

local function bwAACfg(key, value)
    if key == "PITCH" or key == "TYPE" then
        if type(value) == "string" then
            BW.aaCFG[key] = value
        end
    elseif key == "ROTATE" then
        value = tonumber(value) or 45
        BW.aaCFG.ROTATE = math.clamp(value, 0, 360)
    elseif key == "SPEED" then
        value = tonumber(value) or 1500
        BW.aaCFG.SPEED = math.clamp(value, 0, 20000)
    end
end

local function sevenxRegisterBW(env)
    env.SEVENX_BW_RIOT = bwSetRiot
    env.SEVENX_BW_RIOT_CFG = bwRiotCfg
    env.SEVENX_BW_AA = bwSetAA
    env.SEVENX_BW_AA_CFG = bwAACfg
end
sevenxRegisterBW(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterBW(sevenxG) end
    end
end)

LocalPlayer.CharacterAdded:Connect(function(c)
    task.delay(0.4, function()
        if BW.riotEnabled then bwStartRiot() end
        if BW.aaEnabled then bwStartAA() end
    end)
end)

LocalPlayer.CharacterRemoving:Connect(function()
    bwKillConn("riot")
    bwKillConn("aa")
    BW.riotTarget = nil
end)


do
local sevenxDunDi = { active = false, conn = nil, lockedY = nil, lastPos = nil, originalY = nil }
local SEVENX_DUNDI_Y_OFFSET = -7
local SEVENX_DUNDI_SPEED = 1.7

local function sevenxDunDiHeartbeat(deltaTime)
    local character = LocalPlayer.Character
    if not (character and character.PrimaryPart) then
        sevenxDunDi.lockedY = nil
        sevenxDunDi.lastPos = nil
        sevenxDunDi.originalY = nil
        return
    end
    local root = character:FindFirstChild("HumanoidRootPart")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    if root and humanoid and humanoid.Health > 0 then
        local currentPos = root.Position
        if sevenxDunDi.active then
            if not sevenxDunDi.lockedY then
                if not sevenxDunDi.originalY then
                    sevenxDunDi.originalY = currentPos.Y
                end
                sevenxDunDi.lockedY = currentPos.Y + SEVENX_DUNDI_Y_OFFSET
            end
            local moveDir = humanoid.MoveDirection
            if moveDir.Magnitude > 0 then
                sevenxDunDi.lastPos = currentPos + (moveDir * (humanoid.WalkSpeed * SEVENX_DUNDI_SPEED) * deltaTime)
            elseif not sevenxDunDi.lastPos then
                sevenxDunDi.lastPos = currentPos
            end
            local rotationComponent = root.CFrame - currentPos
            root.CFrame = CFrame.new(sevenxDunDi.lastPos.X, sevenxDunDi.lockedY, sevenxDunDi.lastPos.Z) * rotationComponent
            root.AssemblyLinearVelocity = Vector3.zero
            root.AssemblyAngularVelocity = Vector3.zero
        else
            sevenxDunDi.lockedY = nil
            sevenxDunDi.lastPos = nil
        end
    else
        sevenxDunDi.lockedY = nil
        sevenxDunDi.lastPos = nil
        sevenxDunDi.originalY = nil
    end
end

local function sevenxDunDiSet(on)
    sevenxDunDi.active = on and true or false
    if sevenxDunDi.conn then
        sevenxDunDi.conn:Disconnect()
        sevenxDunDi.conn = nil
    end
    if sevenxDunDi.active then
        sevenxDunDi.lockedY = nil
        sevenxDunDi.lastPos = nil
        sevenxDunDi.originalY = nil
        sevenxDunDi.conn = RunService.Heartbeat:Connect(sevenxDunDiHeartbeat)
    else
        local character = LocalPlayer.Character
        local root = character and character.FindFirstChild and character:FindFirstChild("HumanoidRootPart")
        if root and sevenxDunDi.originalY then
            local currentPos = root.Position
            root.CFrame = CFrame.new(currentPos.X, sevenxDunDi.originalY + 1, currentPos.Z) * (root.CFrame - currentPos)
        end
        sevenxDunDi.lockedY = nil
        sevenxDunDi.lastPos = nil
        sevenxDunDi.originalY = nil
    end
end

local function sevenxRegisterDunDi(env)
    env.SEVENX_DUNDI_SET = sevenxDunDiSet
end
sevenxRegisterDunDi(getfenv())
pcall(function()
    if getgenv then
        local sevenxG = getgenv()
        if sevenxG then sevenxRegisterDunDi(sevenxG) end
    end
end)
end

do
local sevenxHvhState = {
    gun = false,
    melee = false,
    orbit = false,
    void = false,
    tp = false,
    rage = false,
    settings = { weaponSlot = "Melee", fireRateIdx = 1, rangeIdx = 3, desync = true, underground = false, wswitch = "off", wswitchIv = 2 },
}
local sevenxHvhBackup = {}
local sevenxHvhOrbitConn = nil
local sevenxHvhOrbitAngle = 0
local sevenxHvhVoidOn = false
local sevenxHvhTpConn = nil
local sevenxHvhTpTarget = nil
local sevenxHvhModules = nil
local sevenxHvhRageConn = nil
local sevenxHvhEquipToken = 0
local sevenxHvhKatanaState = {}
local sevenxHvhLastShot = 0
local sevenxHvhUndergroundConn = nil
local sevenxHvhUndergroundY = nil
local sevenxHvhUseItemRemote_cache = nil
local sevenxHvhKnifeCache = {}
local sevenxHvhScanCache = nil
local sevenxHvhScanAt = 0
local sevenxHvhEffectsAt = 0
local sevenxHvhSwitchAt = 0
local sevenxHvhEmptySince = nil
local SEVENX_HVH_FIRES = { 0.0005, 0.005, 0.05, 0.2 }
local SEVENX_HVH_RANGES = { 150, 300, 500, 1000 }
local SEVENX_HVH_SLOT_INDEX = { Primary = 1, Secondary = 2, Melee = 3 }
local SEVENX_HVH_GUN_FIELDS = { ShootSpread = 0, ShootAccuracy = 0, ShootRecoil = 0, ShootCooldown = 0.001, ShootBurstCooldown = 0.001 }
local SEVENX_HVH_MELEE_FIELDS = { AttackCooldown = 0.001, SwingCooldown = 0.001, MeleeCooldown = 0.001, Cooldown = 0.001, RecoveryTime = 0.001, ResetTime = 0.001 }

local function sevenxHvhItems()
    local ok, lib = pcall(function()
        return require(game:GetService("ReplicatedStorage").Modules.ItemLibrary).Items
    end)
    if ok and type(lib) == "table" then
        return lib
    end
    return nil
end

local function sevenxHvhSetStats(kind, on)
    local items = sevenxHvhItems()
    if not items then
        if on then
            warn("[7Xwin] HvH: ItemLibrary not found")
        end
        return
    end
    local fields = kind == "gun" and SEVENX_HVH_GUN_FIELDS or SEVENX_HVH_MELEE_FIELDS
    for _, data in pairs(items) do
        if typeof(data) == "table" then
            for field, value in pairs(fields) do
                if on then
                    if data[field] ~= nil then
                        sevenxHvhBackup[data] = sevenxHvhBackup[data] or {}
                        if sevenxHvhBackup[data][field] == nil then
                            sevenxHvhBackup[data][field] = data[field]
                        end
                        data[field] = value
                    end
                else
                    local old = sevenxHvhBackup[data] and sevenxHvhBackup[data][field]
                    if old ~= nil then
                        data[field] = old
                    end
                end
            end
        end
    end
end

local function sevenxHvhIsEnemy(player)
    if player == LocalPlayer then
        return false
    end
    if LocalPlayer.Team and player.Team then
        return LocalPlayer.Team ~= player.Team
    end
    if LocalPlayer.Neutral or player.Neutral then
        return true
    end
    return player.TeamColor ~= LocalPlayer.TeamColor
end

local function sevenxHvhAlive(player)
    local char = player.Character
    if not char then
        return false
    end
    local hum = char:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0 and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Head")
end

local function sevenxHvhNearest()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then
        return nil
    end
    local best, bestDist
    for _, player in ipairs(Players:GetPlayers()) do
        if sevenxHvhIsEnemy(player) and sevenxHvhAlive(player) then
            local dist = (player.Character.HumanoidRootPart.Position - root.Position).Magnitude
            if not bestDist or dist < bestDist then
                best = player
                bestDist = dist
            end
        end
    end
    return best
end

local function sevenxHvhSetOrbit(on)
    sevenxHvhState.orbit = on and true or false
    if sevenxHvhOrbitConn then
        sevenxHvhOrbitConn:Disconnect()
        sevenxHvhOrbitConn = nil
    end
    if not sevenxHvhState.orbit then
        return
    end
    sevenxHvhOrbitConn = RunService.Heartbeat:Connect(function(deltaTime)
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        local target = sevenxHvhNearest()
        if not target then
            return
        end
        local tRoot = target.Character.HumanoidRootPart
        sevenxHvhOrbitAngle = (sevenxHvhOrbitAngle + 100000000000 * deltaTime) % (2 * math.pi)
        root.CFrame = CFrame.new(tRoot.Position) * CFrame.Angles(0, sevenxHvhOrbitAngle, 0) * CFrame.new(0, 0, 6)
        root.AssemblyLinearVelocity = Vector3.zero
    end)
end

local function sevenxHvhSetVoid(on)
    sevenxHvhState.void = on and true or false
    sevenxHvhVoidOn = sevenxHvhState.void
    if not sevenxHvhVoidOn then
        return
    end
    task.spawn(function()
        while sevenxHvhVoidOn do
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local real = root.CFrame
                root.CFrame = CFrame.new(real.Position.X, -100000000, real.Position.Z)
                RunService.Heartbeat:Wait()
                local char2 = LocalPlayer.Character
                local root2 = char2 and char2:FindFirstChild("HumanoidRootPart")
                if root2 then
                    root2.CFrame = real
                    root2.AssemblyLinearVelocity = Vector3.zero
                end
                RunService.Heartbeat:Wait()
            else
                task.wait(0.1)
            end
        end
    end)
end

local function sevenxHvhSetTp(on)
    sevenxHvhState.tp = on and true or false
    if sevenxHvhTpConn then
        sevenxHvhTpConn:Disconnect()
        sevenxHvhTpConn = nil
    end
    sevenxHvhTpTarget = nil
    if not sevenxHvhState.tp then
        return
    end
    sevenxHvhTpConn = RunService.Heartbeat:Connect(function()
        local char = LocalPlayer.Character
        local root = char and char:FindFirstChild("HumanoidRootPart")
        if not root then
            return
        end
        if not sevenxHvhTpTarget or not sevenxHvhAlive(sevenxHvhTpTarget) then
            sevenxHvhTpTarget = sevenxHvhNearest()
        end
        if not sevenxHvhTpTarget then
            return
        end
        local head = sevenxHvhTpTarget.Character:FindFirstChild("Head")
        if not head then
            sevenxHvhTpTarget = nil
            return
        end
        root.CFrame = head.CFrame * CFrame.new(0, 3, 0)
        root.AssemblyLinearVelocity = Vector3.zero
    end)
end

local function sevenxHvhLoadModules()
    if sevenxHvhModules then
        return sevenxHvhModules
    end
    local ok, result = pcall(function()
        local Storage = game:GetService("ReplicatedStorage")
        local Controllers = LocalPlayer.PlayerScripts:WaitForChild("Controllers", 5)
        return {
            util = require(Storage.Modules.Utility),
            enum = require(Storage.Modules.EnumLibrary),
            fc = require(Controllers.FighterController),
            sc = require(Controllers:WaitForChild("SpectateController", 5)),
        }
    end)
    if ok then
        sevenxHvhModules = result
    else
        warn("[7Xwin] HvH ragebot: modules not found: " .. tostring(result))
    end
    return sevenxHvhModules
end

local SEVENX_HVH_SLOT_LABEL = { Primary = "primary", Secondary = "secondary", Melee = "melee" }

local function sevenxHvhSyncUiWeapon(slot)
    pcall(function()
        local opts = getfenv().Options
        if not opts and getgenv then opts = getgenv().Options end
        local dd = opts and opts["sevenx_hvh_weapon"]
        if dd and dd.SetValue and dd.Value ~= SEVENX_HVH_SLOT_LABEL[slot] then
            dd:SetValue(SEVENX_HVH_SLOT_LABEL[slot])
        end
    end)
end

local function sevenxHvhNextSlot(slot)
    local order = { "Primary", "Secondary", "Melee" }
    for i, s in ipairs(order) do
        if s == slot then
            return order[i % #order + 1]
        end
    end
    return "Primary"
end

local function sevenxHvhEquipWorker()
    sevenxHvhEquipToken = sevenxHvhEquipToken + 1
    local token = sevenxHvhEquipToken
    task.spawn(function()
        while sevenxHvhState.rage and sevenxHvhEquipToken == token do
            local settings = sevenxHvhState.settings
            local mode = settings.wswitch or "off"
            local fc = sevenxHvhModules and sevenxHvhModules.fc
            local fighter = fc and fc.LocalFighter
            local waitTime = 1
            if mode == "cycle" then
                waitTime = 0.5
                local now = os.clock()
                local interval = math.max(tonumber(settings.wswitchIv) or 2, 0.5)
                if now - sevenxHvhSwitchAt >= interval then
                    sevenxHvhSwitchAt = now
                    settings.weaponSlot = sevenxHvhNextSlot(settings.weaponSlot)
                    sevenxHvhSyncUiWeapon(settings.weaponSlot)
                end
            elseif mode == "on empty" then
                waitTime = 0.5
                local equipped = fighter and fighter.EquippedItem
                if equipped then
                    sevenxHvhEmptySince = nil
                else
                    local now = os.clock()
                    sevenxHvhEmptySince = sevenxHvhEmptySince or now
                    if now - sevenxHvhEmptySince >= 0.8 then
                        sevenxHvhEmptySince = nil
                        settings.weaponSlot = sevenxHvhNextSlot(settings.weaponSlot)
                        sevenxHvhSyncUiWeapon(settings.weaponSlot)
                    end
                end
            end
            if fighter then
                pcall(function()
                    fighter:EquipItem(SEVENX_HVH_SLOT_INDEX[settings.weaponSlot] or 3)
                end)
            end
            task.wait(waitTime)
        end
    end)
end

local function sevenxHvhDuelEnemy(player)
    local sc = sevenxHvhModules and sevenxHvhModules.sc
    if not sc or player == LocalPlayer then
        return false
    end
    local ok, result = pcall(function()
        local current = sc.CurrentDuelSubject
        local me = current and current:GetDueler(LocalPlayer)
        local myTeam = me and me:Get("TeamID") or nil
        if myTeam and current and current.Duelers then
            for _, dueler in current.Duelers do
                if dueler.Player == player then
                    return dueler:Get("TeamID") ~= myTeam
                end
            end
        end
        local theirTeam = player:GetAttribute("TeamID")
        local myAttr = LocalPlayer:GetAttribute("TeamID")
        if theirTeam and myAttr then
            return theirTeam ~= myAttr
        end
        return true
    end)
    return ok and result or false
end

local function sevenxHvhUpdateKatanaUsers()
    local fc = sevenxHvhModules and sevenxHvhModules.fc
    if not fc or not fc.Objects then
        return
    end
    for _, fighter in fc.Objects do
        local player = fighter.Player
        if player then
            if not fighter.Entity or not fighter.Entity:IsAlive() or fighter:Get("IsSpectating") then
                sevenxHvhKatanaState[player] = false
            else
                local equipped = fighter.EquippedItem
                local blocking = false
                if equipped and equipped.ViewModel and equipped.ViewModel.Name == "Katana" then
                    blocking = equipped._attack_cooldown and equipped._attack_cooldown > tick() or false
                end
                sevenxHvhKatanaState[player] = blocking
            end
        end
    end
end

local function sevenxHvhFindTarget(maxDist)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then
        return nil, nil, nil
    end
    local best, bestRoot, bestHead, bestDist
    bestDist = maxDist or SEVENX_HVH_RANGES[sevenxHvhState.settings.rangeIdx] or 500
    for _, player in ipairs(Players:GetPlayers()) do
        if sevenxHvhDuelEnemy(player) then
            local pChar = player.Character
            if pChar then
                local pRoot = pChar:FindFirstChild("HumanoidRootPart")
                local head = pChar:FindFirstChild("Head")
                local hum = pChar:FindFirstChildWhichIsA("Humanoid")
                if pRoot and head and hum and hum.Health > 0 then
                    local dist = (root.Position - pRoot.Position).Magnitude
                    if dist < bestDist then
                        bestDist = dist
                        best = player
                        bestRoot = pRoot
                        bestHead = head
                    end
                end
            end
        end
    end
    return best, bestRoot, bestHead
end

local function sevenxHvhIsKnifeItem(item)
    if not item then
        return false
    end
    local viewModels = game:GetService("Workspace"):FindFirstChild("ViewModels")
    if not viewModels then
        return false
    end
    local name = item.Name
    for _, model in viewModels:GetChildren() do
        if model:IsA("Model") and string.find(model.Name, name, 1, true) and string.find(model.Name, "Knife", 1, true) then
            return true
        end
    end
    return false
end

local function sevenxHvhIsKnifeCached(player)
    local now = os.clock()
    local rec = sevenxHvhKnifeCache[player]
    if rec and now - rec.at < 0.25 then
        return rec.isKnife
    end
    local isKnife = sevenxHvhIsKnifeItem(player)
    sevenxHvhKnifeCache[player] = { at = now, isKnife = isKnife }
    return isKnife
end

local function sevenxHvhPlayAttackEffects(item)
    local keywords = { "shoot", "fire", "swing", "attack", "slash", "gunshot", "stab" }
    pcall(function()
        local viewModels = game:GetService("Workspace"):FindFirstChild("ViewModels")
        if not viewModels then
            return
        end
        local itemName = item.Get and item:Get("Name") or nil
        local mine
        for _, model in viewModels:GetChildren() do
            if model:IsA("Model") and string.find(model.Name, LocalPlayer.Name, 1, true) then
                if itemName and string.find(model.Name, tostring(itemName), 1, true) then
                    mine = model
                    break
                end
                mine = mine or model
            end
        end
        if not mine then
            return
        end
        local Debris = game:GetService("Debris")
        for _, sound in mine:GetDescendants() do
            if sound:IsA("Sound") then
                local lower = string.lower(sound.Name)
                for _, word in keywords do
                    if string.find(lower, word, 1, true) then
                        local clone = sound:Clone()
                        clone.Looped = false
                        clone.Parent = sound.Parent or mine
                        clone:Play()
                        Debris:AddItem(clone, math.max(clone.TimeLength, 2) + 1)
                        break
                    end
                end
            end
        end
        local animator = mine:FindFirstChildWhichIsA("Animator", true)
        if animator then
            for _, anim in mine:GetDescendants() do
                if anim:IsA("Animation") then
                    local lower = string.lower(anim.Name)
                    for _, word in keywords do
                        if string.find(lower, word, 1, true) then
                            animator:LoadAnimation(anim):Play()
                            break
                        end
                    end
                end
            end
        end
    end)
end

local function sevenxHvhUseItemRemote()
    local remote = sevenxHvhUseItemRemote_cache
    if remote and remote.Parent then
        return remote
    end
    local ok, found = pcall(function()
        return game:GetService("ReplicatedStorage").Remotes.Replication.Fighter.UseItem
    end)
    if ok and found then
        sevenxHvhUseItemRemote_cache = found
        return found
    end
    return nil
end

local function sevenxHvhRageTick()
    if not sevenxHvhModules then
        return
    end
    local now = os.clock()
    local target, tRoot, head, tHum
    if sevenxHvhScanCache and now - sevenxHvhScanAt < 0.1 then
        local cache = sevenxHvhScanCache
        if cache.hum and cache.hum.Health > 0 and cache.target.Parent then
            target, tRoot, head, tHum = cache.target, cache.root, cache.head, cache.hum
        end
    end
    if not target then
        sevenxHvhUpdateKatanaUsers()
        target, tRoot, head = sevenxHvhFindTarget()
        if target then
            tHum = target.Character and target.Character:FindFirstChildWhichIsA("Humanoid")
            if tHum then
                sevenxHvhScanCache = { target = target, root = tRoot, head = head, hum = tHum }
                sevenxHvhScanAt = now
            end
        else
            sevenxHvhScanCache = nil
        end
    end
    local attackCFrame
    if tRoot and head then
        local position
        if sevenxHvhIsKnifeCached(target) then
            position = (tRoot.CFrame * CFrame.new(0, 6, 0)).Position
        else
            position = (tRoot.CFrame * CFrame.new(0, 1, 2)).Position
        end
        attackCFrame = CFrame.lookAt(position, head.Position)
    end
    if sevenxHvhState.settings.desync and attackCFrame and LocalPlayer.Character then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local real = root.CFrame
            local lin = root.AssemblyLinearVelocity
            local ang = root.AssemblyAngularVelocity
            root.CFrame = attackCFrame
            pcall(RunService.UnbindFromRenderStep, RunService, "__sevenx_hvh_restore")
            RunService:BindToRenderStep("__sevenx_hvh_restore", 101, function()
                root.CFrame = real
                root.AssemblyLinearVelocity = lin
                root.AssemblyAngularVelocity = ang
                RunService:UnbindFromRenderStep("__sevenx_hvh_restore")
            end)
        end
    end
    if not (target and tRoot and head) then
        return
    end
    if sevenxHvhKatanaState[target] then
        return
    end
    local char = LocalPlayer.Character
    if not (char and char:FindFirstChild("HumanoidRootPart")) then
        return
    end
    local fc = sevenxHvhModules.fc
    local fighter = fc and fc.LocalFighter
    if not fighter then
        return
    end
    local equipped = fighter.EquippedItem
    if not equipped then
        return
    end
    local fireRate = SEVENX_HVH_FIRES[sevenxHvhState.settings.fireRateIdx] or 0.0005
    if tick() - sevenxHvhLastShot < fireRate then
        return
    end
    sevenxHvhLastShot = tick()
    local aimCFrame = CFrame.lookAt(attackCFrame and attackCFrame.Position or tRoot.Position, head.Position)
    local jitter = Vector3.new((math.random() - 0.5) * 0.1, (math.random() - 0.5) * 0.1, (math.random() - 0.5) * 0.1)
    local hitPos = head.Position + jitter
    local rel = head.CFrame:ToObjectSpace(CFrame.new(hitPos))
    local util, enum = sevenxHvhModules.util, sevenxHvhModules.enum
    local payload = {}
    local entry = {}
    entry[utf8.char(0)] = util:EncodeCFrame(aimCFrame)
    entry[utf8.char(1)] = util:EncodeCFrame(head.CFrame)
    entry[utf8.char(2)] = head
    entry[utf8.char(3)] = util:EncodeCFrame(rel)
    payload[utf8.char(1)] = entry
    local useItemRemote = sevenxHvhUseItemRemote()
    if not useItemRemote then
        return
    end
    useItemRemote:FireServer(equipped:Get("ObjectID"), enum:ToEnum("StartShooting"), payload, nil)
    if now - sevenxHvhEffectsAt >= 0.15 then
        sevenxHvhEffectsAt = now
        sevenxHvhPlayAttackEffects(equipped)
    end
end

local function sevenxHvhUndergroundStop()
    if sevenxHvhUndergroundY and LocalPlayer.Character then
        local root = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if root then
            local pos = root.Position
            root.CFrame = CFrame.new(pos.X, sevenxHvhUndergroundY, pos.Z) * root.CFrame.Rotation
            root.AssemblyLinearVelocity = Vector3.zero
        end
    end
    sevenxHvhUndergroundY = nil
end

local function sevenxHvhUndergroundSync()
    local want = sevenxHvhState.rage and sevenxHvhState.settings.underground
    if want and not sevenxHvhUndergroundConn then
        sevenxHvhUndergroundConn = RunService.Heartbeat:Connect(function()
            local char = LocalPlayer.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if not root then
                return
            end
            sevenxHvhUndergroundY = sevenxHvhUndergroundY or root.Position.Y
            local pos = root.Position
            root.CFrame = CFrame.new(pos.X, sevenxHvhUndergroundY - 25, pos.Z) * root.CFrame.Rotation
            root.AssemblyLinearVelocity = Vector3.zero
        end)
    elseif not want and sevenxHvhUndergroundConn then
        sevenxHvhUndergroundConn:Disconnect()
        sevenxHvhUndergroundConn = nil
        sevenxHvhUndergroundStop()
    end
end

local function sevenxHvhSetRage(on)
    sevenxHvhState.rage = on and true or false
    if not sevenxHvhState.rage then
        if sevenxHvhRageConn then
            sevenxHvhRageConn:Disconnect()
            sevenxHvhRageConn = nil
        end
        sevenxHvhEquipToken = sevenxHvhEquipToken + 1
        sevenxHvhUndergroundSync()
        return
    end
    if game.GameId ~= 6035872082 then
        warn("[7Xwin] HvH ragebot: wrong game")
        sevenxHvhState.rage = false
        return
    end
    if not sevenxHvhLoadModules() then
        sevenxHvhState.rage = false
        return
    end
    sevenxHvhRageConn = RunService.Heartbeat:Connect(function()
        pcall(sevenxHvhRageTick)
    end)
    sevenxHvhEquipWorker()
    sevenxHvhUndergroundSync()
end

local SEVENX_HVH_API_TABLE = {
    loadModules = function()
        return sevenxHvhLoadModules()
    end,
    modules = function()
        return sevenxHvhModules
    end,