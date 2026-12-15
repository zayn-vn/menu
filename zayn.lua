if getgenv and getgenv().ZAYN_MOD_LOADED then
    if getgenv().ZAYN_MOD_GUI and getgenv().ZAYN_MOD_GUI.Parent then
        getgenv().ZAYN_MOD_GUI:Destroy()
    end
end
if getgenv then getgenv().ZAYN_MOD_LOADED = true end


local Players        = game:GetService("Players")
local UserInput      = game:GetService("UserInputService")
local RunService     = game:GetService("RunService")
local TweenService   = game:GetService("TweenService")
local Lighting       = game:GetService("Lighting")
local Workspace      = game:GetService("Workspace")
local HttpService    = game:GetService("HttpService")
local TeleportService= game:GetService("TeleportService")
local Replicated     = game:GetService("ReplicatedStorage")
local LocalPlayer    = Players.LocalPlayer
local Camera         = Workspace.CurrentCamera
local Mouse          = LocalPlayer:GetMouse()
local Vector2new     = Vector2.new
local Vector3new     = Vector3.new
local CFrameNew      = CFrame.new
local ColorRGB       = Color3.fromRGB
local UDim2new       = UDim2.new
local UDim2scale     = UDim2.fromScale
local EnumIs         = Enum.UserInputType
local TweenInfoNew   = TweenInfo.new
local EnumEasing     = Enum.EasingStyle.Quart
local tunpack      = table.unpack or unpack
local EnumDir        = Enum.EasingDirection.Out


local function pick(...)
    local args = {...}
    for i = 1, #args do
        if type(args[i]) == "function" then return args[i] end
    end
    return nil
end
local env_writefile   = pick(writefile, syn and syn.writefile)
local env_readfile    = pick(readfile, syn and syn.readfile)
local env_makefolder  = pick(makefolder, syn and syn.makefolder)
local env_isfile      = pick(isfile, syn and syn.isfile)
local env_isfolder    = pick(isfolder, syn and syn.isfolder)
local env_delfile     = pick(delfile, syn and syn.delfile)
local env_customasset = pick(getcustomasset, syn and syn.get_custom_asset)
local env_clipboard   = pick(setclipboard, toclipboard, syn and syn.set_clipboard)
local env_request     = pick(request, http_request, syn and syn.request)
local env_mouse1click = pick(mouse1click, mouse1click)
local env_executor    = pick(identifyexecutor, getexecutorname)
local env_protectgui  = pick(syn and syn.protect_gui, protectgui)
local env_hui         = pick(gethui, get_hidden_gui)
local env_rawmt       = pick(getrawmetatable, getrawmetatable)
local env_setreadonly = pick(setreadonly, setreadonly)
local env_newcclosure = pick(newcclosure, newcclosure)
local env_checkcaller = pick(checkcaller, checkcaller)
local env_namecall    = pick(getnamecallmethod, getnamecallmethod)

local EXECUTOR_NAME = "executor"
if env_executor then
    local ok, name = pcall(env_executor)
    if ok and type(name) == "string" and name ~= "" then EXECUTOR_NAME = name end
end

local LOGO_B64 = {
        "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",
        "gIiICIiD/9k=",
    }

local B64_CHARS = "ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789+/"
local B64_INDEX = {}
for i = 1, #B64_CHARS do B64_INDEX[B64_CHARS:sub(i, i)] = i - 1 end

local function base64_decode(data)
    local out, buffer, bits = {}, 0, 0
    for i = 1, #data do
        local c = data:sub(i, i)
        local v = B64_INDEX[c]
        if v then
            buffer = buffer * 64 + v
            bits = bits + 6
            if bits >= 8 then
                bits = bits - 8
                out[#out + 1] = string.char(math.floor(buffer / (2 ^ bits)) % 256)
            end
        end
    end
    return table.concat(out)
end

local LOGO_ASSET = ""
do
    local ok, bytes = pcall(base64_decode, table.concat(LOGO_B64))
    if ok and bytes and #bytes > 100 then
        pcall(function()
            if env_makefolder and env_isfolder and not env_isfolder("ZAYN_MOD") then
                env_makefolder("ZAYN_MOD")
            end
            if env_writefile then env_writefile("ZAYN_MOD/logo.jpg", bytes) end
        end)
        if env_customasset then
            local ok2, asset = pcall(env_customasset, "ZAYN_MOD/logo.jpg")
            if ok2 and type(asset) == "string" then LOGO_ASSET = asset end
        end
    end
end


local function inst(class, props, parent)
    local o = Instance.new(class)
    for k, v in pairs(props or {}) do o[k] = v end
    if parent then o.Parent = parent end
    return o
end

local function tween(obj, info, props)
    local t = TweenService:Create(obj, info or TweenInfoNew(0.18, EnumEasing, EnumDir), props)
    t:Play()
    return t
end

local function corner(parent, radius)
    return inst("UICorner", {CornerRadius = UDim.new(0, radius or 6)}, parent)
end

local function stroke(parent, color, thickness, trans)
    return inst("UIStroke", {Color = color or ColorRGB(45, 45, 52), Thickness = thickness or 1, Transparency = trans or 0}, parent)
end

local function padding(parent, t, b, l, r)
    return inst("UIPadding", {
        PaddingTop = UDim.new(0, t or 0), PaddingBottom = UDim.new(0, b or 0),
        PaddingLeft = UDim.new(0, l or 0), PaddingRight = UDim.new(0, r or 0)}, parent)
end

local function layout(parent, vertical, pad)
    return inst("UIListLayout", {
        SortOrder = Enum.SortOrder.LayoutOrder,
        Padding = UDim.new(0, pad or 6),
        FillDirection = vertical and Enum.FillDirection.Vertical or Enum.FillDirection.Horizontal,
    }, parent)
end

local function GetCharacter()  return LocalPlayer.Character end
local function GetHumanoid()
    local c = GetCharacter()
    return c and c:FindFirstChildOfClass("Humanoid")
end
local function GetRoot()
    local c = GetCharacter()
    return c and c:FindFirstChild("HumanoidRootPart")
end

local function IsAlive(plr)
    local c = plr and plr.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    return h and h.Health > 0
end

local function GetEnemies(teamCheck)
    local list = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and IsAlive(plr) then
            local ok = true
            if teamCheck then
                ok = not (LocalPlayer.Team and plr.Team and LocalPlayer.Team == plr.Team)
                    and LocalPlayer.TeamColor ~= plr.TeamColor
            end
            if ok then list[#list + 1] = plr end
        end
    end
    return list
end

local function WallBetween(point)
    local origin = Camera.CFrame.Position
    local dir = (point - origin)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Blacklist
    params.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
    local hit = Workspace:Raycast(origin, dir, params)
    if hit then
        local model = hit.Instance:FindFirstAncestorOfClass("Model")
        return not (model and model:FindFirstChildOfClass("Humanoid"))
    end
    return false
end

local function ClosestEnemy(fovPixels, teamCheck, wallCheck, partName, prediction)
    local best, bestDist = nil, fovPixels or 90
    for _, plr in ipairs(GetEnemies(teamCheck)) do
        local part = plr.Character and plr.Character:FindFirstChild(partName or "Head")
            or plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
        if part then
            local predict = (prediction or 0) * (part.AssemblyVelocity or part.Velocity or Vector3new(0, 0, 0))
            local screen, onScreen = Camera:WorldToViewportPoint(part.Position + predict)
            if onScreen then
                local d = (Vector2new(screen.X, screen.Y) - Vector2new(Mouse.X, Mouse.Y)).Magnitude
                if d < bestDist then
                    if not wallCheck or not WallBetween(part.Position) then
                        best, bestDist = part, d
                    end
                end
            end
        end
    end
    return best
end


local THEME = {
    bg        = ColorRGB(13, 13, 16),
    bg2       = ColorRGB(20, 20, 25),
    bg3       = ColorRGB(27, 27, 33),
    text      = ColorRGB(232, 232, 238),
    textdim   = ColorRGB(140, 140, 152),
    accent    = ColorRGB(240, 240, 245),
    accent2   = ColorRGB(170, 170, 185),
    on        = ColorRGB(240, 240, 245),
    off       = ColorRGB(58, 58, 68),
    danger    = ColorRGB(225, 82, 82),
}


local Library = {Flags = {}, Elements = {}, Open = true, Notifies = true}
local Window  = {}
Window.__index = Window

local function Protect(gui)
    pcall(function()
        if env_protectgui then env_protectgui(gui) end
    end)
    local parent = game:GetService("CoreGui")
    pcall(function()
        if env_hui then parent = env_hui() end
    end)
    local ok = pcall(function() gui.Parent = parent end)
    if not ok then gui.Parent = LocalPlayer:WaitForChild("PlayerGui") end
end

function Library:CreateWindow(opts)
    opts = opts or {}
    local gui = inst("ScreenGui", {
        Name = "ZAYN_MOD", ResetOnSpawn = false,
        ZIndexBehavior = Enum.ZIndexBehavior.Sibling, DisplayOrder = 999,
    })
    Protect(gui)
    if getgenv then getgenv().ZAYN_MOD_GUI = gui end

    local main = inst("Frame", {
        Name = "Main", Parent = gui,
        AnchorPoint = Vector2new(0.5, 0.5),
        Position = UDim2new(0.5, 0, 0.5, 0),
        Size = UDim2new(0, 640, 0, 420),
        BackgroundColor3 = THEME.bg, ClipsDescendants = true,
        BorderSizePixel = 0,
    })
    corner(main, 9)
    stroke(main, ColorRGB(52, 52, 62), 1)

    -- topbar
    local topbar = inst("Frame", {
        Parent = main, Size = UDim2new(1, 0, 0, 42),
        BackgroundColor3 = THEME.bg2, BorderSizePixel = 0,
    })
    local logo = inst("ImageLabel", {
        Parent = topbar, Name = "Logo",
        Position = UDim2new(0, 8, 0, 7), Size = UDim2new(0, 50, 0, 28),
        BackgroundTransparency = 1, Image = LOGO_ASSET, ScaleType = Enum.ScaleType.Fit,
    })
    local title = inst("TextLabel", {
        Parent = topbar, Position = UDim2new(0, 64, 0, 0), Size = UDim2new(0, 200, 1, 0),
        BackgroundTransparency = 1, Text = "ZAYN MOD",
        Font = Enum.Font.GothamBold, TextSize = 15, TextColor3 = THEME.text,
        TextXAlignment = Enum.TextXAlignment.Left,
    })
    local vertag = inst("TextLabel", {
        Parent = topbar, Position = UDim2new(0, 158, 0, 13), Size = UDim2new(0, 60, 0, 14),
        BackgroundTransparency = 1, Text = "v1.0", Font = Enum.Font.Gotham,
        TextSize = 10, TextColor3 = THEME.textdim, TextXAlignment = Enum.TextXAlignment.Left,
    })

    local btnMin = inst("TextButton", {
        Parent = topbar, Position = UDim2new(1, -64, 0, 9), Size = UDim2new(0, 24, 0, 24),
        BackgroundColor3 = THEME.bg3, Text = "-", TextColor3 = THEME.textdim,
        Font = Enum.Font.GothamBold, TextSize = 14, BorderSizePixel = 0, AutoButtonColor = false,
    })
    corner(btnMin, 6)
    local btnClose = inst("TextButton", {
        Parent = topbar, Position = UDim2new(1, -34, 0, 9), Size = UDim2new(0, 24, 0, 24),
        BackgroundColor3 = THEME.bg3, Text = "X", TextColor3 = THEME.textdim,
        Font = Enum.Font.GothamBold, TextSize = 13, BorderSizePixel = 0, AutoButtonColor = false,
    })
    corner(btnClose, 6)

    -- tab strip
    local tabstrip = inst("Frame", {
        Parent = main, Position = UDim2new(0, 0, 0, 42), Size = UDim2new(1, 0, 0, 34),
        BackgroundColor3 = THEME.bg2, BorderSizePixel = 0,
    })
    local tablist = layout(tabstrip, false, 2)
    tablist.HorizontalAlignment = Enum.HorizontalAlignment.Left
    padding(tabstrip, 4, 4, 8, 8)

    -- content
    local content = inst("Frame", {
        Parent = main, Position = UDim2new(0, 0, 0, 76), Size = UDim2new(1, 0, 1, -76),
        BackgroundTransparency = 1, BorderSizePixel = 0,
    })

    local self = setmetatable({
        gui = gui, main = main, topbar = topbar, tabstrip = tabstrip,
        content = content, tabs = {}, selected = nil, minimized = false,
        logo = logo,
    }, Window)

    -- drag
    do
        local dragging, start = false, nil
        topbar.InputBegan:Connect(function(input)
            if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
                dragging = true
                start = Vector2new(input.Position.X, input.Position.Y)
            end
        end)
        UserInput.InputChanged:Connect(function(input)
            if dragging and (input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch) then
                local delta = Vector2new(input.Position.X, input.Position.Y) - start
                start = Vector2new(input.Position.X, input.Position.Y)
                main.Position = main.Position + UDim2new(0, delta.X, 0, delta.Y)
            end
        end)
        UserInput.InputEnded:Connect(function(input)
            if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
                dragging = false
            end
        end)
    end

    btnMin.MouseButton1Click:Connect(function()
        self.minimized = not self.minimized
        local target = self.minimized and UDim2new(0, 640, 0, 42) or UDim2new(0, 640, 0, 420)
        tween(main, TweenInfoNew(0.22, EnumEasing, EnumDir), {Size = target})
        btnMin.Text = self.minimized and "+" or "-"
    end)
    btnClose.MouseButton1Click:Connect(function() self:SetOpen(false) end)

    return self
end

function Window:SetOpen(state)
    Library.Open = state
    local target = state and UDim2new(0, 640, 0, self.minimized and 42 or 420) or UDim2new(0, 0, 0, 0)
    tween(self.main, TweenInfoNew(0.24, EnumEasing, EnumDir), {Size = target})
end

function Window:Tab(name, icon)
    local self = self
    local btn = inst("TextButton", {
        Parent = self.tabstrip, Size = UDim2new(0, 96, 1, -8),
        BackgroundColor3 = THEME.bg3, Text = (icon and (icon .. "  ") or "") .. name,
        Font = Enum.Font.GothamMedium, TextSize = 12, TextColor3 = THEME.textdim,
        BorderSizePixel = 0, AutoButtonColor = false, LayoutOrder = #self.tabs + 1,
    })
    corner(btn, 6)
    local underline = inst("Frame", {
        Parent = btn, Position = UDim2new(0.15, 0, 1, -3), Size = UDim2new(0.7, 0, 0, 2),
        BackgroundColor3 = THEME.accent, BorderSizePixel = 0, BackgroundTransparency = 1,
    })
    corner(underline, 2)

    local page = inst("ScrollingFrame", {
        Parent = self.content, Size = UDim2new(1, 0, 1, 0), Visible = false,
        BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = THEME.off,
        CanvasSize = UDim2new(0, 0, 0, 0),
    })
    local cols = inst("Frame", {
        Parent = page, Size = UDim2new(1, 0, 0, 12), BackgroundTransparency = 1,
    })
    local collist = layout(cols, false, 6)
    padding(cols, 6, 6, 6, 6)
    local colL = inst("Frame", {
        Parent = cols, Size = UDim2new(0.5, -3, 0, 12), BackgroundTransparency = 1,
    })
    local layL = layout(colL, true, 8)
    local colR = inst("Frame", {
        Parent = cols, Size = UDim2new(0.5, -3, 0, 12), BackgroundTransparency = 1,
    })
    local layR = layout(colR, true, 8)
    local function refitColumns()
        local hl = layL.AbsoluteContentSize.Y
        local hr = layR.AbsoluteContentSize.Y
        colL.Size = UDim2new(0.5, -3, 0, hl)
        colR.Size = UDim2new(0.5, -3, 0, hr)
        cols.Size = UDim2new(1, 0, 0, math.max(hl, hr) + 12)
    end
    layL:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refitColumns)
    layR:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(refitColumns)
    cols:GetPropertyChangedSignal("Size"):Connect(function()
        page.CanvasSize = UDim2new(0, 0, 0, cols.Size.Y.Offset + 8)
    end)
    refitColumns()

    local tab = {name = name, btn = btn, page = page, colL = colL, colR = colR, sections = 0}
    table.insert(self.tabs, tab)

    btn.MouseButton1Click:Connect(function() self:SelectTab(tab) end)
    if not self.selected then self:SelectTab(tab) end
    return tab
end

function Window:SelectTab(tab)
    self.selected = tab
    for _, t in ipairs(self.tabs) do
        local on = (t == tab)
        t.page.Visible = on
        t.btn.TextColor3 = on and THEME.bg or THEME.textdim
        t.btn.BackgroundColor3 = on and THEME.accent or THEME.bg3
        local u = t.btn:FindFirstChildOfClass("Frame")
        if u then u.BackgroundTransparency = on and 0 or 1 end
    end
end


local Section = {}
Section.__index = Section

local function NewSection(tab, title, column)
    local parent = (column == 2) and tab.colR or tab.colL
    local frame = inst("Frame", {
        Parent = parent, Size = UDim2new(1, 0, 0, 30), BackgroundColor3 = THEME.bg2,
        BorderSizePixel = 0,
    })
    corner(frame, 7)
    stroke(frame, ColorRGB(40, 40, 48), 1)
    padding(frame, 8, 8, 10, 10)
    local head = inst("TextLabel", {
        Parent = frame, Size = UDim2new(1, 0, 0, 16), BackgroundTransparency = 1,
        Text = title, Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = THEME.accent2, TextXAlignment = Enum.TextXAlignment.Left,
    })
    local body = inst("Frame", {
        Parent = frame, Position = UDim2new(0, 0, 0, 22), Size = UDim2new(1, 0, 0, 8),
        BackgroundTransparency = 1,
    })
    local blay = layout(body, true, 6)
    blay:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        body.Size = UDim2new(1, 0, 0, blay.AbsoluteContentSize.Y)
        frame.Size = UDim2new(1, 0, 0, blay.AbsoluteContentSize.Y + 30)
    end)
    return setmetatable({frame = frame, body = body, tab = tab}, Section)
end

local function Row(section, height)
    return inst("Frame", {
        Parent = section.body, Size = UDim2new(1, 0, 0, height or 28),
        BackgroundColor3 = THEME.bg3, BorderSizePixel = 0,
    })
end

local function RowLabel(row, text, xsize)
    return inst("TextLabel", {
        Parent = row, Position = UDim2new(0, 8, 0, 0), Size = UDim2new(xsize or 0.62, 0, 1, 0),
        BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamMedium,
        TextSize = 12, TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left,
        TextTruncate = Enum.TextTruncate.AtEnd,
    })
end

local function Register(element)
    table.insert(Library.Elements, element)
    if element.Flag then Library.Flags[element.Flag] = element.Value end
end


function Section:Toggle(o)
    o = o or {}
    local row = Row(self, 28)
    corner(row, 5)
    RowLabel(row, o.Name or "Toggle")
    local sw = inst("Frame", {
        Parent = row, AnchorPoint = Vector2new(1, 0.5), Position = UDim2new(1, -8, 0.5, 0),
        Size = UDim2new(0, 34, 0, 18), BackgroundColor3 = THEME.off, BorderSizePixel = 0,
    })
    corner(sw, 9)
    local knob = inst("Frame", {
        Parent = sw, Position = UDim2new(0, 3, 0.5, -6), Size = UDim2new(0, 12, 0, 12),
        BackgroundColor3 = THEME.bg, BorderSizePixel = 0,
    })
    corner(knob, 6)
    local btn = inst("TextButton", {Parent = row, Size = UDim2new(1, 0, 1, 0),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false})

    local el = {Type = "Toggle", Name = o.Name, Flag = o.Flag, Value = not not o.Default,
                Callback = o.Callback}
    function el:Set(v)
        el.Value = not not v
        tween(sw, TweenInfoNew(0.16, EnumEasing, EnumDir),
            {BackgroundColor3 = el.Value and THEME.on or THEME.off})
        tween(knob, TweenInfoNew(0.16, EnumEasing, EnumDir),
            {Position = UDim2new(0, el.Value and 19 or 3, 0.5, -6)})
        Library.Flags[el.Flag or ""] = el.Value
        pcall(function() if el.Callback then el.Callback(el.Value) end end)
    end
    btn.MouseButton1Click:Connect(function() el:Set(not el.Value) end)
    Register(el)
    el:Set(el.Value)
    return el
end


function Section:Slider(o)
    o = o or {}
    local row = Row(self, 40)
    corner(row, 5)
    RowLabel(row, o.Name or "Slider", 0.55)
    local val = inst("TextLabel", {
        Parent = row, AnchorPoint = Vector2new(1, 0), Position = UDim2new(1, -8, 0, 5),
        Size = UDim2new(0, 90, 0, 14), BackgroundTransparency = 1,
        Text = "", Font = Enum.Font.GothamBold, TextSize = 11,
        TextColor3 = THEME.accent2, TextXAlignment = Enum.TextXAlignment.Right,
    })
    local track = inst("Frame", {
        Parent = row, Position = UDim2new(0, 8, 0, 26), Size = UDim2new(1, -16, 0, 5),
        BackgroundColor3 = THEME.off, BorderSizePixel = 0,
    })
    corner(track, 3)
    local fill = inst("Frame", {
        Parent = track, Size = UDim2new(0, 0, 1, 0), BackgroundColor3 = THEME.accent,
        BorderSizePixel = 0,
    })
    corner(fill, 3)

    local min, max = o.Min or 0, o.Max or 100
    local dec = o.Decimals or 0
    local el = {Type = "Slider", Name = o.Name, Flag = o.Flag, Value = o.Default or min,
                Min = min, Max = max, Callback = o.Callback}

    function el:Set(v)
        v = math.clamp(v, min, max)
        el.Value = v
        local ratio = (v - min) / ((max - min) == 0 and 1 or (max - min))
        fill.Size = UDim2new(ratio, 0, 1, 0)
        val.Text = string.format("%." .. dec .. "f%s", v, o.Suffix or "")
        Library.Flags[el.Flag or ""] = v
        pcall(function() if el.Callback then el.Callback(v) end end)
    end

    local dragging = false
    local function fromInput(input)
        local rel = math.clamp((input.Position.X - track.AbsolutePosition.X) / track.AbsoluteSize.X, 0, 1)
        local raw = min + rel * (max - min)
        local step = 1 / (10 ^ dec)
        el:Set(math.floor(raw / step + 0.5) * step)
    end
    track.InputBegan:Connect(function(input)
        if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
            dragging = true
            fromInput(input)
        end
    end)
    UserInput.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch) then
            fromInput(input)
        end
    end)
    UserInput.InputEnded:Connect(function(input)
        if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
            dragging = false
        end
    end)
    Register(el)
    el:Set(el.Value)
    return el
end


function Section:Dropdown(o)
    o = o or {}
    local holder = inst("Frame", {
        Parent = self.body, Size = UDim2new(1, 0, 0, 30), BackgroundTransparency = 1,
    })
    local row = inst("Frame", {
        Parent = holder, Size = UDim2new(1, 0, 0, 28), BackgroundColor3 = THEME.bg3,
        BorderSizePixel = 0,
    })
    corner(row, 5)
    RowLabel(row, o.Name or "Dropdown", 0.45)
    local current = inst("TextLabel", {
        Parent = row, AnchorPoint = Vector2new(1, 0), Position = UDim2new(1, -24, 0, 0),
        Size = UDim2new(0.4, 0, 1, 0), BackgroundTransparency = 1, Text = "...",
        Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = THEME.accent2,
        TextXAlignment = Enum.TextXAlignment.Right, TextTruncate = Enum.TextTruncate.AtEnd,
    })
    local arrow = inst("TextLabel", {
        Parent = row, AnchorPoint = Vector2new(1, 0), Position = UDim2new(1, -6, 0, 0),
        Size = UDim2new(0, 14, 1, 0), BackgroundTransparency = 1, Text = "+",
        Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = THEME.textdim,
    })
    local list = inst("Frame", {
        Parent = holder, Position = UDim2new(0, 0, 0, 30), Size = UDim2new(1, 0, 0, 0),
        BackgroundColor3 = THEME.bg3, BorderSizePixel = 0, ClipsDescendants = true,
        Visible = false,
    })
    corner(list, 5)
    local listlay = layout(list, true, 2)
    padding(list, 4, 4, 4, 4)

    local el = {Type = "Dropdown", Name = o.Name, Flag = o.Flag, Value = o.Default,
                List = o.List or {}, Callback = o.Callback, open = false}

    local function build()
        for _, child in ipairs(list:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for i, item in ipairs(el.List) do
            local ib = inst("TextButton", {
                Parent = list, Size = UDim2new(1, 0, 0, 22), BackgroundColor3 = THEME.bg2,
                Text = "  " .. tostring(item), Font = Enum.Font.GothamMedium, TextSize = 11,
                TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left,
                BorderSizePixel = 0, LayoutOrder = i, AutoButtonColor = false,
            })
            corner(ib, 4)
            ib.MouseButton1Click:Connect(function()
                el:Set(item)
                el:ToggleOpen(false)
            end)
        end
    end

    function el:ToggleOpen(state)
        el.open = (state == nil) and (not el.open) or state
        list.Visible = true
        local n = #el.List
        local h = el.open and math.min(n, 6) * 24 + 8 or 0
        tween(list, TweenInfoNew(0.16, EnumEasing, EnumDir), {Size = UDim2new(1, 0, 0, h)})
        holder.Size = UDim2new(1, 0, 0, 30 + h)
        arrow.Text = el.open and "-" or "+"
        if not el.open then
            task.delay(0.16, function() if not el.open then list.Visible = false end end)
        end
    end

    function el:Set(v)
        el.Value = v
        current.Text = tostring(v)
        Library.Flags[el.Flag or ""] = v
        pcall(function() if el.Callback then el.Callback(v) end end)
    end

    function el:Refresh(newList)
        el.List = newList or {}
        build()
    end

    row.InputBegan:Connect(function(input)
        if input.UserInputType == EnumIs.MouseButton1 then el:ToggleOpen() end
    end)
    build()
    Register(el)
    el:Set(el.Value or (el.List[1]))
    return el
end


function Section:Keybind(o)
    o = o or {}
    local row = Row(self, 28)
    corner(row, 5)
    RowLabel(row, o.Name or "Keybind")
    local keybox = inst("TextLabel", {
        Parent = row, AnchorPoint = Vector2new(1, 0.5), Position = UDim2new(1, -8, 0.5, 0),
        Size = UDim2new(0, 74, 0, 18), BackgroundColor3 = THEME.bg2,
        Text = "...", Font = Enum.Font.GothamMedium, TextSize = 10,
        TextColor3 = THEME.accent2, BorderSizePixel = 0,
    })
    corner(keybox, 4)
    stroke(keybox, ColorRGB(48, 48, 58), 1)
    local btn = inst("TextButton", {Parent = row, Size = UDim2new(1, 0, 1, 0),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false})

    local el = {Type = "Keybind", Name = o.Name, Flag = o.Flag, Value = o.Default,
                Callback = o.Callback, listening = false}

    local function nameOf(value)
        if not value then return "..." end
        local s = tostring(value)
        return s:gsub("Enum.KeyCode.", ""):gsub("Enum.UserInputType.", "")
    end

    function el:Set(v)
        el.Value = v
        keybox.Text = nameOf(v)
        Library.Flags[el.Flag or ""] = v
    end

    btn.MouseButton1Click:Connect(function()
        el.listening = true
        keybox.Text = "[ nhấn phím ]"
    end)
    UserInput.InputBegan:Connect(function(input, processed)
        if el.listening and not processed then
            if input.UserInputType == EnumIs.Keyboard then
                if input.KeyCode == Enum.KeyCode.Backspace then
                    el:Set(nil)
                else
                    el:Set(input.KeyCode)
                end
            elseif input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.MouseButton2 then
                el:Set(input.UserInputType)
            end
            el.listening = false
            pcall(function() if el.Callback then el.Callback(el.Value) end end)
        elseif el.Value and not processed and not el.listening then
            if input.KeyCode == el.Value or input.UserInputType == el.Value then
                pcall(function() if el.Callback then el.Callback(el.Value) end end)
            end
        end
    end)
    Register(el)
    el:Set(el.Value)
    return el
end


function Section:Button(o)
    o = o or {}
    local row = Row(self, 28)
    corner(row, 5)
    stroke(row, ColorRGB(48, 48, 58), 1)
    local label = inst("TextLabel", {
        Parent = row, Size = UDim2new(1, 0, 1, 0), BackgroundTransparency = 1,
        Text = o.Name or "Button", Font = Enum.Font.GothamBold, TextSize = 12,
        TextColor3 = THEME.text,
    })
    local btn = inst("TextButton", {Parent = row, Size = UDim2new(1, 0, 1, 0),
        BackgroundTransparency = 1, Text = "", AutoButtonColor = false})
    btn.MouseEnter:Connect(function()
        tween(row, TweenInfoNew(0.12), {BackgroundColor3 = THEME.off})
    end)
    btn.MouseLeave:Connect(function()
        tween(row, TweenInfoNew(0.12), {BackgroundColor3 = THEME.bg3})
    end)
    btn.MouseButton1Click:Connect(function()
        tween(row, TweenInfoNew(0.08), {BackgroundColor3 = THEME.accent2})
        task.delay(0.1, function()
            pcall(function() tween(row, TweenInfoNew(0.15), {BackgroundColor3 = THEME.bg3}) end)
        end)
        pcall(function() if o.Callback then o.Callback() end end)
    end)
    local el = {Type = "Button", Name = o.Name, Fire = function()
        pcall(function() if o.Callback then o.Callback() end end)
    end}
    return el
end


function Section:ColorPicker(o)
    o = o or {}
    local row = Row(self, 28)
    corner(row, 5)
    RowLabel(row, o.Name or "Color", 0.5)
    local preview = inst("Frame", {
        Parent = row, AnchorPoint = Vector2new(1, 0.5), Position = UDim2new(1, -8, 0.5, 0),
        Size = UDim2new(0, 22, 0, 16), BackgroundColor3 = o.Default or THEME.accent,
        BorderSizePixel = 0,
    })
    corner(preview, 4)
    stroke(preview, ColorRGB(60, 60, 70), 1)
    local palette = o.Palette or {
        ColorRGB(240, 240, 245), ColorRGB(255, 82, 82), ColorRGB(255, 165, 0),
        ColorRGB(255, 230, 0), ColorRGB(80, 255, 120), ColorRGB(0, 200, 255),
        ColorRGB(120, 90, 255), ColorRGB(255, 90, 200),
    }
    local strip = inst("Frame", {
        Parent = row, AnchorPoint = Vector2new(1, 0.5), Position = UDim2new(1, -38, 0.5, 0),
        Size = UDim2new(0, #palette * 14, 0, 14), BackgroundTransparency = 1,
    })
    local sl = layout(strip, false, 2)
    sl.VerticalAlignment = Enum.VerticalAlignment.Center
    local el = {Type = "Color", Name = o.Name, Flag = o.Flag, Value = o.Default or THEME.accent,
                Callback = o.Callback}
    for i, c in ipairs(palette) do
        local sw = inst("TextButton", {
            Parent = strip, Size = UDim2new(0, 12, 0, 12), BackgroundColor3 = c,
            Text = "", BorderSizePixel = 0, LayoutOrder = i, AutoButtonColor = false,
        })
        corner(sw, 3)
        sw.MouseButton1Click:Connect(function() el:Set(c) end)
    end
    function el:Set(c)
        el.Value = c
        preview.BackgroundColor3 = c
        Library.Flags[el.Flag or ""] = c
        pcall(function() if el.Callback then el.Callback(c) end end)
    end
    Register(el)
    return el
end


function Section:Textbox(o)
    o = o or {}
    local row = Row(self, 28)
    corner(row, 5)
    RowLabel(row, o.Name or "Text", 0.45)
    local box = inst("TextBox", {
        Parent = row, AnchorPoint = Vector2new(1, 0.5), Position = UDim2new(1, -8, 0.5, 0),
        Size = UDim2new(0.45, -8, 0, 20), BackgroundColor3 = THEME.bg2,
        PlaceholderText = o.Placeholder or "nhập...", Text = o.Default or "",
        Font = Enum.Font.GothamMedium, TextSize = 11, TextColor3 = THEME.text,
        BorderSizePixel = 0, ClearTextOnFocus = false,
    })
    corner(box, 4)
    stroke(box, ColorRGB(48, 48, 58), 1)
    padding(box, 0, 0, 6, 6)
    local el = {Type = "Text", Name = o.Name, Flag = o.Flag, Value = o.Default or "",
                Callback = o.Callback}
    box.FocusLost:Connect(function()
        el.Value = box.Text
        Library.Flags[el.Flag or ""] = box.Text
        pcall(function() if el.Callback then el.Callback(box.Text) end end)
    end)
    function el:Set(v) box.Text = v el.Value = v end
    Register(el)
    return el
end


function Section:Label(text)
    local row = Row(self, 22)
    corner(row, 5)
    local label = inst("TextLabel", {
        Parent = row, Size = UDim2new(1, -16, 1, 0), Position = UDim2new(0, 8, 0, 0),
        BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamMedium,
        TextSize = 11, TextColor3 = THEME.textdim, TextXAlignment = Enum.TextXAlignment.Left,
        TextWrapped = true,
    })
    return {Set = function(_, v) label.Text = v end, Label = label}
end


local notifyHolder = nil
local function Notify(title, text, duration)
    if not Library.Notifies then return end
    pcall(function()
        if not notifyHolder then
            notifyHolder = inst("Frame", {
                Parent = Library.GUI or game:GetService("CoreGui"),
                AnchorPoint = Vector2new(1, 1), Position = UDim2new(1, -12, 1, -12),
                Size = UDim2new(0, 260, 1, -24), BackgroundTransparency = 1,
            })
            local l = layout(notifyHolder, true, 6)
            l.VerticalAlignment = Enum.VerticalAlignment.Bottom
        end
        local card = inst("Frame", {
            Parent = notifyHolder, Size = UDim2new(1, 0, 0, 54), BackgroundColor3 = THEME.bg2,
            BorderSizePixel = 0, BackgroundTransparency = 1,
        })
        corner(card, 6)
        stroke(card, THEME.accent2, 1)
        padding(card, 6, 6, 10, 10)
        inst("TextLabel", {
            Parent = card, Size = UDim2new(1, 0, 0, 16), BackgroundTransparency = 1,
            Text = title, Font = Enum.Font.GothamBold, TextSize = 12,
            TextColor3 = THEME.accent, TextXAlignment = Enum.TextXAlignment.Left,
        })
        inst("TextLabel", {
            Parent = card, Position = UDim2new(0, 0, 0, 17), Size = UDim2new(1, 0, 0, 30),
            BackgroundTransparency = 1, Text = text, Font = Enum.Font.GothamMedium,
            TextSize = 11, TextColor3 = THEME.textdim, TextXAlignment = Enum.TextXAlignment.Left,
            TextWrapped = true,
        })
        tween(card, TweenInfoNew(0.2, EnumEasing, EnumDir), {BackgroundTransparency = 0.04})
        task.delay(duration or 3.2, function()
            tween(card, TweenInfoNew(0.25, EnumEasing, EnumDir), {BackgroundTransparency = 1})
            task.delay(0.3, function() pcall(function() card:Destroy() end) end)
        end)
    end)
end


local State = {
    Aimbot = false, AimKey = Enum.UserInputType.MouseButton2, Fov = 110, Smooth = 0.35,
    Prediction = 0.11, Part = "Head", TeamCheck = true, WallCheck = false, FovCircle = false,
    SilentAim = false, Triggerbot = false, KillAura = false, AuraRadius = 14, Hitbox = 1,
    Speed = false, WalkSpeed = 32, CFrameSpeed = false, JumpPower = 50, InfJump = false,
    Fly = false, FlySpeed = 60, Noclip = false, AutoJump = false, AntiKB = false, Freeze = false,
    NoSlow = false,
    EspBox = false, EspName = false, EspHealth = false, EspDist = false, EspTracer = false,
    Chams = false, ChamsColor = ColorRGB(240, 240, 245), Fullbright = false, NoFog = false,
    CamFov = 70, Wallhack = false, Crosshair = false, CrossColor = ColorRGB(240, 240, 245),
    God = false, AutoHeal = false, AntiAFK = false, NoRagdoll = false, Invisible = false,
    LockTime = false,
}

local EspObjects = {}
local FovCircleGui, CrosshairGui = nil, nil

local function ClearEsp()
    for _, v in pairs(EspObjects) do
        pcall(function() (v.holder or v):Destroy() end)
    end
    EspObjects = {}
end

local function EspFor(plr)
    local rec = EspObjects[plr.UserId]
    if not rec then
        local holder = inst("Folder", {Name = "ZYN_ESP_" .. plr.UserId})
        if getgenv and getgenv().ZAYN_MOD_GUI then holder.Parent = getgenv().ZAYN_MOD_GUI end
        local box = inst("BoxHandleAdornment", {
            Name = "box", Adornee = nil, Size = Vector3new(4, 6, 2), ZIndex = 5,
            AlwaysOnTop = true, Transparency = 0.6,
        }, holder)
        local name = inst("BillboardGui", {
            Name = "name", AlwaysOnTop = true, Size = UDim2new(0, 140, 0, 60),
            StudsOffset = Vector3new(0, 3.4, 0), Enabled = false,
        }, holder)
        local nl = inst("TextLabel", {
            Parent = name, Size = UDim2new(1, 0, 0, 16), BackgroundTransparency = 1,
            Font = Enum.Font.GothamBold, TextSize = 13, TextColor3 = THEME.accent,
            TextStrokeTransparency = 0.4,
        })
        local hl = inst("TextLabel", {
            Parent = name, Position = UDim2new(0, 0, 0, 16), Size = UDim2new(1, 0, 0, 14),
            BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11,
            TextColor3 = ColorRGB(120, 255, 140), TextStrokeTransparency = 0.4,
        })
        local dl = inst("TextLabel", {
            Parent = name, Position = UDim2new(0, 0, 0, 30), Size = UDim2new(1, 0, 0, 14),
            BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11,
            TextColor3 = THEME.textdim, TextStrokeTransparency = 0.4,
        })
        local tracer = inst("Frame", {
            Name = "tracer", BackgroundColor3 = THEME.accent, BorderSizePixel = 0,
            Visible = false, ZIndex = 6,
        }, holder)
        local cham = inst("Highlight", {
            Name = "cham", Enabled = false, FillTransparency = 0.55, OutlineTransparency = 0,
            OutlineColor = THEME.accent,
        }, holder)
        rec = {holder = holder, box = box, name = name, nl = nl, hl = hl, dl = dl, tracer = tracer, cham = cham}
        EspObjects[plr.UserId] = rec
    end
    return rec
end

-- vòng lặp chính RenderStepped
local fps, fpsAcc, fpsTime = 60, 0, 0
RunService.RenderStepped:Connect(function(dt)
    fpsAcc = fpsAcc + 1
    fpsTime = fpsTime + dt
    if fpsTime >= 0.5 then
        fps = math.floor(fpsAcc / fpsTime)
        fpsAcc, fpsTime = 0, 0
    end

    -- AIMBOT
    if State.Aimbot then
        local holding = false
        if State.AimKey == nil then
            holding = true
        elseif State.AimKey.EnumType == Enum.UserInputType then
            holding = UserInput:IsMouseButtonPressed(State.AimKey)
        else
            holding = UserInput:IsKeyDown(State.AimKey)
        end
        if holding then
            local part = ClosestEnemy(State.Fov, State.TeamCheck, State.WallCheck, State.Part, State.Prediction)
            if part then
                local goal = CFrameNew(Camera.CFrame.Position, part.Position)
                Camera.CFrame = Camera.CFrame:Lerp(goal, math.clamp(1 - State.Smooth, 0.05, 1))
            end
        end
    end

    -- TRIGGERBOT
    if State.Triggerbot and env_mouse1click then
        local ray = Camera:ScreenPointToRay(Mouse.X, Mouse.Y)
        local params = RaycastParams.new()
        params.FilterType = Enum.RaycastFilterType.Blacklist
        params.FilterDescendantsInstances = {LocalPlayer.Character, Camera}
        local hit = Workspace:Raycast(ray.Origin, ray.Direction * 900, params)
        if hit then
            local model = hit.Instance:FindFirstAncestorOfClass("Model")
            local hum = model and model:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 and model ~= LocalPlayer.Character then
                pcall(env_mouse1click)
            end
        end
    end

    -- FLY
    if State.Fly then
        local root = GetRoot()
        if root then
            local bv = root:FindFirstChild("ZYN_FLY_BV")
            if not bv then
                bv = inst("BodyVelocity", {Name = "ZYN_FLY_BV", MaxForce = Vector3new(1e5, 1e5, 1e5)}, root)
                inst("BodyGyro", {Name = "ZYN_FLY_BG", MaxTorque = Vector3new(1e5, 1e5, 1e5)}, root)
            end
            local dir = Vector3new(0, 0, 0)
            local cf = Camera.CFrame
            if UserInput:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
            if UserInput:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
            if UserInput:IsKeyDown(Enum.KeyCode.Space) then dir = dir + Vector3new(0, 1, 0) end
            if UserInput:IsKeyDown(Enum.KeyCode.LeftControl) then dir = dir - Vector3new(0, 1, 0) end
            bv.Velocity = (dir.Magnitude > 0 and dir.Unit or Vector3new(0, 0.001, 0)) * State.FlySpeed
            local bg = root:FindFirstChild("ZYN_FLY_BG")
            if bg then bg.CFrame = cf end
        end
    end

    -- NOCLIP
    if State.Noclip then
        local c = GetCharacter()
        if c then
            for _, p in ipairs(c:GetDescendants()) do
                if p:IsA("BasePart") then p.CanCollide = false end
            end
        end
    end

    -- FOV CIRCLE + CROSSHAIR position
    if FovCircleGui then
        FovCircleGui.Position = UDim2new(0, Mouse.X, 0, Mouse.Y)
        FovCircleGui.Visible = State.FovCircle
        local d = State.Fov * 2
        FovCircleGui.Size = UDim2new(0, d, 0, d)
    end
    if CrosshairGui then
        CrosshairGui.Position = UDim2new(0.5, 0, 0.5, 0)
        CrosshairGui.Visible = State.Crosshair
    end
end)

-- vòng lặp Heartbeat
RunService.Heartbeat:Connect(function()
    local hum = GetHumanoid()
    local root = GetRoot()

    if hum then
        if State.Speed and not State.CFrameSpeed then
            hum.WalkSpeed = State.WalkSpeed
        end
        if State.NoSlow and hum.WalkSpeed < State.WalkSpeed then
            hum.WalkSpeed = State.WalkSpeed
        end
        if State.JumpPower ~= 50 then hum.JumpPower = State.JumpPower end
        if State.AutoJump then hum.AutoJump = true end
        if State.God then hum.Health = hum.MaxHealth end
        if State.AutoHeal and hum.Health < hum.MaxHealth then hum.Health = hum.MaxHealth end
        if State.NoRagdoll then
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Ragdoll, false) end)
            pcall(function() hum:SetStateEnabled(Enum.HumanoidStateType.Physics, false) end)
        end
    end

    if root then
        if State.CFrameSpeed then
            local dir = Vector3new(0, 0, 0)
            local cf = Camera.CFrame
            if UserInput:IsKeyDown(Enum.KeyCode.W) then dir = dir + cf.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.S) then dir = dir - cf.LookVector end
            if UserInput:IsKeyDown(Enum.KeyCode.A) then dir = dir - cf.RightVector end
            if UserInput:IsKeyDown(Enum.KeyCode.D) then dir = dir + cf.RightVector end
            if dir.Magnitude > 0 then
                root.CFrame = root.CFrame + dir.Unit * (State.WalkSpeed * 0.016)
            end
        end
        if State.Freeze then root.Anchored = true else root.Anchored = false end
        if State.AntiKB then root.Velocity = root.Velocity * 0 end
    end

    -- HITBOX EXPANDER
    if State.Hitbox > 1 then
        for _, plr in ipairs(GetEnemies(State.TeamCheck)) do
            local head = plr.Character and plr.Character:FindFirstChild("Head")
            if head then
                pcall(function() head.Size = Vector3new(State.Hitbox, State.Hitbox, State.Hitbox) end)
            end
        end
    end

    -- KILL AURA
    if State.KillAura then
        local tool = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Tool")
        if tool then
            for _, plr in ipairs(GetEnemies(State.TeamCheck)) do
                local hrp = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                local me = GetRoot()
                if hrp and me and (hrp.Position - me.Position).Magnitude <= State.AuraRadius then
                    pcall(function() tool:Activate() end)
                    break
                end
            end
        end
    end

    -- ESP
    local espAny = State.EspBox or State.EspName or State.EspHealth or State.EspDist
        or State.EspTracer or State.Chams or State.Wallhack
    if espAny then
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local rec = EspFor(plr)
                local hrp = plr.Character:FindFirstChild("HumanoidRootPart")
                local hum2 = plr.Character:FindFirstChildOfClass("Humanoid")
                if hrp then
                    rec.box.Adornee = State.EspBox and hrp or nil
                    rec.box.Color = State.ChamsColor
                    rec.name.Adornee = State.EspName and hrp or nil
                    rec.name.Enabled = State.EspName or State.EspHealth or State.EspDist
                    rec.nl.Visible = State.EspName
                    rec.nl.Text = plr.DisplayName
                    rec.hl.Visible = State.EspHealth
                    rec.hl.Text = hum2 and ("HP " .. math.floor(hum2.Health)) or ""
                    rec.dl.Visible = State.EspDist
                    if State.EspDist and hrp then
                        local me = GetRoot()
                        rec.dl.Text = me and (math.floor((hrp.Position - me.Position).Magnitude) .. "m") or ""
                    end
                    rec.cham.Adornee = (State.Chams or State.Wallhack) and plr.Character or nil
                    rec.cham.Enabled = State.Chams or State.Wallhack
                    rec.cham.FillColor = State.ChamsColor
                    rec.cham.OutlineColor = State.ChamsColor
                    if State.Wallhack then
                        rec.cham.FillTransparency = 1
                        rec.cham.OutlineTransparency = 0.2
                    else
                        rec.cham.FillTransparency = 0.55
                        rec.cham.OutlineTransparency = 0
                    end
                    -- tracer
                    if State.EspTracer then
                        local sp, on = Camera:WorldToViewportPoint(hrp.Position)
                        rec.tracer.Visible = on
                        if on then
                            local sx, sy = sp.X, sp.Y
                            local vp = Camera.ViewportSize
                            local vx, vy = vp.X, vp.Y
                            rec.tracer.Position = UDim2new(0, sx, 0, math.max(sy, vy))
                            rec.tracer.Size = UDim2new(0, 1, 0, math.max(0, vy - sy))
                            rec.tracer.BackgroundColor3 = State.ChamsColor
                        end
                    else
                        rec.tracer.Visible = false
                    end
                end
            end
        end
    else
        if next(EspObjects) then ClearEsp() end
    end

    -- FULLBRIGHT / NO FOG
    if State.Fullbright then
        Lighting.Brightness = 2
        Lighting.ClockTime = 14
        Lighting.GlobalShadows = false
        Lighting.Ambient = ColorRGB(170, 170, 170)
        Lighting.OutdoorAmbient = ColorRGB(170, 170, 170)
    end
    if State.NoFog then
        Lighting.FogEnd = 100000
        Lighting.FogStart = 100000
    end
    if State.LockTime then
        Lighting.ClockTime = State.TimeOfDay or 14
    end
end)

-- Infinite jump
UserInput.JumpRequest:Connect(function()
    if State.InfJump then
        local hum = GetHumanoid()
        if hum then hum:ChangeState(Enum.HumanoidStateType.Jumping) end
    end
end)

-- Anti AFK
local afkConn = nil
local function SetAntiAFK(on)
    if on and not afkConn then
        afkConn = RunService.Heartbeat:Connect(function()
            pcall(function()
                local vu = game:GetService("VirtualUser")
                vu:CaptureController()
                vu:ClickButton2(Vector2new(0, 0))
            end)
        end)
    elseif not on and afkConn then
        afkConn:Disconnect()
        afkConn = nil
    end
end

-- Invisible (local)
local function SetInvisible(on)
    local c = GetCharacter()
    if not c then return end
    for _, p in ipairs(c:GetDescendants()) do
        if p:IsA("BasePart") then
            p.LocalTransparencyModifier = on and 1 or 0
        end
    end
end

-- Silent aim hook
local silentHooked = false
local function SetSilentAim(on)
    if on and not silentHooked then
        pcall(function()
            local mt = env_rawmt and env_rawmt(game)
            if not mt then return end
            if env_setreadonly then env_setreadonly(mt, false) end
            local old = mt.__namecall
            if not old then return end
            local nc = env_newcclosure or function(f) return f end
            mt.__namecall = nc(function(self, ...)
                local method = env_namecall and env_namecall() or ""
                if State.SilentAim and self == Camera or self == Workspace then
                    if method == "Raycast" or method == "FindPartOnRay"
                        or method == "FindPartOnRayWithIgnoreList"
                        or method == "FindPartOnRayWithWhitelist" then
                        local args = {...}
                        local part = ClosestEnemy(99999, State.TeamCheck, false, State.Part, State.Prediction)
                        if part then
                            if method == "Raycast" then
                                local origin = args[1]
                                local dir = args[2]
                                if origin and dir then
                                    args[2] = (part.Position - origin).Unit * dir.Magnitude
                                end
                            else
                                local ray = args[1]
                                if ray then
                                    args[1] = Ray.new(ray.Origin,
                                        (part.Position - ray.Origin).Unit * ray.Direction.Magnitude)
                                end
                            end
                            return old(self, tunpack(args))
                        end
                    end
                end
                return old(self, ...)
            end)
            silentHooked = true
        end)
    elseif not on and silentHooked then
        State.SilentAim = false
    end
    State.SilentAim = on
end

-- Server hop / rejoin
local function ServerHop()
    pcall(function()
        if env_request then
            local res = env_request({
                Url = "https://games.roproxy.com/v1/games/" .. game.PlaceId .. "/servers/Public?limit=100",
                Method = "GET",
            })
            if res and res.Body then
                local ok, data = pcall(function() return HttpService:JSONDecode(res.Body) end)
                if ok and data and data.data then
                    for _, srv in ipairs(data.data) do
                        if srv.id and srv.id ~= game.JobId and srv.playing and srv.playing < srv.maxPlayers then
                            TeleportService:TeleportToPlaceInstance(game.PlaceId, srv.id, LocalPlayer)
                            return
                        end
                    end
                end
            end
        end
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end)
end

local savedPosition = nil


local win = Library:CreateWindow({Title = "ZAYN MOD"})
Library.GUI = win.gui


local tabCombat = win:Tab("COMBAT")
do
    local s1 = NewSection(tabCombat, "AIM ASSIST", 1)
    s1:Toggle({Name = "Aimbot", Flag = "aimbot", Default = false,
        Callback = function(v) State.Aimbot = v end})
    s1:Keybind({Name = "Aim Key", Default = Enum.UserInputType.MouseButton2,
        Callback = function(k) State.AimKey = k end})
    s1:Slider({Name = "FOV", Min = 10, Max = 400, Default = 110, Suffix = "px",
        Flag = "fov", Callback = function(v) State.Fov = v end})
    s1:Slider({Name = "Smoothness", Min = 0, Max = 0.95, Default = 0.35, Decimals = 2,
        Callback = function(v) State.Smooth = v end})
    s1:Slider({Name = "Prediction", Min = 0, Max = 0.5, Default = 0.11, Decimals = 2,
        Callback = function(v) State.Prediction = v end})
    s1:Dropdown({Name = "Target Part", List = {"Head", "Torso", "HumanoidRootPart", "UpperTorso", "LowerTorso"},
        Default = "Head", Callback = function(v) State.Part = v end})
    s1:Toggle({Name = "Team Check", Default = true, Callback = function(v) State.TeamCheck = v end})
    s1:Toggle({Name = "Wall Check", Default = false, Callback = function(v) State.WallCheck = v end})
    s1:Toggle({Name = "FOV Circle", Default = false, Callback = function(v) State.FovCircle = v end})

    local s2 = NewSection(tabCombat, "HIT & DAMAGE", 2)
    s2:Toggle({Name = "Silent Aim", Default = false, Callback = function(v) SetSilentAim(v) end})
    s2:Toggle({Name = "Triggerbot", Default = false, Callback = function(v) State.Triggerbot = v end})
    s2:Toggle({Name = "Kill Aura", Default = false, Callback = function(v) State.KillAura = v end})
    s2:Slider({Name = "Aura Radius", Min = 3, Max = 60, Default = 14, Suffix = "m",
        Callback = function(v) State.AuraRadius = v end})
    s2:Slider({Name = "Hitbox Expander", Min = 1, Max = 20, Default = 1, Suffix = "x",
        Callback = function(v) State.Hitbox = v end})
    s2:Toggle({Name = "Rapid Fire (tool)", Default = false,
        Callback = function(v)
            State.RapidFire = v
            if v then
                task.spawn(function()
                    while State.RapidFire do
                        local tool = LocalPlayer.Character
                            and LocalPlayer.Character:FindFirstChildOfClass("Tool")
                        if tool then pcall(function() tool:Activate() end) end
                        task.wait(0.06)
                    end
                end)
            end
        end})
    s2:Toggle({Name = "Auto Clicker", Default = false,
        Callback = function(v)
            State.AutoClick = v
            if v and env_mouse1click then
                task.spawn(function()
                    while State.AutoClick do
                        pcall(env_mouse1click)
                        task.wait(1 / math.max(1, State.CPS or 10))
                    end
                end)
            end
        end})
    s2:Slider({Name = "Click CPS", Min = 1, Max = 30, Default = 10,
        Callback = function(v) State.CPS = v end})
end

local tabMove = win:Tab("MOVEMENT")
do
    local s1 = NewSection(tabMove, "SPEED & JUMP", 1)
    s1:Toggle({Name = "Speed Hack", Flag = "speed", Default = false,
        Callback = function(v) State.Speed = v end})
    s1:Slider({Name = "WalkSpeed", Min = 16, Max = 300, Default = 32,
        Callback = function(v) State.WalkSpeed = v end})
    s1:Toggle({Name = "CFrame Speed (bypass)", Default = false,
        Callback = function(v) State.CFrameSpeed = v end})
    s1:Toggle({Name = "No Slowdown", Default = false, Callback = function(v) State.NoSlow = v end})
    s1:Slider({Name = "Jump Power", Min = 50, Max = 400, Default = 50,
        Callback = function(v) State.JumpPower = v end})
    s1:Toggle({Name = "Infinite Jump", Default = false, Callback = function(v) State.InfJump = v end})
    s1:Toggle({Name = "Auto Jump", Default = false, Callback = function(v) State.AutoJump = v end})

    local s2 = NewSection(tabMove, "FLY & CLIP", 2)
    s2:Toggle({Name = "Fly", Flag = "fly", Default = false,
        Callback = function(v)
            State.Fly = v
            local root = GetRoot()
            if root and not v then
                pcall(function() root:FindFirstChild("ZYN_FLY_BV"):Destroy() end)
                pcall(function() root:FindFirstChild("ZYN_FLY_BG"):Destroy() end)
            end
        end})
    s2:Slider({Name = "Fly Speed", Min = 10, Max = 400, Default = 60,
        Callback = function(v) State.FlySpeed = v end})
    s2:Toggle({Name = "Noclip", Default = false, Callback = function(v) State.Noclip = v end})
    s2:Toggle({Name = "Anti Knockback", Default = false, Callback = function(v) State.AntiKB = v end})
    s2:Toggle({Name = "Freeze Character", Default = false, Callback = function(v) State.Freeze = v end})
    s2:Button({Name = "Lưu vị trí hiện tại", Callback = function()
        savedPosition = GetRoot() and GetRoot().CFrame
        Notify("ZAYN MOD", "Đã lưu vị trí.", 2)
    end})
    s2:Button({Name = "Dịch chuyển về vị trí lưu", Callback = function()
        if savedPosition and GetRoot() then
            GetRoot().CFrame = savedPosition
            Notify("ZAYN MOD", "Đã dịch chuyển.", 2)
        end
    end})
end


local tabVisual = win:Tab("VISUALS")
do
    local s1 = NewSection(tabVisual, "ESP", 1)
    s1:Toggle({Name = "ESP Box", Default = false, Callback = function(v) State.EspBox = v end})
    s1:Toggle({Name = "ESP Name", Default = false, Callback = function(v) State.EspName = v end})
    s1:Toggle({Name = "ESP Health", Default = false, Callback = function(v) State.EspHealth = v end})
    s1:Toggle({Name = "ESP Distance", Default = false, Callback = function(v) State.EspDist = v end})
    s1:Toggle({Name = "ESP Tracer", Default = false, Callback = function(v) State.EspTracer = v end})
    s1:Toggle({Name = "Chams / Highlight", Default = false, Callback = function(v) State.Chams = v end})
    s1:ColorPicker({Name = "ESP Color", Default = ColorRGB(240, 240, 245),
        Callback = function(c) State.ChamsColor = c end})

    local s2 = NewSection(tabVisual, "WORLD RENDER", 2)
    s2:Toggle({Name = "Wallhack (X-Ray)", Default = false, Callback = function(v) State.Wallhack = v end})
    s2:Toggle({Name = "Fullbright", Default = false, Callback = function(v)
        State.Fullbright = v
        if not v then
            Lighting.Brightness = 1
            Lighting.GlobalShadows = true
            Lighting.Ambient = ColorRGB(90, 90, 90)
        end
    end})
    s2:Toggle({Name = "No Fog", Default = false, Callback = function(v)
        State.NoFog = v
        if not v then Lighting.FogEnd = 100000 end
    end})
    s2:Slider({Name = "Camera FOV", Min = 40, Max = 120, Default = 70,
        Callback = function(v) State.CamFov = v Camera.FieldOfView = v end})
    s2:Toggle({Name = "Crosshair", Default = false, Callback = function(v) State.Crosshair = v end})
    s2:ColorPicker({Name = "Crosshair Color", Default = ColorRGB(240, 240, 245),
        Callback = function(c)
            State.CrossColor = c
            if CrosshairGui then
                for _, f in ipairs(CrosshairGui:GetDescendants()) do
                    if f:IsA("Frame") then f.BackgroundColor3 = c end
                end
            end
        end})
    s2:Button({Name = "FPS Boost (graphics thấp)", Callback = function()
        pcall(function()
            local s = game:GetService("Settings"):FindFirstChild("UserSettings")
            if s then s.QualityLevel = Enum.QualityLevel.Level01 end
        end)
        Lighting.Technology = Enum.Technology.Compatibility
        Lighting.GlobalShadows = false
        Notify("ZAYN MOD", "Đã bật FPS Boost.", 2)
    end})
end


local tabPlayer = win:Tab("PLAYER")
do
    local s1 = NewSection(tabPlayer, "SURVIVE", 1)
    s1:Toggle({Name = "God Mode", Flag = "god", Default = false, Callback = function(v) State.God = v end})
    s1:Toggle({Name = "Auto Heal", Default = false, Callback = function(v) State.AutoHeal = v end})
    s1:Toggle({Name = "Anti AFK", Default = false, Callback = function(v) SetAntiAFK(v) end})
    s1:Toggle({Name = "No Ragdoll", Default = false, Callback = function(v) State.NoRagdoll = v end})
    s1:Toggle({Name = "Invisible (local)", Default = false, Callback = function(v) SetInvisible(v) end})
    s1:Button({Name = "Heal về máu tối đa", Callback = function()
        local hum = GetHumanoid()
        if hum then hum.Health = hum.MaxHealth end
    end})

    local s2 = NewSection(tabPlayer, "CHARACTER", 2)
    s2:Button({Name = "Ngồi (Sit)", Callback = function()
        local hum = GetHumanoid()
        if hum then hum.Sit = true end
    end})
    s2:Button({Name = "Đứng lên", Callback = function()
        local hum = GetHumanoid()
        if hum then hum.Sit = false end
    end})
    s2:Button({Name = "Cầm toàn bộ tool", Callback = function()
        local hum = GetHumanoid()
        if hum then
            for _, t in ipairs(LocalPlayer.Backpack:GetChildren()) do
                if t:IsA("Tool") then pcall(function() hum:EquipTool(t) end) end
            end
        end
    end})
    s2:Button({Name = "Vứt toàn bộ tool", Callback = function()
        local c = GetCharacter()
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then pcall(function() t.Parent = Workspace end) end
            end
        end
    end})
    s2:Button({Name = "Reset nhân vật", Callback = function()
        local hum = GetHumanoid()
        if hum then hum.Health = 0 end
    end})
    s2:Label("HP / tốc độ / toạ độ hiển thị ở watermark.")
end


local tabWorld = win:Tab("WORLD")
do
    local s1 = NewSection(tabWorld, "ENVIRONMENT", 1)
    s1:Slider({Name = "Time of Day", Min = 0, Max = 24, Default = 14, Decimals = 1,
        Callback = function(v) State.TimeOfDay = v if not State.LockTime then Lighting.ClockTime = v end end})
    s1:Toggle({Name = "Khoá giờ (Lock Time)", Default = false, Callback = function(v) State.LockTime = v end})
    s1:Slider({Name = "Brightness", Min = 0, Max = 10, Default = 1, Decimals = 1,
        Callback = function(v) Lighting.Brightness = v end})
    s1:Slider({Name = "Fog End", Min = 100, Max = 100000, Default = 100000,
        Callback = function(v) Lighting.FogEnd = v end})
    s1:Slider({Name = "Gravity", Min = 0, Max = 500, Default = 196,
        Callback = function(v) Workspace.Gravity = v end})

    local s2 = NewSection(tabWorld, "SERVER", 2)
    s2:Button({Name = "Server Hop", Callback = ServerHop})
    s2:Button({Name = "Rejoin server này", Callback = function()
        TeleportService:Teleport(game.PlaceId, LocalPlayer)
    end})
    s2:Button({Name = "Copy Server ID", Callback = function()
        if env_clipboard then env_clipboard(game.JobId) Notify("ZAYN MOD", "Đã copy JobId.", 2) end
    end})
    s2:Button({Name = "Copy Place ID", Callback = function()
        if env_clipboard then env_clipboard(tostring(game.PlaceId)) Notify("ZAYN MOD", "Đã copy PlaceId.", 2) end
    end})
    s2:Button({Name = "Copy toàn bộ player list", Callback = function()
        if env_clipboard then
            local lines = {}
            for _, p in ipairs(Players:GetPlayers()) do
                table.insert(lines, p.Name .. " | " .. p.UserId)
            end
            env_clipboard(table.concat(lines, "\n"))
            Notify("ZAYN MOD", "Đã copy " .. #lines .. " người chơi.", 2)
        end
    end})
end


local tabSet = win:Tab("SETTINGS")
do
    local s1 = NewSection(tabSet, "UI", 1)
    s1:Keybind({Name = "Phím mở/đóng menu", Default = Enum.KeyCode.RightShift,
        Callback = function() win:SetOpen(not Library.Open) end})
    s1:Toggle({Name = "Watermark + FPS/Ping", Default = true, Callback = function(v)
        State.Watermark = v
        if WatermarkGui then WatermarkGui.Visible = v end
    end})
    s1:Toggle({Name = "Thông báo (notify)", Default = true,
        Callback = function(v) Library.Notifies = v end})
    s1:ColorPicker({Name = "Accent UI", Default = ColorRGB(240, 240, 245),
        Palette = {
            ColorRGB(240, 240, 245), ColorRGB(255, 82, 82), ColorRGB(255, 165, 0),
            ColorRGB(80, 255, 120), ColorRGB(0, 200, 255), ColorRGB(150, 90, 255),
            ColorRGB(255, 90, 200), ColorRGB(255, 230, 0),
        },
        Callback = function(c)
            THEME.accent = c
            Notify("ZAYN MOD", "Đổi màu accent (áp dụng cho phần tử mới).", 2)
        end})

    local s2 = NewSection(tabSet, "CONFIG & SYSTEM", 2)
    s2:Button({Name = "Lưu config", Callback = function()
        if not env_writefile then Notify("ZAYN MOD", "Executor không hỗ trợ writefile.", 3) return end
        local data = {}
        for _, el in ipairs(Library.Elements) do
            if el.Flag then
                local v = el.Value
                if type(v) == "boolean" or type(v) == "number" or type(v) == "string" then
                    data[el.Flag] = v
                end
            end
        end
        pcall(function()
            if env_makefolder and env_isfolder and not env_isfolder("ZAYN_MOD") then
                env_makefolder("ZAYN_MOD")
            end
            env_writefile("ZAYN_MOD/config.json", HttpService:JSONEncode(data))
        end)
        Notify("ZAYN MOD", "Đã lưu config.", 2)
    end})
    s2:Button({Name = "Nạp config", Callback = function()
        if not (env_readfile and env_isfile) then
            Notify("ZAYN MOD", "Executor không hỗ trợ readfile.", 3)
            return
        end
        if not env_isfile("ZAYN_MOD/config.json") then
            Notify("ZAYN MOD", "Chưa có config nào được lưu.", 3)
            return
        end
        local ok, raw = pcall(env_readfile, "ZAYN_MOD/config.json")
        if ok and raw then
            local ok2, data = pcall(function() return HttpService:JSONDecode(raw) end)
            if ok2 and data then
                for _, el in ipairs(Library.Elements) do
                    if el.Flag and data[el.Flag] ~= nil and el.Set then
                        pcall(function() el:Set(data[el.Flag]) end)
                    end
                end
                Notify("ZAYN MOD", "Đã nạp config.", 2)
            end
        end
    end})
    s2:Button({Name = "Xoá config", Callback = function()
        if env_delfile and env_isfile and env_isfile("ZAYN_MOD/config.json") then
            pcall(function() env_delfile("ZAYN_MOD/config.json") end)
            Notify("ZAYN MOD", "Đã xoá config.", 2)
        end
    end})
    s2:Button({Name = "HUỶ GUI (unload)", Callback = function()
        pcall(function() win.gui:Destroy() end)
        if getgenv then getgenv().ZAYN_MOD_LOADED = false end
    end})
    s2:Label("ZAYN MOD v1.0 • executor: " .. EXECUTOR_NAME)
end


WatermarkGui = inst("ScreenGui", {Name = "ZYN_WM", ResetOnSpawn = false, DisplayOrder = 998})
Protect(WatermarkGui)
local wm = inst("Frame", {
    Parent = WatermarkGui, Position = UDim2new(0, 10, 0, 10), Size = UDim2new(0, 250, 0, 24),
    BackgroundColor3 = THEME.bg2, BorderSizePixel = 0, BackgroundTransparency = 0.15,
})
corner(wm, 5)
stroke(wm, THEME.accent2, 1)
local wmLogo = inst("ImageLabel", {
    Parent = wm, Position = UDim2new(0, 4, 0, 4), Size = UDim2new(0, 28, 0, 16),
    BackgroundTransparency = 1, Image = LOGO_ASSET, ScaleType = Enum.ScaleType.Fit,
})
local wmText = inst("TextLabel", {
    Parent = wm, Position = UDim2new(0, 36, 0, 0), Size = UDim2new(1, -40, 1, 0),
    BackgroundTransparency = 1, Font = Enum.Font.GothamMedium, TextSize = 11,
    TextColor3 = THEME.text, TextXAlignment = Enum.TextXAlignment.Left,
})
task.spawn(function()
    while wm and wm.Parent do
        local hum = GetHumanoid()
        local root = GetRoot()
        local ping = math.floor((LocalPlayer:GetNetworkPing() or 0) * 1000)
        local pos = root and ("X%d Y%d Z%d"):format(root.Position.X, root.Position.Y, root.Position.Z) or "-"
        wmText.Text = (" %dfps | %dms | HP %d | %s"):format(
            fps, ping, hum and math.floor(hum.Health) or 0, pos)
        task.wait(0.4)
    end
end)


do
    FovCircleGui = inst("Frame", {
        Parent = win.gui, AnchorPoint = Vector2new(0.5, 0.5), Size = UDim2new(0, 220, 0, 220),
        BackgroundTransparency = 1, Visible = false, ZIndex = 8,
    })
    corner(FovCircleGui, 999)
    stroke(FovCircleGui, ColorRGB(240, 240, 245), 1, 0.35)

    CrosshairGui = inst("Frame", {
        Parent = win.gui, AnchorPoint = Vector2new(0.5, 0.5), Position = UDim2new(0.5, 0, 0.5, 0),
        Size = UDim2new(0, 18, 0, 18), BackgroundTransparency = 1, Visible = false, ZIndex = 9,
    })
    local mk = function(x, y, w, h)
        inst("Frame", {Parent = CrosshairGui, Position = UDim2new(0, x, 0, y),
            Size = UDim2new(0, w, 0, h), BackgroundColor3 = State.CrossColor, BorderSizePixel = 0})
    end
    mk(8, 0, 2, 6)
    mk(8, 12, 2, 6)
    mk(0, 8, 6, 2)
    mk(12, 8, 6, 2)
end


do
    local fab = inst("TextButton", {
        Name = "ZYN_FAB", Parent = win.gui,
        AnchorPoint = Vector2new(0.5, 0.5),
        Position = UDim2new(1, -46, 1, -46), Size = UDim2new(0, 56, 0, 56),
        BackgroundColor3 = THEME.bg2, Text = "", AutoButtonColor = false,
        BorderSizePixel = 0, ZIndex = 20,
    })
    corner(fab, 28)
    stroke(fab, THEME.accent, 2)
    local fabLogo = inst("ImageLabel", {
        Parent = fab, Position = UDim2new(0.5, -19, 0.5, -11), Size = UDim2new(0, 38, 0, 22),
        BackgroundTransparency = 1, Image = LOGO_ASSET, ScaleType = Enum.ScaleType.Fit,
        ZIndex = 21,
    })
    -- vòng pulse
    local pulse = inst("Frame", {
        Parent = fab, Size = UDim2new(1, 0, 1, 0), BackgroundTransparency = 1,
        BorderSizePixel = 0, ZIndex = 19,
    })
    corner(pulse, 28)
    stroke(pulse, THEME.accent, 1, 0.5)
    task.spawn(function()
        while fab and fab.Parent do
            pcall(function()
                pulse.Size = UDim2new(1, 0, 1, 0)
                pulse.BackgroundTransparency = 1
                tween(pulse, TweenInfoNew(1.4, EnumEasing, EnumDir),
                    {Size = UDim2new(1, 18, 1, 18), Position = UDim2new(0, -9, 0, -9)})
            end)
            task.wait(1.5)
        end
    end)

    -- kéo thả nút nổi
    local dragging, moved, start = false, false, nil
    fab.InputBegan:Connect(function(input)
        if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
            dragging, moved = true, false
            start = Vector2new(input.Position.X, input.Position.Y)
        end
    end)
    UserInput.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch) then
            local now = Vector2new(input.Position.X, input.Position.Y)
            if (now - start).Magnitude > 4 then moved = true end
            if moved then
                local vp = Camera.ViewportSize
                fab.Position = UDim2new(0, math.clamp(now.X, 28, vp.X - 28),
                                           0, math.clamp(now.Y, 28, vp.Y - 28))
            end
            start = now
        end
    end)
    UserInput.InputEnded:Connect(function(input)
        if input.UserInputType == EnumIs.MouseButton1 or input.UserInputType == EnumIs.Touch then
            if dragging and not moved then
                win:SetOpen(not Library.Open)
            end
            dragging = false
        end
    end)
    fab.MouseEnter:Connect(function()
        tween(fab, TweenInfoNew(0.14, EnumEasing, EnumDir), {Size = UDim2new(0, 62, 0, 62)})
    end)
    fab.MouseLeave:Connect(function()
        tween(fab, TweenInfoNew(0.14, EnumEasing, EnumDir), {Size = UDim2new(0, 56, 0, 56)})
    end)
end


task.wait(0.4)
Notify("ZAYN MOD", "Đã nạp xong • " .. EXECUTOR_NAME .. " • RightShift hoặc nút logo để mở menu.", 4)
