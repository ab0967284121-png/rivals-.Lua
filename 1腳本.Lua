print("[7X.win] script start")

task.spawn(function()
    local isRunning = true
    local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
    local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
    local LocalPlayer = Players.LocalPlayer
    if not LocalPlayer then
        LocalPlayer = Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    end
    unloadHooks = unloadHooks or {}
    pcall(function()
        do

        local feErrorSignal = nil
        local feSuspectName = nil
        local feACScript = nil
        local feOldNamecall = nil

        pcall(function()
            local bypassed = false

            local kKickNames = { "Kick", "kick" }

            local kProtectedProperties = {
                Enabled = true,
                Disabled = false
            }

            local kSlotMap = {
                [69]  = 2,
                [138] = 3,
                [207] = 4,
                [276] = 5,
                [345] = 6,
                [414] = 7,
            }

            local kFilledSub = { 1, 2, 3, 4, 5 }

            local FE_PATTERNS = { "exploit", "cheat", "detect", "ban", "flag", "validate", "integrity", "security", "anticheat", "ac_" }
            feSuspectName = function(name)
                if type(name) ~= "string" then return false end
                local lower = name:lower()
                for _, pat in ipairs(FE_PATTERNS) do
                    if lower:find(pat, 1, true) then return true end
                end
                return false
            end

            local Players = cloneref and cloneref(game:GetService("Players")) or game:GetService("Players")
            local ReplicatedFirst = cloneref and cloneref(game:GetService("ReplicatedFirst")) or game:GetService("ReplicatedFirst")
            local ReplicatedStorage = cloneref and cloneref(game:GetService("ReplicatedStorage")) or game:GetService("ReplicatedStorage")
            local ScriptContext = cloneref and cloneref(game:GetService("ScriptContext")) or game:GetService("ScriptContext")

            local LocalPlayer = Players.LocalPlayer
            feErrorSignal = ScriptContext.Error

            local ac_script = ReplicatedFirst:FindFirstChild("LocalScript3") or ReplicatedFirst:WaitForChild("LocalScript3", 8)
            local remotes_folder = ReplicatedStorage:FindFirstChild("Remotes") or ReplicatedStorage:WaitForChild("Remotes", 8)
            local ac_event = nil
            if remotes_folder then
                ac_event = remotes_folder:FindFirstChild("RemoteEvent") or remotes_folder:WaitForChild("RemoteEvent", 6)
            end
            feACScript = ac_script

            local last = nil
            local first_seen = false
            local hijack_ready = false
            local client_id
            local expected_interval = 0.6
            local min_interval = 0.25
            local ema_alpha = 0.5
            local samples = 0
            local hidden_fn = {}
            setstackhidden = setstackhidden or function(fn_or_level, hidden)
                assert(typeof(hidden) == "boolean", "hidden must be boolean")

                local ok, fn = pcall(function()
                    if typeof(fn_or_level) == "number" then
                        return debug.info(fn_or_level + 2, "f")
                    end
                    return fn_or_level
                end)

                assert(ok and fn, "invalid argument #1 to 'setstackhidden'")
                hidden_fn[fn] = not hidden
            end

            local TrustedFunctions = setmetatable({}, {
                __mode = "k"
            })

            local function TrustFunction(fn)
                if type(fn) == "function" then
                    TrustedFunctions[fn] = true
                end

                return fn
            end

            local function IsTrustedFunction(fn)
                return TrustedFunctions[fn] == true
            end

            local SafeHook = function(hookfn, ...)
                local args = {...}
                local func, inst, metamethod, detour

                if hookfn == hookmetamethod then
                    inst = args[1]
                    metamethod = args[2]
                    detour = args[3]
                else
                    func = args[1]
                    detour = args[2]
                end

                local original_func

                if hookfn == hookfunction and iscclosure and iscclosure(func) then
                    detour = newcclosure(detour)
                end

                if not iscclosure(detour) then
                    detour = newcclosure(detour)
                end

                setstackhidden(detour, true)

                local ok, _ = pcall(function()
                    TrustFunction(detour)

                    if hookfn == hookmetamethod then
                        original_func = hookfn(inst, metamethod, detour)
                    else
                        original_func = hookfn(func, detour)
                    end
                end)

                if not ok then
                    print("[Fallen] protection hook unavailable - partial arm mode")
                end

                return original_func
            end

            local SafeCall = function(func, ...)
                if checkcaller() or type(getthreadidentity) ~= "function" or type(setthreadidentity) ~= "function" then
                    return func(...)
                end

                local old = getthreadidentity()
                if old ~= 2 then
                    setthreadidentity(2)
                end

                local result = {func(...)}

                if old ~= 2 then
                    setthreadidentity(old)
                end

                return table.unpack(result)
            end

            local oldindex
            if ac_script then
                oldindex = SafeHook(hookmetamethod, ac_script, "__index", function(t, k)
                local is_caller = not bypassed and checkcaller()
                if t == ac_script and not is_caller and kProtectedProperties[k] ~= nil then
                    return kProtectedProperties[k]
                end
                if checkcaller() then
                    return oldindex(t, k)
                end
                return SafeCall(oldindex, t, k)
                end)
            end

            local oldnewindex
            if ac_script then
                oldnewindex = SafeHook(hookmetamethod, ac_script, "__newindex", function(t, k, v)
                local is_caller = not bypassed and checkcaller()
                if t == ac_script and not is_caller and kProtectedProperties[k] ~= nil then
                    kProtectedProperties[k] = v
                    if k == "Enabled" then
                        kProtectedProperties["Disabled"] = not v
                    end

                    if k == "Disabled" then
                        kProtectedProperties["Enabled"] = not v
                    end
                    return
                end
                if checkcaller() then
                    return oldnewindex(t, k, v)
                end
                return SafeCall(oldnewindex, t, k, v)
                end)
            end

            client_id = ""
            last = tick()

            local oldfireserver
            if ac_event then
                oldfireserver = SafeHook(hookfunction, ac_event.FireServer, function(self, ...)
                local now = tick()
                local args = {...}

                if not first_seen then
                    first_seen = true
                    local first_arg = args[1]

                    if type(first_arg) == "table" and #first_arg >= 1 and (type(first_arg[1]) == "string" or type(first_arg[1]) == "number") then
                        client_id = tostring(first_arg[1])
                    else
                        client_id = client_id or ""
                    end

                    last = tick()
                    samples = 1
                    hijack_ready = true

                    local res = SafeCall(oldfireserver, self, ...)
                    return res
                end

                local interval = now - (last or now)

                if interval > 0 then
                    if samples == 0 then
                        expected_interval = interval
                    else
                        expected_interval = ema_alpha * interval + (1 - ema_alpha) * expected_interval
                    end

                    samples = samples + 1

                    if expected_interval < min_interval then
                        expected_interval = min_interval
                    end
                end

                local res = SafeCall(oldfireserver, self, ...)
                last = tick()

                return res
                end)
            end

            local BuildSubTable = function()
                local num_empty = math.random(1, 5)
                local empty_map = {}
                local empty_slots = {7}
                empty_map[7] = true

                while #empty_slots < num_empty do
                    local slot = math.random(1, 6)
                    if not empty_map[slot] then
                        empty_map[slot] = true
                        table.insert(empty_slots, slot)
                    end
                end

                table.sort(empty_slots)

                local result = {}
                for i = 1, 7 do
                    if empty_map[i] then
                        result[i] = {}
                    else
                        result[i] = kFilledSub
                    end
                end

                return result, empty_slots
            end

            local ApplyTransforms = function(t, mask, empty_slots)
                local payload = t[1]
                local outer_index = #payload
                local inner_index = empty_slots[math.random(1, #empty_slots)]
                local derived
                local outer_val = payload[outer_index]

                if type(outer_val) == "table" and type(inner_index) == "number" then
                    derived = outer_val[inner_index]
                else
                    for i = outer_index, 1, -1 do
                        if type(payload[i]) ~= "table" then
                            continue
                        end

                        local candidate = payload[i]

                        if type(inner_index) == "number" and candidate[inner_index] ~= nil then
                            derived = candidate[inner_index]
                            break
                        else
                            derived = candidate
                            break
                        end
                    end

                    if derived == nil then
                        derived = {}
                    end
                end

                local written = {}
                local kSlotMapRef = kSlotMap

                for _, value in ipairs(mask) do
                    local slot = kSlotMapRef[value]
                    if slot and not written[slot] then
                        t[slot] = derived
                        written[slot] = true
                    end
                end

                return t
            end

            local BuildPayload = function(challenge, mask)
                local sub_table, empty_slots = BuildSubTable()
                local total_idx = math.random(1, 8)
                local payload = {client_id, buffer and buffer.tostring and buffer.tostring(challenge) or ""}
                local extra_strings = math.random(0, 2)

                for _ = 1, extra_strings do
                    payload[#payload + 1] = ""
                end

                while #payload < (total_idx - 1) do
                    payload[#payload + 1] = math.random(5, 100000)
                end

                payload[#payload + 1] = sub_table

                local t = {
                    payload,
                    {},
                    nil,
                    nil,
                    nil,
                    nil,
                    nil
                }
                return ApplyTransforms(t, mask, empty_slots)
            end

            if ac_event and ac_script then
                task.spawn(function()
                    local arm_deadline = tick() + 10
                    while not hijack_ready and tick() < arm_deadline do
                        task.wait()
                    end
                    if not hijack_ready then
                        return
                    end

                    ac_script.Enabled = false

                ac_event.OnClientEvent:Connect(function(...)
                    last = tick()

                    local t = {...}
                    local challenge = t[1]
                    local index = t[2]
                    local mask = t[3]

                    if typeof(challenge) ~= "buffer" or type(index) ~= "number" or type(mask) ~= "table" then
                        return
                    end

                    local payload = BuildPayload(challenge, mask)
                    task.defer(function()
                        local since_last = tick() - (last or 0)
                        local desired_wait = expected_interval - since_last

                        if desired_wait > 0 then
                            task.wait(desired_wait)
                        end
                        pcall(function()
                            ac_event:FireServer(table.unpack(payload, 1, 5))
                        end)
                        last = tick()
                    end)
                    end)

                    bypassed = true
                    getgenv().FallenBypass = { bypassed = true }
                end)
            end

            for _, name in ipairs(kKickNames) do
                local func = LocalPlayer[name]
                if type(func) ~= "function" then return end

                local oldfunc; oldfunc = SafeHook(hookfunction, func, function(self, ...)
                    if self == LocalPlayer and not checkcaller() then
                        return nil
                    end
                    return oldfunc(self, ...)
                end)
            end

            for _, conn in ipairs(getconnections(ScriptContext.Error)) do
                if not conn.Function then continue end
                if IsTrustedFunction(conn.Function) then continue end
                SafeHook(hookfunction, conn.Function, function(...)
                    return nil
                end)
            end
        end)

        if hookmetamethod and newcclosure and checkcaller then
            feOldNamecall = hookmetamethod(game, "__namecall", newcclosure(function(self, ...)
                local method = getnamecallmethod()
                if not isRunning or checkcaller() or not method then
                    if setnamecallmethod then setnamecallmethod(method) end
                    return feOldNamecall(self, ...)
                end
                local m = method:lower()
                if m == "connect" and self == feErrorSignal then
                    return nil
                end
                if m == "kick" and self == LocalPlayer then
                    return
                end
                if m ~= "fireserver" and m ~= "invokeserver" then
                    if setnamecallmethod then setnamecallmethod(method) end
                    return feOldNamecall(self, ...)
                end
                if feSuspectName and typeof(self) == "Instance" and feSuspectName(self.Name) then
                    return
                end
                if m == "invokeserver" and typeof(self) == "Instance" and self.ClassName == "RemoteFunction" then
                    return self.InvokeServer(self, ...)
                end
                if setnamecallmethod then setnamecallmethod(method) end
                return feOldNamecall(self, ...)
            end))
        end

        table.insert(unloadHooks, function()
            pcall(function()
                if feACScript then feACScript.Enabled = true end
                if getgenv and getgenv().FallenBypass then
                    getgenv().FallenBypass = nil
                end
                if feOldNamecall and hookmetamethod then
                    hookmetamethod(game, "__namecall", feOldNamecall)
                end
            end)
        end)

        end
    end)
    pcall(function()
        pcall(function()
            local lp = Players.LocalPlayer
            local ctrl = lp.PlayerScripts:FindFirstChild("Controllers")
            if ctrl then
                local tc = ctrl:FindFirstChild("TimerController")
                if tc then
                    local tcm = require(tc)
                    if tcm and type(tcm.SetTimeRemaining) == "function" then
                        local origSet = tcm.SetTimeRemaining
                        tcm.SetTimeRemaining = function(self, name, duration, ...)
                            if typeof(duration) ~= "number" then
                                if typeof(name) == "number" then
                                    duration = name
                                    name = "Timer"
                                else
                                    return
                                end
                            end
                            return origSet(self, name, duration, ...)
                        end
                    end
                end

                local fc = ctrl:FindFirstChild("FFlagController")
                if fc then
                    local fcm = require(fc)
                    if fcm and type(fcm._Fetch) == "function" then
                        fcm._Fetch = function(self, ...)
                            local res
                            pcall(function()
                                res = ReplicatedStorage.Remotes.Misc.RequestFFlags:InvokeServer()
                            end)
                            if typeof(res) == "table" then
                                for i, v in pairs(res) do
                                    pcall(function() self:SetFFlag(i, v) end)
                                end
                            end
                        end
                    end
                end
            end
        end)
    end)
end)

task.spawn(function()
    local sevenxUiOk, sevenxUiErr = pcall(function()

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local LocalPlayer = Players.LocalPlayer

local CUSTOM_URL = "https://files.catbox.moe/4fw8hk.txt"
local CONFIG_FILE = "AutoLoadEnabled.txt"
local LANG_FILE = "7XwinLang.txt"
local POS_FILE = "7XwinPos.txt"

local isEnabled = false
if isfile and isfile(CONFIG_FILE) then
    if readfile(CONFIG_FILE) == "true" then isEnabled = true end
end

local function saveState()
    if writefile then writefile(CONFIG_FILE, tostring(isEnabled)) end
end

local lang = "zh"
if isfile and isfile(LANG_FILE) then
    local saved = readfile(LANG_FILE)
    if saved and saved:gsub("%s+", "") == "en" then lang = "en" end
end

local function saveLang()
    if writefile then writefile(LANG_FILE, lang) end
end

local LANG = {
    zh = {
        autoLoad = "自動載入",
        settings = "設定",
        language = "語言"
    },
    en = {
        autoLoad = "AUTO LOAD",
        settings = "Settings",
        language = "Language"
    }
}

local function tr(key)
    return LANG[lang][key]
end

local function getLoaderCode()
    return string.format([[
        task.spawn(function()
            repeat task.wait(0.5) until game:IsLoaded()
            local Players = game:GetService("Players")
            local lp = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
            repeat task.wait(0.5) until lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
            task.wait(1.5)
            local url = "%s"
            if #url > 0 then
                local success, err = pcall(function()
                    loadstring(game:HttpGet(url))()
                end)
                if not success then
                    warn("[AutoLoad] Failed to load: " .. tostring(err))
                end
            end
        end)
    ]], CUSTOM_URL)
end

local function queueScript()
    if not isEnabled then return end
    if #CUSTOM_URL == 0 then return end
    local code = getLoaderCode()
    if queue_on_teleport then pcall(queue_on_teleport, code)
    elseif syn and syn.queue_on_teleport then pcall(syn.queue_on_teleport, code)
    elseif fluxus and fluxus.queue_on_teleport then pcall(fluxus.queue_on_teleport, code) end
end

local T = {
    Background = Color3.fromRGB(12, 12, 12),
    GradientTop = Color3.fromRGB(30, 30, 30),
    GradientBottom = Color3.fromRGB(8, 8, 8),
    Accent = Color3.fromRGB(255, 255, 255),
    AccentGlow = Color3.fromRGB(255, 255, 255),
    Text = Color3.fromRGB(235, 235, 235),
    TextDim = Color3.fromRGB(150, 150, 150),
    Outline = Color3.fromRGB(55, 55, 55),
    FontBold = Enum.Font.GothamBold
}

local HUB_ZH = {
    ["halo"] = "光環",
    ["halo (mode 1)"] = "光環 (模式1)",
    ["wings (mode 2)"] = "翅膀 (模式2)",
    ["wings (mode 3)"] = "翅膀 (模式3)",
    ["wings (mode 4)"] = "翅膀 (模式4)",
    ["halo (mode 5)"] = "光環 (模式5)",
    ["wings (mode 6)"] = "翅膀 (模式6)",
    ["halo color"] = "光環顏色",
    ["wings color"] = "翅膀顏色",
    ["halo intensity"] = "光環強度",
    ["wall walk"] = "爬牆",
    ["wall walk speed"] = "爬牆速度",
    ["infinite double jump (mode 2)"] = "無限二段跳 (模式2)",
    ["infinite jump"] = "無限跳躍",
    ["upside down"] = "倒立",
    ["auto backstab"] = "自動繞背",
    ["backstab distance"] = "繞背距離",
    ["backstab height"] = "繞背高度",
    ["target update rate"] = "目標更新率",
    ["anti aim"] = "基礎反瞄準",
    ["enable anti aim"] = "啟用基礎反瞄準",
    ["anti aim pitch"] = "反瞄準俯仰",
    ["anti aim rotate"] = "反瞄準旋轉量",
    ["anti aim type"] = "反瞄準類型",
    ["anti aim speed"] = "反瞄準速度",
    ["Endpoints"] = "端點",
    ["Fixed"] = "固定",
    ["Static"] = "靜態",
    ["Random"] = "隨機",
    ["Chaos"] = "混沌",
    ["Quantum"] = "量子",
    ["Drift"] = "漂移",
    ["Loop"] = "循環",
    ["Spiral"] = "螺旋",
    ["Spin"] = "旋轉",
    ["Orbit"] = "環繞",
    ["Desync"] = "失同步",
    ["Erratic"] = "狂亂",
    ["Up"] = "上",
    ["Down"] = "下",
    ["Flip"] = "翻轉",
    ["Jitter"] = "抖動",
    ["Pixelated"] = "像素化",
    ["Inverter"] = "反相器",
    ["second ban"] = "第二順位禁用",
    ["movement"] = "移動類型",
    ["heavy on performance with alot of players"] = "玩家過多時效能負擔大",
    ["voided players"] = "虛空玩家",
    ["ALL FORMATTING:"] = "全部格式：",
    ["Hit {NAME} for {DMG} in the {PART}"] = "以 {DMG} 傷害命中 {NAME} 的 {PART}",
    ["main"] = "主選單",
    ["world"] = "世界",
    ["esp"] = "ESP",
    ["visuals"] = "視覺",
    ["character"] = "角色",
    ["misc"] = "其他",
    ["settings"] = "設定",
    ["language"] = "語言",
    ["aimbot"] = "自動瞄準",
    ["silent aim"] = "靜默瞄準",
    ["triggerbot"] = "自動開火",
    ["ragebot"] = "狂暴機器人",
    ["rage"] = "狂暴",
    ["angel halo"] = "天使光環",
    ["angel wings"] = "天使翅膀",
    ["weapons"] = "武器",
    ["priority"] = "優先順序",
    ["options"] = "選項",
    ["flags"] = "標記",
    ["viewmodel"] = "視角模型",
    ["atmosphere"] = "大氣",
    ["bloom"] = "泛光",
    ["sun rays"] = "陽光光束",
    ["weather"] = "天氣",
    ["effects"] = "特效",
    ["hit effects"] = "命中特效",
    ["hit sounds"] = "命中音效",
    ["notify hit"] = "命中通知",
    ["shoot sound"] = "射擊音效",
    ["chat spam"] = "聊天洗頻",
    ["auto queue"] = "自動排隊",
    ["arcade servers"] = "街機伺服器",
    ["ambience"] = "環境音",
    ["color correction"] = "色彩校正",
    ["custom tracers"] = "自訂彈道",
    ["info spoofer"] = "資訊偽造",
    ["name spoofer"] = "名稱偽造",
    ["Menu"] = "選單",
    ["Notifications"] = "通知",
    ["item"] = "物品",
    ["override"] = "覆寫",
    ["Themes"] = "主題",
    ["Background"] = "背景",
    ["Refresh"] = "重新整理",
    ["Refresh list"] = "重新整理列表",
    ["refresh modes"] = "重新整理模式",
    ["load config"] = "載入設定檔",
    ["Load config"] = "載入設定檔",
    ["Load theme"] = "載入主題",
    ["Create config"] = "建立設定檔",
    ["Create theme"] = "建立主題",
    ["Delete config"] = "刪除設定檔",
    ["Delete Theme"] = "刪除主題",
    ["Overwrite config"] = "覆寫設定檔",
    ["Overwrite Theme"] = "覆寫主題",
    ["Copy config to clipboard"] = "複製設定檔至剪貼簿",
    ["Import from clipboard"] = "從剪貼簿匯入",
    ["Set autoload"] = "設定自動載入",
    ["Remove autoload"] = "移除自動載入",
    ["Set Default"] = "設為預設",
    ["Reset Default"] = "重設預設",
    ["Send Notification"] = "發送通知",
    ["preview sound"] = "試聽音效",
    ["Are you sure?"] = "確定嗎？",
    ["Alignment"] = "對齊",
    ["Bar Side"] = "血條方向",
    ["Blur"] = "模糊",
    ["blur"] = "模糊",
    ["Brightness"] = "亮度",
    ["brightness"] = "亮度",
    ["Clip Descendants"] = "裁切子項",
    ["Clip Past Distance"] = "超出距離裁切",
    ["Config list"] = "設定檔列表",
    ["config list"] = "設定檔列表",
    ["Config name"] = "設定檔名稱",
    ["Contrast"] = "對比",
    ["contrast"] = "對比",
    ["Custom theme name"] = "自訂主題名稱",
    ["Custom themes"] = "自訂主題",
    ["Force Color"] = "強制顏色",
    ["Game Mode"] = "遊戲模式",
    ["Infinite"] = "無限",
    ["Item"] = "物品",
    ["Keybind Menu"] = "快捷鍵選單",
    ["Keybind Menu Mode"] = "快捷鍵選單模式",
    ["Keybinds"] = "快捷鍵",
    ["Lock UI"] = "鎖定介面",
    ["Material"] = "材質",
    ["material"] = "材質",
    ["Menu Transparency"] = "選單透明度",
    ["Menu keybind"] = "選單快捷鍵",
    ["Position X"] = "位置 X",
    ["Position Y"] = "位置 Y",
    ["Reflectance"] = "反射率",
    ["Saturation"] = "飽和度",
    ["saturation"] = "飽和度",
    ["Sort Order"] = "排序方式",
    ["Text"] = "文字",
    ["Toggle UI"] = "切換介面",
    ["Transparency"] = "透明度",
    ["transparency"] = "透明度",
    ["add custom text"] = "新增自訂文字",
    ["always backstab"] = "永遠背刺",
    ["ammo"] = "彈藥",
    ["ammo style"] = "彈藥樣式",
    ["animation"] = "動畫",
    ["animation player"] = "動畫播放器",
    ["anti flashbang"] = "防閃光彈",
    ["apply selected to all"] = "套用所選至全部",
    ["arm appearance"] = "手臂外觀",
    ["aspect ratio"] = "長寬比",
    ["attack"] = "攻擊",
    ["attack mode"] = "攻擊模式",
    ["aura"] = "光環",
    ["auto prioritize"] = "自動優先",
    ["auto priority settings"] = "自動優先設定",
    ["auto respawn"] = "自動重生",
    ["auto select"] = "自動選擇",
    ["automatically grab drops"] = "自動拾取掉落物",
    ["ban random map"] = "隨機禁用地圖",
    ["ban weapons"] = "禁用武器",
    ["bounce"] = "彈跳",
    ["bounding mode"] = "邊界模式",
    ["bridge"] = "橋接",
    ["cham settings"] = "Chams 設定",
    ["chams"] = "Chams",
    ["change sound"] = "更換音效",
    ["chat mode"] = "聊天模式",
    ["check scoped if"] = "開鏡時檢查",
    ["closest part"] = "最近部位",
    ["closest part blacklist"] = "最近部位黑名單",
    ["closest position"] = "最近位置",
    ["color"] = "顏色",
    ["copy colors"] = "複製顏色",
    ["cosmetic filter"] = "外觀篩選",
    ["culling mode"] = "剔除模式",
    ["custom animation"] = "自訂動畫",
    ["custom sound"] = "自訂音效",
    ["delay position"] = "延遲位置",
    ["density"] = "密度",
    ["device"] = "裝置",
    ["disable"] = "停用",
    ["disable clothes"] = "隱藏服裝",
    ["disable damage numbers"] = "隱藏傷害數字",
    ["disable game crosshair"] = "隱藏遊戲準心",
    ["disable hit marker"] = "隱藏命中標記",
    ["disable on flash"] = "閃光時停用",
    ["disable textures"] = "停用材質",
    ["distance"] = "距離",
    ["double jump height"] = "二段跳高度",
    ["effects selected"] = "已選特效",
    ["emission"] = "發射",
    ["enable"] = "啟用",
    ["enabled"] = "已啟用",
    ["end"] = "結束",
    ["fade"] = "淡出",
    ["fade style"] = "淡出樣式",
    ["fill"] = "填滿",
    ["fill image"] = "填滿圖片",
    ["fill transparency"] = "填滿透明度",
    ["firerate"] = "射速",
    ["first ban"] = "第一順位禁用",
    ["fixed width scale"] = "固定寬度縮放",
    ["fly"] = "飛行",
    ["fly speed"] = "飛行速度",
    ["font"] = "字型",
    ["font override"] = "字型覆寫",
    ["forget time"] = "遺忘時間",
    ["fov"] = "視野",
    ["fov changer"] = "視野調整",
    ["fov settings"] = "視野設定",
    ["fps"] = "FPS",
    ["full auto"] = "全自動",
    ["glare"] = "眩光",
    ["glow"] = "發光",
    ["grenade options"] = "手榴彈選項",
    ["haze"] = "薄霧",
    ["health lerp"] = "血條插值",
    ["healthbar"] = "血條",
    ["healthbar type"] = "血條類型",
    ["hide"] = "隱藏",
    ["highlight"] = "高亮",
    ["highlight settings"] = "高亮設定",
    ["hit chance"] = "命中率",
    ["ignore if"] = "忽略條件",
    ["ignore protected"] = "忽略受保護玩家",
    ["image"] = "圖片",
    ["in order"] = "依序",
    ["include teammates"] = "包含隊友",
    ["infinite double jump"] = "無限二段跳",
    ["intensity"] = "強度",
    ["inverted"] = "反轉",
    ["item scale"] = "物品縮放",
    ["jump smoothing"] = "跳躍平滑",
    ["length"] = "長度",
    ["lerp"] = "插值",
    ["lifetime"] = "存留時間",
    ["limit distance"] = "限制距離",
    ["local"] = "本機",
    ["manipulated"] = "已操控",
    ["manipulation"] = "操控",
    ["map ban delay"] = "地圖禁用延遲",
    ["maul slam multiplier"] = "重錘猛擊倍率",
    ["max distance"] = "最大距離",
    ["moving healthbar"] = "移動血條",
    ["moving rotation"] = "移動旋轉",
    ["name"] = "名稱",
    ["name type"] = "名稱類型",
    ["no spread"] = "無擴散",
    ["noclip"] = "穿牆",
    ["notify duration"] = "通知持續時間",
    ["object scale"] = "物件縮放",
    ["offset"] = "偏移",
    ["offset x"] = "偏移 X",
    ["offset y"] = "偏移 Y",
    ["other"] = "其他",
    ["outline"] = "外框",
    ["outline transparency"] = "外框透明度",
    ["override fps"] = "覆寫 FPS",
    ["override weapon status"] = "覆寫武器狀態",
    ["part blacklist"] = "部位黑名單",
    ["particle"] = "粒子",
    ["pitch"] = "俯仰",
    ["pitch angle"] = "俯仰角度",
    ["position"] = "位置",
    ["position lerp"] = "位置插值",
    ["preferred material"] = "偏好材質",
    ["preferred weapon"] = "偏好武器",
    ["prefix"] = "前綴",
    ["radius"] = "半徑",
    ["ragebot style"] = "狂暴機器人樣式",
    ["random custom text"] = "隨機自訂文字",
    ["random notify text"] = "隨機通知文字",
    ["rate"] = "頻率",
    ["ratio x"] = "比例 X",
    ["ratio y"] = "比例 Y",
    ["reaction time"] = "反應時間",
    ["reaction time offset"] = "反應時間偏移",
    ["recoil percent"] = "後座力百分比",
    ["remove hit sound"] = "移除命中音效",
    ["remove vignette"] = "移除暗角",
    ["reset offset to default"] = "重設偏移為預設",
    ["reset to defaults"] = "重設為預設值",
    ["resize outline"] = "調整外框大小",
    ["rotation"] = "旋轉",
    ["selected"] = "已選擇",
    ["send notification"] = "發送通知",
    ["shoot attempts"] = "射擊嘗試次數",
    ["shoot delay"] = "射擊延遲",
    ["show cosmetics changer"] = "顯示外觀更換器",
    ["show fov"] = "顯示視野",
    ["show targets"] = "顯示目標",
    ["silent mode"] = "靜默模式",
    ["size"] = "大小",
    ["slices"] = "分段",
    ["slide boost"] = "滑鏟加速",
    ["smoothing"] = "平滑",
    ["sound"] = "音效",
    ["speed"] = "速度",
    ["spoof device"] = "偽造裝置",
    ["spread"] = "擴散",
    ["start"] = "開始",
    ["start position"] = "起始位置",
    ["status"] = "狀態",
    ["style"] = "樣式",
    ["target part"] = "目標部位",
    ["text style"] = "文字樣式",
    ["thickness"] = "粗細",
    ["third person"] = "第三人稱",
    ["threshold"] = "閾值",
    ["timescale"] = "時間縮放",
    ["tracer"] = "彈道",
    ["ui scale"] = "介面縮放",
    ["underground"] = "地下",
    ["velocity"] = "速度向量",
    ["velocity speed"] = "速度值",
    ["viewmodel appearance"] = "視角模型外觀",
    ["visible only"] = "僅可見時",
    ["visualize"] = "視覺化",
    ["void spam"] = "狂暴間隔",
    ["volume"] = "音量",
    ["weapon filter"] = "武器篩選",
    ["weld to player"] = "焊接至玩家",
    ["whitelist"] = "白名單",
    ["wireframe"] = "線框",
    ["x smooth"] = "X 平滑",
    ["y smooth"] = "Y 平滑",
    ["yaw"] = "偏航",
    ["yaw angle"] = "偏航角度",
    ["Head"] = "頭部",
    ["HumanoidRootPart"] = "身體中心",
    ["UpperTorso"] = "上軀幹",
    ["LowerTorso"] = "下軀幹",
    ["LeftHand"] = "左手",
    ["RightHand"] = "右手",
    ["LeftLowerArm"] = "左下臂",
    ["RightLowerArm"] = "右下臂",
    ["LeftUpperArm"] = "左上臂",
    ["RightUpperArm"] = "右上臂",
    ["LeftUpperLeg"] = "左大腿",
    ["RightUpperLeg"] = "右大腿",
    ["LeftLowerLeg"] = "左小腿",
    ["RightLowerLeg"] = "右小腿",
    ["RightFoot"] = "右腳",
    ["LeftFoot"] = "左腳",
    ["Crossbow"] = "弩",
    ["Katana"] = "武士刀",
    ["Sniper"] = "狙擊槍",
    ["Riot Shield"] = "防暴盾",
    ["Smoke Grenade"] = "煙霧彈",
    ["Flashbang"] = "閃光彈",
    ["Grenade"] = "手榴彈",
    ["Molotov"] = "燃燒瓶",
    ["Satchel"] = "炸藥包",
    ["Subspace Tripmine"] = "亞空間詭雷",
    ["gun"] = "槍械",
    ["custom"] = "自訂",
    ["primary"] = "主武器",
    ["reserve"] = "備用",
    ["silent"] = "靜默",
    ["none"] = "無",
    ["Heavy Rain"] = "大雨",
    ["computer"] = "電腦",
    ["smallest pixel"] = "最小像素",
    ["fortnite damage"] = "Fortnite 傷害",
    ["shrink fade"] = "縮小淡出",
    ["extended custom"] = "延伸自訂",
    ["extended random"] = "延伸隨機",
    ["no delay between targets"] = "目標間不延遲",
    ["position on target"] = "目標上的位置",
    ["position on barrel"] = "槍管上的位置",
    ["anti katana"] = "反武士刀",
    ["katana deflecting"] = "武士刀格檔",
    ["sway"] = "搖擺",
    ["wrap"] = "包裹",
    ["skin"] = "皮膚",
    ["charm"] = "飾品",
    ["clothing"] = "服裝",
    ["decals"] = "貼圖",
    ["arm"] = "手臂",
    ["Plastic"] = "塑膠",
    ["SmoothPlastic"] = "光滑塑膠",
    ["Neon"] = "霓虹",
    ["Metal"] = "金屬",
    ["DiamondPlate"] = "防滑板",
    ["Foil"] = "箔片",
    ["Glass"] = "玻璃",
    ["Granite"] = "花崗岩",
    ["Marble"] = "大理石",
    ["Concrete"] = "混凝土",
    ["Slate"] = "石板",
    ["Brick"] = "磚",
    ["Fabric"] = "纖維",
    ["Grass"] = "草地",
    ["Ice"] = "冰",
    ["ForceField"] = "力場",
    ["CorrodedMetal"] = "鏽蝕金屬",
    ["Sand"] = "沙",
    ["Snow"] = "雪",
    ["Mud"] = "泥漿",
    ["Ground"] = "地面",
    ["Limestone"] = "石灰岩",
    ["Basalt"] = "玄武岩",
    ["Asphalt"] = "瀝青",
    ["Pavement"] = "鋪路石",
    ["Pebble"] = "鵝卵石",
    ["Rock"] = "岩石",
    ["Salt"] = "鹽",
    ["Sandstone"] = "砂岩",
    ["CrackedLava"] = "裂紋熔岩",
    ["Glacier"] = "冰川",
    ["LeafyGrass"] = "茂草",
    ["Shows Keybinds"] = "顯示快捷鍵",
    ["affects the size of the esp"] = "影響 ESP 的大小",
    ["assuming they are jumping, overrides y smooth"] = "假設目標跳躍中，覆寫 Y 平滑",
    ["automatically respawns when you die"] = "死亡時自動重生",
    ["bounce speed"] = "彈跳速度",
    ["chats go in order of creation, not randomly"] = "訊息依建立順序發送，而非隨機",
    ["copys the colors from your current theme"] = "從目前主題複製顏色",
    ["disables the corners darkening when you aim down sight"] = "停用開鏡時的角落變暗效果",
    ["enables skeleton outline"] = "啟用骨架外框",
    ["end position of the animation"] = "動畫結束位置",
    ["forces every item to be a certain status"] = "強制所有物品為指定狀態",
    ["forces the notification colors based on the config, not the theme"] = "依設定檔而非主題強制通知顏色",
    ["get the id from the url in roblox marketplace"] = "從 Roblox 商城的網址取得 ID",
    ["grabs ammo/health drops automatically"] = "自動拾取彈藥／生命掉落物",
    ["hides you in the floor"] = "將你藏入地板",
    ["how far it will bounce"] = "彈跳距離",
    ["how fast the size scales up"] = "大小放大速度",
    ["how long it stays in void for"] = "停留在虛空的時間",
    ["how many times it will try to fire your weapon"] = "嘗試開火的次數",
    ["how the ragebot fights, defaulting to gun if not possible"] = "狂暴機器人的戰鬥方式，無法時預設使用槍械",
    ["how the text is positioned"] = "文字定位方式",
    ["if applicable, adds a outline to the tracer"] = "如適用，為彈道加上外框",
    ["if applicable, sets the texture length"] = "如適用，設定材質長度",
    ["if emission is at 0, doesnt do anything"] = "發射值為 0 時無作用",
    ["if enabled, redirects bullets visually"] = "啟用時視覺上重新導向子彈",
    ["if enabled, will hide notifications past a certain point"] = "啟用時超過一定數量後隱藏通知",
    ["if pulse is enabled, uses this as the max before flipping"] = "若啟用脈衝，翻轉前的最大值",
    ["if ragebot is enabled, this will show"] = "狂暴機器人啟用時顯示",
    ["if your target is manipulated, this will show"] = "目標被操控時顯示",
    ["inverts the selected wrap"] = "反轉所選包裹",
    ["only if moving rotation is on"] = "僅在移動旋轉啟用時",
    ["overrides the viewmodels update rate"] = "覆寫視角模型更新率",
    ["prioritizes players for ragebot"] = "為狂暴機器人排定玩家優先順序",
    ["rotation speed"] = "旋轉速度",
    ["selecting too many can affect performance"] = "選取過多可能影響效能",
    ["sends a notification when a player is added to the priority"] = "玩家加入優先清單時發送通知",
    ["set how auto priority will target"] = "設定自動優先的目標方式",
    ["silent aim must be enabled, overrides closest part"] = "需先啟用靜默瞄準，覆寫最近部位",
    ["skeleton thickness"] = "骨架粗細",
    ["start offset x"] = "起始偏移 X",
    ["start offset y"] = "起始偏移 Y",
    ["start position of the animation"] = "動畫起始位置",
    ["the amount of time attacking before hiding again"] = "攻擊後再次隱藏前的時間",
    ["the delay between each shot"] = "每次射擊間的延遲",
    ["the material (if used) for the effects"] = "特效使用的材質",
    ["the range used to generate a random reaction time offset"] = "產生隨機反應時間偏移的範圍",
    ["the script persists"] = "腳本持續運作",
    ["the width multiplier of the fixed bounding mode"] = "固定邊界模式的寬度倍率",
    ["time it takes to use reaction time assuming you had a target"] = "假設有目標時套用反應時間所需時間",
    ["ui/notifications dont show on load"] = "載入時不顯示介面／通知",
    ["visible only during day"] = "僅白天顯示",
    ["which weapon the ragebot will use first"] = "狂暴機器人優先使用的武器",
    ["Paste config here..."] = "貼上設定檔…",
    ["ex: {NAME}, {DMG}, {PART}"] = "例：{NAME}、{DMG}、{PART}",
    ["message..."] = "訊息…",
    ["id... (ex: 4049646104)"] = "ID…（例：4049646104）",
    ["grenade launcher..."] = "榴彈發射器…",
    ["music player"] = "音樂播放器",
    ["dun di"] = "頓地",
    ["hvh rage"] = "HvH 狂暴",
    ["hvh rage settings"] = "HvH 狂暴 設定",
    ["fast fire 2"] = "快速射擊2",
    ["fast melee 2"] = "快速近戰2",
    ["orbit"] = "環繞",
    ["void spam 2"] = "虛空連刷",
    ["tp to enemy"] = "傳送至敵人",
    ["ragebot 2"] = "Ragebot（不建議）",
    ["weapon"] = "武器",
    ["melee"] = "近戰",
    ["secondary"] = "副武器",
    ["weapon switch"] = "武器切換",
    ["switch interval"] = "切換間隔",
    ["off"] = "關閉",
    ["auto cycle"] = "自動循環",
    ["on empty"] = "空倉切換",
    ["fire rate"] = "射速",
    ["desync"] = "Desync",
    ["exploits 2"] = "漏洞2",
    ["melee cooldown"] = "近戰冷卻",
    ["dash cooldown"] = "衝刺冷卻",
    ["faster reload"] = "快速換彈",
    ["medkit"] = "急救包",
    ["medkit hide"] = "急救包隱藏",
    ["health"] = "血量",
    ["nebula counter"] = "Nebula 計數器",
    ["counter"] = "計數器",
    ["mode"] = "模式",
    ["ue counter"] = "UE 計數器",
    ["kicia counter"] = "Kicia 計數器",
    ["solix counter"] = "Solix 計數器",
    ["hud"] = "HUD",
    ["nebula ue"] = "Nebula UE 設定",
    ["nebula kicia"] = "Nebula Kicia/Solix 設定",
    ["void speed"] = "虛空速度",
    ["target legits"] = "目標真人",
    ["target bots"] = "目標作弊者",
    ["max legits"] = "真人上限",
    ["legit delay"] = "真人延遲",
    ["stay"] = "停留",
    ["gap"] = "間隔",
    ["lead"] = "前置",
    ["cycle"] = "週期",
    ["fly window"] = "飛行窗口",
    ["boost"] = "爆發",
    ["boost rate"] = "爆發頻率",
    ["fly speed"] = "飛行速度",
    ["zigzag amp"] = "鋸齒幅度",
    ["zigzag freq"] = "鋸齒頻率",
    ["depth"] = "深度",
    ["kill sound"] = "擊殺音效",
    ["yabu unlock"] = "Yabu 解鎖",
    ["unlock all"] = "解鎖全部",
    ["unlock weapons"] = "解鎖全部武器",
    ["riot abuser"] = "Riot 濫用者",
    ["riot invincible"] = "Riot 無敵",
    ["riot shield back angle bypass"] = "Riot 盾牌背角繞過",
    ["rivals hitbox size"] = "Rivals 判定箱大小",
    ["rivals hitbox expansion"] = "Rivals 判定箱擴展",
    ["rivals layer"] = "Rivals 圖層",
    ["rivals mode"] = "Rivals 模式",
    ["rivals mode (ref)"] = "Rivals 模式 (參考)",
    ["rivals distance"] = "Rivals 距離",
    ["rivals frequency"] = "Rivals 頻率",
    ["tp delta (stud)"] = "TP 差值 (stud)",
    ["tp interval (s)"] = "TP 間隔 (秒)",
    ["v shape"] = "V型曲線",
    ["x offset"] = "X 偏移",
    ["y max"] = "Y 上限",
    ["y min"] = "Y 下限",
    ["y offset"] = "Y 偏移",
    ["z offset"] = "Z 偏移",
    ["rise depth max"] = "上升深度上限",
    ["rise depth min"] = "上升深度下限",
    ["rise frequency"] = "上升頻率",
    ["bottom offset"] = "下方偏移",
    ["desync yaw offset"] = "不同步偏航偏移",
    ["desync mode"] = "不同步模式",
    ["pingpong"] = "乒乓",
    ["pingpong distance"] = "乒乓距離",
    ["alternate vertical"] = "交替垂直",
    ["alternate vertical amplitude"] = "交替垂直幅度",
    ["notify at any distance"] = "任意距離皆通知",
    ["position offset"] = "位置偏移",
    ["bass boost"] = "低音增強",
    ["use target speed"] = "使用目標速度",
    ["pitch jitter"] = "俯仰抖動",
    ["offset mode"] = "偏移模式",
    ["offset distance"] = "偏移距離",
    ["yaw jitter"] = "偏航抖動",
    ["dwell time (ms)"] = "停滯時間 (毫秒)",
    ["detect enemy fire"] = "偵測敵人開火",
    ["fake pitch offset"] = "偽造俯仰偏移",
    ["fake yaw offset"] = "偽造偏航偏移",
    ["fake layer"] = "偽造圖層",
    ["fake angle"] = "偽造角度",
    ["fake speed"] = "偽造速度",
    ["fake speed magnitude"] = "偽造速度大小",
    ["fake lock time (ms)"] = "偽造鎖定時間 (毫秒)",
    ["fallback radius"] = "備用半徑",
    ["fallback character origin"] = "備用角色原點",
    ["fallback random factor"] = "備用隨機係數",
    ["tp delay (s)"] = "傳送延遲 (秒)",
    ["prioritize cheaters"] = "優先鎖定駭客",
    ["cooldown (x0.1s)"] = "冷卻 (x0.1秒)",
    ["cooldown (ms)"] = "冷卻 (毫秒)",
    ["use health lead"] = "利用血量提前量",
    ["front offset"] = "前方偏移",
    ["advance depth max"] = "前進深度上限",
    ["advance depth min"] = "前進深度下限",
    ["advance frequency"] = "前進頻率",
    ["animation detect"] = "動畫偵測",
    ["zone escape"] = "區域逃脫",
    ["zone escape radius"] = "區域逃脫半徑",
    ["radius (b)"] = "半徑 (B)",
    ["danger radius"] = "危險半徑",
    ["reaction time (x0.01s)"] = "反應時間 (x0.01秒)",
    ["reaction mode"] = "反應模式",
    ["reaction steps"] = "反應階梯",
    ["anti flight protection"] = "反擊飛保護",
    ["anti aim"] = "反瞄準",
    ["anti aim utilities"] = "反瞄準實用選項",
    ["anti bait v2"] = "反誘餌 V2",
    ["anti kick (ref)"] = "反踢出 (參考)",
    ["right offset"] = "右方偏移",
    ["zero speed on snap"] = "吸附時速度歸零",
    ["breathe amplitude"] = "呼吸幅度",
    ["breathe effect"] = "呼吸效果",
    ["breathe speed"] = "呼吸速度",
    ["enable riot abuser"] = "啟用 Riot 濫用者",
    ["enable riot invincible"] = "啟用 Riot 無敵",
    ["enable anti aim"] = "啟用反瞄準",
    ["enable anti bait v2"] = "啟用反誘餌 V2",
    ["enable slingshot bypass v2"] = "啟用投石索繞過 V2",
    ["enable orbit"] = "啟用環繞",
    ["enable teleport"] = "啟用瞬移",
    ["enable void"] = "啟用虛空",
    ["enable prediction v2"] = "啟用預測 V2",
    ["bounce (prerender)"] = "回彈 (PreRender)",
    ["backtrack window (ms)"] = "回溯窗口 (毫秒)",
    ["underground/void y resolver"] = "地下/虛空 Y 軸解析器",
    ["ground snap"] = "地面貼合",
    ["base x"] = "基礎 X",
    ["base y"] = "基礎 Y",
    ["base z"] = "基礎 Z",
    ["base radius"] = "基礎半徑",
    ["enhanced mode"] = "增強模式",
    ["multi teleport"] = "多次傳送",
    ["multi tp delay (ms)"] = "多次傳送延遲 (毫秒)",
    ["multi tp count"] = "多次傳送次數",
    ["multi target"] = "多目標",
    ["multiaxis x"] = "多軸 X",
    ["multiaxis x speed"] = "多軸 X 速度",
    ["multiaxis y"] = "多軸 Y",
    ["multiaxis y speed"] = "多軸 Y 速度",
    ["multiaxis z"] = "多軸 Z",
    ["multiaxis z speed"] = "多軸 Z 速度",
    ["multiaxis spin"] = "多軸旋轉",
    ["multipoint hitbox fallback"] = "多點判定箱備用",
    ["multipoint dodge"] = "多點閃避",
    ["threat score"] = "威脅評分",
    ["bullet dodge distance"] = "子彈閃避距離",
    ["shoot cooldown (s)"] = "射擊冷卻 (秒)",
    ["shoot frames"] = "射擊幀數",
    ["ray fire line"] = "射線火線",
    ["diagonal"] = "對角線",
    ["diagonal angle"] = "對角角度",
    ["force face target"] = "強制面向目標",
    ["on mag empty"] = "彈匣清空時",
    ["bounce height"] = "彈跳高度",
    ["rainbow spectrum bar"] = "彩虹頻譜條",
    ["retreat dodge"] = "後撤閃避",
    ["micro jitter"] = "微抖動",
    ["micro jitter amplitude"] = "微抖動幅度",
    ["micro jitter speed"] = "微抖動速度",
    ["fast teleport"] = "快速傳送",
    ["fast teleport (ref)"] = "快速傳送 (參考)",
    ["fast tp count"] = "快速傳送次數",
    ["fast tp count (ref)"] = "快速傳送次數 (參考)",
    ["fast tp interval (s)"] = "快速傳送間隔 (秒)",
    ["fast tp interval (s) (ref)"] = "快速傳送間隔 (秒) (參考)",
    ["fast burst packets"] = "快速連發封包",
    ["ignore collision"] = "忽略碰撞",
    ["hover offset"] = "懸浮偏移",
    ["hover offset (ref)"] = "懸浮偏移 (參考)",
    ["hover bobbing"] = "懸浮起伏",
    ["hover bobbing amplitude"] = "懸浮起伏幅度",
    ["hover bobbing speed"] = "懸浮起伏速度",
    ["hover height"] = "懸浮高度",
    ["projectile destroyer"] = "投射物破壞者",
    ["slingshot bypass v2"] = "投石索繞過 V2",
    ["jitter amplitude"] = "抖動幅度",
    ["jitter amount"] = "抖動量",
    ["gun lead (x0.01s)"] = "持槍提前量 (x0.01秒)",
    ["gun aim threshold (%)"] = "持槍瞄準門檻 (%)",
    ["gun dodge cooldown (ms)"] = "持槍閃避冷卻 (毫秒)",
    ["gun dodge distance"] = "持槍閃避距離",
    ["gun prediction dodge"] = "持槍預測閃避",
    ["lead (x0.01s)"] = "提前量 (x0.01秒)",
    ["reload"] = "換彈",
    ["swap"] = "換槍",
    ["swap or reload"] = "換槍或換彈",
    ["control radius (stud)"] = "操縱半徑 (stud)",
    ["attack range"] = "攻擊範圍",
    ["enemy bullet speed"] = "敵人子彈速度",
    ["method"] = "方式",
    ["random within radius"] = "於半徑內隨機",
    ["spin on target"] = "於目標上旋轉",
    ["spin fake"] = "旋轉偽造",
    ["spin fake speed"] = "旋轉偽造速度",
    ["rotation axis"] = "旋轉軸",
    ["rotation speed (deg/s)"] = "旋轉速度 (度/秒)",
    ["max jump range"] = "最大跳躍範圍",
    ["max random radius"] = "最大隨機半徑",
    ["min jump range"] = "最小跳躍範圍",
    ["min random radius"] = "最小隨機半徑",
    ["mode & target lock"] = "模式與目標鎖定",
    ["weapon priority"] = "武器優先順序",
    ["katana parry counter"] = "武士刀格擋反制",
    ["zero speed"] = "歸零速度",
    ["multi tp per frame"] = "每幀多次傳送",
    ["wave amplitude"] = "波浪幅度",
    ["wave style"] = "波浪樣式",
    ["wave frequency"] = "波浪頻率",
    ["gaze interval (s)"] = "注視間隔 (秒)",
    ["gaze random direction"] = "注視隨機方向",
    ["chaos (%)"] = "混亂度 (%)",
    ["chaos max angle"] = "混亂最大角度",
    ["chaos mode"] = "混亂模式",
    ["chaos interval (s)"] = "混亂間隔 (秒)",
    ["no tp fake self (ref)"] = "無 TP 偽造自身 (參考)",
    ["no tp hitbox size"] = "無 TP 判定箱大小",
    ["no tp instant hit override"] = "無 TP 即中覆蓋",
    ["no tp origin fake (ref)"] = "無 TP 原點偽造 (參考)",
    ["no tp shot redirect"] = "無 TP 射擊重定向",
    ["no tp range"] = "無 TP 射程",
    ["no tp raycast patch"] = "無 TP 射線檢測修補",
    ["no tp latency compensation"] = "無 TP 延遲補償",
    ["no tp recoil (ref)"] = "無 TP 後座力 (參考)",
    ["no tp projectile follow (ref)"] = "無 TP 投射物跟隨 (參考)",
    ["no tp spread (ref)"] = "無 TP 擴散 (參考)",
    ["no tp mode (anti patch)"] = "無 TP 模式 (反修補)",
    ["no tp weapon range"] = "無 TP 武器射程",
    ["no tp infinite range"] = "無 TP 無限射程",
    ["no tp target lock"] = "無 TP 目標鎖定",
    ["no tp wallbang (ref)"] = "無 TP 穿牆射擊 (參考)",
    ["no tp instant hit (ref)"] = "無 TP 立即命中 (參考)",
    ["no tp network ownership"] = "無 TP 網路所有權",
    ["no tp auto fire"] = "無 TP 自動射擊",
    ["no tp aim assist"] = "無 TP 自瞄輔助",
    ["no tp look vector"] = "無 TP 視線向量",
    ["no tp speed compensation"] = "無 TP 速度補償",
    ["no tp gravity compensation"] = "無 TP 重力補償",
    ["no tp silent aim"] = "無 TP 靜默瞄準",
    ["massless character"] = "無質量角色",
    ["infinite radius (stud)"] = "無限半徑 (stud)",
    ["infinite range (ref)"] = "無限射程 (參考)",
    ["infinite range anti bait"] = "無限射程反誘餌",
    ["infinite range prediction"] = "無限射程預測",
    ["orbit fake"] = "環繞偽造",
    ["orbit radius"] = "環繞半徑",
    ["orbit speed"] = "環繞速度",
    ["orbit height"] = "環繞高度",
    ["screen edge"] = "畫面邊緣",
    ["target"] = "目標",
    ["target priority"] = "目標優先順序",
    ["phase offset"] = "相位偏移",
    ["phase mode"] = "相位模式",
    ["phase interval (ms)"] = "相位間隔 (毫秒)",
    ["aim strength (ref)"] = "瞄準強度 (參考)",
    ["aim threshold (%)"] = "瞄準門檻 (%)",
    ["teleport core"] = "瞬移核心",
    ["min tp count to confirm"] = "確認所需最少傳送次數",
    ["notify on bait confirmed"] = "確認誘餌成功時通知",
    ["stability"] = "穩定性",
    ["wallbang v2 sphere solver"] = "穿牆 V2 球面求解器",
    ["wallbang phase"] = "穿牆相位",
    ["wallbang & massless"] = "穿牆與無質量",
    ["penetrate (bounce)"] = "穿透 (回彈)",
    ["precise auto fire"] = "精準自動射擊",
    ["network ownership fix"] = "網路所有權修正",
    ["emergency jitter centroid resolver"] = "緊急抖動質心解析器",
    ["bypass anticheat (ref)"] = "繞過反作弊 (參考)",
    ["roll axis spin"] = "翻滾軸旋轉",
    ["roll speed (deg/s)"] = "翻滾速度 (度/秒)",
    ["flip chance (%)"] = "翻轉機率 (%)",
    ["pulse"] = "脈衝",
    ["pulse amplitude"] = "脈衝幅度",
    ["pulse speed"] = "脈衝速度",
    ["auto fire"] = "自動射擊",
    ["auto fire (ref)"] = "自動射擊 (參考)",
    ["auto fire range"] = "自動射擊範圍",
    ["auto fire range (ref)"] = "自動射擊範圍 (參考)",
    ["auto aim target"] = "自動瞄準目標",
    ["auto aim target (ref)"] = "自動瞄準目標 (參考)",
    ["auto dodge"] = "自動閃避",
    ["auto dodge radius"] = "自動閃避半徑",
    ["custom yaw"] = "自訂偏航",
    ["custom pitch"] = "自訂音調",
    ["void control"] = "虛空控制",
    ["dash cooldown (ms)"] = "衝刺冷卻 (毫秒)",
    ["character origin"] = "角色原點",
    ["bait reaction window (ms)"] = "誘餌反應窗口 (毫秒)",
    ["bait delay"] = "誘餌拖延",
    ["bait enemy fire"] = "誘騙敵人開火",
    ["stalk behind"] = "跟蹤於背後",
    ["stalk distance"] = "跟蹤距離",
    ["stalk height"] = "跟蹤高度",
    ["follow smooth"] = "跟隨平滑",
    ["follow lead (x0.01s)"] = "跟隨提前量 (x0.01秒)",
    ["follow distance"] = "跟隨距離",
    ["follow height"] = "跟隨高度",
    ["dodge bullets"] = "躲避子彈",
    ["axis"] = "軸向",
    ["evasion mode"] = "迴避模式",
    ["evasion trigger"] = "迴避觸發",
    ["universal animation"] = "通用動畫",
    ["universal aim"] = "通用瞄準",
    ["universal speed"] = "通用速度",
    ["speed (b/s)"] = "速度 (B/s)",
    ["speed (deg/s)"] = "速度 (度/秒)",
    ["speed spike detect"] = "速度突增偵測",
    ["speed threshold"] = "速度門檻",
    ["speed prediction scale"] = "速度預測縮放",
    ["burst mode"] = "連發模式",
    ["burst count"] = "連發次數",
    ["burst interval (ms)"] = "連發間隔 (毫秒)",
    ["reposition interval (s)"] = "重新定位間隔 (秒)",
    ["rescan interval (s)"] = "重新掃描間隔 (秒)",
    ["grapple tool trigger"] = "鉤爪工具啟動",
    ["mirror x"] = "鏡像 X",
    ["mirror z"] = "鏡像 Z",
    ["flicker detect"] = "閃爍偵測",
    ["flicker window (x0.1s)"] = "閃爍窗口 (x0.1秒)",
    ["auto fire after dodge"] = "閃避後自動射擊",
    ["wallbang while dodging"] = "閃避時穿牆",
    ["notify on dodge"] = "閃避時通知",
    ["zero speed while dodging"] = "閃避時速度歸零",
    ["dodge mode"] = "閃避模式",
    ["dodge distance"] = "閃避距離",
    ["fire cooldown (s)"] = "開火冷卻 (秒)",
    ["dodge on fire"] = "開火時閃避",
    ["fire dodge distance"] = "開火閃避距離",
    ["stair offset"] = "階梯偏移",
    ["stair gap"] = "階梯間距",
    ["random factor"] = "隨機係數",
    ["random offset"] = "隨機偏移",
    ["random offset amplitude"] = "隨機偏移幅度",
    ["randomize speed"] = "隨機化速度",
    ["random radius"] = "隨機半徑",
    ["shuffle"] = "隨機播放",
    ["random rotation axis"] = "隨機旋轉軸",
    ["random flip"] = "隨機翻轉",
    ["random angle offset"] = "隨機角度偏移",
    ["random frequency"] = "隨機頻率",
    ["hide transparency"] = "隱藏透明度",
    ["hide accessories"] = "隱藏配件",
    ["hide avatar"] = "隱藏頭像",
    ["static pitch"] = "靜態俯仰",
    ["static yaw"] = "靜態偏航",
    ["prediction v2"] = "預測 V2",
    ["prediction multiplier"] = "預測倍率",
    ["predict target"] = "預測目標",
    ["prediction aim"] = "預測瞄準",
    ["prediction aim lead (x0.01s)"] = "預測瞄準提前量 (x0.01秒)",
    ["frequency (hz)"] = "頻率 (Hz)",
    ["frequency max"] = "頻率上限",
    ["frequency min"] = "頻率下限",
    ["display time"] = "顯示時間",
    ["show song name"] = "顯示歌名",
    ["high knife counter (+6.5y)"] = "高位刀反制 (+6.5Y)",
    ["height offset"] = "高度偏移",
    ["height change"] = "高度變化",
    ["treble boost"] = "高音增強",
    ["vocal boost"] = "人聲增強",
    ["warm"] = "溫暖",
    ["lo-fi"] = "Lo-Fi",
    ["stick to target"] = "黏住目標",
    ["stick to target (ref)"] = "黏住目標 (參考)",
    ["loudness"] = "響度",
    ["spectrum"] = "頻譜",
    ["workspace"] = "工作區",
    ["nothing playing"] = "尚未播放",
    ["song not found"] = "找不到歌曲",
    ["preloading song..."] = "正在預載歌曲…",
    ["thanks for using this script!"] = "感謝使用此腳本！",
    ["press any key"] = "請按任意鍵",
    ["close ui"] = "關閉介面",
    ["ready"] = "準備就緒",
    ["god mode"] = "GodMode",
    ["mobile fly"] = "行動端飛行",
    ["custom avatar"] = "自訂頭像",
    ["username / user id"] = "帳號 / 使用者ID",
    ["apply avatar"] = "套用頭像",
    ["enter a roblox username or user id"] = "輸入 Roblox 帳號或使用者ID",
    ["username or id..."] = "帳號或ID...",
    ["script url / source"] = "腳本連結 / 源碼",

    ["execute"] = "執行",

    ["execute clipboard"] = "執行剪貼簿",

    ["paste url or source here..."] = "貼上連結或源碼...",

    ["paste a loadstring url or raw script source, then press execute"] = "貼上 loadstring 連結或腳本源碼，再按執行",
}

local HUB_EN = {}
for k, v in pairs(HUB_ZH) do
    HUB_EN[v] = k
end

local RunService = game:GetService("RunService")

local SEVENX_MUSIC_SRC = [==[
local MAX_DEPTH = 2
local EXTENSIONS = { mp3 = true, ogg = true, wav = true }
local BASE = "7xMusic"
local ICONS = BASE .. "/icons"
local STATE_FILE = BASE .. "/Last State.txt"
local FALLBACK = BASE .. "/fallback.png"
local SAMPLE_DIR = BASE .. "/Your Playlist"
local SAMPLE_SONG = SAMPLE_DIR .. "/Bad Apple.ogg"
local FALLBACK_URL = "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/osu.png"
local SAMPLE_URL = "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/Bad%20Apple.ogg"
local ICON_SCALE = .6
local ICON_FILES = {
    prev = { ICONS .. "/prev.png", "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/previous.png" },
    play = { ICONS .. "/play.png", "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/play.png" },
    pause = { ICONS .. "/pause.png", "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/pause.png" },
    next = { ICONS .. "/next.png", "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/next.png" },
    record = { ICONS .. "/record.png", "https://raw.githubusercontent.com/3-7x/CoolOsuThing/refs/heads/main/disc.png" },
}

local function mkdir(p)
    if not isfolder(p) then pcall(makefolder, p) end
end

local function fetch(path, url, png)
    if isfile(path) then return true end
    return (pcall(function()
        local data = game:HttpGet(url)
        if png then assert(data:sub(2, 4) == "PNG") else assert(#data > 4096) end
        writefile(path, data)
    end))
end

local firstRun = not isfolder(BASE)
mkdir(BASE)
mkdir(ICONS)
if not isfile(STATE_FILE) then pcall(writefile, STATE_FILE, "{}") end
fetch(FALLBACK, FALLBACK_URL, true)
if firstRun then
    mkdir(SAMPLE_DIR)
    fetch(SAMPLE_SONG, SAMPLE_URL)
end

local ICON = {}
for key, info in ICON_FILES do
    ICON[key] = ""
    if fetch(info[1], info[2], true) then
        pcall(function() ICON[key] = getcustomasset(info[1]) end)
    end
end

local SENS, COUNT, INNER, MINL, MAXL, BARW = 12, 96, 82, 3, 120, 3

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local TS = game:GetService("TweenService")
local RS = game:GetService("RunService")
local CAS = game:GetService("ContextActionService")
local TXT = game:GetService("TextService")
local Player = Players.LocalPlayer

local collection, connections = {}, {}

local State = {}
pcall(function() State = game:GetService("HttpService"):JSONDecode(readfile(STATE_FILE)) end)
if type(State) ~= "table" then State = {} end
local function saveState()
    pcall(function() writefile(STATE_FILE, game:GetService("HttpService"):JSONEncode(State)) end)
end

local Cfg = {
    rainbow = State.rainbow == true,
    mode = State.mode or "頻譜",
    showName = State.showName ~= false,
    showTime = State.showTime ~= false,
    scale = tonumber(State.scale) or 1,
    volume = math.clamp(tonumber(State.volume) or 1, 0, 10),
}
local cur, playing, startedAt, pausedAt

local function make(class, parent, props)
    local o = Instance.new(class)
    if props then
        for k, v in props do o[k] = v end
    end
    o.Parent = parent
    collection[#collection + 1] = o
    return o
end

local function connect(signal, fn)
    local c = signal:Connect(fn)
    connections[#connections + 1] = c
    return c
end

local function cleanup()
    for _, c in connections do
        pcall(function() c:Disconnect() end)
    end
    for i = #collection, 1, -1 do
        pcall(function() collection[i]:Destroy() end)
        collection[i] = nil
    end
end

local function tween(o, t, props, style, dir)
    local tw = TS:Create(o, TweenInfo.new(t, style or Enum.EasingStyle.Quad, dir or Enum.EasingDirection.Out), props)
    tw:Play()
    return tw
end

local function ease(x) return 1 - (1 - x) ^ 3 end

local function shuffle(t)
    for i = #t, 2, -1 do
        local j = math.random(i)
        t[i], t[j] = t[j], t[i]
    end
end

local categories, songs = {}, {}
local SKIP = { icons = true }
local IMAGE_EXTENSIONS = { png = true, jpg = true, jpeg = true, webp = true }

local function norm(p) return (p:gsub("\\", "/"):gsub("/+$", "")) end

local function scanDir(dir, depth)
    local ok, files = pcall(listfiles, dir)
    if (not ok or type(files) ~= "table") and dir == "" then
        ok, files = pcall(listfiles, ".")
    end
    if not ok or type(files) ~= "table" then return end
    local list, dirs, covers = {}, {}, {}
    for _, path in files do
        if isfolder(path) then
            local last = norm(path):match("([^/]+)$")
            if not (last and SKIP[last:lower()]) then dirs[#dirs + 1] = path end
        else
            local ext = path:match("%.(%w+)$")
            ext = ext and ext:lower()
            if ext and EXTENSIONS[ext] then
                list[#list + 1] = { path = path, name = path:match("([^/\\]+)%.%w+$"), dir = dir }
            elseif dir ~= "" and ext and IMAGE_EXTENSIONS[ext] then
                covers[#covers + 1] = path
            end
        end
    end
    if #list > 0 then
        shuffle(list)
        local label = norm(dir)
        if label == "" then
            label = "工作區"
        elseif label:sub(1, #BASE + 1) == BASE .. "/" then
            label = label:sub(#BASE + 2)
        end
        categories[#categories + 1] = { dir = dir, label = label, songs = list, covers = covers }
        for _, s in list do
            songs[#songs + 1] = s
            s.idx = #songs
        end
    end
    if depth < MAX_DEPTH then
        for _, d in dirs do scanDir(d, depth + 1) end
    end
end