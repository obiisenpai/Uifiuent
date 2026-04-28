--[[
    ╔══════════════════════════════════════════════════════════════════╗
    ║   FluentMorph (Mutation Edition)                                 ║
    ║   Premium Fluent-style UI Library for Roblox Executors           ║
    ║                                                                  ║
    ║   • Dynamic Font Engine (Sans / Serif / Mono / Custom AssetId)   ║
    ║   • Glassmorphism 2.0 (Acrylic + real-time Blur Intensity)       ║
    ║   • Reveal Highlight (Windows 11 cursor glow)                    ║
    ║   • Thin Gradient Borders (1px)                                  ║
    ║   • DeepDark / Darker+ theme                                     ║
    ║   • Fluent API Legacy: CreateWindow / AddTab / AddToggle ...     ║
    ║                                                                  ║
    ║   Usage:                                                         ║
    ║   local FluentMorph = loadstring(game:HttpGet("URL"))()          ║
    ╚══════════════════════════════════════════════════════════════════╝
]]

local CoreGui            = game:GetService("CoreGui")
local TweenService       = game:GetService("TweenService")
local UserInputService   = game:GetService("UserInputService")
local RunService         = game:GetService("RunService")
local Lighting           = game:GetService("Lighting")
local HttpService        = game:GetService("HttpService")
local Players            = game:GetService("Players")
local TextService        = game:GetService("TextService")

local LocalPlayer        = Players.LocalPlayer
local Mouse              = LocalPlayer:GetMouse()

----------------------------------------------------------------------
-- LIBRARY ROOT
----------------------------------------------------------------------
local FluentMorph = {
    Version       = "1.0.0-mutation",
    Windows       = {},
    Connections   = {},
    Notifications = {},
    Unloaded      = false,
    Theme         = nil,
    Folder        = nil,
    SaveManager   = {},
    Options       = {},
}

----------------------------------------------------------------------
-- THEMES (DeepDark / Darker+ + others)
----------------------------------------------------------------------
local Themes = {
    DeepDark = {
        Accent          = Color3.fromRGB(96, 165, 250),
        AcrylicMain     = Color3.fromRGB(8, 8, 12),
        AcrylicBorder   = Color3.fromRGB(60, 60, 80),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0,    Color3.fromRGB(14, 14, 20)),
            ColorSequenceKeypoint.new(1,    Color3.fromRGB(6,  6,  10)),
        }),
        AcrylicNoise    = 0.92,
        Dialog          = Color3.fromRGB(18, 18, 24),
        DialogBorder    = Color3.fromRGB(45, 45, 55),
        Text            = Color3.fromRGB(235, 235, 240),
        SubText         = Color3.fromRGB(165, 165, 175),
        Hover           = Color3.fromRGB(255, 255, 255),
        Element         = Color3.fromRGB(28, 28, 36),
        ElementBorder   = Color3.fromRGB(55, 55, 70),
        InElementBorder = Color3.fromRGB(80, 80, 95),
        ElementTransparency      = 0.84,
        ToggleSlider             = Color3.fromRGB(60, 60, 75),
        ToggleToggled            = Color3.fromRGB(255, 255, 255),
        SliderRail               = Color3.fromRGB(45, 45, 60),
        DropdownFrame            = Color3.fromRGB(20, 20, 28),
        DropdownHolder           = Color3.fromRGB(15, 15, 22),
        DropdownBorder           = Color3.fromRGB(50, 50, 65),
        DropdownOption           = Color3.fromRGB(40, 40, 55),
        Keybind                  = Color3.fromRGB(28, 28, 36),
        Input                    = Color3.fromRGB(28, 28, 36),
        InputFocused             = Color3.fromRGB(38, 38, 50),
        Tab                      = Color3.fromRGB(50, 50, 70),
        SelectedTab              = Color3.fromRGB(96, 165, 250),
        TabRail                  = Color3.fromRGB(20, 20, 28),
        TitleBarLine             = Color3.fromRGB(45, 45, 60),
    },
    Dark = {
        Accent          = Color3.fromRGB(0, 120, 215),
        AcrylicMain     = Color3.fromRGB(28, 28, 32),
        AcrylicBorder   = Color3.fromRGB(70, 70, 80),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 48)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 28, 36)),
        }),
        AcrylicNoise    = 0.92,
        Dialog          = Color3.fromRGB(45, 45, 55),
        DialogBorder    = Color3.fromRGB(70, 70, 85),
        Text            = Color3.fromRGB(240, 240, 240),
        SubText         = Color3.fromRGB(170, 170, 175),
        Hover           = Color3.fromRGB(255, 255, 255),
        Element         = Color3.fromRGB(50, 50, 58),
        ElementBorder   = Color3.fromRGB(80, 80, 90),
        InElementBorder = Color3.fromRGB(100, 100, 115),
        ElementTransparency      = 0.82,
        ToggleSlider             = Color3.fromRGB(80, 80, 95),
        ToggleToggled            = Color3.fromRGB(255, 255, 255),
        SliderRail               = Color3.fromRGB(70, 70, 85),
        DropdownFrame            = Color3.fromRGB(40, 40, 50),
        DropdownHolder           = Color3.fromRGB(35, 35, 45),
        DropdownBorder           = Color3.fromRGB(70, 70, 85),
        DropdownOption           = Color3.fromRGB(60, 60, 75),
        Keybind                  = Color3.fromRGB(50, 50, 60),
        Input                    = Color3.fromRGB(50, 50, 60),
        InputFocused             = Color3.fromRGB(60, 60, 75),
        Tab                      = Color3.fromRGB(80, 80, 95),
        SelectedTab              = Color3.fromRGB(0, 120, 215),
        TabRail                  = Color3.fromRGB(40, 40, 50),
        TitleBarLine             = Color3.fromRGB(70, 70, 85),
    },
    Light = {
        Accent          = Color3.fromRGB(0, 100, 200),
        AcrylicMain     = Color3.fromRGB(245, 245, 250),
        AcrylicBorder   = Color3.fromRGB(190, 190, 200),
        AcrylicGradient = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(235, 235, 240)),
        }),
        AcrylicNoise    = 0.96,
        Dialog          = Color3.fromRGB(255, 255, 255),
        DialogBorder    = Color3.fromRGB(200, 200, 210),
        Text            = Color3.fromRGB(20, 20, 25),
        SubText         = Color3.fromRGB(85, 85, 95),
        Hover           = Color3.fromRGB(0, 0, 0),
        Element         = Color3.fromRGB(255, 255, 255),
        ElementBorder   = Color3.fromRGB(200, 200, 210),
        InElementBorder = Color3.fromRGB(180, 180, 195),
        ElementTransparency      = 0.10,
        ToggleSlider             = Color3.fromRGB(180, 180, 195),
        ToggleToggled            = Color3.fromRGB(0, 100, 200),
        SliderRail               = Color3.fromRGB(190, 190, 200),
        DropdownFrame            = Color3.fromRGB(250, 250, 252),
        DropdownHolder           = Color3.fromRGB(245, 245, 250),
        DropdownBorder           = Color3.fromRGB(200, 200, 210),
        DropdownOption           = Color3.fromRGB(235, 235, 240),
        Keybind                  = Color3.fromRGB(255, 255, 255),
        Input                    = Color3.fromRGB(255, 255, 255),
        InputFocused             = Color3.fromRGB(245, 245, 250),
        Tab                      = Color3.fromRGB(190, 190, 200),
        SelectedTab              = Color3.fromRGB(0, 100, 200),
        TabRail                  = Color3.fromRGB(245, 245, 250),
        TitleBarLine             = Color3.fromRGB(200, 200, 210),
    },
}

FluentMorph.Themes = {}
for k, _ in pairs(Themes) do table.insert(FluentMorph.Themes, k) end

----------------------------------------------------------------------
-- FONT ENGINE (Dynamic)
----------------------------------------------------------------------
local FontPresets = {
    Sans  = Enum.Font.GothamMedium,
    Serif = Enum.Font.Merriweather,
    Mono  = Enum.Font.Code,
    Bold  = Enum.Font.GothamBold,
    Light = Enum.Font.Gotham,
}

local function ResolveFont(input)
    if not input then return Enum.Font.GothamMedium end
    if typeof(input) == "EnumItem" then return input end
    if type(input) == "string" then
        if FontPresets[input] then return FontPresets[input] end
        if Enum.Font[input] then return Enum.Font[input] end
        return Enum.Font.GothamMedium
    end
    if type(input) == "number" then
        local ok, fnt = pcall(Font.fromId, input)
        if ok then return fnt end
    end
    return Enum.Font.GothamMedium
end

----------------------------------------------------------------------
-- INSTANCE HELPER
----------------------------------------------------------------------
local function New(class, props, children)
    local obj = Instance.new(class)
    if props then
        for k, v in pairs(props) do
            if k ~= "Parent" then obj[k] = v end
        end
        if props.Parent then obj.Parent = props.Parent end
    end
    if children then
        for _, c in ipairs(children) do c.Parent = obj end
    end
    return obj
end

local function Tween(obj, t, props, style, dir)
    local info = TweenInfo.new(t or 0.2, style or Enum.EasingStyle.Quint, dir or Enum.EasingDirection.Out)
    local tw = TweenService:Create(obj, info, props)
    tw:Play()
    return tw
end

local function Connect(signal, fn)
    local c = signal:Connect(fn)
    table.insert(FluentMorph.Connections, c)
    return c
end

----------------------------------------------------------------------
-- HOST GUI (try gethui / CoreGui / PlayerGui)
----------------------------------------------------------------------
local function GetHost()
    local ok, hui = pcall(function() return gethui and gethui() end)
    if ok and hui then return hui end
    if syn and syn.protect_gui then
        local g = Instance.new("ScreenGui")
        syn.protect_gui(g)
        g.Parent = CoreGui
        return g.Parent
    end
    local s, _ = pcall(function() return CoreGui:GetChildren() end)
    if s then return CoreGui end
    return LocalPlayer:WaitForChild("PlayerGui")
end

local Host = GetHost()

local ScreenGui = New("ScreenGui", {
    Name = "FluentMorph_" .. HttpService:GenerateGUID(false):sub(1, 8),
    ResetOnSpawn = false,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    DisplayOrder = 9999,
    IgnoreGuiInset = true,
    Parent = Host,
})

----------------------------------------------------------------------
-- ACRYLIC / BLUR EFFECT
----------------------------------------------------------------------
local BlurEffect = New("BlurEffect", {
    Name = "FluentMorph_Blur",
    Size = 0,
    Parent = Lighting,
})

local function MakeAcrylic(parent, theme, intensity)
    intensity = intensity or 0.5

    local Frame = New("Frame", {
        Name = "Acrylic",
        BackgroundColor3 = theme.AcrylicMain,
        BackgroundTransparency = math.clamp(1 - intensity, 0, 0.95),
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        ZIndex = 0,
        Parent = parent,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Frame })

    local Gradient = New("UIGradient", {
        Color = theme.AcrylicGradient,
        Rotation = 90,
        Parent = Frame,
    })

    -- Grain texture (subtle noise overlay) — uses Roblox built-in noise asset
    local Grain = New("ImageLabel", {
        Name = "Grain",
        BackgroundTransparency = 1,
        Image = "rbxassetid://9968344105",
        ImageTransparency = theme.AcrylicNoise or 0.92,
        ScaleType = Enum.ScaleType.Tile,
        TileSize = UDim2.fromOffset(128, 128),
        Size = UDim2.fromScale(1, 1),
        ZIndex = 1,
        Parent = Frame,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Grain })

    -- Soft drop shadow
    local Shadow = New("ImageLabel", {
        Name = "Shadow",
        BackgroundTransparency = 1,
        Image = "rbxassetid://6014261993",
        ImageColor3 = Color3.new(0, 0, 0),
        ImageTransparency = 0.5,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(49, 49, 450, 450),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.new(0.5, 0, 0.5, 0),
        Size = UDim2.new(1, 47, 1, 47),
        ZIndex = -1,
        Parent = Frame,
    })

    return Frame, Gradient, Grain
end

----------------------------------------------------------------------
-- THIN GRADIENT BORDER (1px)
----------------------------------------------------------------------
local function MakeThinBorder(parent, theme)
    local Stroke = New("UIStroke", {
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
        Thickness = 1,
        Color = theme.AcrylicBorder,
        Transparency = 0.4,
        Parent = parent,
    })
    local Grad = New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,    theme.InElementBorder or theme.AcrylicBorder),
            ColorSequenceKeypoint.new(0.5,  theme.AcrylicBorder),
            ColorSequenceKeypoint.new(1,    theme.InElementBorder or theme.AcrylicBorder),
        }),
        Rotation = 45,
        Parent = Stroke,
    })
    return Stroke, Grad
end

----------------------------------------------------------------------
-- REVEAL HIGHLIGHT (Windows 11 cursor glow)
----------------------------------------------------------------------
local function ApplyRevealHighlight(button, theme)
    local Reveal = New("ImageLabel", {
        Name = "Reveal",
        BackgroundTransparency = 1,
        Image = "rbxassetid://6065162546",  -- radial gradient
        ImageColor3 = theme.Hover,
        ImageTransparency = 1,
        Size = UDim2.fromOffset(220, 220),
        AnchorPoint = Vector2.new(0.5, 0.5),
        ZIndex = button.ZIndex + 2,
        Parent = button,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 6), Parent = Reveal })

    local hovering = false

    Connect(button.MouseEnter, function()
        hovering = true
        Tween(Reveal, 0.25, { ImageTransparency = 0.85 })
    end)

    Connect(button.MouseLeave, function()
        hovering = false
        Tween(Reveal, 0.35, { ImageTransparency = 1 })
    end)

    Connect(RunService.RenderStepped, function()
        if hovering and button:IsDescendantOf(game) then
            local abs = button.AbsolutePosition
            local mPos = UserInputService:GetMouseLocation()
            local local_x = mPos.X - abs.X
            local local_y = mPos.Y - abs.Y - 36 -- inset offset
            Reveal.Position = UDim2.fromOffset(local_x, local_y)
        end
    end)
end

----------------------------------------------------------------------
-- NOTIFICATION SYSTEM
----------------------------------------------------------------------
local NotifHolder = New("Frame", {
    Name = "NotifHolder",
    BackgroundTransparency = 1,
    AnchorPoint = Vector2.new(1, 1),
    Position = UDim2.new(1, -20, 1, -20),
    Size = UDim2.new(0, 320, 1, -40),
    Parent = ScreenGui,
})
New("UIListLayout", {
    Padding = UDim.new(0, 8),
    HorizontalAlignment = Enum.HorizontalAlignment.Right,
    VerticalAlignment = Enum.VerticalAlignment.Bottom,
    SortOrder = Enum.SortOrder.LayoutOrder,
    Parent = NotifHolder,
})

function FluentMorph:Notify(opts)
    opts = opts or {}
    local theme = self.Theme or Themes.DeepDark

    local NotifFrame = New("Frame", {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        ClipsDescendants = false,
        Parent = NotifHolder,
    })

    local Body = New("Frame", {
        BackgroundColor3 = theme.AcrylicMain,
        BackgroundTransparency = 0.05,
        BorderSizePixel = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromScale(1, 0),
        Parent = NotifFrame,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Body })
    MakeThinBorder(Body, theme)
    New("UIPadding", {
        PaddingTop = UDim.new(0, 12), PaddingBottom = UDim.new(0, 12),
        PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14),
        Parent = Body,
    })

    local AccentBar = New("Frame", {
        BackgroundColor3 = theme.Accent,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(0, 0),
        Size = UDim2.new(0, 3, 1, 0),
        Parent = Body,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 2), Parent = AccentBar })

    local List = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.fromOffset(8, 0),
        Size = UDim2.new(1, -8, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        Parent = Body,
    })
    New("UIListLayout", { Padding = UDim.new(0, 4), Parent = List })

    if opts.Title then
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 18),
            Font = ResolveFont(opts.TitleFont or "Bold"),
            TextSize = opts.TitleSize or 14,
            TextColor3 = theme.Text,
            Text = tostring(opts.Title),
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = List,
        })
    end
    if opts.Content then
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = ResolveFont(opts.Font or "Sans"),
            TextSize = 13,
            TextColor3 = theme.SubText,
            TextWrapped = true,
            Text = tostring(opts.Content),
            TextXAlignment = Enum.TextXAlignment.Left,
            RichText = true,
            Parent = List,
        })
    end

    Body.Position = UDim2.fromScale(1.2, 0)
    Tween(Body, 0.35, { Position = UDim2.fromScale(0, 0) })

    task.delay(opts.Duration or 4, function()
        Tween(Body, 0.3, { Position = UDim2.fromScale(1.2, 0), BackgroundTransparency = 1 })
        task.wait(0.3)
        NotifFrame:Destroy()
    end)
end

----------------------------------------------------------------------
-- WINDOW
----------------------------------------------------------------------
function FluentMorph:CreateWindow(config)
    config = config or {}
    local theme = Themes[config.Theme or "DeepDark"] or Themes.DeepDark
    self.Theme = theme

    local TitleFont        = ResolveFont(config.TitleFont or "Bold")
    local TitleSize        = config.TitleSize or 16
    local BodyFont         = ResolveFont(config.Font or "Sans")
    local AcrylicIntensity = config.AcrylicIntensity or 0.5
    local BlurIntensity    = config.BlurIntensity or 15
    local NeonBorder       = config.NeonBorder or false
    local AutoScale        = (config.AutoScale ~= false)
    local LetterSpacing    = config.LetterSpacing or 0
    local SubTitle         = config.SubTitle or "FluentMorph Mutation Edition"

    -- enable blur
    Tween(BlurEffect, 0.5, { Size = BlurIntensity })

    local screenSize = workspace.CurrentCamera.ViewportSize
    local windowSize = config.Size or UDim2.fromOffset(560, 460)
    if AutoScale and screenSize.X < 700 then
        windowSize = UDim2.fromOffset(math.min(540, screenSize.X - 20), math.min(420, screenSize.Y - 60))
    end

    local Window = New("Frame", {
        Name = "Window",
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        Size = windowSize,
        ClipsDescendants = false,
        Parent = ScreenGui,
    })

    -- Acrylic background
    local Acrylic = MakeAcrylic(Window, theme, AcrylicIntensity)
    New("UICorner", { CornerRadius = UDim.new(0, 10), Parent = Window })
    local borderStroke = MakeThinBorder(Window, theme)

    if NeonBorder then
        borderStroke.Color = theme.Accent
        borderStroke.Transparency = 0.0
        borderStroke.Thickness = 1.5
    end

    -- Title bar
    local TitleBar = New("Frame", {
        Name = "TitleBar",
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 36),
        ZIndex = 5,
        Parent = Window,
    })
    New("UIPadding", {
        PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 10),
        Parent = TitleBar,
    })

    local TitleLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        Size = UDim2.new(0.6, 0, 1, 0),
        Font = TitleFont,
        TextSize = TitleSize,
        TextColor3 = theme.Text,
        Text = config.Title or "FluentMorph",
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        RichText = true,
        ZIndex = 6,
        Parent = TitleBar,
    })

    if LetterSpacing ~= 0 then
        local s = ""
        for i = 1, #TitleLabel.Text do
            s = s .. TitleLabel.Text:sub(i, i)
            if i < #TitleLabel.Text then
                s = s .. string.rep(" ", math.max(0, math.floor(LetterSpacing)))
            end
        end
        TitleLabel.Text = s
    end

    local SubTitleLabel = New("TextLabel", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, TextService:GetTextSize(TitleLabel.Text, TitleSize, TitleFont, Vector2.new(2000, 36)).X + 12, 0, 0),
        Size = UDim2.new(0.4, 0, 1, 0),
        Font = BodyFont,
        TextSize = 12,
        TextColor3 = theme.SubText,
        Text = SubTitle,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextYAlignment = Enum.TextYAlignment.Center,
        ZIndex = 6,
        Parent = TitleBar,
    })

    -- Title bar bottom line (gradient)
    local TitleLine = New("Frame", {
        BackgroundColor3 = theme.TitleBarLine,
        BorderSizePixel = 0,
        Position = UDim2.new(0, 0, 1, 0),
        Size = UDim2.new(1, 0, 0, 1),
        ZIndex = 5,
        Parent = TitleBar,
    })
    New("UIGradient", {
        Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0,    Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(0.5,  Color3.new(1, 1, 1)),
            ColorSequenceKeypoint.new(1,    Color3.new(1, 1, 1)),
        }),
        Transparency = NumberSequence.new({
            NumberSequenceKeypoint.new(0,   1),
            NumberSequenceKeypoint.new(0.5, 0),
            NumberSequenceKeypoint.new(1,   1),
        }),
        Parent = TitleLine,
    })

    -- Close button
    local CloseBtn = New("TextButton", {
        BackgroundColor3 = Color3.fromRGB(220, 80, 80),
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.fromOffset(28, 22),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = theme.Text,
        Text = "✕",
        AutoButtonColor = false,
        ZIndex = 7,
        Parent = TitleBar,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = CloseBtn })

    Connect(CloseBtn.MouseEnter, function()
        Tween(CloseBtn, 0.15, { BackgroundTransparency = 0 })
    end)
    Connect(CloseBtn.MouseLeave, function()
        Tween(CloseBtn, 0.15, { BackgroundTransparency = 1 })
    end)

    -- Minimize button
    local MinBtn = New("TextButton", {
        BackgroundColor3 = theme.Hover,
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, -32, 0.5, 0),
        Size = UDim2.fromOffset(28, 22),
        Font = Enum.Font.GothamBold,
        TextSize = 14,
        TextColor3 = theme.Text,
        Text = "—",
        AutoButtonColor = false,
        ZIndex = 7,
        Parent = TitleBar,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = MinBtn })

    Connect(MinBtn.MouseEnter, function()
        Tween(MinBtn, 0.15, { BackgroundTransparency = 0.85 })
    end)
    Connect(MinBtn.MouseLeave, function()
        Tween(MinBtn, 0.15, { BackgroundTransparency = 1 })
    end)

    -- Body container (Tab rail + Content)
    local Body = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 0, 0, 36),
        Size = UDim2.new(1, 0, 1, -36),
        ZIndex = 3,
        Parent = Window,
    })

    local TabRail = New("Frame", {
        BackgroundColor3 = theme.TabRail,
        BackgroundTransparency = 0.4,
        BorderSizePixel = 0,
        Position = UDim2.fromOffset(8, 8),
        Size = UDim2.new(0, 150, 1, -16),
        ZIndex = 4,
        Parent = Body,
    })
    New("UICorner", { CornerRadius = UDim.new(0, 8), Parent = TabRail })
    MakeThinBorder(TabRail, theme)
    New("UIPadding", {
        PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8),
        PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
        Parent = TabRail,
    })
    local TabList = New("UIListLayout", {
        Padding = UDim.new(0, 4),
        SortOrder = Enum.SortOrder.LayoutOrder,
        Parent = TabRail,
    })

    local ContentArea = New("Frame", {
        BackgroundTransparency = 1,
        Position = UDim2.new(0, 166, 0, 8),
        Size = UDim2.new(1, -174, 1, -16),
        ClipsDescendants = true,
        ZIndex = 4,
        Parent = Body,
    })

    -- Drag
    do
        local dragging, dragStart, startPos
        Connect(TitleBar.InputBegan, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = true
                dragStart = input.Position
                startPos = Window.Position
            end
        end)
        Connect(TitleBar.InputEnded, function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                dragging = false
            end
        end)
        Connect(UserInputService.InputChanged, function(input)
            if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                local delta = input.Position - dragStart
                Window.Position = UDim2.new(
                    startPos.X.Scale, startPos.X.Offset + delta.X,
                    startPos.Y.Scale, startPos.Y.Offset + delta.Y
                )
            end
        end)
    end

    -- Toggle key
    local minimized = false
    local function ToggleVisibility()
        minimized = not minimized
        if minimized then
            Tween(Window, 0.25, { Size = UDim2.new(windowSize.X.Scale, windowSize.X.Offset, 0, 36) })
            Tween(BlurEffect, 0.25, { Size = 0 })
        else
            Tween(Window, 0.25, { Size = windowSize })
            Tween(BlurEffect, 0.25, { Size = BlurIntensity })
        end
    end
    Connect(MinBtn.MouseButton1Click, ToggleVisibility)

    local toggleKey = config.MinimizeKey or Enum.KeyCode.LeftControl
    Connect(UserInputService.InputBegan, function(i, gpe)
        if gpe then return end
        if i.KeyCode == toggleKey then ToggleVisibility() end
    end)

    Connect(CloseBtn.MouseButton1Click, function()
        FluentMorph:Destroy()
    end)

    -- Animation in
    Window.Size = UDim2.fromOffset(0, 0)
    Tween(Window, 0.4, { Size = windowSize }, Enum.EasingStyle.Back)

    ----------------------------------------------------------------------
    -- WINDOW OBJECT
    ----------------------------------------------------------------------
    local WindowObj = {
        Tabs       = {},
        ActiveTab  = nil,
        Theme      = theme,
        Frame      = Window,
        TitleLabel = TitleLabel,
    }

    function WindowObj:SelectTab(tabIndex)
        for i, t in ipairs(self.Tabs) do
            if i == tabIndex then
                t.Container.Visible = true
                Tween(t.Button, 0.2, { BackgroundTransparency = 0.85 })
                t.Indicator.Visible = true
                Tween(t.Indicator, 0.2, { BackgroundColor3 = theme.SelectedTab })
                t.Label.TextColor3 = theme.Text
            else
                t.Container.Visible = false
                Tween(t.Button, 0.2, { BackgroundTransparency = 1 })
                t.Indicator.Visible = false
                t.Label.TextColor3 = theme.SubText
            end
        end
        self.ActiveTab = tabIndex
    end

    function WindowObj:Dialog(opts)
        opts = opts or {}
        local DialogShade = New("Frame", {
            BackgroundColor3 = Color3.new(0, 0, 0),
            BackgroundTransparency = 0.45,
            Size = UDim2.fromScale(1, 1),
            ZIndex = 50,
            Parent = Window,
        })
        New("UICorner", { CornerRadius = UDim.new(0, 10), Parent = DialogShade })

        local Box = New("Frame", {
            BackgroundColor3 = theme.Dialog,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromOffset(360, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            ZIndex = 51,
            Parent = DialogShade,
        })
        New("UICorner", { CornerRadius = UDim.new(0, 8), Parent = Box })
        MakeThinBorder(Box, theme)
        New("UIPadding", {
            PaddingTop = UDim.new(0, 16), PaddingBottom = UDim.new(0, 14),
            PaddingLeft = UDim.new(0, 16), PaddingRight = UDim.new(0, 16),
            Parent = Box,
        })
        local L = New("UIListLayout", { Padding = UDim.new(0, 10), Parent = Box })

        New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 22),
            Font = ResolveFont("Bold"),
            TextSize = 16,
            TextColor3 = theme.Text,
            Text = opts.Title or "Dialog",
            TextXAlignment = Enum.TextXAlignment.Left,
            ZIndex = 52,
            Parent = Box,
        })
        New("TextLabel", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 0),
            AutomaticSize = Enum.AutomaticSize.Y,
            Font = BodyFont,
            TextSize = 13,
            TextColor3 = theme.SubText,
            Text = opts.Content or "",
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            RichText = true,
            ZIndex = 52,
            Parent = Box,
        })

        local BtnRow = New("Frame", {
            BackgroundTransparency = 1,
            Size = UDim2.new(1, 0, 0, 32),
            ZIndex = 52,
            Parent = Box,
        })
        New("UIListLayout", {
            FillDirection = Enum.FillDirection.Horizontal,
            HorizontalAlignment = Enum.HorizontalAlignment.Right,
            Padding = UDim.new(0, 8),
            Parent = BtnRow,
        })

        for _, b in ipairs(opts.Buttons or { { Title = "OK" } }) do
            local btn = New("TextButton", {
                BackgroundColor3 = theme.Element,
                Size = UDim2.fromOffset(96, 32),
                Font = ResolveFont("Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = b.Title or "OK",
                AutoButtonColor = false,
                ZIndex = 53,
                Parent = BtnRow,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 6), Parent = btn })
            MakeThinBorder(btn, theme)
            ApplyRevealHighlight(btn, theme)
            Connect(btn.MouseButton1Click, function()
                if b.Callback then pcall(b.Callback) end
                DialogShade:Destroy()
            end)
        end
    end

    ----------------------------------------------------------------------
    -- TAB
    ----------------------------------------------------------------------
    function WindowObj:AddTab(tabConfig)
        tabConfig = tabConfig or {}
        local title = type(tabConfig) == "string" and tabConfig or (tabConfig.Title or "Tab")
        local icon  = (type(tabConfig) == "table") and tabConfig.Icon or nil

        local TabBtn = New("TextButton", {
            BackgroundColor3 = theme.Hover,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.new(1, 0, 0, 30),
            Text = "",
            AutoButtonColor = false,
            Parent = TabRail,
        })
        New("UICorner", { CornerRadius = UDim.new(0, 6), Parent = TabBtn })
        ApplyRevealHighlight(TabBtn, theme)

        local Indicator = New("Frame", {
            BackgroundColor3 = theme.Tab,
            BorderSizePixel = 0,
            AnchorPoint = Vector2.new(0, 0.5),
            Position = UDim2.new(0, 4, 0.5, 0),
            Size = UDim2.fromOffset(2, 14),
            Visible = false,
            Parent = TabBtn,
        })
        New("UICorner", { CornerRadius = UDim.new(0, 1), Parent = Indicator })

        local TabLabel = New("TextLabel", {
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(14, 0),
            Size = UDim2.new(1, -16, 1, 0),
            Font = BodyFont,
            TextSize = 13,
            TextColor3 = theme.SubText,
            Text = title,
            TextXAlignment = Enum.TextXAlignment.Left,
            Parent = TabBtn,
        })

        local Container = New("ScrollingFrame", {
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Size = UDim2.fromScale(1, 1),
            CanvasSize = UDim2.new(),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
            ScrollBarThickness = 3,
            ScrollBarImageColor3 = theme.SubText,
            ScrollBarImageTransparency = 0.5,
            Visible = false,
            Parent = ContentArea,
        })
        New("UIListLayout", {
            Padding = UDim.new(0, 8),
            SortOrder = Enum.SortOrder.LayoutOrder,
            Parent = Container,
        })
        New("UIPadding", {
            PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 8),
            Parent = Container,
        })

        local TabObj = {
            Button    = TabBtn,
            Label     = TabLabel,
            Indicator = Indicator,
            Container = Container,
            Theme     = theme,
            Window    = WindowObj,
        }

        local idx = #self.Tabs + 1
        table.insert(self.Tabs, TabObj)

        Connect(TabBtn.MouseButton1Click, function() WindowObj:SelectTab(idx) end)

        if idx == 1 then WindowObj:SelectTab(1) end

        ----------------------------------------------------------------
        -- ELEMENT BUILDER HELPERS
        ----------------------------------------------------------------
        local function BuildBaseElement(height)
            local Frame = New("Frame", {
                BackgroundColor3 = theme.Element,
                BackgroundTransparency = theme.ElementTransparency,
                BorderSizePixel = 0,
                Size = UDim2.new(1, -4, 0, height or 36),
                Parent = Container,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 6), Parent = Frame })
            MakeThinBorder(Frame, theme)
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 12),
                Parent = Frame,
            })
            return Frame
        end

        ----------------------------------------------------------------
        -- AddParagraph (Section heading + description)
        ----------------------------------------------------------------
        function TabObj:AddParagraph(opts)
            opts = opts or {}
            local Frame = New("Frame", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -4, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Parent = Container,
            })
            New("UIListLayout", { Padding = UDim.new(0, 4), Parent = Frame })

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, 0, 0, 18),
                Font = ResolveFont(opts.TitleFont or "Bold"),
                TextSize = opts.TitleSize or 14,
                TextColor3 = theme.Text,
                Text = opts.Title or "Section",
                TextXAlignment = Enum.TextXAlignment.Left,
                RichText = true,
                Parent = Frame,
            })
            if opts.Content then
                New("TextLabel", {
                    BackgroundTransparency = 1,
                    Size = UDim2.new(1, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Font = ResolveFont(opts.Font or "Sans"),
                    TextSize = 12,
                    TextColor3 = theme.SubText,
                    TextWrapped = true,
                    Text = opts.Content,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    RichText = true,
                    Parent = Frame,
                })
            end
            return Frame
        end

        ----------------------------------------------------------------
        -- AddButton
        ----------------------------------------------------------------
        function TabObj:AddButton(opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)
            local Btn = New("TextButton", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Button",
                TextXAlignment = Enum.TextXAlignment.Left,
                AutoButtonColor = false,
                Parent = Frame,
            })
            ApplyRevealHighlight(Btn, theme)

            local Arrow = New("TextLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.fromOffset(20, 20),
                Font = Enum.Font.GothamBold,
                TextSize = 14,
                TextColor3 = theme.SubText,
                Text = "›",
                Parent = Btn,
            })

            Connect(Btn.MouseButton1Click, function()
                if opts.Callback then pcall(opts.Callback) end
                Tween(Frame, 0.1, { BackgroundTransparency = math.max(0, theme.ElementTransparency - 0.2) })
                task.delay(0.12, function()
                    Tween(Frame, 0.2, { BackgroundTransparency = theme.ElementTransparency })
                end)
            end)

            return { Instance = Frame, Set = function(_, t) Btn.Text = t end }
        end

        ----------------------------------------------------------------
        -- AddToggle
        ----------------------------------------------------------------
        function TabObj:AddToggle(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(1, -56, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Toggle",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local Switch = New("TextButton", {
                BackgroundColor3 = theme.ToggleSlider,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.fromOffset(38, 20),
                Text = "",
                AutoButtonColor = false,
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Switch })
            MakeThinBorder(Switch, theme)

            local Knob = New("Frame", {
                BackgroundColor3 = theme.ToggleToggled,
                AnchorPoint = Vector2.new(0, 0.5),
                Position = UDim2.new(0, 3, 0.5, 0),
                Size = UDim2.fromOffset(14, 14),
                BorderSizePixel = 0,
                Parent = Switch,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })

            local state = opts.Default or false

            local function refresh()
                if state then
                    Tween(Switch, 0.15, { BackgroundColor3 = theme.Accent })
                    Tween(Knob,   0.15, { Position = UDim2.new(1, -17, 0.5, 0) })
                else
                    Tween(Switch, 0.15, { BackgroundColor3 = theme.ToggleSlider })
                    Tween(Knob,   0.15, { Position = UDim2.new(0, 3, 0.5, 0) })
                end
            end

            local ToggleObj = {
                Value = state,
                Frame = Frame,
                SetValue = function(self, v)
                    state = v and true or false
                    self.Value = state
                    refresh()
                    if opts.Callback then pcall(opts.Callback, state) end
                end,
            }

            refresh()

            Connect(Switch.MouseButton1Click, function()
                ToggleObj:SetValue(not state)
            end)

            if flag then FluentMorph.Options[flag] = ToggleObj end
            return ToggleObj
        end

        ----------------------------------------------------------------
        -- AddSlider
        ----------------------------------------------------------------
        function TabObj:AddSlider(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(54)

            local TitleLbl = New("TextLabel", {
                BackgroundTransparency = 1,
                Position = UDim2.fromOffset(0, 4),
                Size = UDim2.new(1, 0, 0, 18),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Slider",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local ValLbl = New("TextLabel", {
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(1, 0),
                Position = UDim2.new(1, 0, 0, 4),
                Size = UDim2.new(0.4, 0, 0, 18),
                Font = ResolveFont("Mono"),
                TextSize = 12,
                TextColor3 = theme.SubText,
                Text = "0",
                TextXAlignment = Enum.TextXAlignment.Right,
                Parent = Frame,
            })

            local Rail = New("Frame", {
                BackgroundColor3 = theme.SliderRail,
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0, 1),
                Position = UDim2.new(0, 0, 1, -10),
                Size = UDim2.new(1, 0, 0, 4),
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Rail })

            local Fill = New("Frame", {
                BackgroundColor3 = theme.Accent,
                BorderSizePixel = 0,
                Size = UDim2.fromScale(0, 1),
                Parent = Rail,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Fill })

            local Knob = New("Frame", {
                BackgroundColor3 = Color3.new(1, 1, 1),
                BorderSizePixel = 0,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.fromScale(0, 0.5),
                Size = UDim2.fromOffset(12, 12),
                Parent = Rail,
            })
            New("UICorner", { CornerRadius = UDim.new(1, 0), Parent = Knob })

            local minV   = opts.Min or 0
            local maxV   = opts.Max or 100
            local step   = opts.Rounding and (10 ^ -(opts.Rounding)) or (opts.Step or 1)
            local value  = math.clamp(opts.Default or minV, minV, maxV)

            local function setValue(v)
                v = math.clamp(v, minV, maxV)
                v = math.floor(v / step + 0.5) * step
                value = v
                local pct = (v - minV) / (maxV - minV)
                Fill.Size  = UDim2.fromScale(pct, 1)
                Knob.Position = UDim2.fromScale(pct, 0.5)
                ValLbl.Text = string.format("%s%s", tostring(v), opts.Suffix or "")
                if opts.Callback then pcall(opts.Callback, v) end
            end

            setValue(value)

            local dragging
            Connect(Rail.InputBegan, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = true
                end
            end)
            Connect(UserInputService.InputEnded, function(input)
                if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
                    dragging = false
                end
            end)
            Connect(UserInputService.InputChanged, function(input)
                if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
                    local rel = (input.Position.X - Rail.AbsolutePosition.X) / Rail.AbsoluteSize.X
                    rel = math.clamp(rel, 0, 1)
                    setValue(minV + (maxV - minV) * rel)
                end
            end)

            local SliderObj = {
                Value = value,
                Frame = Frame,
                SetValue = function(_, v) setValue(v) end,
            }
            if flag then FluentMorph.Options[flag] = SliderObj end
            return SliderObj
        end

        ----------------------------------------------------------------
        -- AddDropdown
        ----------------------------------------------------------------
        function TabObj:AddDropdown(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.5, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Dropdown",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local DDBtn = New("TextButton", {
                BackgroundColor3 = theme.DropdownFrame,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0.45, 0, 0, 24),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 12,
                TextColor3 = theme.Text,
                Text = (opts.Default or "Select"),
                AutoButtonColor = false,
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = DDBtn })
            MakeThinBorder(DDBtn, theme)
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
                Parent = DDBtn,
            })
            DDBtn.TextXAlignment = Enum.TextXAlignment.Left

            local Holder = New("Frame", {
                BackgroundColor3 = theme.DropdownHolder,
                BorderSizePixel = 0,
                Position = UDim2.new(0, 0, 1, 4),
                Size = UDim2.new(1, 0, 0, 0),
                AutomaticSize = Enum.AutomaticSize.Y,
                Visible = false,
                ZIndex = 30,
                Parent = DDBtn,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Holder })
            MakeThinBorder(Holder, theme)
            local List = New("UIListLayout", { Padding = UDim.new(0, 2), Parent = Holder })
            New("UIPadding", {
                PaddingTop = UDim.new(0, 4), PaddingBottom = UDim.new(0, 4),
                PaddingLeft = UDim.new(0, 4), PaddingRight = UDim.new(0, 4),
                Parent = Holder,
            })

            local current = opts.Default
            local DDObj = { Value = current, Frame = Frame }

            local function buildOptions(values)
                for _, c in ipairs(Holder:GetChildren()) do
                    if c:IsA("TextButton") then c:Destroy() end
                end
                for _, v in ipairs(values or {}) do
                    local Opt = New("TextButton", {
                        BackgroundColor3 = theme.DropdownOption,
                        BackgroundTransparency = 0.6,
                        Size = UDim2.new(1, 0, 0, 24),
                        Font = ResolveFont("Sans"),
                        TextSize = 12,
                        TextColor3 = theme.Text,
                        Text = tostring(v),
                        AutoButtonColor = false,
                        ZIndex = 31,
                        Parent = Holder,
                    })
                    New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Opt })
                    ApplyRevealHighlight(Opt, theme)
                    Connect(Opt.MouseButton1Click, function()
                        DDBtn.Text = tostring(v)
                        DDObj.Value = v
                        Holder.Visible = false
                        if opts.Callback then pcall(opts.Callback, v) end
                    end)
                end
            end

            buildOptions(opts.Values or {})

            DDObj.SetValues = function(_, values)
                buildOptions(values)
            end
            DDObj.SetValue = function(_, v)
                DDBtn.Text = tostring(v)
                DDObj.Value = v
                if opts.Callback then pcall(opts.Callback, v) end
            end

            Connect(DDBtn.MouseButton1Click, function()
                Holder.Visible = not Holder.Visible
            end)

            if flag then FluentMorph.Options[flag] = DDObj end
            return DDObj
        end

        ----------------------------------------------------------------
        -- AddInput
        ----------------------------------------------------------------
        function TabObj:AddInput(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.45, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Input",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local Box = New("Frame", {
                BackgroundColor3 = theme.Input,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0.5, 0, 0, 24),
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Box })
            MakeThinBorder(Box, theme)

            local TB = New("TextBox", {
                BackgroundTransparency = 1,
                Size = UDim2.fromScale(1, 1),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 12,
                TextColor3 = theme.Text,
                PlaceholderColor3 = theme.SubText,
                PlaceholderText = opts.Placeholder or "Type here...",
                Text = opts.Default or "",
                ClearTextOnFocus = false,
                Parent = Box,
            })
            New("UIPadding", {
                PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8),
                Parent = TB,
            })

            Connect(TB.Focused, function()
                Tween(Box, 0.15, { BackgroundColor3 = theme.InputFocused })
            end)
            Connect(TB.FocusLost, function(enter)
                Tween(Box, 0.15, { BackgroundColor3 = theme.Input })
                if opts.Callback then pcall(opts.Callback, TB.Text, enter) end
            end)

            local InpObj = {
                Value = TB.Text,
                Frame = Frame,
                SetValue = function(_, v) TB.Text = tostring(v) end,
            }
            Connect(TB:GetPropertyChangedSignal("Text"), function() InpObj.Value = TB.Text end)
            if flag then FluentMorph.Options[flag] = InpObj end
            return InpObj
        end

        ----------------------------------------------------------------
        -- AddKeybind
        ----------------------------------------------------------------
        function TabObj:AddKeybind(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.6, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Keybind",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local Btn = New("TextButton", {
                BackgroundColor3 = theme.Keybind,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.new(0, 80, 0, 24),
                Font = ResolveFont("Mono"),
                TextSize = 12,
                TextColor3 = theme.Text,
                AutoButtonColor = false,
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Btn })
            MakeThinBorder(Btn, theme)

            local current = opts.Default or Enum.KeyCode.E
            Btn.Text = current.Name

            local listening = false
            Connect(Btn.MouseButton1Click, function()
                listening = true
                Btn.Text = "..."
            end)

            Connect(UserInputService.InputBegan, function(i, gpe)
                if listening and i.UserInputType == Enum.UserInputType.Keyboard then
                    current = i.KeyCode
                    Btn.Text = current.Name
                    listening = false
                    return
                end
                if not gpe and i.KeyCode == current then
                    if opts.Callback then pcall(opts.Callback, current) end
                end
            end)

            local KbObj = {
                Value = current,
                Frame = Frame,
                SetValue = function(_, k)
                    current = k
                    Btn.Text = k.Name
                end,
            }
            if flag then FluentMorph.Options[flag] = KbObj end
            return KbObj
        end

        ----------------------------------------------------------------
        -- AddColorpicker (simple HSV)
        ----------------------------------------------------------------
        function TabObj:AddColorpicker(flag, opts)
            opts = opts or {}
            local Frame = BuildBaseElement(36)

            New("TextLabel", {
                BackgroundTransparency = 1,
                Size = UDim2.new(0.7, 0, 1, 0),
                Font = ResolveFont(opts.Font or "Sans"),
                TextSize = 13,
                TextColor3 = theme.Text,
                Text = opts.Title or "Color",
                TextXAlignment = Enum.TextXAlignment.Left,
                Parent = Frame,
            })

            local current = opts.Default or theme.Accent
            local Swatch = New("TextButton", {
                BackgroundColor3 = current,
                AnchorPoint = Vector2.new(1, 0.5),
                Position = UDim2.new(1, 0, 0.5, 0),
                Size = UDim2.fromOffset(40, 22),
                Text = "",
                AutoButtonColor = false,
                Parent = Frame,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = Swatch })
            MakeThinBorder(Swatch, theme)

            local Picker = New("Frame", {
                BackgroundColor3 = theme.DropdownHolder,
                Position = UDim2.new(0, 0, 1, 4),
                Size = UDim2.fromOffset(180, 200),
                Visible = false,
                ZIndex = 40,
                Parent = Swatch,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 6), Parent = Picker })
            MakeThinBorder(Picker, theme)
            New("UIPadding", { PaddingTop = UDim.new(0, 8), PaddingBottom = UDim.new(0, 8), PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8), Parent = Picker })

            local SV = New("ImageLabel", {
                BackgroundColor3 = Color3.fromHSV(0, 1, 1),
                Image = "rbxassetid://4155801252",
                Size = UDim2.new(1, 0, 0, 140),
                ZIndex = 41,
                Parent = Picker,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = SV })

            local HueBar = New("Frame", {
                BackgroundColor3 = Color3.new(1, 1, 1),
                Position = UDim2.new(0, 0, 0, 148),
                Size = UDim2.new(1, 0, 0, 14),
                ZIndex = 41,
                Parent = Picker,
            })
            New("UICorner", { CornerRadius = UDim.new(0, 4), Parent = HueBar })
            New("UIGradient", {
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0,    Color3.fromHSV(0,    1, 1)),
                    ColorSequenceKeypoint.new(0.16, Color3.fromHSV(0.16, 1, 1)),
                    ColorSequenceKeypoint.new(0.33, Color3.fromHSV(0.33, 1, 1)),
                    ColorSequenceKeypoint.new(0.5,  Color3.fromHSV(0.5,  1, 1)),
                    ColorSequenceKeypoint.new(0.66, Color3.fromHSV(0.66, 1, 1)),
                    ColorSequenceKeypoint.new(0.83, Color3.fromHSV(0.83, 1, 1)),
                    ColorSequenceKeypoint.new(1,    Color3.fromHSV(1,    1, 1)),
                }),
                Parent = HueBar,
            })

            local h, s, v = current:ToHSV()

            local function update()
                local col = Color3.fromHSV(h, s, v)
                Swatch.BackgroundColor3 = col
                SV.BackgroundColor3 = Color3.fromHSV(h, 1, 1)
                if opts.Callback then pcall(opts.Callback, col) end
            end
            update()

            local draggingSV, draggingH = false, false
            Connect(SV.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSV = true end end)
            Connect(HueBar.InputBegan, function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingH = true end end)
            Connect(UserInputService.InputEnded, function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 then draggingSV, draggingH = false, false end
            end)
            Connect(UserInputService.InputChanged, function(i)
                if i.UserInputType ~= Enum.UserInputType.MouseMovement then return end
                if draggingSV then
                    local rx = math.clamp((i.Position.X - SV.AbsolutePosition.X) / SV.AbsoluteSize.X, 0, 1)
                    local ry = math.clamp((i.Position.Y - SV.AbsolutePosition.Y) / SV.AbsoluteSize.Y, 0, 1)
                    s, v = rx, 1 - ry
                    update()
                elseif draggingH then
                    local rx = math.clamp((i.Position.X - HueBar.AbsolutePosition.X) / HueBar.AbsoluteSize.X, 0, 1)
                    h = rx
                    update()
                end
            end)

            Connect(Swatch.MouseButton1Click, function()
                Picker.Visible = not Picker.Visible
            end)

            local CObj = {
                Value = current,
                Frame = Frame,
                SetValue = function(_, c)
                    h, s, v = c:ToHSV()
                    update()
                end,
            }
            if flag then FluentMorph.Options[flag] = CObj end
            return CObj
        end

        ----------------------------------------------------------------
        -- AddSection (alias for paragraph header)
        ----------------------------------------------------------------
        function TabObj:AddSection(title)
            return self:AddParagraph({ Title = title })
        end

        -- backwards-compat lowercase aliases (Fluent legacy)
        TabObj.addButton      = TabObj.AddButton
        TabObj.addToggle      = TabObj.AddToggle
        TabObj.addSlider      = TabObj.AddSlider
        TabObj.addDropdown    = TabObj.AddDropdown
        TabObj.addInput       = TabObj.AddInput
        TabObj.addKeybind     = TabObj.AddKeybind
        TabObj.addColorpicker = TabObj.AddColorpicker
        TabObj.addParagraph   = TabObj.AddParagraph

        return TabObj
    end

    table.insert(self.Windows, WindowObj)
    return WindowObj
end

----------------------------------------------------------------------
-- DESTROY / UNLOAD
----------------------------------------------------------------------
function FluentMorph:Destroy()
    if self.Unloaded then return end
    self.Unloaded = true
    for _, c in ipairs(self.Connections) do pcall(function() c:Disconnect() end) end
    self.Connections = {}
    Tween(BlurEffect, 0.3, { Size = 0 })
    task.delay(0.35, function()
        if BlurEffect then BlurEffect:Destroy() end
        if ScreenGui then ScreenGui:Destroy() end
    end)
end

function FluentMorph:Unload() return self:Destroy() end

----------------------------------------------------------------------
-- SAVE MANAGER (basic)
----------------------------------------------------------------------
function FluentMorph.SaveManager:SetLibrary(lib) self.Library = lib end
function FluentMorph.SaveManager:SetFolder(folder)
    self.Folder = folder
    if isfolder and not isfolder(folder) then pcall(makefolder, folder) end
end
function FluentMorph.SaveManager:Save(name)
    if not self.Folder or not writefile then return end
    local data = {}
    for k, opt in pairs(FluentMorph.Options) do
        if typeof(opt.Value) == "Color3" then
            data[k] = { type = "Color3", value = { opt.Value.R, opt.Value.G, opt.Value.B } }
        elseif typeof(opt.Value) == "EnumItem" then
            data[k] = { type = "EnumItem", value = tostring(opt.Value) }
        else
            data[k] = { type = typeof(opt.Value), value = opt.Value }
        end
    end
    pcall(writefile, self.Folder .. "/" .. name .. ".json", HttpService:JSONEncode(data))
end
function FluentMorph.SaveManager:Load(name)
    if not self.Folder or not readfile or not isfile then return end
    local path = self.Folder .. "/" .. name .. ".json"
    if not isfile(path) then return end
    local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
    if not ok then return end
    for k, entry in pairs(data) do
        local opt = FluentMorph.Options[k]
        if opt and opt.SetValue then
            if entry.type == "Color3" then
                opt:SetValue(Color3.new(entry.value[1], entry.value[2], entry.value[3]))
            else
                opt:SetValue(entry.value)
            end
        end
    end
end

return FluentMorph
