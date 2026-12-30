local Players = game:GetService("Players")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer

local antiAfkConnection = LocalPlayer.Idled:Connect(function()
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    task.wait(0.2)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 0)
end)
print("Anti-AFK ✅")





local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local localPlayer = Players.LocalPlayer or Players:GetPropertyChangedSignal("LocalPlayer"):Wait() or Players.LocalPlayer

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local ICONS_URL = "https://raw.githubusercontent.com/Footagesus/Icons/main/gravity/dist/Icons.lua"
local ICON_TABLE = {}

local function loadIconTable()
    if next(ICON_TABLE) then return end
    local ok, source = pcall(game.HttpGet, game, ICONS_URL)
    if not ok or not source then return end
    local loader = loadstring or load
    local chunk = loader(source)
    if chunk then
        local success, tbl = pcall(chunk)
        if success and type(tbl) == "table" then
            ICON_TABLE = tbl
        end
    end
end

local function getIcon(name)
    loadIconTable()
    local id = ICON_TABLE[name]
    if not id then return "rbxassetid://10723345479" end
    return id
end


local screenGui = Instance.new("ScreenGui")
screenGui.Name = "UniversalMenuGui_Delta"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if gethui then
    screenGui.Parent = gethui()
elseif syn and syn.protect_gui then
    syn.protect_gui(screenGui)
    screenGui.Parent = CoreGui
else
    screenGui.Parent = CoreGui
end


local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(0, 480, 0, 350)
mainFrame.Position = UDim2.new(0.5, -240, 0.5, -175)
mainFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- [BINAGO] Puti para lumabas nang tama ang gradient
mainFrame.BackgroundTransparency = 0
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.ClipsDescendants = true
mainFrame.Visible = false
mainFrame.Parent = screenGui



local mainGradient = Instance.new("UIGradient")

mainGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(15, 15, 15)), -- Mas madilim
    ColorSequenceKeypoint.new(1, Color3.fromRGB(5, 5, 5))
})

mainGradient.Rotation = 90
mainGradient.Parent = mainFrame

local mainCorner = Instance.new("UICorner")
mainCorner.CornerRadius = UDim.new(0, 16)
mainCorner.Parent = mainFrame


local toggleButton = Instance.new("ImageButton")
toggleButton.Name = "MenuToggleButton"
toggleButton.Size = UDim2.new(0, 68, 0, 68)
toggleButton.Position = UDim2.new(0, 20, 0.5, -34)
toggleButton.BackgroundTransparency = 1
toggleButton.Image = "rbxassetid://139934599708171"
toggleButton.ImageColor3 = Color3.fromRGB(255, 255, 255)
toggleButton.Active = true
toggleButton.Parent = screenGui


local function makeDraggable(frame)
    local dragging, dragInput, dragStart, startPos
    local function update(input)
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
    frame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then dragging = false end
            end)
        end
    end)
    frame.InputChanged:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            dragInput = input
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if input == dragInput and dragging then update(input) end
    end)
end


local controlsFrame = Instance.new("Frame")
controlsFrame.Name = "Controls"
controlsFrame.Size = UDim2.new(0, 72, 0, 20)
controlsFrame.Position = UDim2.new(1, -87, 0, 12)
controlsFrame.BackgroundTransparency = 1
controlsFrame.Parent = mainFrame

local colors = {Color3.fromRGB(255, 95, 87), Color3.fromRGB(254, 188, 46), Color3.fromRGB(40, 200, 64)}
for i, color in ipairs(colors) do
    local dot = Instance.new("TextButton")
    dot.Name = "ControlDot" .. i
    dot.Size = UDim2.new(0, 16, 0, 16)
    dot.Position = UDim2.new(0, (i - 1) * 24, 0, 2)
    dot.BackgroundColor3 = color
    dot.BorderSizePixel = 0
    dot.Text = ""
    local dotCorner = Instance.new("UICorner")
    dotCorner.CornerRadius = UDim.new(1, 0)
    dotCorner.Parent = dot
    dot.Parent = controlsFrame
end

local titleLabel = Instance.new("TextLabel")
titleLabel.Name = "Title"
titleLabel.Size = UDim2.new(1, 0, 0, 40)
titleLabel.Position = UDim2.new(0, 0, 0, 5)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "IOHUB"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 16
titleLabel.Parent = mainFrame

local logo = Instance.new("ImageLabel")
logo.Name = "Logo"
logo.Size = UDim2.new(0, 24, 0, 24)
logo.Position = UDim2.new(0, 15, 0, 12)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://10840244199"
logo.ImageColor3 = Color3.fromRGB(255, 30, 30)
logo.Parent = mainFrame


----------------------------------------------------
-- TOGGLE LOGIC & MOUSE UNLOCK (PC)
----------------------------------------------------
local isMenuOpen = false
local isTweening = false

local function minimizeToButton()
    if isTweening then return end
    isTweening = true

    -- Kapag isinara ang menu, ibalik sa lock ang mouse (para makapaglaro)
    UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
    UserInputService.MouseIconEnabled = false

    local fadeInfo = TweenInfo.new(0.25, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
    TweenService:Create(titleLabel, fadeInfo, {TextTransparency = 1}):Play()
    TweenService:Create(logo, fadeInfo, {ImageTransparency = 1}):Play()
    TweenService:Create(mainCorner, fadeInfo, {CornerRadius = UDim.new(0, 0)}):Play()

    local closeTween = TweenService:Create(mainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.InOut), {
        Size = UDim2.new(0, 480, 0, 0),
        Position = UDim2.new(0.5, -240, 0.5, 0)
    })
    closeTween:Play()
    closeTween.Completed:Connect(function()
        mainFrame.Visible = false
        titleLabel.TextTransparency = 0
        logo.ImageTransparency = 0
        mainCorner.CornerRadius = UDim.new(0, 16)
        isMenuOpen = false
        isTweening = false
    end)
end

local function openMenu()
    if isTweening then return end
    isTweening = true

    mainFrame.Visible = true
    mainFrame.Size = UDim2.new(0, 480, 0, 0)
    mainFrame.Position = UDim2.new(0.5, -240, 0.5, 0)

    -- Ipapakita ang mouse pagbukas ng menu
    UserInputService.MouseIconEnabled = true

    titleLabel.TextTransparency = 1
    logo.ImageTransparency = 1
    mainCorner.CornerRadius = UDim.new(0, 0)

    local openTween = TweenService:Create(mainFrame, TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 480, 0, 350),
        Position = UDim2.new(0.5, -240, 0.5, -175)
    })
    openTween:Play()

    task.delay(0.15, function()
        local fadeInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
        TweenService:Create(titleLabel, fadeInfo, {TextTransparency = 0}):Play()
        TweenService:Create(logo, fadeInfo, {ImageTransparency = 0}):Play()
        TweenService:Create(mainCorner, fadeInfo, {CornerRadius = UDim.new(0, 16)}):Play()
    end)

    openTween.Completed:Connect(function()
        isMenuOpen = true
        isTweening = false
    end)
end

local function toggleMenu()
    if isTweening then return end
    if isMenuOpen then 
        minimizeToButton() 
    else 
        openMenu() 
    end
end

-- [MAHALAGANG DAGDAG] Loop para pwersahin ang mouse na lumabas kahit i-lock ng game (Shift Lock)
RunService.RenderStepped:Connect(function()
    if isMenuOpen then
        -- Kung nakabukas ang menu, pilitin ang mouse na maging free (Default)
        if UserInputService.MouseBehavior ~= Enum.MouseBehavior.Default then
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end
    end
end)

-- Mouse click sa floating button
toggleButton.MouseButton1Click:Connect(toggleMenu)

-- Keyboard Shortcut (Z key para sa Menu at Mouse)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end 
    
    if input.KeyCode == Enum.KeyCode.Z then
        if not UserInputService:GetFocusedTextBox() then
            toggleMenu() -- Ito na ang bahala mag-open/close at mag-unlock/lock ng mouse
        end
    end
end)

-- Window control dots (red, yellow, green)
for _, dot in ipairs(controlsFrame:GetChildren()) do
    if dot:IsA("TextButton") then
        dot.MouseButton1Click:Connect(minimizeToButton)
    end
end

makeDraggable(mainFrame)
makeDraggable(toggleButton)


----------------------------------------------------
-- NAVIGATION & PAGES SETUP
----------------------------------------------------
-- BINAGO: Height ng sidebar (-130) para may space sa bottom panel
local sidebar = Instance.new("ScrollingFrame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 160, 1, -130) 
sidebar.Position = UDim2.new(0, 10, 0, 50)
sidebar.BackgroundTransparency = 1
sidebar.BorderSizePixel = 0
sidebar.ScrollBarThickness = 0
sidebar.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
sidebar.CanvasSize = UDim2.new(0, 0, 0, 0)
sidebar.ScrollingDirection = Enum.ScrollingDirection.Y
sidebar.Parent = mainFrame

local uiListSide = Instance.new("UIListLayout")
uiListSide.Padding = UDim.new(0, 8)
uiListSide.SortOrder = Enum.SortOrder.LayoutOrder
uiListSide.Parent = sidebar

uiListSide:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    sidebar.CanvasSize = UDim2.new(0, 0, 0, uiListSide.AbsoluteContentSize.Y)
end)

-- BAGONG DAGDAG: Bottom Panel para sa Icon Buttons
local bottomPanel = Instance.new("Frame")
bottomPanel.Name = "BottomPanel"
bottomPanel.Size = UDim2.new(0, 160, 0, 50)
bottomPanel.Position = UDim2.new(0, 10, 1, -60) -- Nasa pinaka-ilalim
bottomPanel.BackgroundTransparency = 1
bottomPanel.Parent = mainFrame

local bottomLayout = Instance.new("UIListLayout")
bottomLayout.FillDirection = Enum.FillDirection.Horizontal
bottomLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
bottomLayout.VerticalAlignment = Enum.VerticalAlignment.Center
bottomLayout.Padding = UDim.new(0, 10)
bottomLayout.Parent = bottomPanel


local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -190, 1, -70)
contentFrame.Position = UDim2.new(0, 180, 0, 50)
contentFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255) 
contentFrame.BackgroundTransparency = 0 
contentFrame.Parent = mainFrame


local contentGradient = Instance.new("UIGradient")

contentGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(24, 24, 24)), 
    ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 12))
})

contentGradient.Rotation = 90
contentGradient.Parent = contentFrame

local contentCorner = Instance.new("UICorner")
contentCorner.CornerRadius = UDim.new(0, 12)
contentCorner.Parent = contentFrame

local tabs = {}
local pages = {}
local activeTab = nil

local function createPageContainer()
    local scrollPage = Instance.new("ScrollingFrame")
    scrollPage.Size = UDim2.new(1, 0, 1, 0)
    scrollPage.Position = UDim2.new(0, 0, 0, 0)
    scrollPage.BackgroundTransparency = 1
    scrollPage.BorderSizePixel = 0
    scrollPage.CanvasSize = UDim2.new(0, 0, 0, 0)
    scrollPage.ScrollBarThickness = 0
    scrollPage.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
    scrollPage.Visible = false
    scrollPage.Parent = contentFrame

    local scrollPadding = Instance.new("UIPadding")
    scrollPadding.PaddingLeft = UDim.new(0, 10)
    scrollPadding.PaddingRight = UDim.new(0, 10)
    scrollPadding.PaddingTop = UDim.new(0, 10)
    scrollPadding.PaddingBottom = UDim.new(0, 10)
    scrollPadding.Parent = scrollPage

    local uiListContent = Instance.new("UIListLayout")
    uiListContent.Padding = UDim.new(0, 10)
    uiListContent.SortOrder = Enum.SortOrder.LayoutOrder
    uiListContent.HorizontalAlignment = Enum.HorizontalAlignment.Center
    uiListContent.Parent = scrollPage

    uiListContent:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        scrollPage.CanvasSize = UDim2.new(0, 0, 0, uiListContent.AbsoluteContentSize.Y + 20)
    end)

    return scrollPage
end

local function switchTab(tabName)
    for name, btnElements in pairs(tabs) do
        if name == tabName then
            btnElements.Button.BackgroundTransparency = 0.9
            btnElements.Icon.ImageColor3 = Color3.fromRGB(255, 100, 120)
            if btnElements.Label then btnElements.Label.TextColor3 = Color3.fromRGB(255, 255, 255) end
            if btnElements.Stroke then btnElements.Stroke.Enabled = true end
            pages[name].Visible = true

            -- [BAGONG DAGDAG] Kapag pinindot yung Global Chat, i-reset yung badge
            if name == "GlobalChat" and btnElements.Badge then
                _G.GlobalChatUnread = 0
                btnElements.Badge.Visible = false
                btnElements.Badge.Text = "0"
            end

        else
            btnElements.Button.BackgroundTransparency = 1
            btnElements.Icon.ImageColor3 = Color3.fromRGB(180, 180, 180)
            if btnElements.Label then btnElements.Label.TextColor3 = Color3.fromRGB(180, 180, 180) end
            if btnElements.Stroke then btnElements.Stroke.Enabled = false end
            pages[name].Visible = false

            -- [BAGONG DAGDAG] Kapag lumipat sa ibang tab, ibalik yung badge kung may unread
            if name == "GlobalChat" and btnElements.Badge and _G.GlobalChatUnread > 0 then
                btnElements.Badge.Text = tostring(_G.GlobalChatUnread)
                btnElements.Badge.Visible = true
            end
        end
    end
    activeTab = tabName
end

_G.GlobalChatUnread = 0

local function AddUnreadMessage()
    -- Magdadagdag lang kung HINDI naka-open yung Global Chat
    if activeTab ~= "GlobalChat" then
        _G.GlobalChatUnread = _G.GlobalChatUnread + 1
        
        local chatTab = tabs["GlobalChat"]
        if chatTab and chatTab.Badge then
            chatTab.Badge.Text = tostring(_G.GlobalChatUnread)
            chatTab.Badge.Visible = true
        end
    end
end


-- BAGONG FUNCTION: Para sa Icon-only Buttons sa ilalim (Walang 'local' para global)
function createLeftUnderPanel(name, iconSource)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 45, 0, 45)
    btn.BackgroundTransparency = 1
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = ""

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 10)
    btnCorner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(150, 20, 40)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Enabled = false
    stroke.Parent = btn

    local iconId = iconSource
    if not iconSource:match("^rbxasset") and not iconSource:match("^rbxthumb") then
        iconId = getIcon(iconSource)
    end

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 26, 0, 26)
    icon.Position = UDim2.new(0.5, -13, 0.5, -13)
    icon.BackgroundTransparency = 1
    icon.Image = iconId
    icon.ImageColor3 = Color3.fromRGB(180, 180, 180)
    icon.Parent = btn

    -- Notification Badge
    local badge = Instance.new("TextLabel")
    badge.Name = "NotificationBadge"
    badge.Size = UDim2.new(0, 18, 0, 18)
    badge.Position = UDim2.new(1, -9, 0, -9)
    badge.BackgroundColor3 = Color3.fromRGB(255, 60, 60)
    badge.TextColor3 = Color3.fromRGB(255, 255, 255)
    badge.Font = Enum.Font.GothamBold
    badge.TextSize = 10
    badge.Text = "0"
    badge.Visible = false
    badge.ZIndex = 2
    badge.Parent = btn

    local badgeCorner = Instance.new("UICorner")
    badgeCorner.CornerRadius = UDim.new(1, 0)
    badgeCorner.Parent = badge

    btn.MouseButton1Click:Connect(function() switchTab(name) end)
    btn.Parent = bottomPanel

    -- Isama natin yung Badge sa tabs table
    tabs[name] = {Button = btn, Icon = icon, Label = nil, Stroke = stroke, Badge = badge}
    pages[name] = createPageContainer()
end

local function createSidebarTab(name, iconSource)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 36)
    btn.BackgroundTransparency = 1
    btn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    btn.Text = ""

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn

    local stroke = Instance.new("UIStroke")
    stroke.Color = Color3.fromRGB(150, 20, 40)
    stroke.Thickness = 1
    stroke.Transparency = 0.5
    stroke.Enabled = false
    stroke.Parent = btn

    local iconId = iconSource
    if not iconSource:match("^rbxasset") and not iconSource:match("^rbxthumb") then
        iconId = getIcon(iconSource)
    end

    local icon = Instance.new("ImageLabel")
    icon.Size = UDim2.new(0, 16, 0, 16)
    icon.Position = UDim2.new(0, 12, 0.5, -8)
    icon.BackgroundTransparency = 1
    icon.Image = iconId
    icon.ImageColor3 = Color3.fromRGB(180, 180, 180)
    icon.Parent = btn

    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -40, 1, 0)
    lbl.Position = UDim2.new(0, 36, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = name
    lbl.TextColor3 = Color3.fromRGB(180, 180, 180)
    lbl.Font = Enum.Font.GothamMedium
    lbl.TextSize = 15
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = btn

    btn.MouseButton1Click:Connect(function() switchTab(name) end)
    btn.Parent = sidebar

    tabs[name] = {Button = btn, Icon = icon, Label = lbl, Stroke = stroke}
    pages[name] = createPageContainer()
end


local TweenService = TweenService or game:GetService("TweenService")


local ICON_PRESETS = {
    success = {
        image     = getIcon("check") or "rbxassetid://10723345479",
        iconColor = Color3.fromRGB(100, 220, 150),
        boxColor  = Color3.fromRGB(25, 35, 30),
        barColor  = Color3.fromRGB(100, 220, 150),
    },
    error = {
        image     = getIcon("xmark") or "rbxassetid://10747384394",
        iconColor = Color3.fromRGB(255, 100, 100),
        boxColor  = Color3.fromRGB(45, 20, 20),
        barColor  = Color3.fromRGB(255, 100, 100),
    },
    alarm = {
        image     = getIcon("alarm") or "rbxassetid://103714651740365",
        iconColor = Color3.fromRGB(255, 200, 80),
        boxColor  = Color3.fromRGB(45, 38, 20),
        barColor  = Color3.fromRGB(255, 200, 80),
    },
    info = {
        image     = getIcon("bell") or "rbxassetid://78246583582436",
        iconColor = Color3.fromRGB(100, 180, 255),
        boxColor  = Color3.fromRGB(20, 30, 45),
        barColor  = Color3.fromRGB(100, 180, 255),
    },
}


local function detectType(title, subtitle, explicit)
    if explicit and ICON_PRESETS[explicit] then return explicit end
    local s = string.lower(tostring(title or "") .. " | " .. tostring(subtitle or ""))
    if s:find("success") then return "success" end
    if s:find("error") or s:find("fail") or s:find("not found") or s:find("invalid") then return "error" end
    if s:find("warning") or s:find("warn") or s:find("alert") then return "warning" end
    return "info"
end

local notifContainer = Instance.new("Frame")
notifContainer.Name = "NotifContainer"
notifContainer.Size = UDim2.new(0, 300, 1, 0)
notifContainer.Position = UDim2.new(1, -320, 0, 20)
notifContainer.BackgroundTransparency = 1
notifContainer.Active = false
notifContainer.Parent = screenGui

local notifLayout = Instance.new("UIListLayout")
notifLayout.SortOrder = Enum.SortOrder.LayoutOrder
notifLayout.VerticalAlignment = Enum.VerticalAlignment.Top
notifLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right
notifLayout.Padding = UDim.new(0, 8)
notifLayout.Parent = notifContainer

local function showCustomNotification(titleText, subtitleText, duration, iconType)
    duration = duration or 3
    local ntype  = detectType(titleText, subtitleText, iconType)
    local preset = ICON_PRESETS[ntype]

    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 280, 0, 60)
    notif.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    notif.BorderSizePixel = 0
    notif.ZIndex = 999
    notif.Parent = notifContainer

    local nCorner = Instance.new("UICorner")
    nCorner.CornerRadius = UDim.new(0, 10)
    nCorner.Parent = notif

    local nStroke = Instance.new("UIStroke")
    nStroke.Color = Color3.fromRGB(45, 45, 45)
    nStroke.Thickness = 1
    nStroke.Parent = notif


    local iconBox = Instance.new("Frame")
    iconBox.Size = UDim2.new(0, 32, 0, 32)
    iconBox.Position = UDim2.new(0, 12, 0.5, -16)
    iconBox.BackgroundColor3 = preset.boxColor
    iconBox.Parent = notif

    local iCorner = Instance.new("UICorner")
    iCorner.CornerRadius = UDim.new(0, 8)
    iCorner.Parent = iconBox

    local iconImg = Instance.new("ImageLabel")
    iconImg.Size = UDim2.new(0, 16, 0, 16)
    iconImg.Position = UDim2.new(0.5, -8, 0.5, -8)
    iconImg.BackgroundTransparency = 1
    iconImg.Image = preset.image
    iconImg.ImageColor3 = preset.iconColor
    iconImg.Parent = iconBox


    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(1, -55, 0, 16)
    titleLbl.Position = UDim2.new(0, 52, 0, 10)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = titleText
    titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLbl.Font = Enum.Font.GothamBold
    titleLbl.TextSize = 13
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = notif


    local subLbl = Instance.new("TextLabel")
    subLbl.Size = UDim2.new(1, -55, 0, 14)
    subLbl.Position = UDim2.new(0, 52, 0, 26)
    subLbl.BackgroundTransparency = 1
    subLbl.Text = subtitleText
    subLbl.TextColor3 = Color3.fromRGB(160, 160, 160)
    subLbl.Font = Enum.Font.Gotham
    subLbl.TextSize = 11
    subLbl.TextXAlignment = Enum.TextXAlignment.Left
    subLbl.TextTruncate = Enum.TextTruncate.AtEnd
    subLbl.Parent = notif


    local barBg = Instance.new("Frame")
    barBg.Size = UDim2.new(1, -24, 0, 3)
    barBg.Position = UDim2.new(0, 12, 1, -7)
    barBg.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    barBg.BorderSizePixel = 0
    barBg.Parent = notif

    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(1, 0)
    bgCorner.Parent = barBg

    local barFill = Instance.new("Frame")
    barFill.Size = UDim2.new(1, 0, 1, 0)
    barFill.BackgroundColor3 = preset.barColor
    barFill.BorderSizePixel = 0
    barFill.Parent = barBg

    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = barFill


    notif.Position = UDim2.new(0, 300, 0, 0)
    TweenService:Create(notif, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()

    TweenService:Create(barFill, TweenInfo.new(duration, Enum.EasingStyle.Linear), {
        Size = UDim2.new(0, 0, 1, 0)
    }):Play()


    task.delay(duration, function()
        local fadeOut = TweenService:Create(notif, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
            BackgroundTransparency = 1,
            Position = UDim2.new(0, 300, 0, 0)
        })
        TweenService:Create(nStroke,   TweenInfo.new(0.3), {Transparency = 1}):Play()
        TweenService:Create(titleLbl,  TweenInfo.new(0.3), {TextTransparency = 1}):Play()
        TweenService:Create(subLbl,    TweenInfo.new(0.3), {TextTransparency = 1}):Play()
        TweenService:Create(iconBox,   TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        TweenService:Create(iconImg,   TweenInfo.new(0.3), {ImageTransparency = 1}):Play()
        TweenService:Create(barBg,     TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()
        TweenService:Create(barFill,   TweenInfo.new(0.3), {BackgroundTransparency = 1}):Play()

        fadeOut:Play()
        fadeOut.Completed:Connect(function()
            notif:Destroy()
        end)
    end)
end

local function notify(title, text, duration, notifType)
    showCustomNotification(title, text, duration, notifType)
end


local function createToggle(pageName, title, description, callback, customParent)
    local targetPage = customParent or pages[pageName]
    if not targetPage then return end

    local row = Instance.new("TextButton")
    row.Size = UDim2.new(1, 0, 0, 40) 
    row.BackgroundColor3 = Color3.fromRGB(28, 28, 28) 
    row.BackgroundTransparency = 1 
    row.Text = ""
    row.AutoButtonColor = false
    
    local rowCorner = Instance.new("UICorner")
    rowCorner.CornerRadius = UDim.new(0, 8)
    rowCorner.Parent = row
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -60, 1, 0) 
    titleLabel.Position = UDim2.new(0, 0, 0, 0) 
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLabel.Font = Enum.Font.GothamMedium
    titleLabel.TextSize = 14
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.Parent = row
    
    local toggleBtn = Instance.new("Frame")
    toggleBtn.Size = UDim2.new(0, 42, 0, 22)
    toggleBtn.Position = UDim2.new(1, -42, 0.5, -11)
    toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60) -- Gray toggle off
    
    local tCorner = Instance.new("UICorner")
    tCorner.CornerRadius = UDim.new(1, 0)
    tCorner.Parent = toggleBtn
    
    local indicator = Instance.new("Frame")
    indicator.Size = UDim2.new(0, 18, 0, 18)
    indicator.Position = UDim2.new(0, 2, 0.5, -9)
    indicator.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    
    local iCorner = Instance.new("UICorner")
    iCorner.CornerRadius = UDim.new(1, 0)
    iCorner.Parent = indicator
    indicator.Parent = toggleBtn
    
    local enabled = false
    local tweenInfo = TweenInfo.new(0.2, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
    
    local function toggleState()
        enabled = not enabled
        if enabled then
            TweenService:Create(toggleBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(0, 170, 255)}):Play() -- Accent Blue
            TweenService:Create(indicator, tweenInfo, {Position = UDim2.new(1, -20, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        else
            TweenService:Create(toggleBtn, tweenInfo, {BackgroundColor3 = Color3.fromRGB(60, 60, 60)}):Play()
            TweenService:Create(indicator, tweenInfo, {Position = UDim2.new(0, 2, 0.5, -9), BackgroundColor3 = Color3.fromRGB(255, 255, 255)}):Play()
        end
        if callback then callback(enabled) end
    end

    row.MouseButton1Click:Connect(toggleState)
    
    row.MouseEnter:Connect(function()
        TweenService:Create(row, TweenInfo.new(0.2), {BackgroundTransparency = 0.8}):Play()
    end)
    row.MouseLeave:Connect(function()
        TweenService:Create(row, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
    end)
    
    toggleBtn.Parent = row
    row.Parent = targetPage
end


local function createSlider(pageName, title, minValue, maxValue, defaultVal, callback, customParent)
    local targetPage = customParent or pages[pageName]
    if not targetPage then return end

    local currentVal = defaultVal or minValue

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 40)
    row.BackgroundTransparency = 1
    row.Parent = targetPage

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(0, 95, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = title
    titleLbl.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.TextSize = 14
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = row

    local trackFrame = Instance.new("Frame")
    trackFrame.Size = UDim2.new(1, -165, 0, 6)
    trackFrame.Position = UDim2.new(0, 95, 0.5, -3)
    trackFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50) -- Darker gray track
    trackFrame.BorderSizePixel = 0
    trackFrame.Parent = row
    
    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(1, 0)
    trackCorner.Parent = trackFrame

    local fillFrame = Instance.new("Frame")
    fillFrame.Size = UDim2.new(0, 0, 1, 0)
    fillFrame.BackgroundColor3 = Color3.fromRGB(100, 150, 255) -- Accent Blue
    fillFrame.BorderSizePixel = 0
    fillFrame.Parent = trackFrame
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fillFrame

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 0, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = trackFrame
    
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local valBtn = Instance.new("TextButton")
    valBtn.Size = UDim2.new(0, 55, 0, 28) 
    valBtn.Position = UDim2.new(1, -55, 0.5, -14)
    valBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28) -- Dark gray button
    valBtn.Text = (currentVal == minValue) and "Off" or tostring(currentVal)
    valBtn.TextColor3 = (currentVal == minValue) and Color3.fromRGB(200, 200, 200) or Color3.fromRGB(255, 255, 255)
    valBtn.Font = Enum.Font.GothamBold
    valBtn.TextSize = 13
    valBtn.Parent = row

    local valCorner = Instance.new("UICorner")
    valCorner.CornerRadius = UDim.new(0, 8)
    valCorner.Parent = valBtn
    
    local valStroke = Instance.new("UIStroke")
    valStroke.Color = Color3.fromRGB(45, 45, 45) -- Darker stroke
    valStroke.Parent = valBtn

    local dragging = false
    
    local function updateSlider(inputX)
        local trackPos = trackFrame.AbsolutePosition.X
        local trackSize = trackFrame.AbsoluteSize.X
        local percentage = math.clamp((inputX - trackPos) / trackSize, 0, 1)
        
        local newVal = math.floor(minValue + (maxValue - minValue) * percentage)
        
        knob.Position = UDim2.new(percentage, -8, 0.5, -8)
        fillFrame.Size = UDim2.new(percentage, 0, 1, 0)
        
        if newVal == minValue then
            valBtn.Text = "Off"
            valBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        else
            valBtn.Text = tostring(newVal)
            valBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        
        currentVal = newVal
        if callback then callback(currentVal) end
    end

    trackFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateSlider(input.Position.X)
        end
    end)
    
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end




local function createCustomButton(pageName, title, description, callback, isLocked, customParent)
    local targetPage = customParent or pages[pageName]
    if not targetPage then return end
    if isLocked == nil then isLocked = false end

    local actionBtn = Instance.new("TextButton")
    actionBtn.Name = title .. "_CustomRectangle"
    actionBtn.Size = UDim2.new(1, 0, 0, 40) 
    actionBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28) -- Dark gray button
    actionBtn.BackgroundTransparency = 1 
    actionBtn.Text = ""
    actionBtn.AutoButtonColor = false
    
    local titleLabel = Instance.new("TextLabel")
    titleLabel.Size = UDim2.new(1, -35, 1, 0)
    titleLabel.Position = UDim2.new(0, 0, 0, 0)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = isLocked and Color3.fromRGB(120, 120, 120) or Color3.fromRGB(240, 240, 240)
    titleLabel.Font = Enum.Font.GothamMedium
    titleLabel.TextSize = 14
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.TextTruncate = Enum.TextTruncate.AtEnd
    titleLabel.Parent = actionBtn

    if isLocked then
        local lockIcon = Instance.new("ImageLabel")
        lockIcon.Size = UDim2.new(0, 14, 0, 14)
        lockIcon.Position = UDim2.new(1, -20, 0.5, -7)
        lockIcon.BackgroundTransparency = 1
        lockIcon.Image = "rbxassetid://114748615465548"
        lockIcon.ImageColor3 = Color3.fromRGB(200, 50, 50)
        lockIcon.Parent = actionBtn
        actionBtn.MouseButton1Click:Connect(function() notify("Failed", "This Feature is Locked", 2) end)
    else
        local arrowIcon = Instance.new("ImageLabel")
        arrowIcon.Size = UDim2.new(0, 14, 0, 14)
        arrowIcon.Position = UDim2.new(1, -20, 0.5, -7)
        arrowIcon.BackgroundTransparency = 1
        arrowIcon.Image = getIcon("circle-play")
        arrowIcon.ImageColor3 = Color3.fromRGB(100, 100, 100)
        arrowIcon.Parent = actionBtn

        actionBtn.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)
    end
    
    
    actionBtn.MouseEnter:Connect(function()
        TweenService:Create(actionBtn, TweenInfo.new(0.2), {BackgroundTransparency = 0.8}):Play()
    end)
    actionBtn.MouseLeave:Connect(function()
        TweenService:Create(actionBtn, TweenInfo.new(0.2), {BackgroundTransparency = 1}):Play()
    end)

    actionBtn.Parent = targetPage
    return actionBtn
end


local function createSlider(pageName, title, minValue, maxValue, defaultVal, callback, customParent)
    local targetPage = customParent or pages[pageName]
    if not targetPage then return end

    local currentVal = defaultVal or minValue

    local row = Instance.new("Frame")
    row.Size = UDim2.new(1, 0, 0, 40)
    row.BackgroundTransparency = 1
    row.Parent = targetPage

    local titleLbl = Instance.new("TextLabel")
    titleLbl.Size = UDim2.new(0, 95, 1, 0)
    titleLbl.BackgroundTransparency = 1
    titleLbl.Text = title
    titleLbl.TextColor3 = Color3.fromRGB(240, 240, 240)
    titleLbl.Font = Enum.Font.GothamMedium
    titleLbl.TextSize = 14
    titleLbl.TextXAlignment = Enum.TextXAlignment.Left
    titleLbl.Parent = row

    local trackFrame = Instance.new("Frame")
    trackFrame.Size = UDim2.new(1, -165, 0, 6)
    trackFrame.Position = UDim2.new(0, 95, 0.5, -3)
    trackFrame.BackgroundColor3 = Color3.fromRGB(50, 50, 50) -- Darker gray track
    trackFrame.BorderSizePixel = 0
    trackFrame.Parent = row
    
    local trackCorner = Instance.new("UICorner")
    trackCorner.CornerRadius = UDim.new(1, 0)
    trackCorner.Parent = trackFrame

    local fillFrame = Instance.new("Frame")
    fillFrame.Size = UDim2.new(0, 0, 1, 0)
    fillFrame.BackgroundColor3 = Color3.fromRGB(100, 150, 255) -- Accent Blue
    fillFrame.BorderSizePixel = 0
    fillFrame.Parent = trackFrame
    
    local fillCorner = Instance.new("UICorner")
    fillCorner.CornerRadius = UDim.new(1, 0)
    fillCorner.Parent = fillFrame

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 0, 0.5, -8)
    knob.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    knob.Parent = trackFrame
    
    local knobCorner = Instance.new("UICorner")
    knobCorner.CornerRadius = UDim.new(1, 0)
    knobCorner.Parent = knob

    local valBtn = Instance.new("TextButton")
    valBtn.Size = UDim2.new(0, 55, 0, 28) 
    valBtn.Position = UDim2.new(1, -55, 0.5, -14)
    valBtn.BackgroundColor3 = Color3.fromRGB(28, 28, 28) -- Dark gray button
    valBtn.Text = (currentVal == minValue) and "Off" or tostring(currentVal)
    valBtn.TextColor3 = (currentVal == minValue) and Color3.fromRGB(200, 200, 200) or Color3.fromRGB(255, 255, 255)
    valBtn.Font = Enum.Font.GothamBold
    valBtn.TextSize = 13
    valBtn.Parent = row

    local valCorner = Instance.new("UICorner")
    valCorner.CornerRadius = UDim.new(0, 8)
    valCorner.Parent = valBtn
    
    local valStroke = Instance.new("UIStroke")
    valStroke.Color = Color3.fromRGB(45, 45, 45) -- Darker stroke
    valStroke.Parent = valBtn

    local dragging = false
    
    local function updateSlider(inputX)
        local trackPos = trackFrame.AbsolutePosition.X
        local trackSize = trackFrame.AbsoluteSize.X
        local percentage = math.clamp((inputX - trackPos) / trackSize, 0, 1)
        
        local newVal = math.floor(minValue + (maxValue - minValue) * percentage)
        
        knob.Position = UDim2.new(percentage, -8, 0.5, -8)
        fillFrame.Size = UDim2.new(percentage, 0, 1, 0)
        
        if newVal == minValue then
            valBtn.Text = "Off"
            valBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
        else
            valBtn.Text = tostring(newVal)
            valBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
        
        currentVal = newVal
        if callback then callback(currentVal) end
    end

    trackFrame.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            updateSlider(input.Position.X)
        end
    end)
    
    knob.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            updateSlider(input.Position.X)
        end
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

-- ==================== CANDY CONFIG & FORMATTING ====================
local CONFIG_PATH = "CandyTracker3_Config.txt"
local collectedCandy = 0
local collectedLbl = nil

local function loadCandyConfig()
    if isfile and isfile(CONFIG_PATH) then
        local success, data = pcall(readfile, CONFIG_PATH)
        if success and tonumber(data) then
            collectedCandy = tonumber(data)
        end
    end
end

local function saveCandyConfig()
    if writefile then
        pcall(writefile, CONFIG_PATH, tostring(collectedCandy))
    end
end

local function formatNumber(n)
    -- Kung "MAX" o may letters, ibalik lang agad nang hindi ginagawang number
    if type(n) == "string" and not tonumber(n) then
        return n 
    end
    
    local formatted = tostring(math.floor(tonumber(n) or 0))
    while true do
        formatted, k = string.gsub(formatted, "^(%-?%d+)(%d%d%d)", "%1,%2")
        if k == 0 then break end
    end
    return formatted
end

loadCandyConfig()

local function createDoubleCubeUI(parent, opts)
    opts = opts or {}
    local refreshRate = opts.RefreshRate or 1

    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 60)
    container.BackgroundTransparency = 1 
    container.Parent = parent

    local function createCube(posX, cfg)
        local cube = Instance.new("Frame")
        cube.Size = UDim2.new(0.485, 0, 1, 0)
        cube.Position = UDim2.new(posX, 0, 0, 0)
        cube.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Base white para sa gradient
        cube.BorderSizePixel = 0
        cube.Parent = container
        
        local cCorner = Instance.new("UICorner", cube)
        cCorner.CornerRadius = UDim.new(0, 8)
        
        -- INayos: Sobrang subtle nalang ng gradient para hindi magmukhang umbok
        local cGradient = Instance.new("UIGradient", cube)
        cGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)), -- Light gray
            ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 34))  -- Slightly darker gray
        })
        cGradient.Rotation = 90
        
        -- BAGONG DAGDAG: Faint stroke para magkaroon ng outline pero hindi halata
        local cStroke = Instance.new("UIStroke", cube)
        cStroke.Color = Color3.fromRGB(60, 60, 60)
        cStroke.Thickness = 1
        cStroke.Transparency = 0.6 -- Halos hindi kita, pero nagbibigay ng crisp edge
        
        local ic = Instance.new("ImageLabel")
        ic.Size = UDim2.new(0, 28, 0, 28)
        ic.Position = UDim2.new(0, 12, 0.5, -14)
        ic.BackgroundTransparency = 1
        ic.Image = cfg.Icon or ""
        ic.Parent = cube
        
        local tl = Instance.new("TextLabel")
        tl.Size = UDim2.new(1, -50, 0, 14)
        tl.Position = UDim2.new(0, 48, 0, 12) 
        tl.BackgroundTransparency = 1
        tl.Text = string.upper(cfg.Label or "") -- Ginawang uppercase tulad ng venyx
        tl.TextColor3 = Color3.fromRGB(160, 160, 160)
        tl.Font = Enum.Font.GothamBold
        tl.TextSize = 11
        tl.TextXAlignment = Enum.TextXAlignment.Left
        tl.Parent = cube
        
        local vl = Instance.new("TextLabel")
        vl.Size = UDim2.new(1, -50, 0, 20)
        vl.Position = UDim2.new(0, 48, 0, 28) 
        vl.BackgroundTransparency = 1
        vl.Text = "0"
        vl.TextColor3 = cfg.TextColor or Color3.fromRGB(255, 255, 255)
        vl.Font = Enum.Font.GothamBold
        vl.TextSize = 16
        vl.TextXAlignment = Enum.TextXAlignment.Left
        vl.Parent = cube
        return vl
    end

    local leftVal = createCube(0, opts.Left or {})
    local rightVal = createCube(0.515, opts.Right or {})

    if opts.Right and opts.Right.Label == "COLLECTED" then
        collectedLbl = rightVal 
    end

    task.spawn(function()
        while container.Parent do
            if opts.Left and opts.Left.GetValue then
                local ok, v = pcall(opts.Left.GetValue)
                if ok and v ~= nil then leftVal.Text = formatNumber(v) end
            end
            if opts.Right and opts.Right.GetValue then
                local ok, v = pcall(opts.Right.GetValue)
                if ok and v ~= nil then rightVal.Text = formatNumber(v) end
            end
            task.wait(refreshRate)
        end
    end)

    return container
end

local function createOneRectangleUI(parent, opts)
    opts = opts or {}

    local container = Instance.new("Frame")
    container.Size = UDim2.new(1, 0, 0, 60) 
    container.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Base white para sa gradient
    container.BackgroundTransparency = 0
    container.Parent = parent
    
    local cCorner = Instance.new("UICorner", container)
    cCorner.CornerRadius = UDim.new(0, 8) -- Ginawang 8 para pantay sa Double UI
    
    -- Kaparehong subtle gradient ng Double UI
    local cGradient = Instance.new("UIGradient", container)
    cGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 40, 40)), 
        ColorSequenceKeypoint.new(1, Color3.fromRGB(34, 34, 34))  
    })
    cGradient.Rotation = 90
    
    -- Kaparehong faint outline
    local cStroke = Instance.new("UIStroke", container)
    cStroke.Color = Color3.fromRGB(60, 60, 60)
    cStroke.Thickness = 1
    cStroke.Transparency = 0.6 

    local ic = Instance.new("ImageLabel")
    ic.Size = UDim2.new(0, 28, 0, 28)
    ic.Position = UDim2.new(0, 12, 0.5, -14)
    ic.BackgroundTransparency = 1
    ic.Image = opts.Icon or "rbxassetid://10840244199"
    ic.Parent = container
    
    local tl = Instance.new("TextLabel")
    tl.Size = UDim2.new(1, -50, 0, 14)
    tl.Position = UDim2.new(0, 48, 0, 12) 
    tl.BackgroundTransparency = 1
    tl.Text = string.upper(opts.Title or "TITLE") -- Ginawang UPPERCASE
    tl.TextColor3 = Color3.fromRGB(160, 160, 160) -- Kaparehong kulay ng label sa Double UI
    tl.Font = Enum.Font.GothamBold
    tl.TextSize = 11
    tl.TextXAlignment = Enum.TextXAlignment.Left
    tl.Parent = container
    
    local vl = Instance.new("TextLabel")
    vl.Size = UDim2.new(1, -50, 0, 20)
    vl.Position = UDim2.new(0, 48, 0, 28) 
    vl.BackgroundTransparency = 1
    vl.Text = "Checking..."
    vl.TextColor3 = Color3.fromRGB(255, 255, 255)
    vl.Font = Enum.Font.GothamBold
    vl.TextSize = 14 
    vl.TextXAlignment = Enum.TextXAlignment.Left
    vl.TextTruncate = Enum.TextTruncate.AtEnd
    vl.Parent = container

    if opts.GetValue then
        task.spawn(function()
            while container.Parent do
                local ok, text, color = pcall(opts.GetValue)
                if ok and text then
                    vl.Text = text
                    if color then vl.TextColor3 = color end
                end
                task.wait(0.5)
            end
        end)
    end

    return container
end

local function CreateHeaderDropdown(pageName, title, iconName)
    return function(HD)
        local targetPage = pages[pageName]
        if not targetPage then return end

        local container = Instance.new("Frame")
        container.Name = title .. "DropdownGroup"
        container.Size = UDim2.new(1, 0, 0, 0)
        container.AutomaticSize = Enum.AutomaticSize.Y
        container.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- [BINAGO] Puti para sa gradient
        container.BackgroundTransparency = 0
        container.Parent = targetPage

        -- [BAGONG DAGDAG] Closed Header Gradient
        local headerGradient = Instance.new("UIGradient")
        headerGradient.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 18))
        })
        headerGradient.Rotation = 90
        headerGradient.Parent = container

        local containerCorner = Instance.new("UICorner")
        containerCorner.CornerRadius = UDim.new(0, 8)
        containerCorner.Parent = container

        local containerStroke = Instance.new("UIStroke")
        containerStroke.Color = Color3.fromRGB(45, 45, 45) -- Dark gray stroke
        containerStroke.Thickness = 1
        containerStroke.Transparency = 0.2
        containerStroke.Parent = container

        local containerLayout = Instance.new("UIListLayout")
        containerLayout.SortOrder = Enum.SortOrder.LayoutOrder
        containerLayout.Padding = UDim.new(0, 0)
        containerLayout.Parent = container

        local headerBtn = Instance.new("TextButton")
        headerBtn.Size = UDim2.new(1, 0, 0, 46)
        headerBtn.BackgroundTransparency = 1
        headerBtn.Text = ""
        headerBtn.LayoutOrder = 1
        headerBtn.Parent = container

        local titleLbl = Instance.new("TextLabel")
        titleLbl.Size = UDim2.new(1, -70, 1, 0)
        titleLbl.BackgroundTransparency = 1
        titleLbl.Text = string.upper(title)
        titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        titleLbl.Font = Enum.Font.GothamBold
        titleLbl.TextSize = 12
        titleLbl.TextXAlignment = Enum.TextXAlignment.Left
        titleLbl.Parent = headerBtn

        if iconName and iconName ~= "" then
            titleLbl.Position = UDim2.new(0, 40, 0, 0)
            local headerIcon = Instance.new("ImageLabel")
            headerIcon.Size = UDim2.new(0, 16, 0, 16)
            headerIcon.Position = UDim2.new(0, 15, 0.5, -8)
            headerIcon.BackgroundTransparency = 1
            headerIcon.Image = getIcon(iconName)
            headerIcon.ImageColor3 = Color3.fromRGB(200, 150, 255) -- Purple accent
            headerIcon.Parent = headerBtn
        else
            titleLbl.Position = UDim2.new(0, 15, 0, 0)
        end

        local arrow = Instance.new("ImageLabel")
        arrow.Size = UDim2.new(0, 18, 0, 18)
        arrow.Position = UDim2.new(1, -30, 0.5, -9)
        arrow.BackgroundTransparency = 1
        arrow.Image = getIcon("chevron-down")
        arrow.ImageColor3 = Color3.fromRGB(100, 120, 150)
        arrow.Parent = headerBtn

        local contentArea = Instance.new("Frame")
        contentArea.Size = UDim2.new(1, 0, 0, 0)
        contentArea.AutomaticSize = Enum.AutomaticSize.Y
        contentArea.BackgroundTransparency = 1
        contentArea.LayoutOrder = 2
        contentArea.Parent = container

        local contentLayout = Instance.new("UIListLayout")
        contentLayout.SortOrder = Enum.SortOrder.LayoutOrder
        contentLayout.Padding = UDim.new(0, 0) 
        contentLayout.Parent = contentArea

        local contentPadding = Instance.new("UIPadding")
        contentPadding.PaddingLeft = UDim.new(0, 10)
        contentPadding.PaddingRight = UDim.new(0, 10)
        contentPadding.PaddingBottom = UDim.new(0, 10)
        contentPadding.Parent = contentArea

        local isOpen = true
        headerBtn.MouseButton1Click:Connect(function()
            isOpen = not isOpen
            contentArea.Visible = isOpen
            local targetRot = isOpen and 0 or -90
            TweenService:Create(arrow, TweenInfo.new(0.2), {Rotation = targetRot}):Play()
            
      -- Opened / Closed Header Gradient switching
if isOpen then
    -- Kapag Bukas (Medyo mas maliwanag ng konti)
    headerGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(32, 32, 32)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(18, 18, 18))
    })
else
    -- Kapag Sarado (Mas madilim)
    headerGradient.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 22)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(12, 12, 12))
    })
end
        end)

        local function createDivider()
    local div = Instance.new("Frame")
    div.Size = UDim2.new(1, 0, 0, 1)
    div.BackgroundColor3 = Color3.fromRGB(255, 255, 255) -- Puti
    div.BackgroundTransparency = 0.9 -- 90% transparent (Magiging manipis na gray line)
    div.BorderSizePixel = 0
    div.Parent = contentArea
end

        local function createRow(labelText)
            local row = Instance.new("Frame")
            row.Size = UDim2.new(1, 0, 0, 40) 
            row.BackgroundTransparency = 1
            row.Parent = contentArea

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(0.5, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = labelText
            lbl.TextColor3 = Color3.fromRGB(240, 240, 240)
            lbl.Font = Enum.Font.GothamMedium
            lbl.TextSize = 14
            lbl.TextXAlignment = Enum.TextXAlignment.Left
            lbl.Parent = row
            
            return row, lbl
        end

        HD.createTextBox = function(labelText, placeholderText, callback)
            createDivider()
            local row, lbl = createRow(labelText)
            
            local txtBox = Instance.new("TextBox")
            txtBox.Size = UDim2.new(0, 130, 0, 32)
            txtBox.Position = UDim2.new(1, -130, 0.5, -16) 
            txtBox.BackgroundColor3 = Color3.fromRGB(28, 28, 28) -- Dark gray textbox
            txtBox.TextColor3 = Color3.fromRGB(255, 255, 255)
            txtBox.Font = Enum.Font.Gotham
            txtBox.TextSize = 13
            txtBox.PlaceholderText = placeholderText
            txtBox.PlaceholderColor3 = Color3.fromRGB(120, 130, 140)
            txtBox.Text = ""
            txtBox.ClearTextOnFocus = false
            txtBox.Parent = row

            local tbCorner = Instance.new("UICorner")
            tbCorner.CornerRadius = UDim.new(0, 8)
            tbCorner.Parent = txtBox
            
            local tbStroke = Instance.new("UIStroke")
            tbStroke.Color = Color3.fromRGB(45, 45, 45) -- Dark stroke
            tbStroke.Thickness = 1
            tbStroke.Parent = txtBox

            local padding = Instance.new("UIPadding")
            padding.PaddingLeft = UDim.new(0, 10)
            padding.Parent = txtBox

            txtBox.FocusLost:Connect(function()
                if callback then callback(txtBox.Text) end
            end)
        end

        HD.createStyledButton = function(labelText, buttonText, style, callback)
            createDivider()
            local row, lbl = createRow(labelText)

            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0, 100, 0, 32)
            btn.Position = UDim2.new(1, -100, 0.5, -16)
            btn.BackgroundColor3 = Color3.fromRGB(28, 28, 28) -- Dark gray button
            btn.Text = buttonText
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 13
            btn.Parent = row

            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 8)
            btnCorner.Parent = btn

            local btnStroke = Instance.new("UIStroke")
            btnStroke.Thickness = 1
            btnStroke.Parent = btn

            if style == "gold" then
                btn.TextColor3 = Color3.fromRGB(200, 180, 120)
                btnStroke.Color = Color3.fromRGB(200, 180, 120)
                btnStroke.Transparency = 0.5
            elseif style == "red" then
                btn.TextColor3 = Color3.fromRGB(255, 100, 100)
                btnStroke.Color = Color3.fromRGB(255, 100, 100)
                btnStroke.Transparency = 0.5
            end

            btn.MouseButton1Click:Connect(function()
                if callback then callback() end
            end)
        end

        -- 3. OVERLAY DROPDOWN CREATOR (Dark Theme, Click-Blocker, Fixed Search Icon)
        HD.createDropdown = function(labelText, options, defaultOptions, callback)
            local selectedOptions = {}
            if type(defaultOptions) == "table" then
                for _, v in ipairs(defaultOptions) do selectedOptions[v] = true end
            elseif type(defaultOptions) == "string" then
                selectedOptions[defaultOptions] = true
            end

            createDivider()
            local row, lbl = createRow(labelText)
            
            local btn = Instance.new("TextButton")
            btn.Size = UDim2.new(0, 130, 0, 32)
            btn.Position = UDim2.new(1, -130, 0.5, -16)
            btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- Pure dark button
            btn.Text = ""
            btn.Parent = row

            local btnCorner = Instance.new("UICorner")
            btnCorner.CornerRadius = UDim.new(0, 8)
            btnCorner.Parent = btn
            
            local btnStroke = Instance.new("UIStroke")
            btnStroke.Color = Color3.fromRGB(45, 45, 45)
            btnStroke.Thickness = 1
            btnStroke.Parent = btn

            local valLbl = Instance.new("TextLabel")
            valLbl.Size = UDim2.new(1, -30, 1, 0)
            valLbl.Position = UDim2.new(0, 10, 0, 0)
            valLbl.BackgroundTransparency = 1
            valLbl.Text = "None"
            valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            valLbl.Font = Enum.Font.GothamBold
            valLbl.TextSize = 13
            valLbl.TextXAlignment = Enum.TextXAlignment.Left
            valLbl.TextTruncate = Enum.TextTruncate.AtEnd
            valLbl.Parent = btn

            local function updateValText()
                local count = 0
                local firstItem = nil
                for k, v in pairs(selectedOptions) do
                    if v then
                        count = count + 1
                        if not firstItem then firstItem = k end
                    end
                end

                if count == 0 then
                    valLbl.Text = "None"
                    valLbl.TextColor3 = Color3.fromRGB(150, 150, 150)
                elseif count == 1 then
                    valLbl.Text = firstItem
                    valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                else
                    valLbl.Text = count .. " Selected"
                    valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                end
            end

            updateValText()

            local dropArrow = Instance.new("ImageLabel")
            dropArrow.Size = UDim2.new(0, 14, 0, 14)
            dropArrow.Position = UDim2.new(1, -24, 0.5, -7)
            dropArrow.BackgroundTransparency = 1
            dropArrow.Image = getIcon("chevron-down")
            dropArrow.ImageColor3 = Color3.fromRGB(150, 150, 150)
            dropArrow.Parent = btn

            btn.MouseButton1Click:Connect(function()
                local existing = mainFrame:FindFirstChild("DropdownOverlay")
                if existing then
                    existing:Destroy()
                    return
                end

                local overlay = Instance.new("TextButton")
                overlay.Name = "DropdownOverlay"
                overlay.Size = UDim2.new(1, -190, 1, -70) 
                overlay.Position = UDim2.new(0, 480, 0, 50) -- Magsisimula sa labas ng kanan

                overlay.BackgroundColor3 = Color3.fromRGB(15, 15, 15) 
                overlay.Text = ""
                overlay.AutoButtonColor = false
                overlay.BorderSizePixel = 0
                overlay.ZIndex = 100 
                overlay.Parent = mainFrame

                local ovCorner = Instance.new("UICorner")
                ovCorner.CornerRadius = UDim.new(0, 12)
                ovCorner.Parent = overlay

                TweenService:Create(overlay, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 180, 0, 50)}):Play()

                -- HEADER
                local headerFrame = Instance.new("Frame")
                headerFrame.Size = UDim2.new(1, -20, 0, 50)
                headerFrame.Position = UDim2.new(0, 10, 0, 10)
                headerFrame.BackgroundTransparency = 1
                headerFrame.ZIndex = 101
                headerFrame.Parent = overlay

                local ovTitle = Instance.new("TextLabel")
                ovTitle.Size = UDim2.new(1, -40, 0, 24)
                ovTitle.Position = UDim2.new(0, 5, 0, 0)
                ovTitle.BackgroundTransparency = 1
                ovTitle.Text = labelText
                ovTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
                ovTitle.Font = Enum.Font.GothamBold
                ovTitle.TextSize = 16
                ovTitle.TextXAlignment = Enum.TextXAlignment.Left
                ovTitle.ZIndex = 101
                ovTitle.Parent = headerFrame

                local ovSubtitle = Instance.new("TextLabel")
                ovSubtitle.Size = UDim2.new(1, -40, 0, 14)
                ovSubtitle.Position = UDim2.new(0, 5, 0, 24)
                ovSubtitle.BackgroundTransparency = 1
                ovSubtitle.Text = "Pick any"
                ovSubtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
                ovSubtitle.Font = Enum.Font.Gotham
                ovSubtitle.TextSize = 12
                ovSubtitle.TextXAlignment = Enum.TextXAlignment.Left
                ovSubtitle.ZIndex = 101
                ovSubtitle.Parent = headerFrame

                local closeBtn = Instance.new("TextButton")
                closeBtn.Size = UDim2.new(0, 32, 0, 32)
                closeBtn.Position = UDim2.new(1, -32, 0, 0)
                closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35) -- Dark button
                closeBtn.Text = "X"
                closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
                closeBtn.Font = Enum.Font.GothamBold
                closeBtn.TextSize = 14
                closeBtn.ZIndex = 101
                closeBtn.Parent = headerFrame
                
                local closeCorner = Instance.new("UICorner")
                closeCorner.CornerRadius = UDim.new(0, 8)
                closeCorner.Parent = closeBtn

                -- SEARCH BAR
                local searchFrame = Instance.new("Frame")
                searchFrame.Size = UDim2.new(1, -20, 0, 36)
                searchFrame.Position = UDim2.new(0, 10, 0, 60)
                searchFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
                searchFrame.ZIndex = 101
                searchFrame.Parent = overlay
                
                local searchCorner = Instance.new("UICorner")
                searchCorner.CornerRadius = UDim.new(0, 8)
                searchCorner.Parent = searchFrame
                
                local searchStroke = Instance.new("UIStroke")
                searchStroke.Color = Color3.fromRGB(45, 45, 45)
                searchStroke.Thickness = 1
                searchStroke.Parent = searchFrame

                -- SEARCH ICON (Hardcoded fallback para siguradong lumabas)
                local searchIcon = Instance.new("ImageLabel")
                searchIcon.Size = UDim2.new(0, 16, 0, 16)
                searchIcon.Position = UDim2.new(0, 10, 0.5, -8)
                searchIcon.BackgroundTransparency = 1
                searchIcon.Image = "rbxassetid://129452776496055" -- Magnifying Glass Icon
                searchIcon.ImageColor3 = Color3.fromRGB(150, 150, 150)
                searchIcon.ZIndex = 101
                searchIcon.Parent = searchFrame

                local searchBox = Instance.new("TextBox")
                searchBox.Size = UDim2.new(1, -40, 1, 0)
                searchBox.Position = UDim2.new(0, 32, 0, 0)
                searchBox.BackgroundTransparency = 1
                searchBox.Text = ""
                searchBox.PlaceholderText = "Filter"
                searchBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
                searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
                searchBox.Font = Enum.Font.Gotham
                searchBox.TextSize = 13
                searchBox.TextXAlignment = Enum.TextXAlignment.Left
                searchBox.ClearTextOnFocus = false
                searchBox.ZIndex = 101
                searchBox.Parent = searchFrame

                -- OPTIONS GRID
                local scroll = Instance.new("ScrollingFrame")
                scroll.Size = UDim2.new(1, -20, 1, -165) 
                scroll.Position = UDim2.new(0, 10, 0, 105)
                scroll.BackgroundTransparency = 1
                scroll.BorderSizePixel = 0
                scroll.ScrollBarThickness = 0
                scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
                scroll.ZIndex = 101
                scroll.Parent = overlay

                local gridLayout = Instance.new("UIGridLayout")
                gridLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
                gridLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
                gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
                gridLayout.Parent = scroll
                
                gridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
                    scroll.CanvasSize = UDim2.new(0, 0, 0, gridLayout.AbsoluteContentSize.Y + 10)
                end)

                -- FOOTER BUTTONS
                local footerFrame = Instance.new("Frame")
                footerFrame.Size = UDim2.new(1, -20, 0, 40)
                footerFrame.Position = UDim2.new(0, 10, 1, -50)
                footerFrame.BackgroundTransparency = 1
                footerFrame.ZIndex = 101
                footerFrame.Parent = overlay

                local footerLayout = Instance.new("UIListLayout")
                footerLayout.FillDirection = Enum.FillDirection.Horizontal
                footerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
                footerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
                footerLayout.Padding = UDim.new(0, 6)
                footerLayout.Parent = footerFrame

                local function createFooterBtn(text, bgColor, textColor)
                    local fBtn = Instance.new("TextButton")
                    fBtn.Size = UDim2.new(0.31, 0, 1, 0)
                    fBtn.BackgroundColor3 = bgColor
                    fBtn.Text = text
                    fBtn.TextColor3 = textColor
                    fBtn.Font = Enum.Font.GothamBold
                    fBtn.TextSize = 13
                    fBtn.ZIndex = 101
                    fBtn.Parent = footerFrame
                    local fCorner = Instance.new("UICorner")
                    fCorner.CornerRadius = UDim.new(0, 8)
                    fCorner.Parent = fBtn
                    return fBtn
                end

                local btnDefault = createFooterBtn("Default", Color3.fromRGB(35, 35, 35), Color3.fromRGB(255, 255, 255))
                local btnClear = createFooterBtn("Clear", Color3.fromRGB(35, 35, 35), Color3.fromRGB(255, 255, 255))
                local btnSelectAll = createFooterBtn("Select all", Color3.fromRGB(80, 180, 255), Color3.fromRGB(15, 15, 15)) -- Cyan button

                local optionButtons = {}

                local function refreshOptionUI()
                    for optText, data in pairs(optionButtons) do
                        if selectedOptions[optText] then
                            data.Button.BackgroundColor3 = Color3.fromRGB(40, 60, 80) -- Dark blue selected
                            data.Button.UIStroke.Color = Color3.fromRGB(80, 180, 255)
                            data.Check.Visible = true
                        else
                            data.Button.BackgroundColor3 = Color3.fromRGB(25, 25, 25) -- Dark unselected
                            data.Button.UIStroke.Color = Color3.fromRGB(45, 45, 45)
                            data.Check.Visible = false
                        end
                    end
                    updateValText()
                    if callback then
                        local selectedList = {}
                        for k, v in pairs(selectedOptions) do
                            if v then table.insert(selectedList, k) end
                        end
                        callback(selectedList)
                    end
                end

                -- Generate Options
                for _, opt in ipairs(options) do
                    local optBtn = Instance.new("TextButton")
                    optBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
                    optBtn.Text = ""
                    optBtn.ZIndex = 101
                    optBtn.Parent = scroll

                    local obCorner = Instance.new("UICorner")
                    obCorner.CornerRadius = UDim.new(0, 8)
                    obCorner.Parent = optBtn
                    
                    local obStroke = Instance.new("UIStroke")
                    obStroke.Color = Color3.fromRGB(45, 45, 45)
                    obStroke.Thickness = 1
                    obStroke.Parent = optBtn

                    local optTxt = Instance.new("TextLabel")
                    optTxt.Size = UDim2.new(1, -30, 1, 0)
                    optTxt.Position = UDim2.new(0, 10, 0, 0)
                    optTxt.BackgroundTransparency = 1
                    optTxt.Text = opt
                    optTxt.TextColor3 = Color3.fromRGB(240, 240, 240)
                    optTxt.Font = Enum.Font.GothamBold
                    optTxt.TextSize = 12
                    optTxt.TextXAlignment = Enum.TextXAlignment.Left
                    optTxt.TextTruncate = Enum.TextTruncate.AtEnd
                    optTxt.ZIndex = 101
                    optTxt.Parent = optBtn

                    local checkIcon = Instance.new("ImageLabel")
                    checkIcon.Size = UDim2.new(0, 14, 0, 14)
                    checkIcon.Position = UDim2.new(1, -22, 0.5, -7)
                    checkIcon.BackgroundTransparency = 1
                    checkIcon.Image = "rbxassetid://10723358141" -- Standard Check Icon
                    checkIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
                    checkIcon.Visible = false
                    checkIcon.ZIndex = 101
                    checkIcon.Parent = optBtn

                    optionButtons[opt] = {Button = optBtn, Text = optTxt, Check = checkIcon, UIStroke = obStroke}

                    optBtn.MouseButton1Click:Connect(function()
                        selectedOptions[opt] = not selectedOptions[opt]
                        refreshOptionUI()
                    end)
                end

                searchBox:GetPropertyChangedSignal("Text"):Connect(function()
                    local query = string.lower(searchBox.Text)
                    for optText, data in pairs(optionButtons) do
                        if string.find(string.lower(optText), query) then
                            data.Button.Visible = true
                        else
                            data.Button.Visible = false
                        end
                    end
                end)

                btnSelectAll.MouseButton1Click:Connect(function()
                    for optText, data in pairs(optionButtons) do
                        if data.Button.Visible then selectedOptions[optText] = true end
                    end
                    refreshOptionUI()
                end)

                btnClear.MouseButton1Click:Connect(function()
                    for optText, data in pairs(optionButtons) do
                        if data.Button.Visible then selectedOptions[optText] = false end
                    end
                    refreshOptionUI()
                end)

                btnDefault.MouseButton1Click:Connect(function()
                    for optText, data in pairs(optionButtons) do selectedOptions[optText] = false end
                    if type(defaultOptions) == "table" then
                        for _, v in ipairs(defaultOptions) do selectedOptions[v] = true end
                    elseif type(defaultOptions) == "string" then
                        selectedOptions[defaultOptions] = true
                    end
                    refreshOptionUI()
                end)

                local function closeOverlay()
                    local tw = TweenService:Create(overlay, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(0, 480, 0, 40)})
                    tw:Play()
                    tw.Completed:Connect(function() overlay:Destroy() end)
                end
                
                closeBtn.MouseButton1Click:Connect(closeOverlay)
                refreshOptionUI()
            end)
        end

        HD.createToggle = function(t, d, c)
            createDivider()
            createToggle(pageName, t, d, c, contentArea)
            end
        
        HD.createCustomButton = function(t, d, c, isLocked)
            createDivider()
            createCustomButton(pageName, t, d, c, isLocked, contentArea)
        end
        
-- ============================================================
-- 3b. SINGLE-SELECT DROPDOWN (no Select all · 1 option only)
-- ============================================================
HD.createDropdownSingle = function(labelText, options, defaultOption, callback)
    local selectedOption = nil
    if type(defaultOption) == "string" and defaultOption ~= "" then
        selectedOption = defaultOption
    elseif type(defaultOption) == "table" and #defaultOption > 0 then
        selectedOption = defaultOption[1]
    end

    createDivider()
    local row, lbl = createRow(labelText)

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 130, 0, 32)
    btn.Position = UDim2.new(1, -130, 0.5, -16)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    btn.Text = ""
    btn.Parent = row

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = btn

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(45, 45, 45)
    btnStroke.Thickness = 1
    btnStroke.Parent = btn

    local valLbl = Instance.new("TextLabel")
    valLbl.Size = UDim2.new(1, -30, 1, 0)
    valLbl.Position = UDim2.new(0, 10, 0, 0)
    valLbl.BackgroundTransparency = 1
    valLbl.Text = "None"
    valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    valLbl.Font = Enum.Font.GothamBold
    valLbl.TextSize = 13
    valLbl.TextXAlignment = Enum.TextXAlignment.Left
    valLbl.TextTruncate = Enum.TextTruncate.AtEnd
    valLbl.Parent = btn

    local function updateValText()
        if selectedOption then
            valLbl.Text = selectedOption
            valLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        else
            valLbl.Text = "None"
            valLbl.TextColor3 = Color3.fromRGB(150, 150, 150)
        end
    end
    updateValText()

    local dropArrow = Instance.new("ImageLabel")
    dropArrow.Size = UDim2.new(0, 14, 0, 14)
    dropArrow.Position = UDim2.new(1, -24, 0.5, -7)
    dropArrow.BackgroundTransparency = 1
    dropArrow.Image = getIcon("chevron-down")
    dropArrow.ImageColor3 = Color3.fromRGB(150, 150, 150)
    dropArrow.Parent = btn

    btn.MouseButton1Click:Connect(function()
        local existing = mainFrame:FindFirstChild("DropdownOverlay")
        if existing then existing:Destroy(); return end

        local overlay = Instance.new("TextButton")
        overlay.Name = "DropdownOverlay"
        overlay.Size = UDim2.new(1, -190, 1, -70)
        overlay.Position = UDim2.new(0, 480, 0, 50)
        overlay.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
        overlay.Text = ""
        overlay.AutoButtonColor = false
        overlay.BorderSizePixel = 0
        overlay.ZIndex = 100
        overlay.Parent = mainFrame

        local ovCorner = Instance.new("UICorner")
        ovCorner.CornerRadius = UDim.new(0, 12)
        ovCorner.Parent = overlay

        TweenService:Create(overlay, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {Position = UDim2.new(0, 180, 0, 50)}):Play()

        -- HEADER
        local headerFrame = Instance.new("Frame")
        headerFrame.Size = UDim2.new(1, -20, 0, 50)
        headerFrame.Position = UDim2.new(0, 10, 0, 10)
        headerFrame.BackgroundTransparency = 1
        headerFrame.ZIndex = 101
        headerFrame.Parent = overlay

        local ovTitle = Instance.new("TextLabel")
        ovTitle.Size = UDim2.new(1, -40, 0, 24)
        ovTitle.Position = UDim2.new(0, 5, 0, 0)
        ovTitle.BackgroundTransparency = 1
        ovTitle.Text = labelText
        ovTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        ovTitle.Font = Enum.Font.GothamBold
        ovTitle.TextSize = 16
        ovTitle.TextXAlignment = Enum.TextXAlignment.Left
        ovTitle.ZIndex = 101
        ovTitle.Parent = headerFrame

        local ovSubtitle = Instance.new("TextLabel")
        ovSubtitle.Size = UDim2.new(1, -40, 0, 14)
        ovSubtitle.Position = UDim2.new(0, 5, 0, 24)
        ovSubtitle.BackgroundTransparency = 1
        ovSubtitle.Text = "Pick one"
        ovSubtitle.TextColor3 = Color3.fromRGB(150, 150, 150)
        ovSubtitle.Font = Enum.Font.Gotham
        ovSubtitle.TextSize = 12
        ovSubtitle.TextXAlignment = Enum.TextXAlignment.Left
        ovSubtitle.ZIndex = 101
        ovSubtitle.Parent = headerFrame

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.new(0, 32, 0, 32)
        closeBtn.Position = UDim2.new(1, -32, 0, 0)
        closeBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
        closeBtn.Text = "X"
        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 14
        closeBtn.ZIndex = 101
        closeBtn.Parent = headerFrame
        local closeCorner = Instance.new("UICorner")
        closeCorner.CornerRadius = UDim.new(0, 8)
        closeCorner.Parent = closeBtn

        -- SEARCH
        local searchFrame = Instance.new("Frame")
        searchFrame.Size = UDim2.new(1, -20, 0, 36)
        searchFrame.Position = UDim2.new(0, 10, 0, 60)
        searchFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
        searchFrame.ZIndex = 101
        searchFrame.Parent = overlay
        local searchCorner = Instance.new("UICorner"); searchCorner.CornerRadius = UDim.new(0, 8); searchCorner.Parent = searchFrame
        local searchStroke = Instance.new("UIStroke"); searchStroke.Color = Color3.fromRGB(45, 45, 45); searchStroke.Thickness = 1; searchStroke.Parent = searchFrame

        local searchIcon = Instance.new("ImageLabel")
        searchIcon.Size = UDim2.new(0, 16, 0, 16)
        searchIcon.Position = UDim2.new(0, 10, 0.5, -8)
        searchIcon.BackgroundTransparency = 1
        searchIcon.Image = "rbxassetid://129452776496055"
        searchIcon.ImageColor3 = Color3.fromRGB(150, 150, 150)
        searchIcon.ZIndex = 101
        searchIcon.Parent = searchFrame

        local searchBox = Instance.new("TextBox")
        searchBox.Size = UDim2.new(1, -40, 1, 0)
        searchBox.Position = UDim2.new(0, 32, 0, 0)
        searchBox.BackgroundTransparency = 1
        searchBox.Text = ""
        searchBox.PlaceholderText = "Filter"
        searchBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 120)
        searchBox.TextColor3 = Color3.fromRGB(255, 255, 255)
        searchBox.Font = Enum.Font.Gotham
        searchBox.TextSize = 13
        searchBox.TextXAlignment = Enum.TextXAlignment.Left
        searchBox.ClearTextOnFocus = false
        searchBox.ZIndex = 101
        searchBox.Parent = searchFrame

        -- OPTIONS
        local scroll = Instance.new("ScrollingFrame")
        scroll.Size = UDim2.new(1, -20, 1, -165)
        scroll.Position = UDim2.new(0, 10, 0, 105)
        scroll.BackgroundTransparency = 1
        scroll.BorderSizePixel = 0
        scroll.ScrollBarThickness = 0
        scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
        scroll.ZIndex = 101
        scroll.Parent = overlay

        local gridLayout = Instance.new("UIGridLayout")
        gridLayout.CellSize = UDim2.new(0.48, 0, 0, 36)
        gridLayout.CellPadding = UDim2.new(0.04, 0, 0, 8)
        gridLayout.SortOrder = Enum.SortOrder.LayoutOrder
        gridLayout.Parent = scroll
        gridLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
            scroll.CanvasSize = UDim2.new(0, 0, 0, gridLayout.AbsoluteContentSize.Y + 10)
        end)

        -- FOOTER (2 buttons lang — walang Select all)
        local footerFrame = Instance.new("Frame")
        footerFrame.Size = UDim2.new(1, -20, 0, 40)
        footerFrame.Position = UDim2.new(0, 10, 1, -50)
        footerFrame.BackgroundTransparency = 1
        footerFrame.ZIndex = 101
        footerFrame.Parent = overlay

        local footerLayout = Instance.new("UIListLayout")
        footerLayout.FillDirection = Enum.FillDirection.Horizontal
        footerLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
        footerLayout.VerticalAlignment = Enum.VerticalAlignment.Center
        footerLayout.Padding = UDim.new(0, 8)
        footerLayout.Parent = footerFrame

        local function createFooterBtn(text, bgColor, textColor)
            local fBtn = Instance.new("TextButton")
            fBtn.Size = UDim2.new(0.48, 0, 1, 0)
            fBtn.BackgroundColor3 = bgColor
            fBtn.Text = text
            fBtn.TextColor3 = textColor
            fBtn.Font = Enum.Font.GothamBold
            fBtn.TextSize = 13
            fBtn.ZIndex = 101
            fBtn.Parent = footerFrame
            local fCorner = Instance.new("UICorner"); fCorner.CornerRadius = UDim.new(0, 8); fCorner.Parent = fBtn
            return fBtn
        end

        local btnDefault = createFooterBtn("Default", Color3.fromRGB(35, 35, 35), Color3.fromRGB(255, 255, 255))
        local btnClear = createFooterBtn("Clear", Color3.fromRGB(35, 35, 35), Color3.fromRGB(255, 255, 255))

        local optionButtons = {}

        local function refreshOptionUI()
            for optText, data in pairs(optionButtons) do
                if selectedOption == optText then
                    data.Button.BackgroundColor3 = Color3.fromRGB(40, 60, 80)
                    data.Button.UIStroke.Color = Color3.fromRGB(80, 180, 255)
                    data.Check.Visible = true
                else
                    data.Button.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
                    data.Button.UIStroke.Color = Color3.fromRGB(45, 45, 45)
                    data.Check.Visible = false
                end
            end
            updateValText()
            if callback then callback(selectedOption) end
        end

        local function closeOverlay()
            local tw = TweenService:Create(overlay, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {Position = UDim2.new(0, 480, 0, 40)})
            tw:Play()
            tw.Completed:Connect(function() overlay:Destroy() end)
        end

        for _, opt in ipairs(options) do
            local optBtn = Instance.new("TextButton")
            optBtn.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
            optBtn.Text = ""
            optBtn.ZIndex = 101
            optBtn.Parent = scroll

            local obCorner = Instance.new("UICorner"); obCorner.CornerRadius = UDim.new(0, 8); obCorner.Parent = optBtn
            local obStroke = Instance.new("UIStroke"); obStroke.Color = Color3.fromRGB(45, 45, 45); obStroke.Thickness = 1; obStroke.Parent = optBtn

            local optTxt = Instance.new("TextLabel")
            optTxt.Size = UDim2.new(1, -30, 1, 0)
            optTxt.Position = UDim2.new(0, 10, 0, 0)
            optTxt.BackgroundTransparency = 1
            optTxt.Text = opt
            optTxt.TextColor3 = Color3.fromRGB(240, 240, 240)
            optTxt.Font = Enum.Font.GothamBold
            optTxt.TextSize = 12
            optTxt.TextXAlignment = Enum.TextXAlignment.Left
            optTxt.TextTruncate = Enum.TextTruncate.AtEnd
            optTxt.ZIndex = 101
            optTxt.Parent = optBtn

            local checkIcon = Instance.new("ImageLabel")
            checkIcon.Size = UDim2.new(0, 14, 0, 14)
            checkIcon.Position = UDim2.new(1, -22, 0.5, -7)
            checkIcon.BackgroundTransparency = 1
            checkIcon.Image = "rbxassetid://10723358141"
            checkIcon.ImageColor3 = Color3.fromRGB(255, 255, 255)
            checkIcon.Visible = false
            checkIcon.ZIndex = 101
            checkIcon.Parent = optBtn

            optionButtons[opt] = {Button = optBtn, Text = optTxt, Check = checkIcon, UIStroke = obStroke}

            optBtn.MouseButton1Click:Connect(function()
                -- 🔥 Single select: replace agad + auto close
                selectedOption = opt
                refreshOptionUI()
                task.wait(0.12)
                closeOverlay()
            end)
        end

        searchBox:GetPropertyChangedSignal("Text"):Connect(function()
            local query = string.lower(searchBox.Text)
            for optText, data in pairs(optionButtons) do
                data.Button.Visible = string.find(string.lower(optText), query) ~= nil
            end
        end)

        btnClear.MouseButton1Click:Connect(function()
            selectedOption = nil
            refreshOptionUI()
        end)

        btnDefault.MouseButton1Click:Connect(function()
            selectedOption = nil
            if type(defaultOption) == "string" and defaultOption ~= "" then
                selectedOption = defaultOption
            elseif type(defaultOption) == "table" and #defaultOption > 0 then
                selectedOption = defaultOption[1]
            end
            refreshOptionUI()
        end)

        closeBtn.MouseButton1Click:Connect(closeOverlay)
        refreshOptionUI()
    end)
end
        
        
HD.createDoubleCube = function(opts)

    local topSpace = Instance.new("Frame")
    topSpace.Size = UDim2.new(1, 0, 0, 5) 
    topSpace.BackgroundTransparency = 1
    topSpace.Parent = contentArea


    createDoubleCubeUI(contentArea, opts)


    local bottomSpace = Instance.new("Frame")
    bottomSpace.Size = UDim2.new(1, 0, 0, 5) 
    bottomSpace.BackgroundTransparency = 1
    bottomSpace.Parent = contentArea
end
        
HD.createOneRectangle = function(opts)
    local topSpace = Instance.new("Frame")
    topSpace.Size = UDim2.new(1, 0, 0, 5) 
    topSpace.BackgroundTransparency = 1
    topSpace.Parent = contentArea


    createOneRectangleUI(contentArea, opts)


    local bottomSpace = Instance.new("Frame")
    bottomSpace.Size = UDim2.new(1, 0, 0, 5)
    bottomSpace.BackgroundTransparency = 1
    bottomSpace.Parent = contentArea
end
        
        HD.createSlider = function(t, min, max, default, callback)
            createDivider()
            createSlider(pageName, t, min, max, default, callback, contentArea)
        end
    end
end

local RS = game:GetService("ReplicatedStorage")



local function fireReliable(remoteName, label, ...)
    local modules  = RS:FindFirstChild("modules")
    local packet   = modules and modules:FindFirstChild("Packet")
    local reliable = packet and packet:FindFirstChild("Reliable")

    if not reliable then
        notify("IOHUB", "Reliable remote not found!", 3)
        return false
    end

    local args = {...}
    local ok, err = pcall(function()
        if #args > 0 then
            reliable:FireServer(remoteName, table.unpack(args))
        else
            reliable:FireServer(remoteName)
        end
    end)

    if ok then
        return true
    else
        notify("IOHUB", "FireServer error: " .. tostring(err), 3)
        return false
    end
end

local function getObjectPos(obj)
    if not obj then return nil end
    if obj:IsA("BasePart") then
        return obj.Position
    end
    if obj:IsA("Model") then
        local ok, cf = pcall(function() return obj:GetPivot() end)
        if ok and cf then return cf.Position end
        local ok2, cf2 = pcall(function()
            local c = obj:GetBoundingBox()
            return c
        end)
        if ok2 and cf2 then return cf2.Position end
    end
    return nil
end

-- Helper para sa proximity prompt fire
local function firePrompt(prompt, label)
    if not prompt then
        notify("Error", (label or "Prompt") .. " not found!", 3, "error")
        return false
    end

    local oldLOS  = prompt.RequiresLineOfSight
    local oldDist = prompt.MaxActivationDistance
    pcall(function()
        prompt.RequiresLineOfSight   = false
        prompt.MaxActivationDistance = 100
    end)

    local ok, err = pcall(function()
        if typeof(fireproximityprompt) == "function" then
            fireproximityprompt(prompt)
        else
            prompt:InputHoldBegin()
            task.wait(prompt.HoldDuration > 0 and prompt.HoldDuration or 0.5)
            prompt:InputHoldEnd()
        end
    end)

    pcall(function()
        if prompt and prompt.Parent then
            prompt.RequiresLineOfSight   = oldLOS
            prompt.MaxActivationDistance = oldDist
        end
    end)

    if ok then
        return true
    else
        notify("Prompt Error", tostring(err), 3, "error")
        return false
    end
end


local CoreGui   = game:GetService("CoreGui")
local Workspace = game:GetService("Workspace")

local function getContainer(name)
    local c = CoreGui:FindFirstChild(name)
    if not c then
        c = Instance.new("Folder")
        c.Name = name
        c.Parent = CoreGui
    end
    return c
end

local function addESPModel(model, container, color)
    if not model or not container then return end
    color = color or Color3.fromRGB(255, 100, 100)

    if not (model:IsA("Model") or model:IsA("BasePart")) then return end


    if not model:FindFirstChild("IOHUB_ESP_HL") then
        local hl = Instance.new("Highlight")
        hl.Name = "IOHUB_ESP_HL"
        hl.FillColor = color
        hl.FillTransparency = 0.5
        hl.OutlineColor = Color3.fromRGB(255, 255, 255)
        hl.OutlineTransparency = 0
        hl.Parent = model
    end


    local anchor
    if model:IsA("BasePart") then
        anchor = model
    else
        anchor = model.PrimaryPart
            or model:FindFirstChild("Hitbox")
            or model:FindFirstChild("HumanoidRootPart")
            or model:FindFirstChildWhichIsA("BasePart")
    end

    if anchor then

        local exists = false
        for _, bb in ipairs(container:GetChildren()) do
            if bb:IsA("BillboardGui") and bb.Adornee == anchor then
                exists = true
                break
            end
        end

        if not exists then
            local bb = Instance.new("BillboardGui")
            bb.Size = UDim2.new(0, 200, 0, 26)
            bb.AlwaysOnTop = true
            bb.ExtentsOffset = Vector3.new(0, 2.5, 0)
            bb.Adornee = anchor
            bb.Parent = container

            local lbl = Instance.new("TextLabel")
            lbl.Size = UDim2.new(1, 0, 1, 0)
            lbl.BackgroundTransparency = 1
            lbl.Text = model.Name
            lbl.TextColor3 = color
            lbl.TextSize = 14
            lbl.Font = Enum.Font.SourceSansBold
            lbl.TextStrokeTransparency = 0
            lbl.Parent = bb
        end
    end
end

local function addESPFolder(folder, container, color)
    if not folder or not container then return end
    for _, child in ipairs(folder:GetChildren()) do
        if child:IsA("Folder") then
            addESPFolder(child, container, color)
        else
            addESPModel(child, container, color)
        end
    end
end

local function removeESPFromModel(model)
    if not model then return end
    local hl = model:FindFirstChild("IOHUB_ESP_HL")
    if hl then pcall(function() hl:Destroy() end) end
    for _, d in ipairs(model:GetDescendants()) do
        if d.Name == "IOHUB_ESP_HL" then
            pcall(function() d:Destroy() end)
        end
    end
end

local function removeESPFromFolder(folder)
    if not folder then return end
    for _, child in ipairs(folder:GetChildren()) do
        if child:IsA("Folder") then
            removeESPFromFolder(child)
        else
            removeESPFromModel(child)
        end
    end
end

createSidebarTab("Player", "shield-check")
createSidebarTab("Main", "gem")
createSidebarTab("Automatically", "star")
createSidebarTab("Event", "calendar")
createSidebarTab("Shop", "shopping-cart")
createLeftUnderPanel("Setting", "wrench") 
createLeftUnderPanel("Global Chat", "rbxassetid://83881670383280") -- Palitan mo ng tamang chat icon name

local PlayerTab = {}
CreateHeaderDropdown("Player", "Safety", "castle")(PlayerTab)

local StrongholdTab = {}
CreateHeaderDropdown("Main", "Stronghold", "castle")(StrongholdTab)

local MainTab = {}
CreateHeaderDropdown("Main", "Startup", "layout")(MainTab)

local AutomaticallyTab = {}
CreateHeaderDropdown("Automatically", "Auto", "layout")(AutomaticallyTab)

local EventTab = {}
CreateHeaderDropdown("Event", "Christmas", "layout")(EventTab)

local ShopToolTab = {}
CreateHeaderDropdown("Shop", "Tool Trader", "layout")(ShopToolTab)

local ShopSackTab = {}
CreateHeaderDropdown("Shop", "Santa Sack", "layout")(ShopSackTab)

local GamePlayTab = {}
CreateHeaderDropdown("Setting", "Game Play", "")(GamePlayTab)

local GraphicsTab = {}
CreateHeaderDropdown("Setting", "Graphics", "")(GraphicsTab)

local GlobalChatTab = {}
CreateHeaderDropdown("Global Chat", "Global Chat", "message-square")(GlobalChatTab)


switchTab("Main")


-- ============================================================
-- STRONGHOLD TAB → Sign Label Helper
-- ============================================================
local function getStrongholdSignLabel(childName)
    local ok, text = pcall(function()
        local node = workspace
        for _, part in ipairs({"Map", "Landmarks", "Stronghold", "Functional", "Sign", "SurfaceGui", "Frame"}) do
            node = node and node:FindFirstChild(part)
            if not node then return nil end
        end
        local lbl = node and node:FindFirstChild(childName)
        if lbl and lbl:IsA("TextLabel") then
            return lbl.Text
        end
        return nil
    end)
    return (ok and text) or "N/A"
end


-- ============================================================
-- STRONGHOLD TAB → Level / Time Double Cube
-- ============================================================
StrongholdTab.createDoubleCube({
    RefreshRate = 1,
    Left = {
        Icon = getIcon("crown-diamond"),
        Label = "Level",
        TextColor = Color3.fromRGB(255, 210, 120),
        GetValue = function()
            return getStrongholdSignLabel("Level")
        end,
    },
    Right = {
        Icon = getIcon("clock"),
        Label = "Time",
        TextColor = Color3.fromRGB(255, 255, 255),
        GetValue = function()
            return getStrongholdSignLabel("Body")
        end,
    },
})


-- ============================================================
-- STRONGHOLD TAB → CHEST / STATUS Double Cube
-- ============================================================
_G.__StrongholdAutoStatus  = _G.__StrongholdAutoStatus  or "Idle"
_G.__AutoStrongholdRunning = _G.__AutoStrongholdRunning or false

StrongholdTab.createDoubleCube({
    RefreshRate = 1,
    Left = {
        Icon = getIcon("box"),
        Label = "CHEST",
        TextColor = Color3.fromRGB(150, 220, 150),
        GetValue = function()
            local items = workspace:FindFirstChild("Items")
            local chest = items and items:FindFirstChild("Stronghold Diamond Chest")
            if not chest then return "NoChest" end
            return chest:GetAttribute("LocalOpened") == true and "Claimed" or "Unclaim"
        end,
    },
    Right = {
        Icon = getIcon("persons"),
        Label = "STATUS",
        TextColor = Color3.fromRGB(100, 200, 255),
        GetValue = function()
            return _G.__StrongholdAutoStatus or "Idle"
        end,
    },
})



do
    local Players = game:GetService("Players")
    local lp = Players.LocalPlayer

    local weaponOptions = {}
    local seen = {}

    local function addOption(name)
        if name and not seen[name] then
            seen[name] = true
            table.insert(weaponOptions, name)
        end
    end

    for _, name in ipairs({
        "Obsidiron Hammer", "Trident", "Strong Axe", "Good Axe", "Chainsaw",
        "Ice Axe", "Old Axe", "Infernal Sword", "Laser Sword", "Ice Sword",
        "Katana", "Morningstar", "Spear", "Honey Spear", "Hammer",
        "Brutal Battleaxe", "Scythe", "Vampire Scythe", "Happy's Scythe",
        "Cultist King Mace", "Admin Axe",
    }) do
        addOption(name)
    end

    if lp then
        local inv = lp:FindFirstChild("Inventory")
        if inv then
            for _, item in ipairs(inv:GetChildren()) do addOption(item.Name) end
        end
        local bp = lp:FindFirstChild("Backpack")
        if bp then
            for _, item in ipairs(bp:GetChildren()) do addOption(item.Name) end
        end
    end

    -- Default weapon
    local defaultWeapon = nil
    if lp then
        local inv = lp:FindFirstChild("Inventory")
        if inv then
            if inv:FindFirstChild("Obsidiron Hammer") then
                defaultWeapon = "Obsidiron Hammer"
            elseif inv:FindFirstChild("Trident") then
                defaultWeapon = "Trident"
            end
        end
    end

    _G.__StrongholdSelectedWeapons = defaultWeapon and { defaultWeapon } or {}

    StrongholdTab.createDropdownSingle(
        "Use Weapon",
        weaponOptions,
        defaultWeapon,
        function(selected)
            if selected then
                _G.__StrongholdSelectedWeapons = { selected }
            else
                _G.__StrongholdSelectedWeapons = {}
            end
        end
    )
end


-- ============================================================
-- STRONGHOLD TAB → Auto Stronghold Main
-- Not Claimed → (Equip weapon once) → Door → Trigger → LockedDoors(60s) → Prompt → Chest
-- ============================================================
function IOHUB_AutoStrongholdMain()
    local Players = game:GetService("Players")
    local WS      = game:GetService("Workspace")
    local LP      = Players.LocalPlayer

    local TP_HEIGHT_DOOR    = 5
    local WAIT_TRIGGER      = 30
    local WAIT_LOCKED_DOORS = 40
    local WAIT_CHEST_SYNC   = 0.6
    local WAIT_CHECK_OPENED = 1.2
    local WAIT_PROMPT_POLL  = 0.4
    local WAIT_PROMPT_MAX   = 30
    local RESET_POLL        = 2.0

    local function setStatus(s)
        _G.__StrongholdAutoStatus = s
    end

    local function getChest()
        local items = WS:FindFirstChild("Items")
        return items and items:FindFirstChild("Stronghold Diamond Chest")
    end

    local function isChestClaimed()
        local chest = getChest()
        if not chest then return nil end
        return chest:GetAttribute("LocalOpened") == true
    end

    local function getChestPrompt(chest)
        if not chest then return nil end
        local main  = chest:FindFirstChild("Main")
        local att   = main and main:FindFirstChild("ProximityAttachment")
        local inter = att and att:FindFirstChild("ProximityInteraction")

        if inter then
            if inter:IsA("ObjectValue") then
                local v = inter.Value
                if v and v:IsA("ProximityPrompt") then return v end
            elseif inter:IsA("ProximityPrompt") then
                return inter
            end
        end
        for _, d in ipairs(chest:GetDescendants()) do
            if d:IsA("ProximityPrompt") then return d end
        end
        return nil
    end

    local function isPromptEnabled(prompt)
        if not prompt then return false end
        local ok, enabled = pcall(function() return prompt.Enabled end)
        return ok and enabled == true
    end

    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    local function tpToCF(cf, waitTime)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp) then return false end
        char:PivotTo(cf)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function tpTo(obj, waitTime, height)
        local pos = getPos(obj)
        if not pos then return false end
        local h = height or 3
        return tpToCF(CFrame.new(pos + Vector3.new(0, h, 0)), waitTime)
    end

    local function waitCancelable(seconds)
        local start = tick()
        while tick() - start < seconds do
            if not _G.__AutoStrongholdRunning then return false end
            task.wait(0.5)
        end
        return true
    end

-- ============ EQUIP VIA HOTBAR (ROBUST — anti-stale-state) ============
local VirtualInputManager = game:GetService("VirtualInputManager")

-- 🔥 Clean current equipped weapon name (no substring match)
local function getCurrentEquippedWeapon()
    local playerFolder = WS:FindFirstChild(LP.Name)
    if playerFolder then
        local toolHandle = playerFolder:FindFirstChild("ToolHandle")
        if toolHandle then
            local originalItem = toolHandle:FindFirstChild("OriginalItem")
            if originalItem then
                local ok, v = pcall(function() return originalItem.Value end)
                if ok and v then
                    if typeof(v) == "Instance" then return v.Name end
                    if type(v) == "string" then return v end
                end
            end
        end
    end
    local char = LP.Character
    if char then
        for _, c in ipairs(char:GetChildren()) do
            if c:IsA("Tool") then return c.Name end
            if c:IsA("Model") and c:GetAttribute("Interaction") == "Tool" then
                return c.Name
            end
        end
    end
    return nil
end

local function isWeaponCurrentlyEquipped(weaponName)
    if not weaponName then return false end
    return getCurrentEquippedWeapon() == weaponName
end

local function pressHotkeyNumber(n)
    local map = {
        [1] = Enum.KeyCode.One, [2] = Enum.KeyCode.Two, [3] = Enum.KeyCode.Three,
        [4] = Enum.KeyCode.Four, [5] = Enum.KeyCode.Five, [6] = Enum.KeyCode.Six,
        [7] = Enum.KeyCode.Seven, [8] = Enum.KeyCode.Eight, [9] = Enum.KeyCode.Nine,
        [10] = Enum.KeyCode.Zero,
    }
    local key = map[n]
    if not key then return end
    pcall(function()
        VirtualInputManager:SendKeyEvent(true, key, false, game)
        task.wait(0.05)
        VirtualInputManager:SendKeyEvent(false, key, false, game)
    end)
end

local function findHotbarSlotByName(weaponName)
    local pg = LP:FindFirstChild("PlayerGui")
    if not pg then return nil end
    local targetLower = string.lower(weaponName)
    for _, desc in ipairs(pg:GetDescendants()) do
        local match = false
        if desc:IsA("TextLabel") or desc:IsA("TextButton") then
            local txt = string.lower(tostring(desc.Text or ""))
            if txt == targetLower or string.find(txt, targetLower, 1, true) then
                match = true
            end
        elseif desc:IsA("ImageButton") or desc:IsA("ImageLabel") then
            local nm = string.lower(desc.Name)
            if string.find(nm, targetLower, 1, true) then match = true end
        end
        if match then
            local cur = desc
            while cur and cur ~= pg do
                if cur:IsA("GuiButton") then return cur end
                cur = cur.Parent
            end
            return desc
        end
    end
    return nil
end

local function firesignalButton(guiBtn)
    if not guiBtn or not firesignal then return false end
    local fired = false
    pcall(function()
        if guiBtn.MouseButton1Click then
            firesignal(guiBtn.MouseButton1Click)
            fired = true
        end
    end)
    if not fired then
        pcall(function()
            if guiBtn.Activated then
                firesignal(guiBtn.Activated)
                fired = true
            end
        end)
    end
    return fired
end

-- 🔥 Robust equip with settle check + retry + diagnostic
local function equipSelectedWeapon()
    local selected = _G.__StrongholdSelectedWeapons
    if type(selected) ~= "table" or #selected == 0 then
        return false, nil, "No weapon selected"
    end

    for _, weaponName in ipairs(selected) do
        if isWeaponCurrentlyEquipped(weaponName) then
            return true, weaponName, "Already equipped"
        end

        print(string.format("[Auto Stronghold] 🔧 Equip target: '%s' | before: '%s'",
            weaponName, tostring(getCurrentEquippedWeapon())))

        -- 🔥 Pass 1: Hotkey sweep with longer wait (allow cooldown)
        for n = 1, 10 do
            pressHotkeyNumber(n)
            task.wait(0.35)

            if isWeaponCurrentlyEquipped(weaponName) then
                -- Double-check after settle to avoid stale value
                task.wait(0.4)
                local after = getCurrentEquippedWeapon()
                if after == weaponName then
                    return true, weaponName, "Equipped via hotkey " .. (n == 10 and "0" or tostring(n))
                else
                    print(string.format("[Auto Stronghold] ⚠️ False positive at slot %d — settled to '%s' — continuing",
                        n, tostring(after)))
                end
            end
        end

        -- 🔥 Pass 2: Wait cooldown clear, retry sweep
        print("[Auto Stronghold] 🔄 Pass 2 — retry after cooldown...")
        task.wait(1.0)
        for n = 1, 10 do
            if isWeaponCurrentlyEquipped(weaponName) then
                return true, weaponName, "Equipped after cooldown"
            end
            pressHotkeyNumber(n)
            task.wait(0.5)
        end

        if isWeaponCurrentlyEquipped(weaponName) then
            return true, weaponName, "Equipped via retry sweep"
        end

        -- 🔥 Pass 3: firesignal by name (no mouse)
        local slotByName = findHotbarSlotByName(weaponName)
        if slotByName then
            print("[Auto Stronghold] 🔧 Trying firesignal by name...")
            if firesignalButton(slotByName) then
                task.wait(0.6)
                if isWeaponCurrentlyEquipped(weaponName) then
                    return true, weaponName, "Equipped via firesignal (by name)"
                end
            end
        end

        -- 🔥 Pass 4: EquipItemHandle (only valid Tool with Handle)
        local re = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
        local equipRemote = re and re:FindFirstChild("EquipItemHandle")
        local inv = LP:FindFirstChild("Inventory")
        local bp  = LP:FindFirstChild("Backpack")
        if equipRemote then
            local bpTool = bp and bp:FindFirstChild(weaponName)
            if bpTool and bpTool:IsA("Tool") and bpTool:FindFirstChild("Handle") then
                pcall(function() equipRemote:FireServer("FireAllClients", bpTool) end)
                task.wait(0.5)
                if isWeaponCurrentlyEquipped(weaponName) then
                    return true, weaponName, "Equipped via EquipItemHandle (Backpack)"
                end
            end
        end
    end

    return false, nil, "Failed. Current: " .. tostring(getCurrentEquippedWeapon())
end

    -- ============ DOOR TP ============
    local function teleportToDoor()
        local node = WS
        for _, name in ipairs({"Map", "Landmarks", "Stronghold", "Building", "Exterior"}) do
            node = node and node:FindFirstChild(name)
            if not node then setStatus("No Exterior"); return false end
        end
        local Exterior = node

        local doorPart = nil
        pcall(function()
            local m1 = Exterior:GetChildren()[12]
            if not m1 then return end
            local m2 = m1:FindFirstChild("Model")
            if not m2 then return end
            local p = m2:GetChildren()[4]
            if p and p:IsA("BasePart") then doorPart = p end
        end)

        if not doorPart then
            for _, m1 in ipairs(Exterior:GetChildren()) do
                if m1:IsA("Model") then
                    local m2 = m1:FindFirstChild("Model")
                    if m2 then
                        for _, p in ipairs(m2:GetChildren()) do
                            if p:IsA("BasePart") and p.Name == "Part" then
                                doorPart = p; break
                            end
                        end
                    end
                end
                if doorPart then break end
            end
        end

        if not doorPart then setStatus("NoDoor"); return false end

        setStatus("ToDoor")
        tpToCF(CFrame.new(doorPart.Position + Vector3.new(0, TP_HEIGHT_DOOR, 0)), 0.5)
        return true
    end

    -- ============ TRIGGER ZONE ============
    local function findTriggerZone()
        local func = WS
        for _, name in ipairs({"Map", "Landmarks", "Stronghold", "Functional"}) do
            func = func and func:FindFirstChild(name)
            if not func then return nil end
        end

        local fallback = nil
        for _, child in ipairs(func:GetChildren()) do
            if string.find(child.Name, "EnemyWaves", 1, true) then
                for _, wave in ipairs(child:GetChildren()) do
                    local trigger = wave:FindFirstChild("TriggerZone")
                    if trigger and trigger:IsA("BasePart") then
                        if trigger:FindFirstChild("TouchInterest") then return trigger end
                        if not fallback then fallback = trigger end
                    end
                end
            end
        end
        return fallback
    end

    local function fireTouch(triggerPart)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp or not triggerPart then return false end

        if firetouchinterest then
            pcall(function()
                firetouchinterest(hrp, triggerPart, 0)
                task.wait(0.1)
                firetouchinterest(hrp, triggerPart, 1)
            end)
        end

        local pos = getPos(triggerPart)
        if pos then tpToCF(CFrame.new(pos + Vector3.new(0, 3, 0)), 0.3) end
        task.wait(0.5)

        if firesignal and triggerPart.Touched then
            pcall(function() firesignal(triggerPart.Touched, hrp) end)
        end
        return true
    end

    -- ============ FIRE PROMPT ============
    local function firePromptObj(prompt)
        if not prompt or not prompt:IsA("ProximityPrompt") then return false end
        local oldLOS, oldDist, oldHold, oldEn = prompt.RequiresLineOfSight, prompt.MaxActivationDistance, prompt.HoldDuration, prompt.Enabled
        pcall(function()
            prompt.Enabled               = true
            prompt.RequiresLineOfSight   = false
            prompt.MaxActivationDistance = 100
            prompt.HoldDuration          = 0
        end)

        local ok = pcall(function()
            if typeof(fireproximityprompt) == "function" then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin(); task.wait(0.1); prompt:InputHoldEnd()
            end
        end)

        task.wait(0.15)
        pcall(function()
            if prompt and prompt.Parent then
                prompt.RequiresLineOfSight   = oldLOS
                prompt.MaxActivationDistance = oldDist
                prompt.HoldDuration          = oldHold
                prompt.Enabled               = oldEn
            end
        end)
        return ok
    end

    -- ============ WAIT PROMPT ENABLED ============
    local function waitForPromptEnabled(chest)
        setStatus("Wait")
        local startTime = tick()
        while _G.__AutoStrongholdRunning do
            local prompt = getChestPrompt(chest)
            if isPromptEnabled(prompt) then
                return prompt
            end
            if tick() - startTime >= WAIT_PROMPT_MAX then
                return nil
            end
            task.wait(WAIT_PROMPT_POLL)
        end
        return nil
    end

    -- ============ WAIT RESET (Claimed → Not Claimed) ============
    local function waitForReset()
        setStatus("Idle")
        while _G.__AutoStrongholdRunning do
            local claimed = isChestClaimed()
            if claimed == false then
                print("[Auto Stronghold] 🔄 Chest reset — Not Claimed again")
                return true
            end
            task.wait(RESET_POLL)
        end
        return false
    end

    -- ============ MAIN LOOP ============
    task.spawn(function()
        local equippedForCycle = false
        local ok, err = pcall(function()
            while _G.__AutoStrongholdRunning do
                local claimed = isChestClaimed()
                if claimed == nil then
                    setStatus("Idle")
                    task.wait(2)
                    continue
                end

                if claimed == true then
                    -- Claimed na → Idle habang naghihintay reset
                    equippedForCycle = false
                    if not waitForReset() then break end
                else
                    -- 🔥 NOT CLAIMED → start sequence
                    if not equippedForCycle then
                        if #(_G.__StrongholdSelectedWeapons or {}) > 0 then
                            setStatus("Equip")
                            local okEq, wName = equipSelectedWeapon()
                            if okEq then
                                print("[Auto Stronghold] Equipped:", wName)
                            end
                            task.wait(0.25)
                        end
                        equippedForCycle = true
                    end

                    -- 1. Door
                    if not teleportToDoor() then task.wait(1); continue end
                    task.wait(0.5)

                    -- 2. TriggerZone
                    setStatus("Firing")
                    local trigger = findTriggerZone()
                    if trigger then
                        fireTouch(trigger)
                        task.wait(WAIT_TRIGGER)
                    else
                        setStatus("NoTrigger")
                    end

                    -- 3. LockedDoors
                    setStatus("inBattle")
                    local doorsNode = WS
                    for _, name in ipairs({"Map", "Landmarks", "Stronghold", "Functional", "Doors", "LockedDoorsFloor2"}) do
                        doorsNode = doorsNode and doorsNode:FindFirstChild(name)
                        if not doorsNode then break end
                    end
                    if doorsNode then
                        tpTo(doorsNode, 0.3, 3)
                    end
                    if not waitCancelable(WAIT_LOCKED_DOORS) then break end

                    -- 4. Wait prompt enabled → TP chest + fire
                    local chest = getChest()
                    if not chest then
                        setStatus("NoChest")
                        task.wait(2)
                        continue
                    end

                    local prompt = waitForPromptEnabled(chest)
                    if not prompt then
                        setStatus("Timeout")
                        task.wait(2)
                        continue
                    end

                    setStatus("Opening")
                    tpTo(chest, WAIT_CHEST_SYNC, 3)
                    firePromptObj(prompt)
                    task.wait(WAIT_CHECK_OPENED)

                    -- 5. Verify claimed
                    local finalClaimed = isChestClaimed()
                    if finalClaimed == true then
                        setStatus("Claimed!")
                        notify("Auto Stronghold", "✅ Chest claimed!", 2, "success")
                        equippedForCycle = false
                        if not waitForReset() then break end
                    else
                        setStatus("Failed")
                        task.wait(3)
                    end
                end
            end
        end)

        if not ok then
            warn("[Auto Stronghold] Error:", err)
            notify("Auto Stronghold", "❌ Error: " .. tostring(err), 3, "error")
        end
        _G.__AutoStrongholdRunning = false
        _G.__StrongholdAutoStatus  = "Idle"
    end)
end


-- ============================================================
-- STRONGHOLD TAB → Auto Stronghold Toggle
-- ============================================================
StrongholdTab.createToggle(
    "Auto Stronghold",
    "Not Claimed → Equip → Door → Trigger → Locked → Prompt → Chest",
    function(state)
        if state then
            if _G.__AutoStrongholdRunning then
                notify("Auto Stronghold", "⚠️ Already running!", 2, "alarm")
                return
            end
            _G.__AutoStrongholdRunning = true
            IOHUB_AutoStrongholdMain()
        else
            _G.__AutoStrongholdRunning = false
            _G.__StrongholdAutoStatus  = "Idle"
            notify("Auto Stronghold", "🛑 OFF", 2, "info")
        end
    end
)



local SaveChildrenTab = {}
CreateHeaderDropdown("Main", "Save Children", "")(SaveChildrenTab)

local LOST_CHILD_TARGETS = {
	{ label = "Save Lost Child 1", name = "Lost Child" },
	{ label = "Save Lost Child 2", name = "Lost Child2" },
	{ label = "Save Lost Child 3", name = "Lost Child3" },
    { label = "Save Lost Child 4", name = "Lost Child4" },
}

local SAVE_CHILD_HEIGHT_OFFSET = 3
local SAVE_CHILD_PROMPT_RANGE = 100

local function getModelPosition(model)
	if not model then
		return nil
	end
	if model:IsA("Model") then
		local ok, pivot = pcall(function()
			return model:GetPivot()
		end)
		if ok and pivot then
			return pivot.Position
		end
		local primary = model.PrimaryPart
			or model:FindFirstChild("HumanoidRootPart")
			or model:FindFirstChildWhichIsA("BasePart")
		return primary and primary.Position or nil
	end
	if model:IsA("BasePart") then
		return model.Position
	end
	return nil
end

local function fireModelPrompts(model)
	local prompts = {}
	for _, desc in ipairs(model:GetDescendants()) do
		if desc:IsA("ProximityPrompt") then
			table.insert(prompts, desc)
		end
	end

	if #prompts == 0 then
		return 0
	end

	local fired = 0
	for _, prompt in ipairs(prompts) do
		local origLOS = prompt.RequiresLineOfSight
		local origDist = prompt.MaxActivationDistance
		local origHold = prompt.HoldDuration

		pcall(function()
			prompt.RequiresLineOfSight = false
			prompt.MaxActivationDistance = SAVE_CHILD_PROMPT_RANGE
			prompt.HoldDuration = 0
		end)

		local ok = pcall(function()
			if fireproximityprompt then
				fireproximityprompt(prompt)
			else
				prompt:InputHoldBegin()
				task.wait(0.1)
				prompt:InputHoldEnd()
			end
		end)

		if ok then
			fired += 1
		end

		task.wait(0.15)

		pcall(function()
			if prompt and prompt.Parent then
				prompt.RequiresLineOfSight = origLOS
				prompt.MaxActivationDistance = origDist
				prompt.HoldDuration = origHold
			end
		end)
	end

	return fired
end

local function saveLostChild(childName)
	local players = game:GetService("Players")
	local player = players.LocalPlayer
	local char = player and player.Character
	local hrp = char and char:FindFirstChild("HumanoidRootPart")
	if not hrp then
		notify("Save Children", "Character not found!", 2, "error")
		return
	end

	local charactersFolder = workspace:FindFirstChild("Characters")
	local targetModel = charactersFolder and charactersFolder:FindFirstChild(childName)
	if not targetModel then
		notify("Save Children", childName .. " not found in workspace.Characters", 2, "warning")
		return
	end

	local targetPos = getModelPosition(targetModel)
	if not targetPos then
		notify("Save Children", "Could not read CFrame/position for " .. childName, 2, "error")
		return
	end

	local targetCF = CFrame.new(targetPos + Vector3.new(0, SAVE_CHILD_HEIGHT_OFFSET, 0))
	hrp.CFrame = targetCF
	hrp.AssemblyLinearVelocity = Vector3.zero
	hrp.AssemblyAngularVelocity = Vector3.zero
	task.wait(0.25)

	local fired = fireModelPrompts(targetModel)
	if fired > 0 then
		notify("Save Children", "Fired " .. fired .. " prompt(s) for " .. childName, 2, "success")
	else
		notify("Save Children", "No ProximityPrompt found inside " .. childName, 2, "warning")
	end
end

for _, entry in ipairs(LOST_CHILD_TARGETS) do
	local childName = entry.name
	SaveChildrenTab.createCustomButton(
		entry.label,
		"TP above workspace.Characters[\"" .. childName .. "\"] & fire prompt",
		function()
			task.spawn(function()
				saveLostChild(childName)
			end)
		end
	)
end





-- ============================================================
-- MAIN TAB → AUTO EXPLORE MAP + SAVE CHILDREN (integrated)
-- ============================================================
MainTab.createCustomButton(
    "Explore X Save Children",
    "Pizza sweep + auto-detect & save Lost Children (pause → TP → fire prompt → resume)",
    function()
        if _G.__AutoExploring then
            notify("Auto Explore", "⚠️ Already exploring!", 2, "warn")
            return
        end
        
        local Players = game:GetService("Players")
        local LP = Players.LocalPlayer
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then
            notify("Auto Explore", "❌ Character not found!", 2, "error")
            return
        end
        
        -- ============ EXPLORE CONFIG ============
        local CENTER     = Vector3.new(-0.458, 11.704, -0.278)
        local RADIUS     = 1350
        local SLICES     = 20
        local RINGS      = {0.25, 0.50, 0.75, 1.00}
        local Y_OFFSET   = 70
        local TP_WAIT    = 0.5
        local SLICE_WAIT = 0.5
        local FINAL_WAIT = 0.5
        
        -- ============ SAVE CHILDREN CONFIG ============
        local LOST_CHILD_NAMES = {"Lost Child", "Lost Child2", "Lost Child3", "Lost Child4"}
        local SAVE_CHILD_HEIGHT_OFFSET = 3
        local SAVE_CHILD_PROMPT_RANGE  = 100
        local savedChildren = {}   -- { ["Lost Child"] = true }
        
        -- ============ HELPERS ============
        local function isAlive()
            if not char or not char.Parent then return false end
            if not hrp or not hrp.Parent then return false end
            local hum = char:FindFirstChildOfClass("Humanoid")
            return hum ~= nil and hum.Health > 0
        end
        
        local function tp(cf)
            if not isAlive() then return false end
            char:PivotTo(cf)
            hrp.AssemblyLinearVelocity  = Vector3.zero
            hrp.AssemblyAngularVelocity = Vector3.zero
            return true
        end
        
        local function getModelPosition(model)
            if not model then return nil end
            if model:IsA("Model") then
                local ok, pivot = pcall(function() return model:GetPivot() end)
                if ok and pivot then return pivot.Position end
                local primary = model.PrimaryPart
                    or model:FindFirstChild("HumanoidRootPart")
                    or model:FindFirstChildWhichIsA("BasePart")
                return primary and primary.Position or nil
            end
            if model:IsA("BasePart") then return model.Position end
            return nil
        end
        
        local function fireModelPrompts(model)
            local prompts = {}
            for _, desc in ipairs(model:GetDescendants()) do
                if desc:IsA("ProximityPrompt") then
                    table.insert(prompts, desc)
                end
            end
            if #prompts == 0 then return 0 end
            
            local fired = 0
            for _, prompt in ipairs(prompts) do
                local origLOS  = prompt.RequiresLineOfSight
                local origDist = prompt.MaxActivationDistance
                local origHold = prompt.HoldDuration
                
                pcall(function()
                    prompt.RequiresLineOfSight  = false
                    prompt.MaxActivationDistance = SAVE_CHILD_PROMPT_RANGE
                    prompt.HoldDuration          = 0
                end)
                
                local ok = pcall(function()
                    if fireproximityprompt then
                        fireproximityprompt(prompt)
                    else
                        prompt:InputHoldBegin()
                        task.wait(0.1)
                        prompt:InputHoldEnd()
                    end
                end)
                
                if ok then fired += 1 end
                task.wait(0.15)
                
                pcall(function()
                    if prompt and prompt.Parent then
                        prompt.RequiresLineOfSight  = origLOS
                        prompt.MaxActivationDistance = origDist
                        prompt.HoldDuration          = origHold
                    end
                end)
            end
            return fired
        end
        
        -- ============ SAVE ONE CHILD ============
        local function trySaveChild(childName)
            if savedChildren[childName] then return false end
            
            local charactersFolder = workspace:FindFirstChild("Characters")
            local child = charactersFolder and charactersFolder:FindFirstChild(childName)
            if not child then return false end
            
            local pos = getModelPosition(child)
            if not pos then return false end
            
            notify("Auto Explore", "👶 Detected " .. childName .. " — pausing to save!", 2, "info")
            
            local targetCF = CFrame.new(pos + Vector3.new(0, SAVE_CHILD_HEIGHT_OFFSET, 0))
            if not tp(targetCF) then return false end
            task.wait(0.25)
            
            local fired = fireModelPrompts(child)
            savedChildren[childName] = true
            
            if fired > 0 then
                notify("Auto Explore", "✅ Saved " .. childName .. " (" .. fired .. " prompt)", 2, "success")
            else
                notify("Auto Explore", "⚠️ " .. childName .. " found but no prompt fired", 2, "warning")
            end
            return true
        end
        
        -- ============ SCAN ALL ============
        local function scanAndSaveChildren()
            local saved = 0
            for _, name in ipairs(LOST_CHILD_NAMES) do
                if trySaveChild(name) then
                    saved += 1
                end
            end
            return saved
        end
        
        -- ============ EXPLORE LOOP ============
        local function makeCF(angleRad, frac)
            local r = RADIUS * frac
            return CFrame.new(
                CENTER.X + r * math.cos(angleRad),
                CENTER.Y + Y_OFFSET,
                CENTER.Z + r * math.sin(angleRad)
            )
        end
        
        _G.__AutoExploring = true
        notify("Auto Explore", "🗺️ Exploring + auto-save children...", 2, "info")
        
        local ok, err = pcall(function()
            local totalTPs  = 0
            local totalSaved = 0
            
            for slice = 0, SLICES - 1 do
                local angle = (slice / SLICES) * math.pi * 2
                
                for _, frac in ipairs(RINGS) do
                    -- ⏸️ PAUSE: check & save any child before next TP
                    totalSaved += scanAndSaveChildren()
                    
                    -- ▶️ RESUME explore
                    if not tp(makeCF(angle, frac)) then
                        error("Character died during exploration")
                    end
                    totalTPs = totalTPs + 1
                    task.wait(TP_WAIT)
                end
                task.wait(SLICE_WAIT)
            end
            
            -- Final sweep para hindi miss yung last slice
            totalSaved += scanAndSaveChildren()
            
            task.wait(FINAL_WAIT)
            notify("Auto Explore", "🏠 Returning to center...", 1, "info")
            
            if not tp(CFrame.new(CENTER)) then
                error("Could not return to center (died?)")
            end
            
            notify("Auto Explore",
                "✅ Done! " .. totalTPs .. " TPs, " .. totalSaved .. " children saved. Back at center.",
                3, "success")
        end)
        
        _G.__AutoExploring = nil
        
        if not ok then
            notify("Auto Explore", "❌ " .. tostring(err), 3, "error")
        end
    end
)




-- ============================================================
-- MAIN TAB → TELEPORT TO CAMPFIRE
-- ============================================================
local CAMPFIRE_TELEPORT_CF = CFrame.new(
    -0.751351655, 13.2198391, -1.33303738, 
    0.994704306, 0.068898946, 0.0762644634, 
    -0.0708855614, 0.997204006, 0.023652913, 
    -0.0744215623, -0.0289337039, 0.996807039
)

PlayerTab.createCustomButton(
    "TP to Campfire",
    "Teleports you to the Campfire location",
    function()
        local char = game:GetService("Players").LocalPlayer.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not hrp then
            notify("Campfire", "❌ Character not found!", 2, "error")
            return
        end
        
        notify("Campfire", "🔥 Teleporting to Campfire...", 1.5, "info")
        char:PivotTo(CAMPFIRE_TELEPORT_CF)
        hrp.AssemblyLinearVelocity = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        
        notify("Campfire", "✅ Arrived at Campfire!", 2, "success")
    end
)


-- ============================================================
-- SECTION -> INSTANT PROMPT TOGGLE (MainTab, Zero-Lag Cached, 30 Studs)
-- ============================================================
GamePlayTab.createToggle(
	"Instant Prompt",
	"Removes hold time (HoldDuration = 0) on ProximityPrompts within 30 studs",
	function(state)
		local Players = game:GetService("Players")
		local ProximityPromptService = game:GetService("ProximityPromptService")

		local RANGE = 30
		local RANGE_SQ = RANGE * RANGE -- Mas mabilis kaysa .Magnitude (walang square root)

		local ctx = _G.__ritmadaInstantPromptState
		if not ctx then
			ctx = {
				active = false,
				conns = {},
				prompts = {}, -- Cache ng mga ProximityPrompt lang
				saved = setmetatable({}, { __mode = "k" }),
			}
			_G.__ritmadaInstantPromptState = ctx
		end

		ctx.active = state == true

		-- Linisin ang lumang connections
		for i = #ctx.conns, 1, -1 do
			pcall(function()
				if typeof(ctx.conns[i]) == "RBXScriptConnection" then
					ctx.conns[i]:Disconnect()
				elseif type(ctx.conns[i]) == "function" then
					ctx.conns[i]()
				end
			end)
			ctx.conns[i] = nil
		end

		local function getRootPos()
			local lp = Players.LocalPlayer
			local char = lp and lp.Character
			local root = char and (char:FindFirstChild("HumanoidRootPart") or char:FindFirstChildWhichIsA("BasePart"))
			return root and root.Position or nil
		end

		local function getPromptPos(prompt)
			local parent = prompt.Parent
			if not parent then return nil end
			if parent:IsA("BasePart") then
				return parent.Position
			elseif parent:IsA("Attachment") then
				return parent.WorldPosition
			elseif parent:IsA("Model") then
				return parent:GetPivot().Position
			end
			return nil
		end

		local function restorePrompt(prompt)
			if prompt and ctx.saved[prompt] ~= nil then
				local orig = ctx.saved[prompt]
				pcall(function()
					if prompt.Parent then
						prompt.HoldDuration = orig
					end
				end)
				ctx.saved[prompt] = nil
			end
		end

		local function applyToPrompt(prompt, rootPos)
			if not (prompt and prompt.Parent) then
				ctx.prompts[prompt] = nil
				return
			end

			local pos = getPromptPos(prompt)
			if not rootPos or not pos then return end

			local offset = pos - rootPos
			local distSq = offset.X * offset.X + offset.Y * offset.Y + offset.Z * offset.Z

			if distSq <= RANGE_SQ then
				if ctx.saved[prompt] == nil then
					ctx.saved[prompt] = prompt.HoldDuration
				end
				if prompt.HoldDuration ~= 0 then
					pcall(function()
						prompt.HoldDuration = 0
					end)
				end
			else
				restorePrompt(prompt)
			end
		end

		if ctx.active then
			table.clear(ctx.prompts)

			-- 1. Isang beses lang mag-scan sa buong workspace
			local rootPos = getRootPos()
			for _, desc in ipairs(workspace:GetDescendants()) do
				if desc:IsA("ProximityPrompt") then
					ctx.prompts[desc] = true
					if rootPos then
						applyToPrompt(desc, rootPos)
					end
				end
			end

			-- 2. I-add sa cache kapag may bagong model/prompt na na-place
			table.insert(ctx.conns, workspace.DescendantAdded:Connect(function(desc)
				if not ctx.active or not desc:IsA("ProximityPrompt") then return end
				ctx.prompts[desc] = true
				task.defer(function()
					if ctx.active then
						applyToPrompt(desc, getRootPos())
					end
				end)
				task.delay(0.25, function()
					if ctx.active then
						applyToPrompt(desc, getRootPos())
					end
				end)
			end))

			-- 3. I-remove sa cache kapag nabura ang prompt (walang memory leak)
			table.insert(ctx.conns, workspace.DescendantRemoving:Connect(function(desc)
				if ctx.prompts[desc] then
					ctx.prompts[desc] = nil
					ctx.saved[desc] = nil
				end
			end))

			-- 4. Instant safety net kapag lumabas ang prompt UI
			table.insert(ctx.conns, ProximityPromptService.PromptShown:Connect(function(prompt)
				if ctx.active then
					ctx.prompts[prompt] = true
					applyToPrompt(prompt, getRootPos())
				end
			end))

			-- 5. Sobrang gaan na loop (cached prompts lang, every 0.5s)
			local running = true
			table.insert(ctx.conns, function()
				running = false
			end)

			task.spawn(function()
				while running and ctx.active do
					local rPos = getRootPos()
					if rPos then
						for prompt in pairs(ctx.prompts) do
							applyToPrompt(prompt, rPos)
						end
					end
					task.wait(0.5)
				end
			end)
		else
			for prompt in pairs(ctx.saved) do
				restorePrompt(prompt)
			end
			table.clear(ctx.prompts)
		end

		notify("Main", "Instant Prompt (30 studs): " .. (ctx.active and "ON" or "OFF"), 2, ctx.active and "success" or "info")
	end
)



local function buyExtraItem(itemName)
    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local purchaseRemote = remoteEvents and remoteEvents:FindFirstChild("RequestPurchaseExtra")
    
    if not purchaseRemote then
        notify("Buy", "❌ RequestPurchaseExtra remote not found", 2, "error")
        return false
    end
    
    local ok = pcall(function()
        purchaseRemote:FireServer(itemName)
    end)
    
    if ok then
        notify("Buy", "🛒 Bought: " .. itemName, 2, "success")
        return true
    else
        notify("Buy", "❌ Failed to buy " .. itemName, 2, "error")
        return false
    end
end


local function buySantaSackItem(itemName)
    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local purchaseRemote = remoteEvents and remoteEvents:FindFirstChild("RequestBuySantaSack")
    
    if not purchaseRemote then
        notify("Buy", "❌ RequestBuySantaSack remote not found", 2, "error")
        return false
    end
    
    local ok = pcall(function()
        purchaseRemote:FireServer(itemName)
    end)
    
    if ok then
        notify("Buy", "🛒 Bought: " .. itemName, 2, "success")
        return true
    else
        notify("Buy", "❌ Failed to buy " .. itemName, 2, "error")
        return false
    end
end

-- ============ BUTTON 1: Buy Bandage ============
ShopToolTab.createCustomButton(
    "Buy Bandage X5 Only",
    "Fires RequestPurchaseExtra('Bandage')",
    function()
        buyExtraItem("Bandage")
    end
)

-- ============ BUTTON 2: Buy Hammer ============
ShopToolTab.createCustomButton(
    "Buy Hammer",
    "Fires RequestPurchaseExtra('Hammer')",
    function()
        buyExtraItem("Hammer")
    end
)

-- ============ BUTTON 3: Buy Sled ============
ShopSackTab.createCustomButton(
    "Buy Sled",
    "Fires RequestBuySantaSack('Sled')",
    function()
        buySantaSackItem("Sled")
    end
)

-- ============ BUTTON 4: Buy Light Bundle ============
ShopSackTab.createCustomButton(
    "Buy Light Bundle",
    "Fires RequestBuySantaSack('Light Bundle')",
    function()
        buySantaSackItem("Light Bundle")
    end
)

-- ============ BUTTON 5: Buy Snowblower ============
ShopSackTab.createCustomButton(
    "Buy Snowblower",
    "Fires RequestBuySantaSack('Snowblower')",
    function()
        buySantaSackItem("Snowblower")
    end
)

-- ============ BUTTON 6: Buy Ice Skates ============
ShopSackTab.createCustomButton(
    "Buy Ice Skates",
    "Fires RequestBuySantaSack('Ice Skates')",
    function()
        buySantaSackItem("Ice Skates")
    end
)


-- 🔥 Candy Cane Auto Collect (Workspace + Range + Visibility)
EventTab.createToggle(
    "Collect Candy Cane",
    "Fires RequestCollectCandyCane when candy in range + visible",
    (function()
        local active = false
        local taskHandle = nil
        local collectCount = 0
        
        -- Config
        local FIRE_INTERVAL = 0.5
        local CANDY_COUNT = 1
        local CANDY_TYPE = "Present"
        local CANDY_RANGE = 50         -- 🔥 Only count candy within 50 studs
        local NOTIFY_CD = 5
        local lastNotifyTime = 0
        
        local function getRemote()
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            return remoteEvents and remoteEvents:FindFirstChild("RequestCollectCandyCane")
        end
        
        local function getPlayerPosition()
            local char = game:GetService("Players").LocalPlayer.Character
            local hrp = char and char:FindFirstChild("HumanoidRootPart")
            return hrp and hrp.Position or nil
        end
        
        -- 🔥 Count candy within range + visible
        local function countCandyInRange()
            local playerPos = getPlayerPosition()
            if not playerPos then return 0, 0 end
            
            local xmas = workspace:FindFirstChild("Christmas")
            local canes = xmas and xmas:FindFirstChild("CandyCanes")
            if not canes then return 0, 0 end
            
            local inRangeCount = 0
            local totalCount = 0
            
            for _, obj in ipairs(canes:GetChildren()) do
                if obj.Name == "Candy Cane" then
                    -- Get candy position
                    local pos = nil
                    if obj:IsA("BasePart") then
                        pos = obj.Position
                    elseif obj:IsA("Model") then
                        local ok, pivot = pcall(function() return obj:GetPivot() end)
                        if ok and pivot then
                            pos = pivot.Position
                        else
                            local part = obj.PrimaryPart or obj:FindFirstChildWhichIsA("BasePart")
                            if part then pos = part.Position end
                        end
                    end
                    
                    if pos then
                        totalCount = totalCount + 1
                        
                        -- Distance check
                        local dist = (playerPos - pos).Magnitude
                        if dist <= CANDY_RANGE then
                            -- 🔥 Visibility check (skip invisible/collected)
                            local isVisible = true
                            if obj:IsA("BasePart") then
                                isVisible = obj.Transparency < 1
                            elseif obj:IsA("Model") then
                                isVisible = false
                                for _, desc in ipairs(obj:GetDescendants()) do
                                    if desc:IsA("BasePart") and desc.Transparency < 1 then
                                        isVisible = true
                                        break
                                    end
                                end
                            end
                            
                            if isVisible then
                                inRangeCount = inRangeCount + 1
                            end
                        end
                    end
                end
            end
            
            return inRangeCount, totalCount
        end
        
        local function startLoop()
            if taskHandle then task.cancel(taskHandle); taskHandle = nil end
            if not active then return end
            
            taskHandle = task.spawn(function()
                while active do
                    local inRange, total = countCandyInRange()
                    
                    if inRange > 0 then
                        local remote = getRemote()
                        if remote then
                            local ok = pcall(function()
                                remote:FireServer(CANDY_COUNT, CANDY_TYPE)
                            end)
                            if ok then
                                collectCount = collectCount + 1
                            end
                        end
                    else
                        -- No candy in range → throttled notify
                        local now = tick()
                        if (now - lastNotifyTime) >= NOTIFY_CD then
                            lastNotifyTime = now
                            if total > 0 then
                                notify("Candy Cane", "⏳ " .. total .. " candy but too far (" .. CANDY_RANGE .. "s range)", 2, "warning")
                            else
                                
                            end
                        end
                    end
                    
                    task.wait(FIRE_INTERVAL)
                end
            end)
        end
        
        return function(state)
            active = state
            if taskHandle then task.cancel(taskHandle); taskHandle = nil end
            
            if not state then
                notify("Candy Cane", "OFF — " .. collectCount .. " fires sent", 2, "info")
                return
            end
            
            local inRange, total = countCandyInRange()
            collectCount = 0
            lastNotifyTime = 0
            
            if inRange > 0 then
                notify("Candy Cane", "🍬 ON — " .. inRange .. "/" .. total .. " candy in range", 2, "success")
            elseif total > 0 then
                notify("Candy Cane", "🍬 ON — " .. total .. " candy but too far (" .. CANDY_RANGE .. "s)", 2, "warning")
            else
                notify("Candy Cane", "🍬 ON — waiting for candy canes...", 2, "info")
            end
            
            startLoop()
        end
    end)()
)


-- ============================================================
-- EVENT TAB → AUTO HELP REINDEER (Shared Runner + 2 Buttons)
-- ============================================================
local function runAutoHelpReindeer(groupName, label, ignoreRescued)
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    -- ============ CONFIG ============
    local TP_HEIGHT    = 4
    local TP_WAIT      = 0.4
    local STEP_WAIT    = 0.35
    local PROMPT_RANGE = 100

    local ORDER_ATTRS = {"LightOrder", "Order", "LightChainOrder", "ChainOrder"}

    local NON_ORDER_ATTRS = {
        UID = true,
        TileSizeX = true, TileSizeZ = true,
        ProgressZone = true,
        ReindeerWalkSpeed = true,
        PlugPromptDistance = true,
        TreePromptDistance = true,
        HeldPlugPromptDistance = true,
        RetractTime = true,
        Rescued = true,
        LightsInOrder = true,
        ReplacesTile = true,
        MapIcon = true,
    }

    -- 🔥 ANcestor walk: check Rescued sa object at lahat ng parents
    local function isRescued(obj)
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    -- ============ REMOTES ============
    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil, nil end
        return re:FindFirstChild("RequestGrabLightPlug"),
               re:FindFirstChild("RequestHangLights"),
               re:FindFirstChild("EquipItemHandle")
    end

    local function getLightBundle()
        local inv = LP:FindFirstChild("Inventory")
        return inv and inv:FindFirstChild("Light Bundle")
    end

    local function findLightPlug()
        if not getnilinstances then return nil end
        for _, obj in ipairs(getnilinstances()) do
            if obj.Name == "LightPlug" then return obj end
        end
        return nil
    end

    local function getModelPosition(model)
        if not model then return nil end
        if model:IsA("Model") then
            local ok, pivot = pcall(function() return model:GetPivot() end)
            if ok and pivot then return pivot.Position end
            local primary = model.PrimaryPart
                or model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChildWhichIsA("BasePart")
            return primary and primary.Position or nil
        elseif model:IsA("BasePart") then
            return model.Position
        end
        return nil
    end

    local function teleportToTree(tree)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp) then return false end
        local pos = getModelPosition(tree)
        if not pos then return false end
        char:PivotTo(CFrame.new(pos + Vector3.new(0, TP_HEIGHT, 0)))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        return true
    end

    local function equipAndGrab()
        local grab, _, equip = getRemotes()
        local bundle = getLightBundle()
        if equip and bundle then
            pcall(function() equip:FireServer("FireAllClients", bundle) end)
            task.wait(0.25)
        end
        local plug = findLightPlug()
        if grab and plug then
            pcall(function() grab:FireServer(plug) end)
            task.wait(0.2)
        end
    end

    local function fireTreePrompts(tree)
        local prompts = {}
        for _, desc in ipairs(tree:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then table.insert(prompts, desc) end
        end
        if #prompts == 0 then return 0 end

        local fired = 0
        for _, prompt in ipairs(prompts) do
            local oldLOS  = prompt.RequiresLineOfSight
            local oldDist = prompt.MaxActivationDistance
            local oldHold = prompt.HoldDuration
            pcall(function()
                prompt.RequiresLineOfSight   = false
                prompt.MaxActivationDistance = PROMPT_RANGE
                prompt.HoldDuration          = 0
            end)
            local ok = pcall(function()
                if typeof(fireproximityprompt) == "function" then
                    fireproximityprompt(prompt)
                else
                    prompt:InputHoldBegin(); task.wait(0.1); prompt:InputHoldEnd()
                end
            end)
            if ok then fired = fired + 1 end
            task.wait(0.15)
            pcall(function()
                if prompt and prompt.Parent then
                    prompt.RequiresLineOfSight   = oldLOS
                    prompt.MaxActivationDistance = oldDist
                    prompt.HoldDuration          = oldHold
                end
            end)
        end
        return fired
    end

    local function directHangFallback(tree, order)
        local _, hang = getRemotes()
        local lcs = ReplicatedStorage:FindFirstChild("LightChainState")
        if not (hang and lcs) then return false end
        local states = lcs:GetChildren()
        if #states == 0 then return false end
        local stateObj = states[order] or states[order + 1] or states[1]
        if not stateObj then return false end
        return pcall(function() hang:FireServer(tree, stateObj, {}) end)
    end

    local function getOrderFromAttributes(child)
        for _, attrName in ipairs(ORDER_ATTRS) do
            local v = child:GetAttribute(attrName)
            if type(v) == "number" then return v end
            if type(v) == "string" and tonumber(v) then return tonumber(v) end
        end
        local ok, attrs = pcall(function() return child:GetAttributes() end)
        if ok and type(attrs) == "table" then
            for name, v in pairs(attrs) do
                if not NON_ORDER_ATTRS[name] then
                    if type(v) == "number" then return v end
                    if type(v) == "string" and tonumber(v) then return tonumber(v) end
                end
            end
        end
        return nil
    end

    -- 🔥 Scan ALL groups na may parehong name (Maze may multiple tiles)
    -- Skip group kung Rescued == true (group-level)
    -- Tile-by-tile: sort groups by UID, tapos sort children by order
    local function getOrderedTrees()
        local list = {}
        local map = workspace:FindFirstChild("Map")
        local landmarks = map and map:FindFirstChild("Landmarks")
        if not landmarks then return list end

        local groups = {}
        for _, g in ipairs(landmarks:GetChildren()) do
            if g.Name == groupName then
                if not (ignoreRescued and isRescued(g)) then
                    table.insert(groups, g)
                end
            end
        end

        table.sort(groups, function(a, b)
            local ua = tonumber(a:GetAttribute("UID")) or 0
            local ub = tonumber(b:GetAttribute("UID")) or 0
            if ua ~= ub then return ua < ub end
            return a.Name < b.Name
        end)

        for _, group in ipairs(groups) do
            local groupTrees = {}
            for _, child in ipairs(group:GetChildren()) do
                if child:IsA("Model") or child:IsA("BasePart") then
                    if not (ignoreRescued and isRescued(child)) then
                        local order = getOrderFromAttributes(child)
                        if order then
                            table.insert(groupTrees, {
                                model = child,
                                order = order,
                                name  = child.Name,
                            })
                        end
                    end
                end
            end
            table.sort(groupTrees, function(a, b)
                if a.order == b.order then return a.name < b.name end
                return a.order < b.order
            end)
            for _, t in ipairs(groupTrees) do
                table.insert(list, t)
            end
        end

        return list
    end

    -- ============ VALIDATION ============
    if not getLightBundle() then
        notify(label, "❌ Light Bundle not in inventory!", 3, "error")
        return
    end
    if _G.__AutoReindeerRunning then
        notify(label, "⚠️ Already running!", 2, "alarm")
        return
    end

    local trees = getOrderedTrees()
    if #trees == 0 then
        notify(label, "✅ All rescued (or no target trees found)!", 3, "info")
        return
    end

    _G.__AutoReindeerRunning = true

    task.spawn(function()
        local totalFired = 0
        local processed  = 0
        local skipped    = 0

        print("═══════════════════════════════════════")
        print("[" .. label .. "] Targets (" .. #trees .. "):")
        for i, t in ipairs(trees) do
            print(string.format("  [%d] Order %d => %s", i, t.order, t.name))
        end
        print("═══════════════════════════════════════")

        notify(label, "🦌 Starting " .. #trees .. " target(s)...", 2, "info")

        local ok, err = pcall(function()
            for i, entry in ipairs(trees) do
                if not _G.__AutoReindeerRunning then break end
                local tree, order = entry.model, entry.order

                -- Runtime re-check (ancestor walk na ngayon)
                if ignoreRescued and isRescued(tree) then
                    skipped = skipped + 1
                    print(string.format("[%s] ⏭ Skipping %s (Order %d) — already Rescued",
                        label, entry.name, order))
                else
                    print(string.format("[%s] (%d/%d) Order %d · %s",
                        label, i, #trees, order, entry.name))

                    equipAndGrab()

                    if not teleportToTree(tree) then
                        print("[" .. label .. "] ⚠️ Failed TP to " .. entry.name)
                    else
                        task.wait(TP_WAIT)
                    end

                    local fired = fireTreePrompts(tree)
                    if fired > 0 then
                        totalFired = totalFired + fired
                        print(string.format("[%s] ✅ %d prompt(s) on %s (Order %d)",
                            label, fired, entry.name, order))
                    else
                        if directHangFallback(tree, order) then
                            totalFired = totalFired + 1
                            print(string.format("[%s] ✅ Direct hang on %s (Order %d)",
                                label, entry.name, order))
                        else
                            print(string.format("[%s] ⚠️ No prompt/fallback on %s (Order %d)",
                                label, entry.name, order))
                        end
                    end

                    processed = processed + 1
                    task.wait(STEP_WAIT)
                end
            end
        end)

        _G.__AutoReindeerRunning = false

        if ok then
            notify(label,
                string.format("✅ Done — %d processed, %d skipped, %d fired",
                    processed, skipped, totalFired),
                3, totalFired > 0 and "success" or "alarm")
        else
            notify(label, "❌ Error: " .. tostring(err), 3, "error")
        end
    end)
end

-- ============ BUTTON 1: Light Chain Test ============
EventTab.createCustomButton(
    "Light Chain (Light Bundle)",
    "TP + fire prompts on Light Chain Test (1→7, skips Rescued group)",
    function()
        runAutoHelpReindeer("Light Chain Test", "Light Chain", true)
    end
)

-- ============ BUTTON 2: Reindeer Hedge Maze ============
EventTab.createCustomButton(
    "Hedge Maze (Light Bundle)",
    "TP + fire prompts on Reindeer Hedge Maze (1→5, skips Rescued tiles)",
    function()
        runAutoHelpReindeer("Reindeer Hedge Maze", "Hedge Maze", true)
    end
)


-- ============================================================
-- EVENT TAB → AUTO REINDEER: ICE LAKE + TANGLED LIGHTS
-- GLOBAL function (0 new main-chunk locals — safe vs local limit)
-- ============================================================
function IOHUB_AutoReindeerLights(groupName, label, orderingMode)
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    local TP_HEIGHT    = 4
    local TP_WAIT      = 0.4
    local STEP_WAIT    = 0.3
    local PROMPT_RANGE = 100

    local function getModelPosition(model)
        if not model then return nil end
        if model:IsA("Model") then
            local ok, pivot = pcall(function() return model:GetPivot() end)
            if ok and pivot then return pivot.Position end
            local primary = model.PrimaryPart
                or model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChildWhichIsA("BasePart")
            return primary and primary.Position or nil
        elseif model:IsA("BasePart") then
            return model.Position
        end
        return nil
    end

    local function isRescued(obj)
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    local function teleportTo(target, heightOffset, waitTime)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp) then return false end
        local pos = getModelPosition(target)
        if not pos then return false end
        char:PivotTo(CFrame.new(pos + Vector3.new(0, heightOffset or TP_HEIGHT, 0)))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil, nil end
        return re:FindFirstChild("RequestGrabLightPlug"),
               re:FindFirstChild("RequestHangLights"),
               re:FindFirstChild("EquipItemHandle")
    end

    local function getLightBundle()
        local inv = LP:FindFirstChild("Inventory")
        return inv and inv:FindFirstChild("Light Bundle")
    end

    local function findLightPlug()
        if not getnilinstances then return nil end
        for _, obj in ipairs(getnilinstances()) do
            if obj.Name == "LightPlug" then return obj end
        end
        return nil
    end

    local function equipAndGrab()
        local grab, _, equip = getRemotes()
        local bundle = getLightBundle()
        if equip and bundle then
            pcall(function() equip:FireServer("FireAllClients", bundle) end)
            task.wait(0.25)
        end
        local plug = findLightPlug()
        if grab and plug then
            pcall(function() grab:FireServer(plug) end)
            task.wait(0.2)
        end
    end

    local function fireTreePrompts(tree)
        local prompts = {}
        for _, desc in ipairs(tree:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then table.insert(prompts, desc) end
        end
        if #prompts == 0 then return 0 end

        local fired = 0
        for _, prompt in ipairs(prompts) do
            local oldLOS  = prompt.RequiresLineOfSight
            local oldDist = prompt.MaxActivationDistance
            local oldHold = prompt.HoldDuration
            pcall(function()
                prompt.RequiresLineOfSight   = false
                prompt.MaxActivationDistance = PROMPT_RANGE
                prompt.HoldDuration          = 0
            end)
            local ok = pcall(function()
                if typeof(fireproximityprompt) == "function" then
                    fireproximityprompt(prompt)
                else
                    prompt:InputHoldBegin(); task.wait(0.1); prompt:InputHoldEnd()
                end
            end)
            if ok then fired = fired + 1 end
            task.wait(0.15)
            pcall(function()
                if prompt and prompt.Parent then
                    prompt.RequiresLineOfSight   = oldLOS
                    prompt.MaxActivationDistance = oldDist
                    prompt.HoldDuration          = oldHold
                end
            end)
        end
        return fired
    end

    local function isChristmasTree(model)
        return model:IsA("Model")
            and string.find(string.lower(model.Name), "christmas", 1, true) ~= nil
    end

    local function splitLitTangled(trees)
        local litTree, tangledTree = nil, nil
        local middle = {}
        for _, tree in ipairs(trees) do
            local lower = string.lower(tree.Name)
            if string.find(lower, "tangled", 1, true) then
                if not tangledTree then tangledTree = tree end
            elseif string.find(lower, "lit", 1, true) then
                if not litTree then litTree = tree end
            else
                table.insert(middle, tree)
            end
        end
        return litTree, tangledTree, middle
    end

    local function orderNearestNeighbor(litTree, middle, tangledTree)
        local ordered = {}
        if litTree then table.insert(ordered, litTree) end

        local current = litTree and getModelPosition(litTree) or nil
        local remaining = {}
        for _, t in ipairs(middle) do table.insert(remaining, t) end

        while #remaining > 0 do
            local nearest, idx, dist = nil, nil, math.huge
            for i, t in ipairs(remaining) do
                local pos = getModelPosition(t)
                if pos and current then
                    local d = (pos - current).Magnitude
                    if d < dist then
                        dist = d
                        nearest = t
                        idx = i
                    end
                end
            end
            if nearest then
                table.insert(ordered, nearest)
                current = getModelPosition(nearest)
                table.remove(remaining, idx)
            else
                for _, t in ipairs(remaining) do table.insert(ordered, t) end
                break
            end
        end

        if tangledTree then table.insert(ordered, tangledTree) end
        return ordered
    end

    local function orderByProjection(litTree, middle, tangledTree)
        if litTree and tangledTree and #middle > 1 then
            local litPos = getModelPosition(litTree)
            local tangledPos = getModelPosition(tangledTree)
            if litPos and tangledPos then
                local dir = tangledPos - litPos
                local mag = dir.Magnitude
                if mag > 0 then
                    local dirUnit = dir / mag
                    local projMap = {}
                    for _, t in ipairs(middle) do
                        local pos = getModelPosition(t)
                        projMap[t] = pos and (pos - litPos):Dot(dirUnit) or 0
                    end
                    table.sort(middle, function(a, b)
                        return projMap[a] < projMap[b]
                    end)
                end
            end
        end

        local ordered = {}
        if litTree then table.insert(ordered, litTree) end
        for _, t in ipairs(middle) do table.insert(ordered, t) end
        if tangledTree then table.insert(ordered, tangledTree) end
        return ordered
    end

    -- ============ MAIN ============
    local runKey = "__AutoReindeer" .. orderingMode .. "Running"
    if _G[runKey] then
        notify(label, "⚠️ Already running!", 2, "alarm")
        return
    end
    if not getLightBundle() then
        notify(label, "❌ Light Bundle not in inventory!", 3, "error")
        return
    end

    local map = workspace:FindFirstChild("Map")
    local landmarks = map and map:FindFirstChild("Landmarks")
    if not landmarks then
        notify(label, "❌ Landmarks not found!", 3, "error")
        return
    end

    local groups = {}
    for _, g in ipairs(landmarks:GetChildren()) do
        if g.Name == groupName and not isRescued(g) then
            table.insert(groups, g)
        end
    end

    if #groups == 0 then
        notify(label, "✅ All rescued (or not found)!", 3, "info")
        return
    end

    _G[runKey] = true

    task.spawn(function()
        local totalFired = 0
        local processed  = 0

        print("═══════════════════════════════════════")
        print("[" .. label .. "] Found " .. #groups .. " non-rescued group(s)")

        local ok, err = pcall(function()
            for gi, group in ipairs(groups) do
                if not _G[runKey] then break end

                local trees = {}
                for _, child in ipairs(group:GetChildren()) do
                    if isChristmasTree(child) then
                        table.insert(trees, child)
                    end
                end

                print("[" .. label .. "] Group " .. gi .. ": " .. #trees .. " tree(s)")

                if #trees > 0 then
                    teleportTo(group, TP_HEIGHT, 0.6)

                    local litTree, tangledTree, middle = splitLitTangled(trees)
                    local ordered
                    if orderingMode == "nearest" then
                        ordered = orderNearestNeighbor(litTree, middle, tangledTree)
                    else
                        ordered = orderByProjection(litTree, middle, tangledTree)
                    end

                    print("[" .. label .. "] Order:")
                    for i, t in ipairs(ordered) do
                        print(string.format("  [%d] %s", i, t.Name))
                    end

                    notify(label, "🦌 Starting " .. #ordered .. " tree(s)...", 2, "info")

                    for i, tree in ipairs(ordered) do
                        if not _G[runKey] then break end

                        if isRescued(tree) then
                            print(string.format("[%s] ⏭ Skip rescued: %s", label, tree.Name))
                        else
                            equipAndGrab()
                            teleportTo(tree, TP_HEIGHT, TP_WAIT)
                            local fired = fireTreePrompts(tree)
                            if fired > 0 then
                                totalFired = totalFired + fired
                                print(string.format("[%s] ✅ %d prompt(s) on %s", label, fired, tree.Name))
                            else
                                print(string.format("[%s] ⚠️ No prompt fired on %s", label, tree.Name))
                            end
                            processed = processed + 1
                            task.wait(STEP_WAIT)
                        end
                    end
                end
            end
        end)

        _G[runKey] = false

        if ok then
            notify(label,
                string.format("✅ Done — %d processed, %d fired", processed, totalFired),
                3, totalFired > 0 and "success" or "alarm")
        else
            notify(label, "❌ Error: " .. tostring(err), 3, "error")
        end
    end)
end

-- ============ BUTTONS ============
EventTab.createCustomButton(
    "Ice Lake (Light Bundle)",
    "TP + fire prompts on Reindeer Ice Lake (lit→tangled, nearest-neighbor)",
    function()
        IOHUB_AutoReindeerLights("Reindeer Ice Lake", "Ice Lake", "nearest")
    end
)

EventTab.createCustomButton(
    "Tangled Lights (Light Bundle)",
    "TP + fire prompts on Reindeer Tangled Lights (lit→tangled, projection order)",
    function()
        IOHUB_AutoReindeerLights("Reindeer Tangled Lights", "Tangled Lights", "projection")
    end
) 



-- ============================================================
-- EVENT TAB → AUTO RESCUE INJURED REINDEER (Multi-tile + TP-load)
-- Sled → Injured Reindeer prompt → Campfire
-- ============================================================
function IOHUB_AutoRescueInjuredReindeer()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    local CAMPFIRE_CF     = CFrame.new(-0.095, 10.760, 0.167)
    local ZONE_NAME       = "Injured Reindeer Landing Zone"
    local TP_HEIGHT       = 4
    local OFFSET_HORIZ    = 5
    local SLED_WAIT       = 0.45
    local LOAD_WAIT       = 0.85   -- 🔥 hintay pagkatapos mag-TP sa tile para mag-stream/load
    local REINDEER_WAIT   = 0.9
    local PROMPT_RETRIES  = 3
    local RETRY_WAIT      = 0.5
    local CAMPFIRE_WAIT   = 0.5
    local PROMPT_RANGE    = 100
    local NIL_RANGE       = 200

    -- ============ RESCUED CHECK (tile + children attributes) ============
    local function isAttrRescued(obj)
        if not obj then return false end
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    local function isZoneRescued(zone)
        if not zone then return false end
        if isAttrRescued(zone) then return true end

        local func = zone:FindFirstChild("Functional")
        if func then
            if func:GetAttribute("Rescued") == true then return true end
            local reindeer = func:FindFirstChild("Injured Reindeer")
            if reindeer and reindeer:GetAttribute("Rescued") == true then return true end
        end
        return false
    end

    -- ============ POSITION / TP ============
    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    local function tpFacing(targetObj, waitTime, horizOffset, height)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and targetObj) then return false end
        local pos = getPos(targetObj)
        if not pos then return false end
        local offX = horizOffset or OFFSET_HORIZ
        local h    = height or TP_HEIGHT
        local standPos = pos + Vector3.new(offX, h, offX)
        local lookAt   = Vector3.new(pos.X, standPos.Y, pos.Z)
        char:PivotTo(CFrame.lookAt(standPos, lookAt))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function tpToCF(cf, waitTime)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp) then return false end
        char:PivotTo(cf)
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function getEnterSledRemote()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        return re and re:FindFirstChild("RequestEnterSled")
    end

    -- ============ PROMPT HELPERS (ObjectValue aware) ============
    local function resolvePrompt(interaction)
        if not interaction then return nil end
        if interaction:IsA("ObjectValue") then
            local v = interaction.Value
            if v and v:IsA("ProximityPrompt") then return v end
            return nil
        end
        if interaction:IsA("ProximityPrompt") then return interaction end
        return nil
    end

    local function firePromptObj(prompt)
        if not prompt or not prompt:IsA("ProximityPrompt") then return false end
        local oldLOS  = prompt.RequiresLineOfSight
        local oldDist = prompt.MaxActivationDistance
        local oldHold = prompt.HoldDuration
        local oldEn   = prompt.Enabled
        pcall(function()
            prompt.Enabled               = true
            prompt.RequiresLineOfSight   = false
            prompt.MaxActivationDistance = PROMPT_RANGE
            prompt.HoldDuration          = 0
        end)
        local ok = pcall(function()
            if typeof(fireproximityprompt) == "function" then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin(); task.wait(0.1); prompt:InputHoldEnd()
            end
        end)
        task.wait(0.15)
        pcall(function()
            if prompt and prompt.Parent then
                prompt.RequiresLineOfSight   = oldLOS
                prompt.MaxActivationDistance = oldDist
                prompt.HoldDuration          = oldHold
                prompt.Enabled               = oldEn
            end
        end)
        return ok
    end

    local function firePromptsIn(obj)
        if not obj then return 0 end
        local fired = 0
        for _, desc in ipairs(obj:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then
                if firePromptObj(desc) then fired = fired + 1 end
            end
        end
        return fired
    end

    -- Hanapin Injured Reindeer (workspace o nil instances na malapit sa zone)
    local function findInjuredReindeer(zone)
        local func = zone:FindFirstChild("Functional")
        if func then
            local r = func:FindFirstChild("Injured Reindeer")
            if r then return r, func end
        end

        -- Fallback sa nil instances kung nasa transition/nil
        if getnilinstances then
            local ok, nilList = pcall(getnilinstances)
            if ok and nilList then
                local zPos = getPos(zone)
                local best, bestDist = nil, math.huge
                for _, obj in ipairs(nilList) do
                    if obj.Name == "Injured Reindeer" then
                        local p = getPos(obj)
                        local d = (p and zPos) and (p - zPos).Magnitude or 0
                        if d < bestDist then
                            bestDist = d
                            best = obj
                        end
                    end
                end
                if best and bestDist <= NIL_RANGE then
                    return best, func
                end
            end
        end
        return nil, func
    end

    -- ============ VALIDATION ============
    if _G.__AutoRescueInjuredReindeerRunning then
        notify("Injured Reindeer", "⚠️ Already running!", 2, "alarm")
        return
    end

    local structures = workspace:FindFirstChild("Structures")
    local sled = structures and structures:FindFirstChild("Sled")
    if not sled then
        notify("Injured Reindeer", "❌ Sled not found!", 3, "error")
        return
    end

    local map = workspace:FindFirstChild("Map")
    local landmarks = map and map:FindFirstChild("Landmarks")
    if not landmarks then
        notify("Injured Reindeer", "❌ Landmarks not found!", 3, "error")
        return
    end

    -- 🔥 Scan LAHAT ng tiles, sort by UID
    local targets = {}
    for _, child in ipairs(landmarks:GetChildren()) do
        if child.Name == ZONE_NAME then
            if not isZoneRescued(child) then
                table.insert(targets, {
                    zone = child,
                    uid  = tonumber(child:GetAttribute("UID")) or 0,
                })
            end
        end
    end

    if #targets == 0 then
        notify("Injured Reindeer", "✅ All Injured Reindeer already rescued!", 3, "info")
        return
    end
    table.sort(targets, function(a, b) return a.uid < b.uid end)

    _G.__AutoRescueInjuredReindeerRunning = true

    task.spawn(function()
        local enterSledRemote = getEnterSledRemote()
        local totalRescued, totalTried = 0, 0

        print("═══════════════════════════════════════")
        print("[Injured Reindeer] Non-rescued targets (" .. #targets .. "):")
        for i, t in ipairs(targets) do
            print(string.format("  [%d] UID=%d => %s", i, t.uid, t.zone:GetFullName()))
        end
        print("═══════════════════════════════════════")

        notify("Injured Reindeer", "🦌 Rescuing " .. #targets .. " reindeer...", 2, "info")

        local ok, err = pcall(function()
            for i, entry in ipairs(targets) do
                if not _G.__AutoRescueInjuredReindeerRunning then break end
                local zone = entry.zone

                if not zone.Parent or isZoneRescued(zone) then
                    print(string.format("[Injured Reindeer] ⏭ Skip UID=%d (rescued/gone)", entry.uid))
                else
                    totalTried = totalTried + 1
                    print(string.format("[Injured Reindeer] (%d/%d) UID=%d — Step 1: Sled", i, #targets, entry.uid))

                    -- ============ STEP 1: SLED ============
                    tpFacing(sled, SLED_WAIT, 4, 4)
                    local fired1 = firePromptsIn(sled)
                    if fired1 == 0 and enterSledRemote then
                        pcall(function() enterSledRemote:FireServer(sled) end)
                        print("[Injured Reindeer] Fired RequestEnterSled (fallback)")
                    end
                    task.wait(0.3)

                    -- ============ STEP 2: TP TO ZONE (load) ============
                    if isZoneRescued(zone) then
                        print(string.format("[Injured Reindeer] ⏭ UID=%d rescued na after sled", entry.uid))
                    else
                        print(string.format("[Injured Reindeer] UID=%d — Step 2: TP to Zone to load", entry.uid))
                        tpFacing(zone, LOAD_WAIT, 6, TP_HEIGHT)

                        if isZoneRescued(zone) then
                            print(string.format("[Injured Reindeer] ⏭ UID=%d rescued after TP", entry.uid))
                        else
                            -- Re-scan pagkatapos mag-load
                            local reindeer, func = findInjuredReindeer(zone)
                            if not reindeer then
                                print(string.format("[Injured Reindeer] ⚠️ UID=%d: Injured Reindeer still not loaded, waiting...", entry.uid))
                                task.wait(0.8)
                                reindeer, func = findInjuredReindeer(zone)
                            end

                            if reindeer and not isZoneRescued(zone) then
                                -- Resolve prompt path
                                local hrp = reindeer:FindFirstChild("HumanoidRootPart")
                                local att = hrp and hrp:FindFirstChild("ProximityAttachment")
                                local inter = att and att:FindFirstChild("ProximityInteraction")
                                local prompt = resolvePrompt(inter)

                                if not prompt then
                                    for _, d in ipairs(reindeer:GetDescendants()) do
                                        if d:IsA("ProximityPrompt") then prompt = d; break end
                                    end
                                end

                                -- TP near reindeer (offset so not stuck)
                                local tpTarget = hrp or reindeer
                                tpFacing(tpTarget, REINDEER_WAIT, OFFSET_HORIZ, TP_HEIGHT)

                                local firedAny = false
                                for attempt = 1, PROMPT_RETRIES do
                                    if not _G.__AutoRescueInjuredReindeerRunning or isZoneRescued(zone) then break end

                                    if prompt then
                                        print(string.format("[Injured Reindeer] UID=%d prompt attempt %d/%d", entry.uid, attempt, PROMPT_RETRIES))
                                        if firePromptObj(prompt) then firedAny = true end
                                    end
                                    local others = firePromptsIn(reindeer)
                                    if others > 0 then firedAny = true end

                                    task.wait(RETRY_WAIT)
                                    if isZoneRescued(zone) then
                                        print(string.format("[Injured Reindeer] ✅ UID=%d rescued!", entry.uid))
                                        break
                                    end
                                end

                                if isZoneRescued(zone) then
                                    totalRescued = totalRescued + 1
                                else
                                    print(string.format("[Injured Reindeer] ⚠️ UID=%d not rescued after %d retries", entry.uid, PROMPT_RETRIES))
                                end
                            else
                                if not reindeer then
                                    print(string.format("[Injured Reindeer] ⚠️ UID=%d: Injured Reindeer not found even after TP", entry.uid))
                                else
                                    print(string.format("[Injured Reindeer] ⏭ UID=%d rescued/missing", entry.uid))
                                end
                            end
                        end

                        -- ============ STEP 3: CAMPFIRE ============
                        print(string.format("[Injured Reindeer] UID=%d — Step 3: TP to Campfire", entry.uid))
                        tpToCF(CAMPFIRE_CF, CAMPFIRE_WAIT)
                    end
                end
            end
        end)

        _G.__AutoRescueInjuredReindeerRunning = false

        if ok then
            notify("Injured Reindeer",
                string.format("✅ Done — %d tried, %d rescued", totalTried, totalRescued),
                3, totalRescued > 0 and "success" or "alarm")
            print("[Injured Reindeer] ✅ Finished:", totalTried, "tried,", totalRescued, "rescued")
        else
            notify("Injured Reindeer", "❌ Error: " .. tostring(err), 3, "error")
            warn("[Injured Reindeer] Error:", err)
        end
    end)
end

-- ============ BUTTON ============
EventTab.createCustomButton(
    "Injured Reindeer (Sled)",
    "Multi-tile scan · Sled → TP load → Injured Reindeer prompt → Campfire",
    function()
        IOHUB_AutoRescueInjuredReindeer()
    end
)

-- ============================================================
-- EVENT TAB → GIVE FOOD TO REINDEER (Remote-First + Nil Aware + TP Offset)
-- Sled → Functional[5] LoadFood → Chubby Reindeer GiveFood → Campfire/Safe
-- ============================================================
function IOHUB_AutoGiveReindeerFood()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    local TP_HEIGHT      = 4
    local OFFSET_STUDS   = 6      -- 🔥 palayo sa body para hindi ma-stuck
    local SLED_WAIT      = 0.45
    local FOOD_WAIT      = 0.8
    local CHUBBY_WAIT    = 0.8
    local STEP_WAIT      = 0.35
    local PROMPT_RANGE   = 100
    local CHUBBY_SHELTER = "Chubby Reindeer Shelter"
    local FOOD_SHELTER   = "Reindeer Food Shelter"

    -- ============ RESCUED CHECK ============
    local function isRescued(obj)
        if not obj then return false end
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    -- ============ POSITION / TP WITH OFFSET ============
    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    -- TP na may horizontal+vertical offset para hindi ma-stuck sa loob ng model
    local function tpNear(obj, waitTime, offsetVec)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and obj) then return false end
        local pos = getPos(obj)
        if not pos then return false end

        local off = offsetVec or Vector3.new(OFFSET_STUDS, TP_HEIGHT, OFFSET_STUDS)
        local targetPos = pos + off

        -- Face the target object
        local lookCF = CFrame.lookAt(targetPos, Vector3.new(pos.X, targetPos.Y, pos.Z))
        char:PivotTo(lookCF)
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero

        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    -- ============ REMOTES ============
    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil, nil end
        return re:FindFirstChild("RequestEnterSled"),
               re:FindFirstChild("LoadFoodCrateOnSled"),
               re:FindFirstChild("GiveFoodToChubbyReindeer")
    end

    -- ============ PROMPT HELPERS (ObjectValue aware) ============
    local function resolvePrompt(interaction)
        if not interaction then return nil end
        if interaction:IsA("ObjectValue") then
            local v = interaction.Value
            if v and v:IsA("ProximityPrompt") then return v end
            return nil
        end
        if interaction:IsA("ProximityPrompt") then return interaction end
        return nil
    end

    local function firePromptObj(prompt)
        if not prompt or not prompt:IsA("ProximityPrompt") then return false end
        local oldLOS  = prompt.RequiresLineOfSight
        local oldDist = prompt.MaxActivationDistance
        local oldHold = prompt.HoldDuration
        local oldEn   = prompt.Enabled
        pcall(function()
            prompt.Enabled               = true
            prompt.RequiresLineOfSight   = false
            prompt.MaxActivationDistance = PROMPT_RANGE
            prompt.HoldDuration          = 0
        end)
        local ok = pcall(function()
            if typeof(fireproximityprompt) == "function" then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin(); task.wait(0.1); prompt:InputHoldEnd()
            end
        end)
        task.wait(0.12)
        pcall(function()
            if prompt and prompt.Parent then
                prompt.RequiresLineOfSight   = oldLOS
                prompt.MaxActivationDistance = oldDist
                prompt.HoldDuration          = oldHold
                prompt.Enabled               = oldEn
            end
        end)
        return ok
    end

    local function firePromptsIn(obj)
        if not obj then return 0 end
        local fired = 0
        for _, desc in ipairs(obj:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then
                if firePromptObj(desc) then fired = fired + 1 end
            end
        end
        return fired
    end

    -- ============ FINDERS ============
    local function getLandmarks()
        local map = workspace:FindFirstChild("Map")
        return map and map:FindFirstChild("Landmarks")
    end

    local function findFoodFunctional()
        local landmarks = getLandmarks()
        if not landmarks then return nil end
        for _, child in ipairs(landmarks:GetChildren()) do
            if child.Name == FOOD_SHELTER then
                local func = child:FindFirstChild("Functional")
                if func then
                    return { shelter = child, functional = func }
                end
            end
        end
        return nil
    end

    -- Hanapin ang Chubby Reindeer sa workspace O sa nil instances
    local function findChubbyReindeer()
        local landmarks = getLandmarks()
        if not landmarks then return nil, false end

        local foundRescued = false
        local activeShelter = nil

        for _, child in ipairs(landmarks:GetChildren()) do
            if child.Name == CHUBBY_SHELTER then
                if isRescued(child) then
                    foundRescued = true
                else
                    local func = child:FindFirstChild("Functional")
                    local chubby = func and func:FindFirstChild("Chubby Reindeer")
                    if chubby and not isRescued(chubby) then
                        return { shelter = child, functional = func, model = chubby, isNil = false }, false
                    else
                        -- may shelter na hindi rescued pero wala pang chubby sa workspace -> baka nasa nil
                        activeShelter = child
                    end
                end
            end
        end

        -- Fallback: hanapin sa getnilinstances() yung "Chubby Reindeer"
        if getnilinstances then
            local ok, nilList = pcall(getnilinstances)
            if ok and nilList then
                local best, bestDist = nil, math.huge
                local refPos = activeShelter and getPos(activeShelter) or LP.Character and LP.Character:FindFirstChild("HumanoidRootPart") and LP.Character.HumanoidRootPart.Position
                for _, obj in ipairs(nilList) do
                    if obj.Name == "Chubby Reindeer" then
                        local p = getPos(obj)
                        local dist = (p and refPos) and (p - refPos).Magnitude or 0
                        if dist < bestDist then
                            bestDist = dist
                            best = obj
                        end
                    end
                end
                if best then
                    return {
                        shelter = activeShelter,
                        functional = activeShelter and activeShelter:FindFirstChild("Functional"),
                        model = best,
                        isNil = true,
                    }, false
                end
            end
        end

        return nil, foundRescued
    end

    -- ============ VALIDATION ============
    if _G.__AutoGiveReindeerFoodRunning then
        notify("Reindeer Food", "⚠️ Already running!", 2, "alarm")
        return
    end

    local structures = workspace:FindFirstChild("Structures")
    local sled = structures and structures:FindFirstChild("Sled")
    if not sled then
        notify("Reindeer Food", "❌ Sled not found!", 3, "error")
        return
    end

    local chubbyInfo, chubbyRescuedFlag = findChubbyReindeer()
    if not chubbyInfo then
        if chubbyRescuedFlag then
            notify("Reindeer Food", "✅ Chubby Reindeer already rescued — skipping!", 3, "info")
        else
            notify("Reindeer Food", "❌ Chubby Reindeer / Shelter not found!", 3, "error")
        end
        return
    end

    local foodInfo = findFoodFunctional()
    if not foodInfo then
        notify("Reindeer Food", "❌ Reindeer Food Shelter not found!", 3, "error")
        return
    end

    -- 🔥 EXACT target: Functional:GetChildren()[5] (proven working sa Cobalt)
    local foodChildren = foodInfo.functional:GetChildren()
    local foodTarget = foodChildren[5]
    if not foodTarget then
        foodTarget = foodInfo.functional:FindFirstChild("Reindeer Food")
        if not foodTarget then
            for _, c in ipairs(foodChildren) do
                if string.find(string.lower(c.Name), "reindeer food", 1, true) then
                    foodTarget = c; break
                end
            end
        end
    end
    if not foodTarget then
        notify("Reindeer Food", "❌ Food crate target not found (Functional[5])!", 3, "error")
        return
    end

    print("[Reindeer Food] Food target (Functional[5]):", foodTarget.Name, foodTarget:GetFullName())
    print("[Reindeer Food] Chubby target:", chubbyInfo.model.Name, "isNil:", tostring(chubbyInfo.isNil))

    _G.__AutoGiveReindeerFoodRunning = true

    task.spawn(function()
        local enterSledRemote, loadFoodRemote, giveChubbyRemote = getRemotes()
        local aborted = false

        local ok, err = pcall(function()
            -- ============ STEP 1: SLED ============
            if chubbyInfo.shelter and isRescued(chubbyInfo.shelter) then aborted = true; return end

            print("[Reindeer Food] Step 1: TP to Sled")
            notify("Reindeer Food", "🛷 Step 1: Entering Sled...", 2, "info")
            tpNear(sled, SLED_WAIT, Vector3.new(0, 4, 5))

            local fired1 = firePromptsIn(sled)
            if fired1 == 0 and enterSledRemote then
                pcall(function() enterSledRemote:FireServer(sled) end)
                print("[Reindeer Food] Fired RequestEnterSled (fallback)")
            end
            task.wait(STEP_WAIT)

            -- ============ STEP 2: LOAD FOOD CRATE ============
            if chubbyInfo.shelter and isRescued(chubbyInfo.shelter) then aborted = true; return end

            print("[Reindeer Food] Step 2: TP near Food + LoadFoodCrateOnSled")
            notify("Reindeer Food", "📦 Step 2: Loading food crate...", 2, "info")
            tpNear(foodTarget, FOOD_WAIT, Vector3.new(4, 2, 4))

            -- 🔥 Primary: Direct remote fire (proven working sa Cobalt)
            if loadFoodRemote then
                local okLoad = pcall(function()
                    loadFoodRemote:FireServer(foodTarget, sled)
                end)
                print("[Reindeer Food] Fired LoadFoodCrateOnSled directly:", okLoad)
            end

            -- Secondary: prompts inside food (kung meron)
            local promptFired = firePromptsIn(foodTarget)
            if promptFired == 0 then
                local main = foodTarget:FindFirstChild("Main")
                if main then
                    local att = main:FindFirstChild("ProximityAttachment")
                    local inter = att and att:FindFirstChild("ProximityInteraction")
                    local prompt = resolvePrompt(inter)
                    if prompt then firePromptObj(prompt) end
                end
            end
            task.wait(STEP_WAIT)

            -- ============ STEP 3: GIVE FOOD TO CHUBBY ============
            if chubbyInfo.shelter and isRescued(chubbyInfo.shelter) then aborted = true; return end

            print("[Reindeer Food] Step 3: TP near Chubby Reindeer (offset) + GiveFood")
            notify("Reindeer Food", "🦌 Step 3: Giving food to Chubby Reindeer...", 2, "info")

            -- TP with big offset para hindi ma-stuck sa body
            local chubbyTpTarget = chubbyInfo.model:FindFirstChild("HumanoidRootPart") or chubbyInfo.model
            if not getPos(chubbyTpTarget) and chubbyInfo.shelter then
                chubbyTpTarget = chubbyInfo.shelter
            end
            tpNear(chubbyTpTarget, CHUBBY_WAIT, Vector3.new(OFFSET_STUDS, 3, OFFSET_STUDS))

            -- 🔥 Primary: Direct remote fire gamit ang model (workspace o nil instance)
            if giveChubbyRemote then
                local okGive = pcall(function()
                    giveChubbyRemote:FireServer(chubbyInfo.model, sled)
                end)
                print("[Reindeer Food] Fired GiveFoodToChubbyReindeer directly:", okGive)
            end

            -- Secondary: prompts inside chubby (kung meron)
            local promptFired2 = firePromptsIn(chubbyInfo.model)
            if promptFired2 == 0 then
                local hrp = chubbyInfo.model:FindFirstChild("HumanoidRootPart")
                local att = hrp and hrp:FindFirstChild("ProximityAttachment")
                local inter = att and att:FindFirstChild("ProximityInteraction")
                local prompt = resolvePrompt(inter)
                if prompt then firePromptObj(prompt) end
            end
            task.wait(STEP_WAIT)
        end)

        _G.__AutoGiveReindeerFoodRunning = false

        if aborted then
            notify("Reindeer Food", "⏭ Aborted — Chubby rescued na mid-run", 3, "info")
        elseif ok then
            notify("Reindeer Food", "✅ Done — food delivered to Chubby!", 3, "success")
            print("[Reindeer Food] ✅ Sequence completed.")
        else
            notify("Reindeer Food", "❌ Error: " .. tostring(err), 3, "error")
            warn("[Reindeer Food] Error:", err)
        end
    end)
end

-- ============ BUTTON ============
EventTab.createCustomButton(
    "Feed Reindeer (Sled)",
    "Sled → Functional[5] LoadFood → Chubby (offset TP + nil-aware) → GiveFood",
    function()
        IOHUB_AutoGiveReindeerFood()
    end
)


-- ============================================================
-- EVENT TAB → AUTO RESCUE REINDEER IN LAVA MOAT (Fast)
-- ============================================================
function IOHUB_AutoRescueLavaMoat()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    local TARGET_NAME     = "Reindeer Lava Moat"
    local TP_HEIGHT       = 4
    local TP_WAIT         = 0.45
    local SHOTS_PER_ROUND = 60      -- 🔥 2× (dating 30)
    local SHOT_WAIT       = 0.035   -- 🔥 3.4× faster (dating 0.12)
    local VACUUM_WAIT     = 0.025   -- 🔥 4.8× faster (dating 0.12)
    local VACUUM_PASSES   = 5       -- 🔥 fire twice per pile
    local VACUUM_SYNC_WAIT = 0.30   -- 🔥 2.7× faster (dating 0.8)
    local ROUND_WAIT      = 0.12    -- 🔥 3.3× faster (dating 0.4)
    local MAX_ROUNDS      = 30
    local NIL_RANGE       = 300

    local function isRescued(obj)
        if not obj then return false end
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    local function tileIsRescued(tile, functional, reindeer)
        return isRescued(tile) or isRescued(functional) or isRescued(reindeer)
    end

    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    local function tpTo(obj, waitTime, height)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and obj) then return false end
        local pos = getPos(obj)
        if not pos then return false end
        local h = height or TP_HEIGHT
        char:PivotTo(CFrame.new(pos + Vector3.new(0, h, 0)))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil end
        return re:FindFirstChild("RequestShootSnowTarget"),
               re:FindFirstChild("RequestVacuumSnow")
    end

    local function getSnowblower()
        local inv  = LP:FindFirstChild("Inventory")
        local bp   = LP:FindFirstChild("Backpack")
        local char = LP.Character
        return (inv and inv:FindFirstChild("Snowblower"))
            or (bp and bp:FindFirstChild("Snowblower"))
            or (char and char:FindFirstChild("Snowblower"))
    end

    local function getReindeerTarget(tile)
        local functional = tile:FindFirstChild("Functional")
        local reindeer = functional and (functional:FindFirstChild("Reindeer")
            or functional:FindFirstChildWhichIsA("Model")
            or functional:FindFirstChildWhichIsA("BasePart"))
        return reindeer or functional or tile, functional, reindeer
    end

    local function findLavaSurface(tile)
        local lava = tile:FindFirstChild("Lava")
        if not lava then
            for _, d in ipairs(tile:GetDescendants()) do
                if d.Name == "Lava" then lava = d; break end
            end
        end
        if not lava then return nil end
        local surf = lava:FindFirstChild("Surface")
        if surf and surf:IsA("BasePart") then return surf end
        for _, d in ipairs(lava:GetDescendants()) do
            if d:IsA("BasePart") then return d end
        end
        return nil
    end

    local function collectNearbySnowPiles(tile, originPos)
        local piles = {}
        local seen  = {}
        local function addPile(obj)
            if obj and not seen[obj] and obj.Parent ~= nil then
                seen[obj] = true
                table.insert(piles, obj)
            end
        end

        local snowFolder = tile:FindFirstChild("SnowPiles")
        if snowFolder then
            for _, child in ipairs(snowFolder:GetChildren()) do addPile(child) end
        end
        for _, desc in ipairs(tile:GetDescendants()) do
            if desc.Name == "SnowPile" then addPile(desc) end
        end
        local map = workspace:FindFirstChild("Map")
        if map then
            for _, d in ipairs(map:GetChildren()) do
                if d.Name == "SnowPiles" then
                    for _, c in ipairs(d:GetChildren()) do
                        local p = getPos(c)
                        if p and originPos and (p - originPos).Magnitude <= NIL_RANGE then
                            addPile(c)
                        end
                    end
                end
            end
        end
        if getnilinstances then
            local ok, nilList = pcall(getnilinstances)
            if ok and nilList then
                for _, obj in ipairs(nilList) do
                    if (obj.Name == "SnowPile" or obj.Name == "SnowPiles") and not seen[obj] then
                        local p = getPos(obj)
                        if not p or not originPos or (p - originPos).Magnitude <= NIL_RANGE then
                            seen[obj] = true
                            table.insert(piles, obj)
                        end
                    end
                end
            end
        end

        return piles
    end

    if _G.__AutoLavaMoatRunning then
        notify("Lava Moat", "⚠️ Already running!", 2, "alarm")
        return
    end

    local shootRemote, vacuumRemote = getRemotes()
    if not shootRemote then
        notify("Lava Moat", "❌ RequestShootSnowTarget not found!", 3, "error")
        return
    end

    local map = workspace:FindFirstChild("Map")
    local landmarks = map and map:FindFirstChild("Landmarks")
    if not landmarks then
        notify("Lava Moat", "❌ Landmarks not found!", 3, "error")
        return
    end

    local targets = {}
    for _, child in ipairs(landmarks:GetChildren()) do
        if child.Name == TARGET_NAME and not isRescued(child) then
            table.insert(targets, { tile = child, uid = tonumber(child:GetAttribute("UID")) or 0 })
        end
    end

    if #targets == 0 then
        notify("Lava Moat", "✅ All rescued (or no target found)!", 3, "info")
        return
    end
    table.sort(targets, function(a, b) return a.uid < b.uid end)

    _G.__AutoLavaMoatRunning = true

    task.spawn(function()
        local totalShots, totalVacuums, totalRescued = 0, 0, 0
        notify("Lava Moat", "🌋 Rescuing " .. #targets .. " Lava Moat(s) [FAST]...", 2, "info")

        local ok, err = pcall(function()
            for i, entry in ipairs(targets) do
                if not _G.__AutoLavaMoatRunning then break end
                local tile = entry.tile
                local reindeerTarget, functional, reindeer = getReindeerTarget(tile)

                if not tile.Parent or tileIsRescued(tile, functional, reindeer) then
                    print(string.format("[Lava Moat] ⏭ Skip UID=%d (rescued)", entry.uid))
                else
                    print(string.format("[Lava Moat] (%d/%d) UID=%d — TP", i, #targets, entry.uid))
                    tpTo(reindeerTarget, TP_WAIT, TP_HEIGHT)
                    local originPos = getPos(reindeerTarget) or getPos(tile)
                    local rescuedThisTile = false

                    for round = 1, MAX_ROUNDS do
                        if not _G.__AutoLavaMoatRunning or not tile.Parent then break end
                        if tileIsRescued(tile, functional, reindeer) then
                            rescuedThisTile = true; break
                        end

                        local surface = findLavaSurface(tile)
                        if surface then
                            local surfacePos = surface.Position
                            local snowblower = getSnowblower()
                            print(string.format("[Lava Moat] Round %d/%d — %d shots (%.3fs gap)",
                                round, MAX_ROUNDS, SHOTS_PER_ROUND, SHOT_WAIT))

                            for shot = 1, SHOTS_PER_ROUND do
                                if not _G.__AutoLavaMoatRunning or tileIsRescued(tile, functional, reindeer) then break end
                                local sb = getSnowblower() or snowblower
                                pcall(function()
                                    shootRemote:FireServer(surface, surfacePos, sb)
                                end)
                                totalShots = totalShots + 1
                                task.wait(SHOT_WAIT)
                            end
                        else
                            task.wait(0.3)
                        end

                        task.wait(ROUND_WAIT)

                        if tileIsRescued(tile, functional, reindeer) then
                            rescuedThisTile = true
                            print(string.format("[Lava Moat] ✅ UID=%d rescued after round %d!", entry.uid, round))
                            break
                        end

                        -- 🔥 FAST VACUUM BURST
                        if vacuumRemote then
                            local piles = collectNearbySnowPiles(tile, originPos)
                            if #piles > 0 then
                                local sb = getSnowblower()
                                print(string.format("[Lava Moat] ♻️ Vacuuming %d pile(s) × %d passes", #piles, VACUUM_PASSES))
                                for _ = 1, VACUUM_PASSES do
                                    for _, pile in ipairs(piles) do
                                        if not _G.__AutoLavaMoatRunning then break end
                                        local pPos = getPos(pile)
                                        if pPos and originPos and (pPos - originPos).Magnitude > 30 then
                                            tpTo(pile, 0.08, 3)
                                        end
                                        pcall(function() vacuumRemote:FireServer(pile, sb) end)
                                        totalVacuums = totalVacuums + 1
                                        task.wait(VACUUM_WAIT)
                                    end
                                end
                                task.wait(VACUUM_SYNC_WAIT)
                                tpTo(reindeerTarget, 0.15, TP_HEIGHT)
                            else
                                task.wait(0.3)
                            end
                        end
                    end

                    if rescuedThisTile then totalRescued = totalRescued + 1 end
                end
            end
        end)

        _G.__AutoLavaMoatRunning = false
        if ok then
            notify("Lava Moat", string.format("✅ Done — %d rescued, %d shots, %d vacuums", totalRescued, totalShots, totalVacuums), 3, totalRescued > 0 and "success" or "alarm")
        else
            notify("Lava Moat", "❌ Error: " .. tostring(err), 3, "error")
            warn("[Lava Moat] Error:", err)
        end
    end)
end

EventTab.createCustomButton(
    "Stuck in Lava (Snowblower)",
    "TP Functional.Reindeer · 60x Shoot (fast) · Vacuum burst · until rescued",
    function() IOHUB_AutoRescueLavaMoat() end
)


-- ============================================================
-- EVENT TAB → AUTO RESCUE REINDEER STUCK IN SNOW (Ultra Fast)
-- Weak-table cache · Parallel vacuum · F9 prints + notify
-- ============================================================
function IOHUB_AutoRescueStuckInSnow()
    local Players           = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP                = Players.LocalPlayer

    -- ============ CONFIG ============
    local TARGET_NAME     = "Reindeer Stuck In Snow"
    local TP_HEIGHT       = 5
    local TP_WAIT         = 0.15
    local VACUUM_WAIT     = 0.01
    local VACUUM_SYNC     = 0.08
    local LOOP_WAIT       = 0.03
    local TP_TO_PILE_WAIT = 0.04
    local TP_TO_PILE_DIST = 25
    local MAX_CYCLES      = 200
    local NIL_RANGE       = 300
    local PARALLEL_BATCH  = 6

    -- 🔥 Weak-table cache (safe — not Instance property)
    local pileCache = setmetatable({}, { __mode = "k" })

    -- ============ HELPERS ============
    local function isRescued(obj)
        if not obj then return false end
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    local function tpTo(obj, waitTime, height)
        local char = LP.Character
        local hrp  = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and obj) then return false end
        local pos = getPos(obj)
        if not pos then return false end
        local h = height or TP_HEIGHT
        char:PivotTo(CFrame.new(pos + Vector3.new(0, h, 0)))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function getVacuumRemote()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        return re and re:FindFirstChild("RequestVacuumSnow")
    end

    local function getSnowblower()
        local inv  = LP:FindFirstChild("Inventory")
        local bp   = LP:FindFirstChild("Backpack")
        local char = LP.Character
        return (inv and inv:FindFirstChild("Snowblower"))
            or (bp and bp:FindFirstChild("Snowblower"))
            or (char and char:FindFirstChild("Snowblower"))
    end

    -- 🔥 Weak-table cached pile collector
    local function collectSnowPiles(tile, originPos, forceRefresh)
        if not forceRefresh then
            local cached = pileCache[tile]
            if cached and #cached > 0 then
                local live = {}
                for _, p in ipairs(cached) do
                    if p and p.Parent then table.insert(live, p) end
                end
                if #live > 0 then
                    pileCache[tile] = live
                    return live
                end
            end
        end

        local piles = {}
        local seen  = {}
        local function addPile(obj)
            if obj and not seen[obj] and obj.Parent ~= nil then
                seen[obj] = true
                table.insert(piles, obj)
            end
        end

        local snowFolder = tile:FindFirstChild("SnowPiles")
        if snowFolder then
            for _, child in ipairs(snowFolder:GetChildren()) do addPile(child) end
        end
        for _, desc in ipairs(tile:GetDescendants()) do
            if desc.Name == "SnowPile" then addPile(desc) end
        end
        local map = workspace:FindFirstChild("Map")
        if map then
            for _, d in ipairs(map:GetChildren()) do
                if d.Name == "SnowPiles" then
                    for _, c in ipairs(d:GetChildren()) do
                        local p = getPos(c)
                        if p and originPos and (p - originPos).Magnitude <= NIL_RANGE then
                            addPile(c)
                        end
                    end
                end
            end
        end
        if getnilinstances then
            local ok, nilList = pcall(getnilinstances)
            if ok and nilList then
                for _, obj in ipairs(nilList) do
                    if (obj.Name == "SnowPile" or obj.Name == "SnowPiles") and not seen[obj] then
                        local p = getPos(obj)
                        if not p or not originPos or (p - originPos).Magnitude <= NIL_RANGE then
                            seen[obj] = true
                            table.insert(piles, obj)
                        end
                    end
                end
            end
        end

        pileCache[tile] = piles
        return piles
    end

    -- 🔥 Parallel burst — clean active-counter join
    local function vacuumBurst(remote, piles, sb, tile)
        local total = #piles
        if total == 0 then return 0 end

        local fired = 0
        local nextIdx = 1
        local active = 0
        local workers = math.min(PARALLEL_BATCH, total)

        for _ = 1, workers do
            active = active + 1
            task.spawn(function()
                while true do
                    local idx = nextIdx
                    nextIdx = idx + 1
                    if idx > total then break end
                    if not _G.__AutoStuckInSnowRunning or isRescued(tile) then break end

                    local pile = piles[idx]
                    if pile and pile.Parent then
                        pcall(function() remote:FireServer(pile, sb) end)
                        fired = fired + 1
                    end
                    task.wait(VACUUM_WAIT)
                end
                active = active - 1
            end)
        end

        while active > 0 do task.wait() end
        return fired
    end

    -- ============ VALIDATION ============
    if _G.__AutoStuckInSnowRunning then
        notify("Stuck In Snow", "⚠️ Already running!", 2, "alarm")
        return
    end

    local remote = getVacuumRemote()
    if not remote then
        notify("Stuck In Snow", "❌ RequestVacuumSnow not found!", 3, "error")
        return
    end

    local map = workspace:FindFirstChild("Map")
    local landmarks = map and map:FindFirstChild("Landmarks")
    if not landmarks then
        notify("Stuck In Snow", "❌ Landmarks not found!", 3, "error")
        return
    end

    local targets = {}
    for _, child in ipairs(landmarks:GetChildren()) do
        if child.Name == TARGET_NAME and not isRescued(child) then
            table.insert(targets, { tile = child, uid = tonumber(child:GetAttribute("UID")) or 0 })
        end
    end

    if #targets == 0 then
        notify("Stuck In Snow", "✅ All rescued (or no target found)!", 3, "info")
        return
    end
    table.sort(targets, function(a, b) return a.uid < b.uid end)

    _G.__AutoStuckInSnowRunning = true

    task.spawn(function()
        local totalTilesDone, totalFires, totalRescued = 0, 0, 0

        print("═══════════════════════════════════════")
        print("[Stuck In Snow] Targets (" .. #targets .. "):")
        for i, t in ipairs(targets) do
            print(string.format("  [%d] UID=%d => %s", i, t.uid, t.tile:GetFullName()))
        end
        print("═══════════════════════════════════════")

        notify("Stuck In Snow", "❄️ Rescuing " .. #targets .. " reindeer [ULTRA FAST]...", 2, "info")

        local ok, err = pcall(function()
            for i, entry in ipairs(targets) do
                if not _G.__AutoStuckInSnowRunning then break end
                local tile = entry.tile
                if not tile.Parent or isRescued(tile) then
                    print(string.format("[Stuck In Snow] ⏭ Skip UID=%d", entry.uid))
                else
                    print(string.format("[Stuck In Snow] (%d/%d) UID=%d — TP", i, #targets, entry.uid))

                    local functional = tile:FindFirstChild("Functional")
                    local reindeer   = functional and (functional:FindFirstChild("Reindeer")
                        or functional:FindFirstChildWhichIsA("Model"))
                    local tpTarget   = reindeer or tile

                    tpTo(tpTarget, TP_WAIT, TP_HEIGHT)
                    local originPos = getPos(tpTarget) or getPos(tile)

                    -- Reset cache for this tile
                    pileCache[tile] = nil

                    local cycles = 0
                    local rescuedNow = false

                    while _G.__AutoStuckInSnowRunning and cycles < MAX_CYCLES do
                        if isRescued(tile) then
                            rescuedNow = true
                            print(string.format("[Stuck In Snow] ✅ UID=%d RESCUED!", entry.uid))
                            totalRescued = totalRescued + 1
                            break
                        end
                        if not tile.Parent then break end

                        local piles = collectSnowPiles(tile, originPos, false)

                        if #piles > 0 then
                            local sb = getSnowblower()

                            local firstPile = piles[1]
                            local pPos = getPos(firstPile)
                            local char = LP.Character
                            local hrp  = char and char:FindFirstChild("HumanoidRootPart")
                            if pPos and hrp and (hrp.Position - pPos).Magnitude > TP_TO_PILE_DIST then
                                tpTo(firstPile, TP_TO_PILE_WAIT, 3)
                            end

                            local fired = vacuumBurst(remote, piles, sb, tile)
                            totalFires = totalFires + fired

                            task.wait(VACUUM_SYNC)
                            tpTo(tpTarget, 0.05, TP_HEIGHT)

                            -- Invalidate cache (piles consumed)
                            pileCache[tile] = nil
                        else
                            task.wait(0.05)
                        end

                        cycles = cycles + 1
                        task.wait(LOOP_WAIT)
                    end

                    if not rescuedNow and cycles >= MAX_CYCLES then
                        print(string.format("[Stuck In Snow] ⏱ UID=%d timeout after %d cycles", entry.uid, cycles))
                    end

                    totalTilesDone = totalTilesDone + 1
                end
            end
        end)

        _G.__AutoStuckInSnowRunning = false

        if ok then
            notify("Stuck In Snow",
                string.format("✅ Done — %d tile(s) · %d rescued · %d fires",
                    totalTilesDone, totalRescued, totalFires),
                3, totalRescued > 0 and "success" or "alarm")
            print(string.format("[Stuck In Snow] ✅ Finished: %d tiles, %d rescued, %d fires",
                totalTilesDone, totalRescued, totalFires))
        else
            notify("Stuck In Snow", "❌ Error: " .. tostring(err), 3, "error")
            warn("[Stuck In Snow] Error:", err)
        end
    end)
end

-- ============ BUTTON ============
EventTab.createCustomButton(
    "Stuck In Snow (Snowblower)",
    "TP Reindeer + Ultra Fast Vacuum (weak-table cache · parallel burst)",
    function()
        IOHUB_AutoRescueStuckInSnow()
    end
)




-- ============================================================
-- EVENT TAB → AUTO BALANCE SCALES (Deck-Relative · Surface Aim + Refill)
-- ============================================================
function IOHUB_AutoBalanceScales()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    -- ============ CONFIG ============
    local TARGET_NAME       = "Reindeer Balance Scales"
    local DECK_TOLERANCE    = 0.35   -- +/- studs around Platform.Deck before switching phase
    local DECK_OFFSET_Y     = 0.0    -- optional fine-tune if pan center vs deck surface differs
    local TP_HEIGHT         = 3
    local OFFSET_HORIZ      = 6
    local TP_WAIT           = 0.30
    local ACTION_WAIT       = 0.045
    local SHOOT_BURST       = 15
    local VACUUM_BURST      = 12
    local REFILL_BURST      = 10
    local CHECK_WAIT        = 0.12
    local CREATE_WAIT       = 0.30
    local PILE_SEARCH_WAIT  = 0.6
    local CREATE_RETRIES    = 3
    local NEW_PILE_MAX_DIST = 25
    local NEAR_SURFACE_DIST = 25
    local LOW_AMMO_PCT      = 0.15   -- <=15% = kailangan mag-refill
    local REFILL_TARGET_PCT = 0.45   -- >=45% bago mag-resume ng BLOW

    local phase = "BLOW"

    -- ============ HELPERS ============
    local function isRescued(obj)
        if not obj then return false end
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then return true end
            cur = cur.Parent
        end
        return false
    end

    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Attachment") then return obj.WorldPosition end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
            local p = obj.PrimaryPart or obj:FindFirstChild("HumanoidRootPart") or obj:FindFirstChildWhichIsA("BasePart")
            return p and p.Position or nil
        end
        return nil
    end

    local function distTo(obj, pos)
        if not obj or not pos then return math.huge end
        local p = getPos(obj)
        if not p then return math.huge end
        return (p - pos).Magnitude
    end

    local function getPlayerPos()
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        return hrp and hrp.Position or nil
    end

    local function tpFacing(targetObj, waitTime, horizOffset, height)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp and targetObj) then return false end
        local pos = getPos(targetObj)
        if not pos then return false end
        local offX = horizOffset or OFFSET_HORIZ
        local h    = height or TP_HEIGHT
        local standPos = pos + Vector3.new(offX, h, offX)
        local lookAt   = Vector3.new(pos.X, standPos.Y, pos.Z)
        char:PivotTo(CFrame.lookAt(standPos, lookAt))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil, nil, nil end
        return re:FindFirstChild("RequestVacuumSnow"),
               re:FindFirstChild("RequestShootSnow"),
               re:FindFirstChild("RequestCreateSnowPile"),
               re:FindFirstChild("EquipItemHandle")
    end

    local function getSnowblower()
        local inv  = LP:FindFirstChild("Inventory")
        local bp   = LP:FindFirstChild("Backpack")
        local char = LP.Character
        return (inv and inv:FindFirstChild("Snowblower"))
            or (bp and bp:FindFirstChild("Snowblower"))
            or (char and char:FindFirstChild("Snowblower"))
    end

    -- ============ AMMO DETECTION ============
    local function getAmmoPct()
        local pg = LP:FindFirstChild("PlayerGui")
        local iface = pg and pg:FindFirstChild("Interface")
        local sbFrame = iface and iface:FindFirstChild("SnowblowerFrame")
        local reserve = sbFrame and sbFrame:FindFirstChild("ReserveBar")
        local fill = reserve and reserve:FindFirstChild("Fill")
        if not fill then return nil, nil end

        local y = fill.Position.Y.Scale
        -- Full = -0.75, Empty = 0.65, Hidden = 1.00
        local pct = (0.65 - y) / 1.4
        if y >= 0.65 then pct = 0 end
        pct = math.clamp(pct, 0, 1)
        return pct, y
    end

    local function isSnowblowerEquipped()
        local char = LP.Character
        return char ~= nil and char:FindFirstChild("Snowblower") ~= nil
    end

    local function ensureSnowblowerEquipped(equipRemote)
        if isSnowblowerEquipped() then return true end
        local sb = getSnowblower()
        if equipRemote and sb then
            pcall(function() equipRemote:FireServer("FireAllClients", sb) end)
            task.wait(0.4)
        end
        return isSnowblowerEquipped()
    end

    -- ============ TARGET FINDERS ============
    local function findPlatformDeck(scale)
        local platform = scale:FindFirstChild("Platform")
        if platform then
            local deck = platform:FindFirstChild("Deck")
            if deck then return deck end
            for _, d in ipairs(platform:GetDescendants()) do
                if string.lower(d.Name) == "deck" and (d:IsA("BasePart") or d:IsA("Model")) then
                    return d
                end
            end
            return platform
        end
        for _, d in ipairs(scale:GetDescendants()) do
            if d.Name == "Deck" and d.Parent and d.Parent.Name == "Platform" then
                return d
            end
        end
        return nil
    end

    local function findReindeerPan(scale)
        local scalesFolder = scale:FindFirstChild("Scales")
        if scalesFolder then
            local pan = scalesFolder:FindFirstChild("ReindeerPan")
            if pan then return pan end
            for _, d in ipairs(scalesFolder:GetChildren()) do
                local lower = string.lower(d.Name)
                if string.find(lower, "reindeer", 1, true) and string.find(lower, "pan", 1, true) then
                    return d
                end
            end
        end
        for _, d in ipairs(scale:GetDescendants()) do
            if d.Name == "ReindeerPan" then return d end
        end
        return nil
    end

    local function findSnowPanSurface(scale)
        local scalesFolder = scale:FindFirstChild("Scales")
        if scalesFolder then
            local snowPan = scalesFolder:FindFirstChild("SnowPan")
            if snowPan then
                local surface = snowPan:FindFirstChild("Surface")
                if surface then return surface end
                return snowPan
            end
            for _, d in ipairs(scalesFolder:GetChildren()) do
                local lower = string.lower(d.Name)
                if string.find(lower, "snowpan", 1, true) then
                    local s = d:FindFirstChild("Surface")
                    return s or d
                end
            end
        end
        for _, d in ipairs(scale:GetDescendants()) do
            if d.Name == "Surface" and d.Parent and string.find(string.lower(d.Parent.Name), "snowpan", 1, true) then
                return d
            end
        end
        return nil
    end

    local function getDeckTargetY(deckObj)
        local pos = getPos(deckObj)
        if not pos then return nil end
        return pos.Y + DECK_OFFSET_Y
    end

    -- ============ SNOW PILE FINDERS ============
    local function isInsideScale(obj, scale)
        return obj ~= nil and scale ~= nil and obj:IsDescendantOf(scale)
    end

    local function findPileNearSurface(scale, surfacePos)
        local piles = {}
        local seen  = {}
        local function addPile(obj)
            if obj and not seen[obj] and obj.Parent ~= nil then
                local p = getPos(obj)
                if p and surfacePos and (p - surfacePos).Magnitude <= NEAR_SURFACE_DIST then
                    seen[obj] = true
                    table.insert(piles, obj)
                end
            end
        end

        local folder = scale:FindFirstChild("SnowPiles")
        if folder then
            for _, child in ipairs(folder:GetChildren()) do addPile(child) end
        end
        for _, c in ipairs(workspace:GetChildren()) do
            if not seen[c] then
                local lower = string.lower(c.Name)
                if string.find(lower, "snowpile", 1, true) or c.Name == "Part" then
                    addPile(c)
                end
            end
        end

        if surfacePos then
            table.sort(piles, function(a, b) return distTo(a, surfacePos) < distTo(b, surfacePos) end)
        end
        return piles
    end

    local function collectExternalSnowPiles(scale, fromPos)
        local piles = {}
        local seen  = {}
        local function addPile(obj)
            if not obj or seen[obj] or not obj.Parent then return end
            if isInsideScale(obj, scale) then return end
            if obj.Name == "Surface" then return end
            seen[obj] = true
            table.insert(piles, obj)
        end

        local map = workspace:FindFirstChild("Map")
        if map then
            for _, desc in ipairs(map:GetDescendants()) do
                if desc.Name == "SnowPiles" and desc:IsA("Folder") then
                    for _, child in ipairs(desc:GetChildren()) do addPile(child) end
                elseif desc.Name == "SnowPile" then
                    addPile(desc)
                end
            end
        end
        for _, c in ipairs(workspace:GetChildren()) do
            if c.Name == "SnowPile" then addPile(c) end
        end

        if fromPos then
            table.sort(piles, function(a, b) return distTo(a, fromPos) < distTo(b, fromPos) end)
        end
        return piles
    end

    -- ============ CREATE PILE ============
    local function snapshotWorkspace()
        local set = {}
        for _, c in ipairs(workspace:GetChildren()) do set[c] = true end
        return set
    end

    local function findNewWorkspacePile(beforeSet, createPos)
        local candidates = {}
        for _, c in ipairs(workspace:GetChildren()) do
            if not beforeSet[c] then
                local p = getPos(c)
                if p and createPos then
                    local d = (p - createPos).Magnitude
                    if d <= NEW_PILE_MAX_DIST then
                        local lower = string.lower(c.Name)
                        local prio = 99
                        if string.find(lower, "snowpile", 1, true) then prio = 0
                        elseif string.find(lower, "snow", 1, true) then prio = 1
                        elseif c.Name == "Part" then prio = 2
                        elseif c:IsA("BasePart") or c:IsA("Model") then prio = 3 end
                        if prio < 99 then
                            table.insert(candidates, {obj = c, prio = prio, dist = d})
                        end
                    end
                end
            end
        end
        if #candidates == 0 then return nil end
        table.sort(candidates, function(a, b)
            if a.prio ~= b.prio then return a.prio < b.prio end
            return a.dist < b.dist
        end)
        return candidates[1].obj
    end

    local function createPileAtSurface(createRemote, sb, surfacePos)
        if not createRemote then return nil end
        for _ = 1, CREATE_RETRIES do
            if not _G.__AutoBalanceScalesRunning then return nil end
            local before = snapshotWorkspace()
            pcall(function() createRemote:FireServer(surfacePos, sb) end)
            task.wait(CREATE_WAIT)
            for _ = 1, 5 do
                if not _G.__AutoBalanceScalesRunning then return nil end
                local newPile = findNewWorkspacePile(before, surfacePos)
                if newPile then
                    print("[Balance Scales] ✅ Created pile:", newPile.Name)
                    return newPile
                end
                task.wait(PILE_SEARCH_WAIT / 5)
            end
        end
        print("[Balance Scales] ⚠️ Failed to create pile")
        return nil
    end

    -- ============ REFILL FROM EXTERNAL PILES ============
    local function refillAmmoFromExternal(scale, surface, sb, vacuumRemote)
        if not vacuumRemote or not sb then return false end

        local playerPos = getPlayerPos() or getPos(surface)
        local extPiles  = collectExternalSnowPiles(scale, playerPos)
        if #extPiles == 0 then
            notify("Balance Scales", "⚠️ No external SnowPiles for refill!", 2, "warning")
            print("[Balance Scales] ❌ No external SnowPiles")
            return false
        end

        print(string.format("[Balance Scales] 💧 Refilling from %d external pile(s)", #extPiles))

        local maxVisit = math.min(4, #extPiles)
        for i = 1, maxVisit do
            if not _G.__AutoBalanceScalesRunning then return false end
            local pile = extPiles[i]
            if pile and pile.Parent then
                tpFacing(pile, 0.20, 2, 2)
                for n = 1, REFILL_BURST do
                    if not _G.__AutoBalanceScalesRunning then return false end
                    if not pile.Parent then break end

                    local beforeAmmo = getAmmoPct()
                    pcall(function() vacuumRemote:FireServer(pile, sb) end)
                    task.wait(0.055)

                    local curAmmo = getAmmoPct()
                    if curAmmo and curAmmo >= REFILL_TARGET_PCT then
                        print(string.format("[Balance Scales] ✅ Ammo restored: %d%%", math.floor(curAmmo * 100 + 0.5)))
                        break
                    end
                    if curAmmo and beforeAmmo and curAmmo <= beforeAmmo + 0.005 and n >= 3 then
                        break -- walang progress sa pile, lipat next
                    end
                end
                local curAmmo = getAmmoPct()
                if curAmmo and curAmmo >= REFILL_TARGET_PCT then break end
            end
        end

        tpFacing(surface, 0.20, OFFSET_HORIZ, TP_HEIGHT)
        local finalAmmo = getAmmoPct()
        return finalAmmo ~= nil and finalAmmo > LOW_AMMO_PCT
    end

    -- ============ VALIDATION ============
    if _G.__AutoBalanceScalesRunning then
        notify("Balance Scales", "⚠️ Already running!", 2, "alarm")
        return
    end

    local vacuumRemote, shootRemote, createRemote, equipRemote = getRemotes()
    if not vacuumRemote or not shootRemote then
        notify("Balance Scales", "❌ Snow remotes not found!", 3, "error")
        return
    end

    local map = workspace:FindFirstChild("Map")
    local landmarks = map and map:FindFirstChild("Landmarks")
    if not landmarks then
        notify("Balance Scales", "❌ Landmarks not found!", 3, "error")
        return
    end

    local initialTargets = {}
    for _, child in ipairs(landmarks:GetChildren()) do
        if child.Name == TARGET_NAME and not isRescued(child) then
            table.insert(initialTargets, child)
        end
    end
    if #initialTargets == 0 then
        notify("Balance Scales", "✅ All scales already rescued!", 3, "info")
        return
    end

    _G.__AutoBalanceScalesRunning = true

    task.spawn(function()
        print("═══════════════════════════════════════")
        print("[Balance Scales] Starting (Deck Sync) · Found " .. #initialTargets .. " non-rescued scale(s)")
        print("═══════════════════════════════════════")
        notify("Balance Scales", "⚖️ Balancing " .. #initialTargets .. " scale(s)...", 2, "info")

        local ok, err = pcall(function()
            local targets = {}
            for _, child in ipairs(landmarks:GetChildren()) do
                if child.Name == TARGET_NAME and not isRescued(child) then
                    table.insert(targets, {
                        tile = child,
                        uid  = tonumber(child:GetAttribute("UID")) or 0,
                    })
                end
            end
            table.sort(targets, function(a, b) return a.uid < b.uid end)

            for i, entry in ipairs(targets) do
                if not _G.__AutoBalanceScalesRunning then break end
                local scale = entry.tile
                if not scale.Parent or isRescued(scale) then continue end

                local deck        = findPlatformDeck(scale)
                local reindeerPan = findReindeerPan(scale)
                local surface     = findSnowPanSurface(scale)
                if not deck or (not reindeerPan and not surface) then
                    print(string.format("[Balance Scales] ⚠️ UID=%d: Deck/Pan/Surface not found", entry.uid))
                    continue
                end
                if not reindeerPan then reindeerPan = surface end
                if not surface then surface = reindeerPan end

                ensureSnowblowerEquipped(equipRemote)
                tpFacing(surface, TP_WAIT, OFFSET_HORIZ, TP_HEIGHT)
                phase = "BLOW"

                print(string.format("[Balance Scales] (%d/%d) UID=%d — processing", i, #targets, entry.uid))

                while _G.__AutoBalanceScalesRunning and not isRescued(scale) do
                    if not scale.Parent then break end

                    if not isSnowblowerEquipped() then
                        ensureSnowblowerEquipped(equipRemote)
                    end

                    local panPos     = getPos(reindeerPan)
                    local deckY      = getDeckTargetY(deck)
                    local surfacePos = getPos(surface)
                    if not panPos or not deckY or not surfacePos then
                        print("[Balance Scales] ⚠️ Deck/Pan/Surface pos lost")
                        break
                    end

                    local panY = panPos.Y
                    local diff = panY - deckY
                    local sb = getSnowblower()
                    local ammoPct = getAmmoPct()

                    -- Deck-relative phase switch (with hysteresis deadband)
                    if diff <= -DECK_TOLERANCE then
                        if phase ~= "BLOW" then
                            phase = "BLOW"
                            print(string.format("[Balance Scales] 🔄 Pan %.2f < Deck %.2f (Δ%+.2f) → BLOW", panY, deckY, diff))
                            task.wait(0.05)
                        end
                    elseif diff >= DECK_TOLERANCE then
                        if phase ~= "VACUUM" then
                            phase = "VACUUM"
                            print(string.format("[Balance Scales] 🔄 Pan %.2f > Deck %.2f (Δ%+.2f) → VACUUM", panY, deckY, diff))
                            task.wait(0.05)
                        end
                    end

                    -- ============ BLOW PHASE ============
                    if phase == "BLOW" then
                        if not ammoPct or ammoPct <= LOW_AMMO_PCT then
                            print(string.format("[Balance Scales] 💧 Ammo %s%% → refilling externally",
                                ammoPct and tostring(math.floor(ammoPct * 100 + 0.5)) or "?"))
                            local restored = refillAmmoFromExternal(scale, surface, sb, vacuumRemote)
                            ammoPct = getAmmoPct()
                            if not restored or not ammoPct or ammoPct <= LOW_AMMO_PCT then
                                print("[Balance Scales] ⏳ Refill failed/low — waiting")
                                task.wait(0.5)
                                continue
                            end
                            print(string.format("[Balance Scales] ✅ Ammo refilled: %d%%", math.floor(ammoPct * 100 + 0.5)))
                        end

                        local nearPiles = findPileNearSurface(scale, surfacePos)
                        local shootRef  = nearPiles[1]
                        if not shootRef then
                            print("[Balance Scales] 🆕 No pile near Surface → CreatePile AT Surface")
                            local newPile = createPileAtSurface(createRemote, sb, surfacePos)
                            if newPile then
                                shootRef = newPile
                            else
                                task.wait(0.4)
                                continue
                            end
                        end

                        print(string.format("[Balance Scales] 🔥 SHOOT %s (Pan %.2f | Deck %.2f | Δ%+.2f)",
                            shootRef.Name, panY, deckY, diff))

                        tpFacing(surface, 0.02, OFFSET_HORIZ, TP_HEIGHT)

                        for _ = 1, SHOOT_BURST do
                            if not _G.__AutoBalanceScalesRunning or isRescued(scale) then break end

                            local curAmmo = getAmmoPct()
                            if not curAmmo or curAmmo <= LOW_AMMO_PCT then
                                print("[Balance Scales] 💧 Ammo depleted mid-burst")
                                break
                            end

                            local curPan  = getPos(reindeerPan)
                            local curDeck = getDeckTargetY(deck)
                            if curPan and curDeck and (curPan.Y - curDeck) >= DECK_TOLERANCE then break end

                            if not shootRef or not shootRef.Parent then
                                local reFind = findPileNearSurface(scale, surfacePos)
                                if #reFind > 0 then
                                    shootRef = reFind[1]
                                else
                                    local newPile = createPileAtSurface(createRemote, sb, surfacePos)
                                    if newPile then shootRef = newPile else break end
                                end
                            end

                            tpFacing(surface, 0.01, OFFSET_HORIZ, TP_HEIGHT)
                            pcall(function() shootRemote:FireServer(shootRef, sb) end)
                            task.wait(ACTION_WAIT)
                        end
                        task.wait(CHECK_WAIT)

                    -- ============ VACUUM PHASE ============
                    else
                        print(string.format("[Balance Scales] ❄️ VACUUM (Pan %.2f | Deck %.2f | Δ%+.2f)", panY, deckY, diff))

                        local localPiles = {}
                        local folder = scale:FindFirstChild("SnowPiles")
                        if folder then
                            for _, c in ipairs(folder:GetChildren()) do
                                if c and c.Parent then table.insert(localPiles, c) end
                            end
                        end

                        local usePiles = #localPiles > 0 and localPiles or collectExternalSnowPiles(scale, getPlayerPos() or surfacePos)

                        if #usePiles > 0 then
                            local firstPile = usePiles[1]
                            local char = LP.Character
                            local hrp = char and char:FindFirstChild("HumanoidRootPart")
                            local pPos = getPos(firstPile)
                            if hrp and pPos and (hrp.Position - pPos).Magnitude > 12 then
                                tpFacing(firstPile, 0.15, 2, 3)
                            end

                            for n = 1, VACUUM_BURST do
                                if not _G.__AutoBalanceScalesRunning or isRescued(scale) then break end
                                local curPan  = getPos(reindeerPan)
                                local curDeck = getDeckTargetY(deck)
                                if curPan and curDeck and (curPan.Y - curDeck) <= -DECK_TOLERANCE then break end

                                local pile = usePiles[((n - 1) % #usePiles) + 1]
                                if pile and pile.Parent then
                                    pcall(function() vacuumRemote:FireServer(pile, sb) end)
                                end
                                task.wait(ACTION_WAIT)
                            end
                            tpFacing(surface, 0.12, OFFSET_HORIZ, TP_HEIGHT)
                        else
                            task.wait(0.4)
                        end
                        task.wait(CHECK_WAIT)
                    end
                end

                if isRescued(scale) then
                    print(string.format("[Balance Scales] ✅ UID=%d RESCUED!", entry.uid))
                    notify("Balance Scales", "✅ Scale UID " .. entry.uid .. " rescued!", 2, "success")
                end
            end
        end)

        _G.__AutoBalanceScalesRunning = false

        if ok then
            notify("Balance Scales", "✅ Done — all scales processed!", 3, "success")
            print("[Balance Scales] ✅ Finished.")
        else
            notify("Balance Scales", "❌ Error: " .. tostring(err), 3, "error")
            warn("[Balance Scales] Error:", err)
        end
    end)
end

-- ============ BUTTON ============
EventTab.createCustomButton(
    "Balance Scales (Snowblower)",
    "Deck-Relative · Surface Aim · External Refill · CreatePile when needed",
    function()
        IOHUB_AutoBalanceScales()
    end
)

-- ============================================================
-- EVENT TAB → AUTO FINISH RACE (Reindeer Ice Race) + TP
-- ============================================================
local function runAutoFinishRace()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local Players = game:GetService("Players")
    local LP = Players.LocalPlayer

    -- ============ CONFIG ============
    local RACE_NAME      = "Reindeer Ice Race"
    local FINISH_TIME    = 25.712263210996753 -- mula sa Cobalt log
    local FIRE_GAP       = 0.15               -- wait between SpeedTime & Complete
    local RACE_GAP       = 0.30               -- wait between multiple race tiles
    local TP_HEIGHT      = 5                  -- studs above race model
    local TP_WAIT        = 0.4                -- wait after TP (server sync)

    -- ============ REMOTES ============
    local function getRemotes()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if not re then return nil, nil end
        return re:FindFirstChild("IceSkatingSpeedTime"),
               re:FindFirstChild("ReindeerIceRaceComplete")
    end

    -- Ancestor walk check (same pattern ng Reindeer Light)
    local function isRescued(obj)
        local cur = obj
        while cur and cur ~= workspace do
            if cur:GetAttribute("Rescued") == true then
                return true
            end
            cur = cur.Parent
        end
        return false
    end

    -- ============ POSITION / TP HELPERS ============
    local function getModelPosition(model)
        if not model then return nil end
        if model:IsA("Model") then
            local ok, pivot = pcall(function() return model:GetPivot() end)
            if ok and pivot then return pivot.Position end
            local primary = model.PrimaryPart
                or model:FindFirstChild("HumanoidRootPart")
                or model:FindFirstChildWhichIsA("BasePart")
            return primary and primary.Position or nil
        elseif model:IsA("BasePart") then
            return model.Position
        end
        return nil
    end

    local function teleportTo(target, heightOffset, waitTime)
        local char = LP.Character
        local hrp = char and char:FindFirstChild("HumanoidRootPart")
        if not (char and hrp) then return false end
        local pos = getModelPosition(target)
        if not pos then return false end
        char:PivotTo(CFrame.new(pos + Vector3.new(0, heightOffset or 5, 0)))
        hrp.AssemblyLinearVelocity  = Vector3.zero
        hrp.AssemblyAngularVelocity = Vector3.zero
        if waitTime and waitTime > 0 then task.wait(waitTime) end
        return true
    end

    local function findRaceFunctionals()
        local list = {}
        local map = workspace:FindFirstChild("Map")
        local landmarks = map and map:FindFirstChild("Landmarks")
        if not landmarks then return list end

        for _, child in ipairs(landmarks:GetChildren()) do
            if child.Name == RACE_NAME and not isRescued(child) then
                local functional = child:FindFirstChild("Functional")
                if functional then
                    table.insert(list, {
                        race       = child,
                        functional = functional,
                        uid        = tonumber(child:GetAttribute("UID")) or 0,
                    })
                end
            end
        end

        table.sort(list, function(a, b)
            return a.uid < b.uid
        end)
        return list
    end

    -- ============ VALIDATION ============
    local speedRemote, completeRemote = getRemotes()
    if not speedRemote or not completeRemote then
        notify("Auto Race", "❌ Race remotes not found!", 3, "error")
        return
    end

    if _G.__AutoFinishRaceRunning then
        notify("Auto Race", "⚠️ Already running!", 2, "alarm")
        return
    end

    local targets = findRaceFunctionals()
    if #targets == 0 then
        notify("Auto Race", "✅ No active race found (or all rescued)", 3, "info")
        return
    end

    _G.__AutoFinishRaceRunning = true

    task.spawn(function()
        local successCount = 0
        local failedCount  = 0

        print("═══════════════════════════════════════")
        print("[Auto Race] Targets (" .. #targets .. "):")
        for i, t in ipairs(targets) do
            print(string.format("  [%d] UID=%d => %s", i, t.uid, t.race:GetFullName()))
        end
        print("═══════════════════════════════════════")

        notify("Auto Race", "🏁 Finishing " .. #targets .. " race(s)...", 2, "info")

        for i, entry in ipairs(targets) do
            if not _G.__AutoFinishRaceRunning then break end

            -- Runtime check kung na-rescue na
            if isRescued(entry.race) then
                print(string.format("[Auto Race] ⏭ Skipping UID=%d (already Rescued)", entry.uid))
            else
                print(string.format("[Auto Race] (%d/%d) UID=%d", i, #targets, entry.uid))

                -- 🔥 STEP 1: TP to race location first
                local tpOK = teleportTo(entry.race, TP_HEIGHT, TP_WAIT)
                if not tpOK then
                    print(string.format("[Auto Race] ⚠️ Failed to TP to UID=%d — proceeding anyway", entry.uid))
                else
                    print(string.format("[Auto Race] 📍 TP'd to UID=%d", entry.uid))
                end

                -- 2) Fire IceSkatingSpeedTime
                local ok1 = pcall(function()
                    speedRemote:FireServer(entry.functional, FINISH_TIME)
                end)
                task.wait(FIRE_GAP)

                -- 3) Fire ReindeerIceRaceComplete
                local ok2 = pcall(function()
                    completeRemote:FireServer(entry.functional)
                end)

                if ok1 and ok2 then
                    successCount = successCount + 1
                    print(string.format("[Auto Race] ✅ Completed race UID=%d", entry.uid))
                else
                    failedCount = failedCount + 1
                    print(string.format("[Auto Race] ⚠️ Failed race UID=%d (speed=%s, complete=%s)",
                        entry.uid, tostring(ok1), tostring(ok2)))
                end

                task.wait(RACE_GAP)
            end
        end

        _G.__AutoFinishRaceRunning = false

        notify("Auto Race",
            string.format("✅ Done — %d completed, %d failed", successCount, failedCount),
            3, successCount > 0 and "success" or "alarm")
    end)
end

EventTab.createCustomButton(
    "Finish Race (Ice Skates)",
    "TP to race + fires SpeedTime & Complete",
    function()
        runAutoFinishRace()
    end
)


-- 🔥 Diamond Auto Collect (Item-based)
AutomaticallyTab.createToggle(
    "Collect Diamond",
    "Fires RequestTakeDiamonds for each Diamond in workspace.Items",
    (function()
        local active = false
        local taskHandle = nil
        local takeCount = 0
        local lastAttempt = setmetatable({}, { __mode = "k" })
        
        -- Config
        local POLL_INTERVAL = 0.5
        local PER_ITEM_COOLDOWN = 0.3
        
        local function getRemote()
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            return remoteEvents and remoteEvents:FindFirstChild("RequestTakeDiamonds")
        end
        
        -- 🔥 Collect diamonds from both workspace.Items AND nil instances
        local function collectDiamonds()
            local diamonds = {}
            local seen = {}
            local now = os.clock()
            
            -- Source 1: workspace.Items
            local itemsFolder = workspace:FindFirstChild("Items")
            if itemsFolder then
                for _, item in ipairs(itemsFolder:GetChildren()) do
                    if item.Name == "Diamond" then
                        local lastTime = lastAttempt[item]
                        if not lastTime or (now - lastTime) >= PER_ITEM_COOLDOWN then
                            if not seen[item] then
                                seen[item] = true
                                table.insert(diamonds, item)
                            end
                        end
                    end
                end
            end
            
            -- Source 2: nil instances (from Cobalt log — diamonds might be in nil state)
            if getnilinstances then
                local ok, nilList = pcall(getnilinstances)
                if ok and nilList then
                    for _, obj in ipairs(nilList) do
                        if obj.Name == "Diamond" and not seen[obj] then
                            local lastTime = lastAttempt[obj]
                            if not lastTime or (now - lastTime) >= PER_ITEM_COOLDOWN then
                                seen[obj] = true
                                table.insert(diamonds, obj)
                            end
                        end
                    end
                end
            end
            
            return diamonds
        end
        
        local function startLoop()
            if taskHandle then task.cancel(taskHandle); taskHandle = nil end
            if not active then return end
            
            taskHandle = task.spawn(function()
                while active do
                    local remote = getRemote()
                    if remote then
                        local diamonds = collectDiamonds()
                        
                        for _, diamond in ipairs(diamonds) do
                            if not active then break end
                            
                            lastAttempt[diamond] = os.clock()
                            
                            local ok = pcall(function()
                                remote:FireServer(diamond)
                            end)
                            
                            if ok then
                                takeCount = takeCount + 1
                            end
                            
                            task.wait(0.1)
                        end
                    end
                    
                    task.wait(POLL_INTERVAL)
                end
            end)
        end
        
        return function(state)
            active = state
            if taskHandle then task.cancel(taskHandle); taskHandle = nil end
            
            if not state then
                notify("Diamond", "OFF — " .. takeCount .. " diamonds taken", 2, "info")
                return
            end
            
            -- Initial count
            local itemsFolder = workspace:FindFirstChild("Items")
            local initialCount = 0
            if itemsFolder then
                for _, item in ipairs(itemsFolder:GetChildren()) do
                    if item.Name == "Diamond" then initialCount = initialCount + 1 end
                end
            end
            
            takeCount = 0
            notify("Diamond", "💎 ON — " .. initialCount .. " diamonds in Items", 2, "success")
            startLoop()
        end
    end)()
)


-- ============================================================
-- SECTION 4 → GODMODE (Combined Single Toggle)
-- ============================================================
PlayerTab.createToggle(
    "Godmode (Supported NPC)",
    "?????????????",
    (function()
        local active = false
        local hookInstalled = false
        local blockedCount = 0
        
local REMOTE_NAMES = {
    "ClientTriggerNPCAttack",     -- attack trigger (frozen NPCs)
    "NPCProjectileDamagePlayer",  -- projectile damage (0 HP loss)
    "CheckLightningDamage",       -- lightning damage check
    "RamChargePlayer",            -- ram charge attack (NEW)
     "PlaceSnowFootprint",      -- snow footprint mark
     "HitByBatScream", -- bat in cave
     -- pending jungle npc

}
        
        local function isTargetRemote(obj)
            if not obj then return false end
            local name = obj.Name
            if not name then return false end
            
            local matched = false
            for _, targetName in ipairs(REMOTE_NAMES) do
                if name == targetName then
                    matched = true
                    break
                end
            end
            if not matched then return false end
            
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            return remoteEvents ~= nil and obj:IsDescendantOf(remoteEvents)
        end
        
        local function countTargets()
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            if not remoteEvents then return 0 end
            local count = 0
            for _, name in ipairs(REMOTE_NAMES) do
                if remoteEvents:FindFirstChild(name) then
                    count = count + 1
                end
            end
            return count
        end
        
        -- 🔥 Safe hook (local old — no crash)
        local function installHook()
            if hookInstalled then return true end
            
            local ok, err = pcall(function()
                local old
                old = hookmetamethod(game, "__namecall", function(self, ...)
                    local method = getnamecallmethod()
                    
                    if active and method and (method == "FireServer" or method == "InvokeServer") then
                        local success, isTarget = pcall(isTargetRemote, self)
                        if success and isTarget then
                            blockedCount = blockedCount + 1
                            return nil -- BLOCK
                        end
                    end
                    
                    return old(self, ...)
                end)
                
                if old then
                    hookInstalled = true
                end
            end)
            
            if not ok then
                warn("[Godmode] Hook error: " .. tostring(err))
                return false
            end
            
            return hookInstalled
        end
        
        return function(state)
            active = state
            
            if state then
                local installed = installHook()
                
                if not installed then
                    notify("Godmode", "❌ Hook failed — check F9 console", 3, "error")
                    active = false
                    return
                end
                
                local count = countTargets()
                blockedCount = 0
                
                if count > 0 then
                    notify("Godmode", "🛡️ ON — blocking " .. count .. " remote(s)", 2, "success")
                else
                    notify("Godmode", "⚠️ ON pero walang target remote", 2, "warning")
                end
            else
                notify("Godmode", "OFF — " .. blockedCount .. " attempts blocked", 2, "info")
            end
        end
    end)()
)






-- ============================================================
-- AUTO FARM (Chop Trees + Kill Enemy) — GLOBAL FUNCTION (Safe sa 200 local limit)
-- Supports: Axes (Trees/NPCs) + Trident & Obsidiron Hammer (NPCs)
-- ============================================================
function IOHUB_AutoFarm()
    local Players = game:GetService("Players")
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local LP = Players.LocalPlayer

    -- ============ CONFIG ============
    local FARM_RANGE = 250
    local FARM_DELAY = 0.01          -- active delay (may target)
    local IDLE_DELAY = 1.0          -- idle delay (walang target, para smooth sa background)
    local PER_TARGET_WAIT = 0
    local MAX_CONCURRENT_INVOKES = 8
    local PER_TARGET_COOLDOWN = 0.25 -- para hindi parehong target every 0.01s
    local HOLD_NOTIFY_CD = 3
    local WARN_CD = 1.5
    local NOTIFY_CD = 3

    local TREE_WEAPONS = {
        "Strong Axe", "Good Axe", "Chainsaw","Old Axe",
    }
    local TREE_WEAPON_SET = {}
    for _, n in ipairs(TREE_WEAPONS) do TREE_WEAPON_SET[n] = true end

    local NPC_WEAPONS = {
        "Strong Axe", "Good Axe", "Chainsaw", "Ice Axe", "Old Axe",
        "Trident", "Obsidiron Hammer", "Morningstar", "Poison Spear","Spear",
        -- Optional kung gusto mo idagdag:
        -- "Admin Axe", "Hammer", "Infernal Sword", "Katana", "Spear",
    }
    local NPC_WEAPON_SET = {}
    for _, n in ipairs(NPC_WEAPONS) do NPC_WEAPON_SET[n] = true end

    local NPC_PATTERNS = {
        "alpha wolf", "arctic fox", "bunny",
        "meteor crab", "boar",
        "bee", "bat", "wolf",
        "bear", "alien", "crossbow",
        "cultist", "mammoth", "frog",
        "scorpion",
    }
    local NPC_PATTERNS_LOWER = {}
    for i, p in ipairs(NPC_PATTERNS) do NPC_PATTERNS_LOWER[i] = string.lower(p) end

    -- ============ STATE ============
    local autoFarmTreesActive = false
    local autoFarmNpcActive   = false
    local treeLoopTask        = nil
    local npcLoopTask         = nil
    local currentWeaponName   = "None"
    local lastHoldNotify      = 0
    local lastWarnTime        = 0
    local lastNotifyTime      = 0
    local debugCounter        = 180

    local npcMatchCache      = setmetatable({}, { __mode = "k" })
    local treeResourceCache  = setmetatable({}, { __mode = "k" })
    local targetCooldown     = setmetatable({}, { __mode = "k" })

    -- ============ THROTTLED LOGS ============
    local function warnThrottled(...)
        local now = tick()
        if (now - lastWarnTime) < WARN_CD then return end
        lastWarnTime = now
        warn(...)
    end

    local function notifyThrottled(title, text, dur, kind)
        local now = tick()
        if (now - lastNotifyTime) < NOTIFY_CD then return end
        lastNotifyTime = now
        notify(title, text, dur, kind)
    end

    -- ============ TREE CHECK ============
    local function isTreeModel(model)
        local cached = treeResourceCache[model]
        if cached ~= nil then return cached end
        local isTree = (model:GetAttribute("Resource") == "Tree")
        treeResourceCache[model] = isTree
        return isTree
    end

    local function isTargetTree(model)
        if not (model:IsA("Model") or model:IsA("BasePart")) then return false end
        if not isTreeModel(model) then return false end
        local health = model:GetAttribute("Health")
        if type(health) == "number" and health <= 0 then return false end
        return true
    end

    -- ============ NPC CHECK ============
    local function isTargetNPC(model)
        local cached = npcMatchCache[model]
        if cached ~= nil then return cached end
        local nameLower = string.lower(model.Name)
        for _, pattern in ipairs(NPC_PATTERNS_LOWER) do
            if string.find(nameLower, pattern, 1, true) then
                npcMatchCache[model] = true
                return true
            end
        end
        npcMatchCache[model] = false
        return false
    end

    -- ============ WEAPON / REMOTE HELPERS ============
    local function deepFind(root, name)
        local direct = root:FindFirstChild(name, true)
        if direct then return direct end
        for _, d in ipairs(root:GetDescendants()) do
            if d.Name == name then return d end
        end
        return nil
    end

    local function getHeldWeaponInfo(player)
        local playerFolder = workspace:FindFirstChild(player.Name)
        if not playerFolder then return nil, nil, nil end

        local toolHandle = playerFolder:FindFirstChild("ToolHandle")
        if not toolHandle then return nil, nil, nil end

        local originalItem = toolHandle:FindFirstChild("OriginalItem")
        if not originalItem then return toolHandle, toolHandle.Name, nil end

        local weaponName, weaponObj = nil, nil
        if originalItem:IsA("ObjectValue") then
            weaponObj = originalItem.Value
            weaponName = weaponObj and weaponObj.Name
        elseif originalItem:IsA("StringValue") then
            weaponName = originalItem.Value
        else
            local ok, v = pcall(function() return originalItem.Value end)
            if ok and v then
                if typeof(v) == "Instance" then
                    weaponObj, weaponName = v, v.Name
                elseif type(v) == "string" then
                    weaponName = v
                end
            end
        end

        -- Fallback: kung walang name, gamitin ToolHandle name
        if not weaponName then weaponName = toolHandle.Name end

        -- Fallback: kung walang weaponObj, hanapin sa Inventory o Character
        if not weaponObj then
            local inv = player:FindFirstChild("Inventory")
            local char = player.Character
            weaponObj = (inv and inv:FindFirstChild(weaponName))
                or (char and char:FindFirstChild(weaponName))
                or toolHandle
        end

        return toolHandle, weaponName, weaponObj
    end

    local function getHeldWeapon(player, allowedSet)
        local toolHandle, weaponName, weaponObj = getHeldWeaponInfo(player)
        if weaponName and allowedSet[weaponName] then
            return toolHandle, weaponName, weaponObj
        end

        -- Fallback: direct Tool sa Character
        local char = player.Character
        if char then
            for _, tool in ipairs(char:GetChildren()) do
                if tool:IsA("Tool") and allowedSet[tool.Name] then
                    return tool, tool.Name, tool
                end
            end
        end

        return nil, nil, nil
    end

    local function hasWeaponAnywhere(player, allowedList)
        local char = player.Character
        local backpack = player:FindFirstChild("Backpack")
        local inventory = player:FindFirstChild("Inventory")
        for _, name in ipairs(allowedList) do
            if (char and char:FindFirstChild(name))
                or (backpack and backpack:FindFirstChild(name))
                or (inventory and inventory:FindFirstChild(name)) then
                return true
            end
        end
        return false
    end

    local function notifyHoldWeapon(hasInInv, heldWeapon, isNpc)
        local now = tick()
        if (now - lastHoldNotify) < HOLD_NOTIFY_CD then return end
        lastHoldNotify = now

        local kind = isNpc and "NPC weapon (Trident / Obsidiron Hammer / Axe)" or "farming axe"
        if hasInInv then
            local extra = heldWeapon and (" (Holding: " .. tostring(heldWeapon) .. ")") or ""
            notify("Auto Farm", "⚠️ Equip a " .. kind .. " first!" .. extra, 2, "warning")
        else
            notify("Auto Farm", "⚠️ No valid weapon found!", 2, "error")
        end
    end

    local function getRemote()
        local re = ReplicatedStorage:FindFirstChild("RemoteEvents")
        local r = re and re:FindFirstChild("ToolDamageObject")
        if r then return r end
        return deepFind(ReplicatedStorage, "ToolDamageObject")
    end

    local function sendRemote(remote, ...)
        if not remote then return false, "remote nil" end
        local packed = table.pack(...)

        if remote:IsA("RemoteFunction") then
            local ok, r1, r2 = pcall(function()
                return remote:InvokeServer(table.unpack(packed, 1, packed.n))
            end)
            if not ok then return false, "invoke error: " .. tostring(r1) end
            return true, r1, r2
        elseif remote:IsA("RemoteEvent") or remote.FireServer then
            local ok, err = pcall(function()
                remote:FireServer(table.unpack(packed, 1, packed.n))
            end)
            if not ok then return false, "fire error: " .. tostring(err) end
            return true
        end

        return false, "unsupported class: " .. remote.ClassName
    end

    local function getTargetPart(instance, isNpc)
        if instance:IsA("BasePart") then return instance end
        if not instance:IsA("Model") then return nil end
        if isNpc then
            return instance:FindFirstChild("HumanoidRootPart")
                or instance:FindFirstChild("Head")
                or instance:FindFirstChildWhichIsA("BasePart")
        end
        return instance:FindFirstChild("Trunk")
            or instance.PrimaryPart
            or instance:FindFirstChildWhichIsA("BasePart")
    end

    local function nextDebugId()
        debugCounter = debugCounter + 1
        return tostring(debugCounter) .. "_" .. tostring(LP.UserId)
    end

    -- ============ BATCH RUNNER (no BindableEvent alloc) ============
    local function runBoundedBatch(targets, worker, workerCount)
        local total = #targets
        if total == 0 then return 0 end

        local nextIndex = 1
        local hitCount  = 0
        local active    = 0
        local workers   = math.min(workerCount or MAX_CONCURRENT_INVOKES, total)

        for _ = 1, workers do
            active = active + 1
            task.spawn(function()
                while true do
                    local idx = nextIndex
                    nextIndex = idx + 1
                    if idx > total then break end

                    local ok, res = pcall(worker, targets[idx])
                    if ok and res then hitCount = hitCount + 1 end

                    if PER_TARGET_WAIT > 0 then task.wait(PER_TARGET_WAIT) end
                end
                active = active - 1
            end)
        end

        while active > 0 do task.wait() end
        return hitCount
    end

    local function getWorkerBudget()
        if autoFarmTreesActive and autoFarmNpcActive then
            return math.max(1, math.floor(MAX_CONCURRENT_INVOKES / 2))
        end
        return MAX_CONCURRENT_INVOKES
    end

    -- ============ CHOP TREES ============
    local function chopTreesInRange()
        local player = LP
        local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return 0 end

        local tool, weaponName, weaponObj = getHeldWeapon(player, TREE_WEAPON_SET)
        if not tool then
            local _, heldName = getHeldWeaponInfo(player)
            notifyHoldWeapon(hasWeaponAnywhere(player, TREE_WEAPONS), heldName, false)
            return 0
        end

        if weaponName ~= currentWeaponName then
            currentWeaponName = weaponName
            notify("Auto Farm", "🔨 Using: " .. weaponName, 2, "info")
        end

        local remote = getRemote()
        if not remote then
            notifyThrottled("Auto Farm", "❌ ToolDamageObject not found", 2, "error")
            return 0
        end

        local map = workspace:FindFirstChild("Map")
        local foliage = map and map:FindFirstChild("Foliage")
        if not foliage then
            notifyThrottled("Auto Farm", "❌ Map.Foliage not found", 2, "error")
            return 0
        end

        local origin   = hrp.Position
        local playerCF = hrp.CFrame
        local rangeSq  = FARM_RANGE * FARM_RANGE
        local now      = os.clock()
        local queue    = {}

        for _, tree in ipairs(foliage:GetChildren()) do
            local lastHit = targetCooldown[tree]
            if not lastHit or (now - lastHit) >= PER_TARGET_COOLDOWN then
                if isTargetTree(tree) then
                    local part = getTargetPart(tree, false)
                    if part then
                        local delta = part.Position - origin
                        if delta:Dot(delta) <= rangeSq then
                            queue[#queue + 1] = tree
                        end
                    end
                end
            end
        end

        local toolArg = weaponObj or tool

        return runBoundedBatch(queue, function(tree)
            if not tree.Parent then return false end
            targetCooldown[tree] = os.clock()
            local debugId = nextDebugId()
            local ok, res = sendRemote(remote, tree, toolArg, debugId, playerCF)
            if not ok then
                warnThrottled("[AutoFarm] tree remote fail:", res)
                return false
            end
            return true
        end, getWorkerBudget())
    end

    -- ============ CHOP NPCs ============
    local function chopNPCsInRange()
        local player = LP
        local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
        if not hrp then return 0 end

        local tool, weaponName, weaponObj = getHeldWeapon(player, NPC_WEAPON_SET)
        if not tool then
            local _, heldName = getHeldWeaponInfo(player)
            notifyHoldWeapon(hasWeaponAnywhere(player, NPC_WEAPONS), heldName, true)
            return 0
        end

        if weaponName ~= currentWeaponName then
            currentWeaponName = weaponName
            notify("Auto Farm", "⚔️ Using: " .. weaponName, 2, "info")
        end

        local remote = getRemote()
        if not remote then
            notifyThrottled("Auto Farm", "❌ ToolDamageObject not found", 2, "error")
            return 0
        end

        local origin   = hrp.Position
        local playerCF = hrp.CFrame
        local rangeSq  = FARM_RANGE * FARM_RANGE
        local now      = os.clock()
        local queue    = {}
        local seen     = {}

        local function scanContainer(container)
            if not container then return end
            for _, npc in ipairs(container:GetChildren()) do
                if not seen[npc] and npc:IsA("Model") and isTargetNPC(npc) then
                    seen[npc] = true
                    local lastHit = targetCooldown[npc]
                    if not lastHit or (now - lastHit) >= PER_TARGET_COOLDOWN then
                        -- Skip kung patay na (kung may Humanoid)
                        local hum = npc:FindFirstChildOfClass("Humanoid")
                        local skip = false
                        if hum and hum.Health <= 0 then skip = true end
                        local attrHealth = npc:GetAttribute("Health")
                        if type(attrHealth) == "number" and attrHealth <= 0 then skip = true end

                        if not skip then
                            local part = getTargetPart(npc, true)
                            if part then
                                local delta = part.Position - origin
                                if delta:Dot(delta) <= rangeSq then
                                    queue[#queue + 1] = npc
                                end
                            end
                        end
                    end
                end
            end
        end

        -- Scan both Characters (normal) and Items (Cobalt log may Cultist sa Items)
        scanContainer(workspace:FindFirstChild("Characters"))
        scanContainer(workspace:FindFirstChild("Items"))

        local toolArg = weaponObj or tool

        return runBoundedBatch(queue, function(npc)
            if not npc.Parent then return false end
            targetCooldown[npc] = os.clock()
            local debugId = nextDebugId()
            -- 🔥 4 args lang para tugma sa Cobalt log (tinanggal ang 5th arg na false)
            local ok, res = sendRemote(remote, npc, toolArg, debugId, playerCF)
            if not ok then
                warnThrottled("[AutoFarm] npc remote fail:", res)
                return false
            end

            local npcEvent = npc:FindFirstChild("NpcEvent")
            if npcEvent and npcEvent:IsA("RemoteEvent") then
                pcall(function() npcEvent:FireServer() end)
            end
            return true
        end, getWorkerBudget())
    end

    -- ============ LOOPS ============
    local function startTreeLoop()
        if treeLoopTask then task.cancel(treeLoopTask); treeLoopTask = nil end
        if not autoFarmTreesActive then return end
        treeLoopTask = task.spawn(function()
            while autoFarmTreesActive do
                local hits = 0
                local ok, ret = pcall(chopTreesInRange)
                if ok and type(ret) == "number" then hits = ret end
                task.wait(hits > 0 and FARM_DELAY or IDLE_DELAY)
            end
        end)
    end

    local function startNpcLoop()
        if npcLoopTask then task.cancel(npcLoopTask); npcLoopTask = nil end
        if not autoFarmNpcActive then return end
        npcLoopTask = task.spawn(function()
            while autoFarmNpcActive do
                local hits = 0
                local ok, ret = pcall(chopNPCsInRange)
                if ok and type(ret) == "number" then hits = ret end
                task.wait(hits > 0 and FARM_DELAY or IDLE_DELAY)
            end
        end)
    end

    -- ============ REGISTER TOGGLES ============
    AutomaticallyTab.createToggle(
        "Chop Trees",
        "Chops Resource='Tree' within " .. FARM_RANGE .. "s · Requires HELD Axe",
        function(state)
            autoFarmTreesActive = state
            currentWeaponName = "None"
            lastHoldNotify = 0
            notify("Auto Farm", "Trees: " .. (state and "ON" or "OFF"), 2, state and "success" or "info")
            startTreeLoop()
        end
    )

    AutomaticallyTab.createToggle(
        "Kill Enemy",
        "Attacks NPCs within " .. FARM_RANGE .. "s · Axe / Trident / Obsidiron Hammer",
        function(state)
            autoFarmNpcActive = state
            currentWeaponName = "None"
            lastHoldNotify = 0
            notify("Auto Farm", "NPCs: " .. (state and "ON" or "OFF"), 2, state and "success" or "info")
            startNpcLoop()
        end
    )
end

IOHUB_AutoFarm()






-- ============================================================
-- SECTION 4 → AUTO PLANT SAPLING (Hikaw Pattern + Wait for Complete)
-- ============================================================
AutomaticallyTab.createToggle(
    "Plant Sapling Circle",
    "Hikaw/gate pattern around MainFire · Waits for enough saplings · One by one",
    (function()
        local active = false
        local taskHandle = nil
        local currentIndex = 1
        local lastNeedNotify = -1

        -- ============ CONFIG ============
        local PLANT_RADIUS     = 50
        local PLANT_SPACING    = 3
        local PLANT_DELAY      = 0.15
        local GAP_DEGREES      = 60
        local GAP_CENTER_ANGLE = 90
        local EXTEND_SIDES     = 3    -- 🔥 3 extra saplings per side (narrows doorway)

        -- ============ HELPERS ============
        local function isSaplingObject(obj)
            if not obj then return false end
            if not (obj:IsA("Model") or obj:IsA("Tool")) then return false end
            local n = obj.Name
            if n == "Snowy Sapling" then return true end
            return string.find(string.lower(n), "sapling", 1, true) ~= nil
        end

        local function collectSaplings()
            local seen = {}
            local list = {}

            local function add(obj)
                if not obj or seen[obj] then return end
                if isSaplingObject(obj) then
                    seen[obj] = true
                    list[#list + 1] = obj
                end
            end

            local items = workspace:FindFirstChild("Items")
            if items then
                for _, item in ipairs(items:GetChildren()) do add(item) end
            end

            local plr = game:GetService("Players").LocalPlayer
            local backpack = plr:FindFirstChild("Backpack")
            if backpack then
                for _, item in ipairs(backpack:GetChildren()) do add(item) end
            end

            local inventory = plr:FindFirstChild("Inventory")
            if inventory then
                for _, item in ipairs(inventory:GetDescendants()) do add(item) end
            end

            local char = plr.Character
            if char then
                for _, item in ipairs(char:GetChildren()) do add(item) end
            end

            if getnilinstances then
                local ok, nilList = pcall(getnilinstances)
                if ok and type(nilList) == "table" then
                    for _, obj in ipairs(nilList) do add(obj) end
                end
            end

            return list
        end

        local function countSaplings()
            return #collectSaplings()
        end

        local function findSapling()
            local list = collectSaplings()
            return list[1]
        end

        local function getFirePosition()
            local map = workspace:FindFirstChild("Map")
            local camp = map and map:FindFirstChild("Campground")
            local fire = camp and camp:FindFirstChild("MainFire")
            if fire then
                if fire.PrimaryPart then return fire.PrimaryPart.Position end
                local part = fire:FindFirstChildWhichIsA("BasePart")
                if part then return part.Position end
            end
            if CAMPFIRE_CF and CAMPFIRE_CF.Position then
                return CAMPFIRE_CF.Position
            end
            return nil
        end

        local function snapToGround(pos)
            local map = workspace:FindFirstChild("Map")
            local ground = map and map:FindFirstChild("Ground")
            local params = RaycastParams.new()
            if ground then
                params.FilterDescendantsInstances = { ground }
                params.FilterType = Enum.RaycastFilterType.Include
            elseif map then
                params.FilterDescendantsInstances = { map }
                params.FilterType = Enum.RaycastFilterType.Include
            end
            params.IgnoreWater = true
            local result = workspace:Raycast(pos + Vector3.new(0, 50, 0), Vector3.new(0, -200, 0), params)
            return result and result.Position or pos
        end


        local function hikawPoints(center, r, step, gapDeg, gapCenterDeg, extendSides)
            gapDeg        = gapDeg or 60
            gapCenterDeg  = gapCenterDeg or 90
            extendSides   = extendSides or 0

            local gapRad    = math.rad(gapDeg)
            local centerRad = math.rad(gapCenterDeg)

            -- 🔥 Angular extension per side = N saplings × (spacing / radius)
            local angStep = step / r
            local extRad  = extendSides * angStep

            local arcStart = centerRad + gapRad / 2 - extRad
            local arcEnd   = centerRad + 2 * math.pi - gapRad / 2 + extRad

            -- Safety: cap kung sumobra sa full circle
            if (arcEnd - arcStart) > (2 * math.pi - 0.04) then
                arcStart = centerRad + 0.02
                arcEnd   = centerRad + 2 * math.pi - 0.02
            end

            local arcLength = arcEnd - arcStart
            local arcStuds  = r * arcLength
            local n = math.max(3, math.floor(arcStuds / step))

            local pts = {}
            for i = 1, n do
                local a = arcStart + (i - 1) / (n - 1) * arcLength
                table.insert(pts, Vector3.new(
                    center.X + math.cos(a) * r,
                    center.Y,
                    center.Z + math.sin(a) * r
                ))
            end
            return pts
        end
        local hikawPoint = hikawPoints

        local function deepFind(root, name)
            local direct = root:FindFirstChild(name, true)
            if direct then return direct end
            for _, d in ipairs(root:GetDescendants()) do
                if d.Name == name then return d end
            end
            return nil
        end

        local function getPlantRemote()
            local rs = game:GetService("ReplicatedStorage")
            local re = rs:FindFirstChild("RemoteEvents")
            local r = re and re:FindFirstChild("RequestPlantItem")
            if r then return r end
            return deepFind(rs, "RequestPlantItem")
        end

        local function plantOne(pos, sapling)
            if not sapling then return false, "no sapling" end
            local groundPos = snapToGround(pos)

            local plantRemote = getPlantRemote()
            if not plantRemote then return false, "RequestPlantItem not found" end

            if plantRemote:IsA("RemoteFunction") then
                local ok, err = pcall(function()
                    plantRemote:InvokeServer(sapling, groundPos)
                end)
                return ok, err
            elseif plantRemote:IsA("RemoteEvent") or plantRemote.FireServer then
                local ok, err = pcall(function()
                    plantRemote:FireServer(sapling, groundPos)
                end)
                return ok, err
            end
            return false, "unsupported remote class: " .. plantRemote.ClassName
        end

        -- ============ TOGGLE CALLBACK ============
        return function(state)
            active = state

            if taskHandle then
                task.cancel(taskHandle)
                taskHandle = nil
            end

            if not state then
                notify("Auto Plant", "OFF (Progress: " .. currentIndex .. ")", 2, "info")
                return
            end

            local center = getFirePosition()
            if not center then
                notify("Auto Plant", "❌ Fire position not found", 2, "error")
                active = false
                return
            end

            -- 🔥 EXTEND_SIDES passed here
            local positions = hikawPoints(
                center, PLANT_RADIUS, PLANT_SPACING,
                GAP_DEGREES, GAP_CENTER_ANGLE, EXTEND_SIDES
            )
            local totalPositions = #positions
            if totalPositions == 0 then
                notify("Auto Plant", "❌ Pattern has 0 positions", 2, "error")
                active = false
                return
            end

            if currentIndex > totalPositions then currentIndex = 1 end
            local remaining = totalPositions - (currentIndex - 1)
            local available = countSaplings()

            if available < remaining then
                lastNeedNotify = remaining - available
                notify("Auto Plant",
                    "⏳ Waiting sapling · Have " .. available .. "/" .. remaining ..
                    " · Need " .. (remaining - available) .. " more", 4, "warning")
            else
                lastNeedNotify = 0
                notify("Auto Plant",
                    "🌱 Ready · Have " .. available .. "/" .. remaining .. " saplings", 3, "success")
            end

            if currentIndex > 1 then
                notify("Auto Plant", "🌱 Resume · " .. currentIndex .. "/" .. totalPositions, 2, "info")
            end

            taskHandle = task.spawn(function()
                while active do
                    local centerNow = getFirePosition()
                    if not centerNow then
                        task.wait(1)
                        continue
                    end

                    -- 🔥 EXTEND_SIDES passed here too
                    local positionsNow = hikawPoints(
                        centerNow, PLANT_RADIUS, PLANT_SPACING,
                        GAP_DEGREES, GAP_CENTER_ANGLE, EXTEND_SIDES
                    )
                    local totalNow = #positionsNow

                    if currentIndex > totalNow then currentIndex = 1 end

                    local remainingNow = totalNow - (currentIndex - 1)
                    local availableNow = countSaplings()

                    if availableNow < remainingNow then
                        local need = remainingNow - availableNow
                        if need ~= lastNeedNotify then
                            lastNeedNotify = need
                            notify("Auto Plant",
                                "⏳ Waiting sapling · Need " .. need .. " more (" ..
                                availableNow .. "/" .. remainingNow .. ")", 3, "info")
                        end
                        task.wait(2)
                        continue
                    end

                    lastNeedNotify = 0

                    local planted = 0
                    for i = currentIndex, totalNow do
                        if not active then break end

                        local sapling = findSapling()
                        if not sapling then break end

                        local ok = plantOne(positionsNow[i], sapling)
                        if ok then
                            planted = planted + 1
                            currentIndex = i + 1
                            task.wait(PLANT_DELAY)
                        else
                            break
                        end
                    end

                    if planted > 0 then
                        notify("Auto Plant",
                            "🌱 +" .. planted .. " (" .. (currentIndex - 1) .. "/" .. totalNow .. ")",
                            2, "success")
                    end

                    if currentIndex > totalNow then
                        notify("Auto Plant", "✅ Hikaw Complete! " .. totalNow .. " saplings planted", 3, "success")
                        currentIndex = 1
                        task.wait(3)
                    end

                    task.wait(1)
                end
            end)
        end
    end)()
)




-- ============================================================
-- SECTION -> AUTO EAT FOODS (IIFE - Fully Isolated Scope)
-- ============================================================
PlayerTab.createToggle(
    "Eat when Hungry",
    "Brings food to player (drag+stop) then consumes — works at any distance",
    (function()
        -- 🔥 LAHAT NAKA-LOOB SA CLOSURE — walang collision sa ibang sections
        local autoEatActive = false
        local autoEatTask = nil
        local autoEatFeeding = false

        -- ============ CONFIG ============
        local HUNGER_TRIGGER_SCALE = 0.05
        local HUNGER_FULL_SCALE = 1.00
        local AUTO_EAT_INTERVAL = 0.01
        local PER_ITEM_COOLDOWN = 0.01
        local NOTIFY_COOLDOWN = 0.5

        local TELEPORT_HEIGHT = 5
        local TELEPORT_SYNC_DELAY = 0.05
        local DRAG_DELAY = 0.01
        local STOP_DRAG_DELAY = 0.01

        local FOOD_PRIORITY = {
            "Carrot", "Stew", "Cooked Steak", "Berry", "Apple",
            "Cooked Morsel", "Chilli", "Cooked Mackerel", "Meat? Sandwich",
            "Strawberry", "Pumpkin","Corn","Cooked Ribs","Hearty Stew",
            "Seafood Chowder","Steak Dinner","Pumpkin Soup",
            "BBQ Ribs","Carrot Cake","Jar o' Jelly","Cooked Salmon",
            "Cooked Clownfish","Jellyfish","Cooked Char",
            "Cooked Eel","Cooked Swordfish","Cooked Shark",
            "Cooked Lava Eel","Cooked Lionfish","Candy Apple",
            "Candy Corn","Pumpkin Pie", "Cotton Candy",
        }

        local FOOD_NAME_SET = {}
        for _, n in ipairs(FOOD_PRIORITY) do FOOD_NAME_SET[n] = true end

        local FOOD_PRIORITY_INDEX = {}
        for i, n in ipairs(FOOD_PRIORITY) do FOOD_PRIORITY_INDEX[n] = i end

        local lastConsumeAttempt = setmetatable({}, { __mode = "k" })
        local lastNotifyTime = 0
        local lastNotifyKey = ""

        -- ============ HELPERS (ALL LOCAL SA IIFE) ============
        local function notifyEat(key, title, msg, dur, kind)
            local now = os.clock()
            if key == lastNotifyKey and (now - lastNotifyTime) < NOTIFY_COOLDOWN then return end
            lastNotifyKey = key
            lastNotifyTime = now
            notify(title, msg, dur, kind)
        end

        local function getHunger()
            local player = game:GetService("Players").LocalPlayer
            local playerGui = player and player:FindFirstChildOfClass("PlayerGui")
            if not playerGui then return nil end
            local iface = playerGui:FindFirstChild("Interface")
            local statBars = iface and iface:FindFirstChild("StatBars")
            local hungerBar = statBars and statBars:FindFirstChild("HungerBar")
            local bar = hungerBar and hungerBar:FindFirstChild("Bar")
            if not bar or not bar:IsA("GuiObject") then return nil end
            return bar.Size.X.Scale
        end

        local function getRemotes()
            local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
            if not remoteEvents then return nil, nil, nil end
            return remoteEvents:FindFirstChild("RequestConsumeItem"),
                   remoteEvents:FindFirstChild("RequestStartDraggingItem"),
                   remoteEvents:FindFirstChild("StopDraggingItem")
        end

        local function isInsideLandmarks(instance)
            local landmarksFolder = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Landmarks")
            return landmarksFolder ~= nil and instance ~= nil and instance:IsDescendantOf(landmarksFolder)
        end

        local function forceRelease(item)
            local char = game:GetService("Players").LocalPlayer.Character
            if not char then return end
            
            for _, desc in ipairs(item:GetDescendants()) do
                if desc:IsA("Weld") or desc:IsA("WeldConstraint") or desc:IsA("Motor6D") or desc:IsA("Snap") then
                    local p0, p1 = desc.Part0, desc.Part1
                    local p0In = p0 and p0:IsDescendantOf(char)
                    local p1In = p1 and p1:IsDescendantOf(char)
                    if p0In or p1In then
                        pcall(function() desc:Destroy() end)
                    end
                end
            end
            
            for _, desc in ipairs(item:GetDescendants()) do
                if desc:IsA("AlignPosition") or desc:IsA("AlignOrientation") then
                    local a0, a1 = desc.Attachment0, desc.Attachment1
                    local a0In = a0 and a0:IsDescendantOf(char)
                    local a1In = a1 and a1:IsDescendantOf(char)
                    if a0In or a1In then
                        pcall(function() desc:Destroy() end)
                    end
                end
            end
            
            for _, desc in ipairs(item:GetDescendants()) do
                if desc:IsA("BasePart") then
                    pcall(function()
                        desc.Anchored = false
                        desc.CanCollide = true
                        desc.AssemblyLinearVelocity = Vector3.zero
                        desc.AssemblyAngularVelocity = Vector3.zero
                    end)
                end
            end
            
            task.wait(0.05)
        end

        local function getFruitAndBush(item)
            local itemsFolder = workspace:FindFirstChild("Items")
            if not item or not itemsFolder or not item:IsDescendantOf(itemsFolder) then return nil, nil end
            if isInsideLandmarks(item) then return nil, nil end
            if not item:IsA("Model") then return item, nil end

            local nameLower = string.lower(item.Name)
            if nameLower == "berry bush" or string.find(nameLower, "bush", 1, true) then return nil, nil end

            local fruit = item:FindFirstChild("Handle")
                or item:FindFirstChild("Fruit")
                or item:FindFirstChild("Berry")

            if not fruit or not fruit:IsA("BasePart") then return item, nil end

            local bush = nil
            for _, child in ipairs(item:GetChildren()) do
                if child ~= fruit and child:IsA("BasePart") then
                    local cn = string.lower(child.Name)
                    if string.find(cn, "bush", 1, true) or string.find(cn, "tree", 1, true)
                        or string.find(cn, "stem", 1, true) or string.find(cn, "plant", 1, true)
                        or string.find(cn, "leaf", 1, true) or string.find(cn, "leaves", 1, true)
                        or string.find(cn, "branch", 1, true) or string.find(cn, "trunk", 1, true) then
                        bush = child
                        break
                    end
                end
            end

            if bush then return fruit, bush end
            return item, nil
        end

        local function destroyWeldBetween(partA, partB, model)
            for _, desc in ipairs(model:GetDescendants()) do
                if desc:IsA("Weld") or desc:IsA("WeldConstraint") or desc:IsA("Motor6D") then
                    local p0, p1 = desc.Part0, desc.Part1
                    if (p0 == partA and p1 == partB) or (p0 == partB and p1 == partA) then
                        pcall(function() desc:Destroy() end)
                    end
                end
            end
        end

        local function smartMove(item, targetCF)
            if not item or not item.Parent or isInsideLandmarks(item) then return false end

            local fruit, bush = getFruitAndBush(item)
            if not fruit and not bush then return false end

            if bush then
                local originalBushCF = bush.CFrame
                destroyWeldBetween(fruit, bush, item)
                if fruit and fruit:IsA("BasePart") then fruit.CFrame = targetCF end
                task.wait(0.05)
                if bush and bush.Parent then
                    pcall(function() bush.CFrame = originalBushCF end)
                end
            else
                if item:IsA("Model") then item:PivotTo(targetCF)
                elseif item:IsA("BasePart") then item.CFrame = targetCF end
            end
            return true
        end

        local function collectAll()
            local candidates = {}
            local now = os.clock()
            
            local itemsFolder = workspace:FindFirstChild("Items")
            if itemsFolder then
                for _, item in ipairs(itemsFolder:GetChildren()) do
                    if FOOD_NAME_SET[item.Name] and (item:IsA("Model") or item:IsA("BasePart")) then
                        if not isInsideLandmarks(item) then
                            local lastTime = lastConsumeAttempt[item]
                            if not lastTime or (now - lastTime) >= PER_ITEM_COOLDOWN then
                                table.insert(candidates, {instance = item, name = item.Name})
                            end
                        end
                    end
                end
            end
            
            table.sort(candidates, function(a, b)
                return (FOOD_PRIORITY_INDEX[a.name] or 999) < (FOOD_PRIORITY_INDEX[b.name] or 999)
            end)
            
            return candidates
        end

        local function consumeOne()
            local player = game:GetService("Players").LocalPlayer
            local hrp = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if not hrp then return false, "No HRP" end

            local consumeRemote, startDrag, stopDrag = getRemotes()
            if not consumeRemote then return false, "No remote" end

            local candidates = collectAll()
            if #candidates == 0 then return false, "No food in Items" end

            for _, entry in ipairs(candidates) do
                local item = entry.instance
                if item and item.Parent ~= nil then
                    lastConsumeAttempt[item] = os.clock()
                    
                    forceRelease(item)
                    
                    local targetCF = hrp.CFrame + Vector3.new(0, TELEPORT_HEIGHT, 0)
                    if not smartMove(item, targetCF) then continue end
                    task.wait(TELEPORT_SYNC_DELAY)
                    
                    if startDrag then
                        pcall(function() startDrag:FireServer(item) end)
                        task.wait(DRAG_DELAY)
                    end
                    
                    if stopDrag then
                        pcall(function() stopDrag:FireServer(item) end)
                        task.wait(STOP_DRAG_DELAY)
                    end
                    
                    local ok = pcall(function()
                        return consumeRemote:InvokeServer(item)
                    end)
                    
                    if ok then
                        return true, entry.name
                    end
                end
            end
            
            return false, "Consume failed"
        end

        local function startLoop()
            if autoEatTask then task.cancel(autoEatTask); autoEatTask = nil end
            autoEatFeeding = false
            
            if not autoEatActive then return end
            
            autoEatTask = task.spawn(function()
                while autoEatActive do
                    local scale = getHunger()
                    if scale ~= nil then
                        if not autoEatFeeding then
                            if scale <= (HUNGER_TRIGGER_SCALE + 1e-4) then
                                autoEatFeeding = true
                                notifyEat("start", "Auto Eat", "Hunger low, feeding...", 2, "info")
                            end
                        else
                            if scale >= (HUNGER_FULL_SCALE - 1e-4) then
                                autoEatFeeding = false
                                notifyEat("full", "Auto Eat", "Full (busog), paused.", 2, "success")
                            end
                        end
                        
                        if autoEatFeeding then
                            local ate, foodName = consumeOne()
                            if ate and foodName then
                                notifyEat("ate_" .. foodName, "Auto Eat", "Consumed: " .. foodName, 1.5, "success")
                            end
                        end
                    end
                    task.wait(AUTO_EAT_INTERVAL)
                end
            end)
        end

        -- 🔥 Expose test function sa labas via _G or similar
        _G._eatTestOne = function()
            return consumeOne()
        end

        -- Return the toggle callback
        return function(state)
            autoEatActive = state
            lastNotifyKey = ""
            notify("Auto Eat", "Auto Eat: " .. (state and "ON" or "OFF"), 2, state and "success" or "info")
            startLoop()
        end
    end)()
)

-- ============================================================
-- SECTION 4 → AUTO COLLECT COIN SACK / STACK (All-in-Items + TP)
-- ============================================================
AutomaticallyTab.createToggle(
    "Collect Coin Sack",
    "Finds ALL Coin Sack / Coin Stack in workspace.Items → TP to player → collect",
    (function()
        local autoCollectCoinsActive = false
        local autoCollectCoinsTask = nil

        -- ============ CONFIG ============
        -- 🔥 Support parehong names (baka "Coin Sack" o "Coin Stack")
        local TARGET_NAMES        = { "Coin Sack", "Coin Stack" }
        local TARGET_NAME_SET     = {}
        for _, n in ipairs(TARGET_NAMES) do TARGET_NAME_SET[n] = true end

        local COIN_COLLECT_DELAY   = 0.05
        local TELEPORT_HEIGHT      = 10
        local TELEPORT_SYNC_DELAY  = 0.05
        local LOOP_DELAY           = 0.5
        local FAILED_COOLDOWN      = 3.0
        local SCAN_NIL_INSTANCES   = false

        local coinCollectCount = 0
        local failedCooldown = setmetatable({}, { __mode = "k" })
        local lastNotifyTime = 0
        local lastNotifyKey = ""

        local function notifyThrottled(key, title, msg, dur, kind)
            local now = os.clock()
            if key == lastNotifyKey and (now - lastNotifyTime) < 0.5 then return end
            lastNotifyKey = key
            lastNotifyTime = now
            notify(title, msg, dur, kind)
        end

        local function _coinTeleportAbovePlayer(item, hrp)
            if not item or not hrp then return false end
            local targetCF = hrp.CFrame + Vector3.new(0, TELEPORT_HEIGHT, 0)
            local ok = pcall(function()
                if item:IsA("Model") then
                    item:PivotTo(targetCF)
                elseif item:IsA("BasePart") then
                    item.CFrame = targetCF
                end
            end)
            return ok
        end

        -- 🔥 NO RANGE — hanapin LAHAT sa workspace.Items
        local function _coinFindAll()
            local found = {}
            local seen  = {}
            local now   = os.clock()

            local function checkCoin(obj)
                if seen[obj] then return end
                seen[obj] = true

                -- Skip kung na-fail kamakailan
                local lastFail = failedCooldown[obj]
                if lastFail and (now - lastFail) < FAILED_COOLDOWN then
                    return
                end

                table.insert(found, obj)
            end

            -- 1) workspace.Items (lahat, walang distance check)
            local itemsFolder = workspace:FindFirstChild("Items")
            if itemsFolder then
                for _, item in ipairs(itemsFolder:GetChildren()) do
                    if TARGET_NAME_SET[item.Name] then
                        checkCoin(item)
                    end
                end
            end

            -- 2) Nil instances (optional)
            if SCAN_NIL_INSTANCES and getnilinstances then
                local ok, nilInstances = pcall(getnilinstances)
                if ok and nilInstances then
                    for _, obj in ipairs(nilInstances) do
                        if TARGET_NAME_SET[obj.Name] and not seen[obj] then
                            checkCoin(obj)
                        end
                    end
                end
            end

            return found
        end

        return function(state)
            autoCollectCoinsActive = state

            if autoCollectCoinsTask then
                task.cancel(autoCollectCoinsTask)
                autoCollectCoinsTask = nil
            end

            if not state then
                notify("Coin Sack", "OFF — " .. coinCollectCount .. " collected", 2, "info")
                return
            end

            coinCollectCount = 0
            lastNotifyKey = ""
            failedCooldown = setmetatable({}, { __mode = "k" })

            autoCollectCoinsTask = task.spawn(function()
                while autoCollectCoinsActive do
                    local player = game:GetService("Players").LocalPlayer
                    local char = player.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")

                    if hrp then
                        local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
                        local collectRemote = remoteEvents and remoteEvents:FindFirstChild("RequestCollectCoints")

                        if collectRemote then
                            local coinSacks = _coinFindAll()

                            if #coinSacks > 0 then
                                for _, item in ipairs(coinSacks) do
                                    if not autoCollectCoinsActive then break end

                                    -- Step 1: Teleport client-side sa player
                                    _coinTeleportAbovePlayer(item, hrp)
                                    task.wait(TELEPORT_SYNC_DELAY)

                                    -- Step 2: Fire collect
                                    local ok = pcall(function()
                                        collectRemote:InvokeServer(item)
                                    end)

                                    task.wait(COIN_COLLECT_DELAY)

                                    -- Step 3: Verify (nawala na ba from Items?)
                                    local stillThere = item and item.Parent ~= nil
                                    if ok and not stillThere then
                                        coinCollectCount = coinCollectCount + 1
                                    else
                                        -- 🔥 FAILED → cooldown para hindi spam next cycle
                                        failedCooldown[item] = os.clock()
                                    end
                                end
                            end
                        end
                    end

                    task.wait(LOOP_DELAY)
                end
            end)
        end
    end)()
)





--[[
function IOHUB_AutoDelete()
    local active = false
    local connections = {}
    local pendingQueue = {}
    local processing = false
    local targetSignatures = {}
    local warnedOnce = {}

    local PROTECTED = {
        Map = true, Landmarks = true, Foliage = true, Workspace = true,
    }

    -- ============ DIRECT TARGETS ============
    local TARGETS = {
        { parent = "Foliage",   name = "Dead Shrub Dead" },
        { parent = "Foliage",   name = "Shrub Small" },
        { parent = "Foliage",   name = "Fairy Bush" },
        { parent = "Foliage",   name = "Snow Bush" },
        { parent = "Foliage",   name = "SnowStoneTall" },
        { parent = "Foliage",   name = "SnowStoneSmall" },
        { parent = "Landmarks", name = "Log Cabins" },
        { parent = "Landmarks", name = "Bunny Burrow" },
        { parent = "Landmarks", name = "Hut" },
        { parent = "Landmarks", name = "Hollow Log" },
        { parent = "Map",       name = "Snow" },
    }

    local DIRECT_NAME_SET = {}
    for _, t in ipairs(TARGETS) do
        DIRECT_NAME_SET[t.name] = true
    end

    -- ============ CHILDREN TARGETS (mixed name/index path) ============
    local CHILDREN_TARGETS = {
        { segments = {"Map","Landmarks","Stronghold","Building","Floor2", 3},        label = "Stronghold.Building.Floor2[3]" },
        { segments = {"Map","Landmarks","Stronghold","Building","Floor2", 5},        label = "Stronghold.Building.Floor2[5]" },
        { segments = {"Map","Landmarks","Stronghold","Building","Floor2","Part"},    label = "Stronghold.Building.Floor2.Part" },
        { segments = {"Map","Landmarks", 509, "Cabin", 43},                          label = "Landmarks[509].Cabin[43]" },
        { segments = {"Map","Landmarks", 509, "Cabin", 70},                          label = "Landmarks[509].Cabin[70]" },
        { segments = {"Map","Landmarks","Logging Camp","Cabin","Part"},              label = "LoggingCamp.Cabin.Part" },
        { segments = {"Map","Landmarks","Logging Camp","Cabin", 34},                 label = "LoggingCamp.Cabin[34]" },
        { segments = {"Map","Landmarks","Logging Camp","Cabin", 42},                 label = "LoggingCamp.Cabin[42]" },
        { segments = {"Map","Landmarks","Research Facility","Building", 115},        label = "ResearchFacility.Building[115]" },
        { segments = {"Map","Landmarks","Reindeer Mail Rescue","Cat Flap House",47}, label = "ReindeerMailRescue.CatFlapHouse[47]" },
        { segments = {"Map","Landmarks","Reindeer Mail Rescue","Cat Flap House",38}, label = "ReindeerMailRescue.CatFlapHouse[38]" },
        { segments = {"Map","Landmarks", 358, "Cat Flap House", 65},                 label = "Landmarks[358].CatFlapHouse[65]" },
        { segments = {"Map","Landmarks", 652, "Cat Flap House", 13},                 label = "Landmarks[652].CatFlapHouse[13]" },
    }

    -- ============ HELPERS ============
    local function getPos(obj)
        if not obj then return nil end
        if obj:IsA("BasePart") then return obj.Position end
        if obj:IsA("Model") then
            local ok, cf = pcall(function() return obj:GetPivot() end)
            if ok and cf then return cf.Position end
        end
        return nil
    end

    local function getParentFolder(parentName)
        local map = workspace:FindFirstChild("Map")
        if not map then return nil end
        if parentName == "Map" then return map end
        return map:FindFirstChild(parentName)
    end

    local function resolveSegments(segments)
        local cur = workspace
        for _, seg in ipairs(segments) do
            if type(seg) == "number" then
                cur = cur:GetChildren()[seg]
            else
                cur = cur:FindFirstChild(seg)
            end
            if not cur then return nil end
        end
        return cur
    end

    local function destroyObject(obj, label)
        if not obj or not obj.Parent or PROTECTED[obj.Name] then return false end
        local ok = pcall(function() obj:Destroy() end)
        if ok then
            print("[Auto Delete] 💥 Destroyed: " .. tostring(label) .. " => " .. obj.Name .. " (" .. obj.ClassName .. ")")
            return true
        end
        return false
    end

    -- ============ SIGNATURE SEARCH (survives index shift) ============
    local function captureSignature(target, obj)
        local pos = getPos(obj)
        local parent = obj.Parent
        local parentUID = parent and parent:GetAttribute("UID") or nil
        local parentPos = getPos(parent)
        return {
            label      = target.label,
            name       = obj.Name,
            class      = obj.ClassName,
            position   = pos,
            parentName = parent and parent.Name or nil,
            parentUID  = parentUID,
            parentPos  = parentPos,
        }
    end

    local function findParentBySignature(sig)
        local map = workspace:FindFirstChild("Map")
        local landmarks = map and map:FindFirstChild("Landmarks")
        if not landmarks then return nil end

        -- 1) By UID attribute (most stable if present)
        if sig.parentUID ~= nil then
            for _, g in ipairs(landmarks:GetChildren()) do
                if g:GetAttribute("UID") == sig.parentUID then
                    return g
                end
            end
        end

        -- 2) By parent name + position proximity
        if sig.parentName then
            local best, bestDist = nil, 8
            for _, g in ipairs(landmarks:GetChildren()) do
                if g.Name == sig.parentName then
                    local p = getPos(g)
                    if p and sig.parentPos then
                        local d = (p - sig.parentPos).Magnitude
                        if d < bestDist then
                            bestDist = d
                            best = g
                        end
                    end
                end
            end
            if best then return best end
        end

        return nil
    end

    local function findChildBySignature(sig)
        local candidates = {}
        local parent = findParentBySignature(sig)
        if parent then
            table.insert(candidates, parent)
        else
            -- Fallback: search all Landmarks descendants matching name/class/pos (only when needed)
            local map = workspace:FindFirstChild("Map")
            local landmarks = map and map:FindFirstChild("Landmarks")
            if not landmarks then return nil end
            for _, desc in ipairs(landmarks:GetDescendants()) do
                if desc.Name == sig.name and desc.ClassName == sig.class and desc ~= landmarks then
                    local p = getPos(desc)
                    if p and sig.position then
                        if (p - sig.position).Magnitude <= 4 then
                            return desc
                        end
                    else
                        return desc
                    end
                end
            end
            return nil
        end

        for _, root in ipairs(candidates) do
            -- Direct children first
            for _, c in ipairs(root:GetChildren()) do
                if c.Name == sig.name and c.ClassName == sig.class then
                    local p = getPos(c)
                    if (not p) or (not sig.position) or (p - sig.position).Magnitude <= 4 then
                        return c
                    end
                end
            end
            -- Descendants fallback within parent
            for _, desc in ipairs(root:GetDescendants()) do
                if desc.Name == sig.name and desc.ClassName == sig.class then
                    local p = getPos(desc)
                    if (not p) or (not sig.position) or (p - sig.position).Magnitude <= 4 then
                        return desc
                    end
                end
            end
        end

        return nil
    end

    -- ============ DESTROY PASSES ============
    local function destroyDirectMatches(target)
        local parent = getParentFolder(target.parent)
        if not parent then return 0 end
        local found = {}
        for _, obj in ipairs(parent:GetChildren()) do
            if obj.Name == target.name and not PROTECTED[obj.Name] then
                table.insert(found, obj)
            end
        end
        local count = 0
        for _, obj in ipairs(found) do
            if destroyObject(obj, "Direct:" .. target.name) then
                count = count + 1
            end
        end
        return count
    end

    local function destroyChildrenMatches(onlyTarget)
        local list = onlyTarget and { onlyTarget } or CHILDREN_TARGETS
        local total = 0

        for _, target in ipairs(list) do
            local sig = targetSignatures[target.label]
            local obj = nil

            if sig then
                obj = findChildBySignature(sig)
            else
                -- First time: resolve by original segments
                obj = resolveSegments(target.segments)
                if obj and not PROTECTED[obj.Name] then
                    targetSignatures[target.label] = captureSignature(target, obj)
                    print(string.format("[Auto Delete] 📝 Captured: %s => %s/%s",
                        target.label, obj.Name, obj.ClassName))
                end
            end

            if obj and obj.Parent and not PROTECTED[obj.Name] then
                -- Verify signature kung may captured na
                if not sig or (obj.Name == sig.name and obj.ClassName == sig.class) then
                    if destroyObject(obj, target.label) then
                        total = total + 1
                    end
                end
            end
        end

        return total
    end

    local function destroyPass()
        local total = 0
        total = total + destroyChildrenMatches()
        for _, t in ipairs(TARGETS) do
            total = total + destroyDirectMatches(t)
        end
        return total
    end

    -- ============ EVENT-DRIVEN QUEUE ============
    local function queueDescendant(desc)
        if not active then return end
        -- Quick name filter para hindi lahat ng spawn pumasok
        if desc.Name == "Part" or desc.Name == "Snow" or DIRECT_NAME_SET[desc.Name]
            or desc.Name == "Cabin" or desc.Name == "Cat Flap House" or desc.Name == "Floor2" then
            table.insert(pendingQueue, desc)
        end
    end

    local function processQueue()
        if processing or not active then return end
        processing = true
        task.spawn(function()
            while active and #pendingQueue > 0 do
                local batch = {}
                for _ = 1, math.min(10, #pendingQueue) do
                    local d = table.remove(pendingQueue, 1)
                    if d then table.insert(batch, d) end
                end
                for _, desc in ipairs(batch) do
                    if desc.Parent then
                        -- Check direct targets
                        if DIRECT_NAME_SET[desc.Name] then
                            -- Verify parent folder matches
                            for _, t in ipairs(TARGETS) do
                                if t.name == desc.Name then
                                    local p = getParentFolder(t.parent)
                                    if p and desc:IsDescendantOf(p) then
                                        destroyObject(desc, "Event:" .. desc.Name)
                                    end
                                end
                            end
                        end
                        -- Check children targets (kung kamag-anak ng relevant parent)
                        if desc.Name == "Part" or desc.Name == "Wedge" or desc.Name == "Door" or desc.Name == "WedgePart" then
                            for label, sig in pairs(targetSignatures) do
                                if desc.Name == sig.name and desc.ClassName == sig.class then
                                    local pos = getPos(desc)
                                    if (not pos) or (not sig.position) or (pos - sig.position).Magnitude <= 4 then
                                        destroyObject(desc, label)
                                        break
                                    end
                                end
                            end
                        end
                    end
                end
                task.wait(0.05)
            end
            processing = false
        end)
    end

    -- ============ TOGGLE REGISTRATION ============
    AutomaticallyTab.createToggle(
        "Delete Extra Objects",
        "Event-driven delete (lag-free) · Auto-catches respawns",
        function(state)
            active = state

            -- Disconnect old listeners
            for _, conn in ipairs(connections) do
                pcall(function() conn:Disconnect() end)
            end
            connections = {}
            pendingQueue = {}
            warnedOnce = {}

            if not active then
                notify("Auto Delete", "🛑 OFF — watcher stopped", 2, "info")
                return
            end

            -- Initial sweep
            local initial = destroyPass()
            if initial > 0 then
                notify("Auto Delete", "💥 ON — deleted " .. initial .. " objects", 2, "success")
            else
                notify("Auto Delete", "✅ ON — watching for respawns (event-driven)", 2, "info")
            end

            -- Event-driven listener (debounced queue)
            local map = workspace:FindFirstChild("Map")
            if map then
                table.insert(connections, map.DescendantAdded:Connect(function(desc)
                    queueDescendant(desc)
                end))
            end

            -- Gentle fallback sweep every 10s (very light, no warn spam)
            table.insert(connections, task.spawn(function()
                while active do
                    task.wait(10)
                    if not active then break end
                    pcall(destroyPass)
                end
            end))
        end
    )
end

IOHUB_AutoDelete()
--]]


-- 1. CREATE TABS (all 5)
createSidebarTab("Bring Me", "person")
createSidebarTab("Bring Campfire", "flame")
createSidebarTab("Bring Grinder", "box")
createSidebarTab("Tp Chest", "map-pin")
createSidebarTab("Dead Bodies", "skull")

local ItemsMeTab = {}
CreateHeaderDropdown("Bring Me", "Bring to Me", "")(ItemsMeTab)

local ItemsGrinderTab = {}
CreateHeaderDropdown("Bring Grinder", "Bring to Grinder", "")(ItemsGrinderTab)

local ItemsCampfireTab = {}
CreateHeaderDropdown("Bring Campfire", "Bring to Campfire", "")(ItemsCampfireTab)

local ItemsChestsTab = {}
CreateHeaderDropdown("Tp Chest", "Open Chests", "")(ItemsChestsTab)

local ItemsBodiesTab = {}
CreateHeaderDropdown("Dead Bodies", "Dead Bodies", "")(ItemsBodiesTab)

-- ============================================
-- DROPDOWN → PAGE mapping
-- ============================================
local DROPDOWN_TO_PAGE = {
    ["Bring to Me"] = "Bring Me",
    ["Bring to Grinder"] = "Bring Grinder",
    ["Bring to Campfire"] = "Bring Campfire",
    ["Open Chests"] = "Tp Chest",
    ["Dead Bodies"] = "Dead Bodies",
}

-- ============================================
-- CONFIG
-- ============================================
local GRINDER_CF = CFrame.new(20.634, 10.253, -5.371)
local CAMPFIRE_CF = CFrame.new(-0.095, 10.760, 0.167)
local DROP_HEIGHT = 10

-- ============================================
-- BRING ME CATEGORIES (hardcoded targets · folder-filtered)
-- ============================================
local BringMeCategories = {



    { label = "Bring Woods", targets = {
        "Chair","Log",
    }},
    
        { label = "Bring Scrap", targets = {
        "Bolt","Sheet Metal","Cultist Gem","Gem of the Forest Fragment","UFO Junk","UFO Component",
        "Broken Fan","Old Radio","Gears","Broken Microwave","Tyre","Metal Chair",
        "Old Car Engine","Washing Machine","Cultist Experiment","Cultist Prototype","UFO Scrap",
        "Steel Rod",
    }},
    
    { label = "Bring Fire Resources", targets = {
        "Biofuel","Reindeer Poop","Coal","Purple Fur Tuft","Fuel Canister","Oil Barrel","Lumber",
    }},
    
        { label = "Bring Dead Enemy", targets = {
        "Cultist","Crossbow Cultist","Juggernaut Cultist","Cultist King",
        "Poison Spear Jungle Cultist","Blowdart Jungle Cultist","Alien","Elite Alien",
        "Wolf Corpse","Alpha Wolf Corpse","Bear Corpse","Jungle Cultist",
    }},
    

    { label = "Bring Healing", targets = {
        "Bandage","MedKit","Diamond","Candy Cane",
    }},
    
    
    { label = "Bring Food", targets = {
        "Steak","Morsel",
"Carrot","Stew","Cooked Steak","Berry","Apple","Cooked Morsel","Chilli",
        "Cooked Mackerel","Meat? Sandwich","Strawberry","Pumpkin","Corn","Cooked Ribs",
        "Hearty Stew","Seafood Chowder","Steak Dinner","Pumpkin Soup","BBQ Ribs",
        "Carrot Cake","Jar o' Jelly","Cooked Salmon","Cooked Clownfish","Jellyfish",
        "Cooked Char","Cooked Eel","Cooked Swordfish","Cooked Shark","Cooked Lava Eel",
        "Cooked Lionfish","Candy Apple","Candy Corn","Pumpkin Pie","Cotton Candy",
    }},
    
    
    { label = "Bring Weapons", targets = {
        "Old Axe","Good Axe","Ice Axe","Strong Axe","Chainsaw","Admin Axe","Spear",
        "Honey Spear","Hammer","Paint Brush","Morningstar","Katana","Laser Sword",
        "Ice Sword","Trident","Poison Claws","Poison Spear","Infernal Sword",
        "Cultist King Mace","Brutal Battleaxe","Obsidiron Hammer","Scythe",
        "Vampire Scythe","Happy's Scythe","Revolver","Rifle","Tactical Shotgun",
        "Snowball","Frozen Shuriken","Impact Grenade","Kunai","Ray Gun","Laser Cannon",
        "Laser Shotgun","Flamethrower","Blowpipe","Admin Gun","Friendly Gun","Crossbow",
        "Wildfire","Infernal Crossbow","Witch Potion","Bouncing Blade","Potion",
        "Air Rifle","Ice Bow","Snowball Cannon","Ghost Crossbow","Revolver Ammo",
        "Rifle Ammo","Shotgun Ammo","Explosive Revolver Ammo","Explosive Rifle Ammo",
    }},
    
    
    
        { label = "Bring Sack", targets = {
        "Sack","Old Sack","Good Sack","Infernal Sack","Giant Sack","Admin Sack",
    }},
    
    { label = "Bring Rod", targets = {
        "Old Rod","Good Rod","Strong Rod",
    }},
    
    
    { label = "Bring Flute", targets = {
        "Old Taming Flute","Good Taming Flute","Strong Taming Flute","Admin Taming Flute",
    }},
    
    
    { label = "Bring Flashlight", targets = {
        "Old Flashlight","Strong Flashlight","Admin Flashlight",
    }},
    
    
    { label = "Bring Armor", targets = {
        "Leather Body","Poison Armour","Iron Body","Thorn Body","Riot Shield",
        "Alien Armour","Obsidiron Body","Vampire Cloak",
    }},
    
    
    { label = "Bring Boots", targets = {
        "Frog Boots","Obsidiron Boots","Vampire Boots",
    }},
    
    
    { label = "Bring Helmet", targets = {
        "Infernal Helmet","Boar Helmet",
    }},
    
    
    { label = "Bring Pelts", targets = {
        "Bunny Foot","Wolf Pelt","Alpha Wolf Pelt","Bear Pelt","Arctic Fox Pelt",
        "Polar Bear Pelt","Scorpion Shell","Cultist King Antler","Boar Tusk",
        "Blue Frog Leg","Mammoth Tusk",
    }},
    
    
    { label = "Bring Blueprints", targets = {
        "Crafting Blueprint","Defense Blueprint","Furniture Blueprint",
        "Obsidiron Chest Blueprint","Halloween Blueprint",
    }},
    
    { label = "Bring Anvil", targets = {
        "Anvil Front","Anvil Back","Anvil Base",
        "Meteor Anvil Front","Meteor Anvil Back","Meteor Anvil Base",
    }},
    
    
}

-- BAGO — kasama na ang ChristmasPresent1/2
local function isChestItem(itemName)
    local lower = string.lower(itemName)
    return string.find(lower, "chest", 1, true) ~= nil
        or string.find(lower, "christmaspresent", 1, true) ~= nil
end

local function isBodyItem(itemName)
    return string.find(string.lower(itemName), "body") ~= nil
end

-- ============================================
-- RECURSIVE ITEMS SCAN HELPER
-- ============================================
local function getAllItemsInFolder(folder)
    local result = {}
    local function scan(f)
        for _, child in ipairs(f:GetChildren()) do
            if child:IsA("Folder") then
                scan(child)
            else
                table.insert(result, child)
            end
        end
    end
    if folder then scan(folder) end
    return result
end

-- ============================================
-- FORCE RELEASE (with skipWait for batch)
-- ============================================
local function forceRelease(item, skipWait)
    local char = game:GetService("Players").LocalPlayer.Character
    if not char then return end
    
    for _, desc in ipairs(item:GetDescendants()) do
        if desc:IsA("Weld") or desc:IsA("WeldConstraint") or desc:IsA("Motor6D") or desc:IsA("Snap") then
            local part0 = desc.Part0
            local part1 = desc.Part1
            local part0InChar = part0 and char and part0:IsDescendantOf(char)
            local part1InChar = part1 and char and part1:IsDescendantOf(char)
            if part0InChar or part1InChar then
                pcall(function() desc:Destroy() end)
            end
        end
    end
    
    for _, desc in ipairs(item:GetDescendants()) do
        if desc:IsA("AlignPosition") or desc:IsA("AlignOrientation") then
            local att0 = desc.Attachment0
            local att1 = desc.Attachment1
            local att0InChar = att0 and char and att0:IsDescendantOf(char)
            local att1InChar = att1 and char and att1:IsDescendantOf(char)
            if att0InChar or att1InChar then
                pcall(function() desc:Destroy() end)
            end
        end
    end
    
    for _, desc in ipairs(item:GetDescendants()) do
        if desc:IsA("BasePart") then
            pcall(function()
                desc.Anchored = false
                desc.CanCollide = true
                desc.AssemblyLinearVelocity = Vector3.zero
                desc.AssemblyAngularVelocity = Vector3.zero
            end)
        end
    end
    
    if not skipWait then
        task.wait(0.01)
    end
end

-- ============================================
-- SMART MOVE helpers
-- ============================================
local function isInsideLandmarks(instance)
    local landmarksFolder = workspace:FindFirstChild("Map") and workspace.Map:FindFirstChild("Landmarks")
    return landmarksFolder ~= nil and instance ~= nil and instance:IsDescendantOf(landmarksFolder)
end

-- ============================================
-- SMART MOVE (simplified — no bush logic)
-- ============================================
local function smartMove(item, targetCF)
    if not item or not item.Parent or isInsideLandmarks(item) then
        return false
    end

    if item:IsA("Model") then
        item:PivotTo(targetCF)
    elseif item:IsA("BasePart") then
        item.CFrame = targetCF
    end
    return true
end

local function batchDropItemsAtLocation(itemNamesList, targetCF, dropHeight)
    dropHeight = dropHeight or DROP_HEIGHT

    local itemsFolder = workspace:FindFirstChild("Items")
    if not itemsFolder then return 0 end

    local wantedSet = {}
    for _, n in ipairs(itemNamesList) do wantedSet[n] = true end

    local itemsToMove = {}
    for _, item in ipairs(getAllItemsInFolder(itemsFolder)) do
        if item:IsA("Model") and wantedSet[item.Name] and not isInsideLandmarks(item) then
            table.insert(itemsToMove, item)
        end
    end

    if #itemsToMove == 0 then return 0 end

    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local startDragRemote = remoteEvents and remoteEvents:FindFirstChild("RequestStartDraggingItem")
    local stopDragRemote = remoteEvents and remoteEvents:FindFirstChild("StopDraggingItem")

    local dropCF = targetCF + Vector3.new(0, dropHeight, 0)

    -- 🔥 PER-ITEM: full sequence one by one (no lag spike)
    local successCount = 0
    for _, item in ipairs(itemsToMove) do
        if not item.Parent then continue end

        -- Phase 1: Release + teleport THIS item only
        forceRelease(item, true)
        smartMove(item, dropCF)
        task.wait(0.01)

        -- Phase 2: StartDrag THIS item
        if startDragRemote then
            pcall(function() startDragRemote:FireServer(item) end)
            task.wait(0.01)
        end

        -- Phase 3: StopDrag THIS item → falls alone
        if stopDragRemote then
            pcall(function() stopDragRemote:FireServer(item) end)
        end

        successCount = successCount + 1
        task.wait(0.01) -- 🔥 delay between items (staggered falls)
    end

    return successCount
end

local function batchBringItemsToMe(itemNamesList)
    local char = game:GetService("Players").LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return 0 end

    local itemsFolder = workspace:FindFirstChild("Items")
    if not itemsFolder then return 0 end

    local wantedSet = {}
    for _, n in ipairs(itemNamesList) do wantedSet[n] = true end

    local itemsToMove = {}
    for _, item in ipairs(getAllItemsInFolder(itemsFolder)) do
        if item:IsA("Model") and wantedSet[item.Name] and not isInsideLandmarks(item) then
            table.insert(itemsToMove, item)
        end
    end

    if #itemsToMove == 0 then return 0 end

    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local startDragRemote = remoteEvents and remoteEvents:FindFirstChild("RequestStartDraggingItem")
    local stopDragRemote = remoteEvents and remoteEvents:FindFirstChild("StopDraggingItem")

    local targetCF = hrp.CFrame + Vector3.new(0, 10, 0)

    -- 🔥 PER-ITEM: full sequence one by one
    local successCount = 0
    for _, item in ipairs(itemsToMove) do
        if not item.Parent then continue end

        forceRelease(item, true)
        smartMove(item, targetCF)
        task.wait(0.01)

        if startDragRemote then
            pcall(function() startDragRemote:FireServer(item) end)
            task.wait(0.01)
        end

        if stopDragRemote then
            pcall(function() stopDragRemote:FireServer(item) end)
        end

        successCount = successCount + 1
        task.wait(0.1)
    end

    return successCount
end

-- ============================================
-- 🔥 BATCH BRING BODIES (all matching bodies at once)
-- ============================================
local function batchBringBodiesToMe(bodyNamesList)
    local char = game:GetService("Players").LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return 0 end

    local charactersFolder = workspace:FindFirstChild("Characters")
    if not charactersFolder then return 0 end

    local wantedSet = {}
    for _, n in ipairs(bodyNamesList) do wantedSet[n] = true end

    local bodies = {}
    for _, obj in ipairs(charactersFolder:GetChildren()) do
        if obj:IsA("Model") and wantedSet[obj.Name] then
            table.insert(bodies, obj)
        end
    end

    if #bodies == 0 then return 0 end

    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local startDragRemote = remoteEvents and remoteEvents:FindFirstChild("RequestStartDraggingItem")
    local stopDragRemote = remoteEvents and remoteEvents:FindFirstChild("StopDraggingItem")

    local targetCF = hrp.CFrame + Vector3.new(0, 2, 0)

    -- PHASE 1: Release + move ALL bodies
    for _, body in ipairs(bodies) do
        if body.Parent then
            forceRelease(body, true)
            if body:IsA("Model") then
                pcall(function() body:PivotTo(targetCF) end)
            elseif body:IsA("BasePart") then
                pcall(function() body.CFrame = targetCF end)
            end
        end
    end
    task.wait(0.2)

    -- PHASE 2: startDrag ALL
    if startDragRemote then
        for _, body in ipairs(bodies) do
            if body.Parent then
                pcall(function() startDragRemote:FireServer(body) end)
            end
        end
        task.wait(0.12)
    end

-- 🔥 PHASE 3: stopDrag ONE BY ONE → gradual fall
if stopDragRemote then
    for _, body in ipairs(bodies) do
        if body.Parent then
            pcall(function() stopDragRemote:FireServer(body) end)
            task.wait(0.05) -- 🔥 small delay between each drop
        end
    end
end
task.wait(0.1)

    return #bodies
end

-- ============================================
-- OPEN CHEST (per-item, unchanged)
-- ============================================
local function openChestInstance(chestItem)
    local char = game:GetService("Players").LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false end
    
    local chestPos
    if chestItem:IsA("Model") then
        local ok, pivot = pcall(function() return chestItem:GetPivot() end)
        if ok and pivot then
            chestPos = pivot.Position
        else
            local primary = chestItem.PrimaryPart or chestItem:FindFirstChildWhichIsA("BasePart")
            if primary then chestPos = primary.Position end
        end
    elseif chestItem:IsA("BasePart") then
        chestPos = chestItem.Position
    end
    
    if not chestPos then return false end
    
    hrp.CFrame = CFrame.new(chestPos + Vector3.new(0, 3, 0))
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    task.wait(5)
    
    local prompts = {}
    for _, desc in ipairs(chestItem:GetDescendants()) do
        if desc:IsA("ProximityPrompt") then
            table.insert(prompts, desc)
        end
    end
    
    if #prompts == 0 then return false end
    
    local fired = 0
    for _, prompt in ipairs(prompts) do
        local origLOS = prompt.RequiresLineOfSight
        local origDist = prompt.MaxActivationDistance
        local origHold = prompt.HoldDuration
        
        prompt.RequiresLineOfSight = false
        prompt.MaxActivationDistance = 100
        prompt.HoldDuration = 0
        
        local ok = pcall(function()
            if fireproximityprompt then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin()
                task.wait(0.1)
                prompt:InputHoldEnd()
            end
        end)
        
        if ok then fired = fired + 1 end
        task.wait(0.15)
        
        pcall(function()
            if prompt and prompt.Parent then
                prompt.RequiresLineOfSight = origLOS
                prompt.MaxActivationDistance = origDist
                prompt.HoldDuration = origHold
            end
        end)
    end
    
    return fired > 0
end

-- ============================================
-- HELPER: ContentArea management
-- ============================================
local function getContentArea(dropdownTitle)
    local pageName = DROPDOWN_TO_PAGE[dropdownTitle]
    local itemsPage = pageName and pages[pageName]
    if not itemsPage then return nil end
    
    local container = itemsPage:FindFirstChild(dropdownTitle .. "DropdownGroup")
    if not container then return nil end
    
    for _, child in ipairs(container:GetChildren()) do
        if child:IsA("Frame") and child:FindFirstChildOfClass("UIListLayout") then
            return child
        end
    end
    return nil
end

local function clearContentArea(dropdownTitle)
    local contentArea = getContentArea(dropdownTitle)
    if not contentArea then return end
    
    local toDestroy = {}
    for _, sub in ipairs(contentArea:GetChildren()) do
        if sub:IsA("TextButton") then
            table.insert(toDestroy, sub)
        elseif sub:IsA("Frame") and sub.Size.Y.Offset <= 2 and sub.Size.X.Scale >= 0.9 then
            table.insert(toDestroy, sub)
        end
    end
    
    for _, obj in ipairs(toDestroy) do
        pcall(function() obj:Destroy() end)
    end
end

-- ============================================
-- POPULATE: Bring to Me (CATEGORY · BATCH)
-- ============================================
local function populateMeTab(sortedNames, nameCounts)
    clearContentArea("Bring to Me")
    
    local anyShown = false
    for _, cat in ipairs(BringMeCategories) do
        local available = {}
        local totalCount = 0
        for _, targetName in ipairs(cat.targets) do
            local c = nameCounts[targetName]
            if c and c > 0 then
                table.insert(available, targetName)
                totalCount = totalCount + c
            end
        end
        
        if #available > 0 then
            anyShown = true
            local itemCount = totalCount
            local typeCount = #available
            
            ItemsMeTab.createCustomButton(
                "🏃 " .. cat.label,
                itemCount .. " items (" .. typeCount .. " types) · BATCH",
                function()
                    local char = game:GetService("Players").LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if not hrp then
                        notify("Items", "❌ Character not found!", 2, "error")
                        return
                    end
                    
                    notify("Items", "⚡ Bringing " .. cat.label .. " (batch)...", 1.5, "info")
                    
                    task.spawn(function()
                        local totalBrought = batchBringItemsToMe(available)
                        if totalBrought > 0 then
                            notify("Items", "⚡ Brought " .. totalBrought .. "x " .. cat.label, 2, "success")
                        else
                            notify("Items", "❌ No " .. cat.label .. " found", 2, "warning")
                        end
                    end)
                end
            )
        end
    end
    
    if not anyShown then
        ItemsMeTab.createCustomButton("⏳ Waiting for items...", "Auto-refresh", function() end)
    end
end

-- ============================================
-- POPULATE: Bring to Grinder (CATEGORY · BATCH)
-- ============================================
local function populateGrinderTab(sortedNames, nameCounts)
    clearContentArea("Bring to Grinder")
    
    local anyShown = false
    for _, cat in ipairs(BringMeCategories) do
        local available = {}
        local totalCount = 0
        for _, targetName in ipairs(cat.targets) do
            local c = nameCounts[targetName]
            if c and c > 0 then
                table.insert(available, targetName)
                totalCount = totalCount + c
            end
        end
        
        if #available > 0 then
            anyShown = true
            local itemCount = totalCount
            local typeCount = #available
            
            ItemsGrinderTab.createCustomButton(
                "⚙️ " .. cat.label,
                itemCount .. " items (" .. typeCount .. " types) · BATCH → grinder",
                function()
                    notify("Items", "⚡ Dropping " .. cat.label .. " above grinder (batch)...", 1.5, "info")
                    
                    task.spawn(function()
                        local totalDropped = batchDropItemsAtLocation(available, GRINDER_CF, DROP_HEIGHT)
                        if totalDropped > 0 then
                            notify("Items", "⚡ Dropped " .. totalDropped .. "x " .. cat.label, 2, "success")
                        else
                            notify("Items", "❌ No " .. cat.label .. " found", 2, "warning")
                        end
                    end)
                end
            )
        end
    end
    
    if not anyShown then
        ItemsGrinderTab.createCustomButton("⏳ Waiting for items...", "Auto-refresh", function() end)
    end
end

-- ============================================
-- POPULATE: Bring to Campfire (CATEGORY · BATCH)
-- ============================================
local function populateCampfireTab(sortedNames, nameCounts)
    clearContentArea("Bring to Campfire")
    
    local anyShown = false
    for _, cat in ipairs(BringMeCategories) do
        local available = {}
        local totalCount = 0
        for _, targetName in ipairs(cat.targets) do
            local c = nameCounts[targetName]
            if c and c > 0 then
                table.insert(available, targetName)
                totalCount = totalCount + c
            end
        end
        
        if #available > 0 then
            anyShown = true
            local itemCount = totalCount
            local typeCount = #available
            
            ItemsCampfireTab.createCustomButton(
                "🔥 " .. cat.label,
                itemCount .. " items (" .. typeCount .. " types) · BATCH → campfire",
                function()
                    notify("Items", "⚡ Dropping " .. cat.label .. " above campfire (batch)...", 1.5, "info")
                    
                    task.spawn(function()
                        local totalDropped = batchDropItemsAtLocation(available, CAMPFIRE_CF, DROP_HEIGHT)
                        if totalDropped > 0 then
                            notify("Items", "⚡ Dropped " .. totalDropped .. "x " .. cat.label, 2, "success")
                        else
                            notify("Items", "❌ No " .. cat.label .. " found", 2, "warning")
                        end
                    end)
                end
            )
        end
    end
    
    if not anyShown then
        ItemsCampfireTab.createCustomButton("⏳ Waiting for items...", "Auto-refresh", function() end)
    end
end

-- ============================================
-- 🔥 HELPER: Open chest + loot teleport
-- ============================================
local function openChestWithLoot(chestItem, returnCF)
    local char = game:GetService("Players").LocalPlayer.Character
    local hrp = char and char:FindFirstChild("HumanoidRootPart")
    if not hrp then return false, 0 end
    
    -- 1. Get chest position
    local chestPos
    if chestItem:IsA("Model") then
        local ok, pivot = pcall(function() return chestItem:GetPivot() end)
        if ok and pivot then
            chestPos = pivot.Position
        else
            local primary = chestItem.PrimaryPart or chestItem:FindFirstChildWhichIsA("BasePart")
            if primary then chestPos = primary.Position end
        end
    elseif chestItem:IsA("BasePart") then
        chestPos = chestItem.Position
    end
    
    if not chestPos then return false, 0 end
    
    -- 2. Teleport player to chest
    hrp.CFrame = CFrame.new(chestPos + Vector3.new(0, 3, 0))
    hrp.AssemblyLinearVelocity = Vector3.zero
    hrp.AssemblyAngularVelocity = Vector3.zero
    task.wait(0.3) -- server sync
    
    -- 3. Fire all prompts inside chest
    local prompts = {}
    for _, desc in ipairs(chestItem:GetDescendants()) do
        if desc:IsA("ProximityPrompt") then
            table.insert(prompts, desc)
        end
    end
    
    local fired = 0
    for _, prompt in ipairs(prompts) do
        local origLOS = prompt.RequiresLineOfSight
        local origDist = prompt.MaxActivationDistance
        local origHold = prompt.HoldDuration
        
        prompt.RequiresLineOfSight = false
        prompt.MaxActivationDistance = 100
        prompt.HoldDuration = 0
        
        local ok = pcall(function()
            if fireproximityprompt then
                fireproximityprompt(prompt)
            else
                prompt:InputHoldBegin()
                task.wait(0.1)
                prompt:InputHoldEnd()
            end
        end)
        
        if ok then fired = fired + 1 end
        task.wait(0.15)
        
        pcall(function()
            if prompt and prompt.Parent then
                prompt.RequiresLineOfSight = origLOS
                prompt.MaxActivationDistance = origDist
                prompt.HoldDuration = origHold
            end
        end)
    end
    
    -- 4. Wait for loot to spawn near chest
    task.wait(0.5)
    
    -- 5. Scan nearby loot items from Items folder (within 20 studs of chest)
    local itemsFolder = workspace:FindFirstChild("Items")
    if not itemsFolder then return fired > 0, 0 end
    
    local lootRadius = 20
    local lootItems = {}
    local hrpPos = hrp.Position
    
        for _, item in ipairs(getAllItemsInFolder(itemsFolder)) do
        if item:IsA("Model")
            and item ~= chestItem
            and not isChestItem(item.Name)
            and not isInsideLandmarks(item)
        then
            local itemPos
            local ok, pivot = pcall(function() return item:GetPivot() end)
            if ok and pivot then
                itemPos = pivot.Position
            else
                local primary = item.PrimaryPart or item:FindFirstChildWhichIsA("BasePart")
                if primary then itemPos = primary.Position end
            end

            if itemPos then
                local dist = (hrpPos - itemPos).Magnitude
                if dist <= lootRadius then
                    table.insert(lootItems, item)
                end
            end
        end
    end

    
    -- 6. Bring loot to CAMPFIRE_CF (teleport + drag/stop, staggered)
    local lootCount = #lootItems
    if lootCount > 0 then
        local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
        local startDragRemote = remoteEvents and remoteEvents:FindFirstChild("RequestStartDraggingItem")
        local stopDragRemote = remoteEvents and remoteEvents:FindFirstChild("StopDraggingItem")
        
        local dropCF = CAMPFIRE_CF + Vector3.new(0, DROP_HEIGHT, 0)
        
        for _, lootItem in ipairs(lootItems) do
            if not lootItem.Parent then continue end
            
            forceRelease(lootItem, true)
            smartMove(lootItem, dropCF)
            task.wait(0.12)
            
            if startDragRemote then
                pcall(function() startDragRemote:FireServer(lootItem) end)
                task.wait(0.08)
            end
            
            if stopDragRemote then
                pcall(function() stopDragRemote:FireServer(lootItem) end)
            end
            
            task.wait(0.1) -- stagger between loot
        end
    end
    
    return fired > 0, lootCount
end

-- ============================================
-- POPULATE: Open Chests (with loot teleport to campfire)
-- ============================================
local function populateChestsTab(sortedChests, chestCounts)
    clearContentArea("Open Chests")
    
    if #sortedChests == 0 then
        ItemsChestsTab.createCustomButton("⏳ Waiting for chests...", "Auto-refresh", function() end)
        return
    end
    
    for _, name in ipairs(sortedChests) do
        local chestName = name
        local count = chestCounts[name]
        
        ItemsChestsTab.createCustomButton(
            "📦 Open " .. chestName,
            count .. "x " .. chestName .. " (open + loot to campfire)",
            function()
                notify("Chests", "Opening " .. chestName .. "...", 2, "info")
                
                local itemsFolder = workspace:FindFirstChild("Items")
                if not itemsFolder then return end
                
                -- Collect all chests with this name
                local chests = {}
                for _, item in ipairs(getAllItemsInFolder(itemsFolder)) do
                    if item.Name == chestName then
                        table.insert(chests, item)
                    end
                end
                
                if #chests == 0 then
                    notify("Chests", "❌ No " .. chestName .. " found", 2, "warning")
                    return
                end
                
                task.spawn(function()
                    local totalOpened = 0
                    local totalLoot = 0
                    
                    for i, chest in ipairs(chests) do
                        if not chest.Parent then break end
                        
                        notify("Chests", "📦 Opening " .. chestName .. " (" .. i .. "/" .. #chests .. ")", 1.5, "info")
                        
                        local ok, loot = openChestWithLoot(chest, CAMPFIRE_CF)
                        if ok then totalOpened = totalOpened + 1 end
                        totalLoot = totalLoot + (loot or 0)
                        
                        task.wait(0.3) -- between chests
                    end
                    
                    -- 🔥 Return to CAMPFIRE_CF to keep world loaded
                    local char = game:GetService("Players").LocalPlayer.Character
                    local hrp = char and char:FindFirstChild("HumanoidRootPart")
                    if hrp then
                        hrp.CFrame = CAMPFIRE_CF
                        hrp.AssemblyLinearVelocity = Vector3.zero
                        hrp.AssemblyAngularVelocity = Vector3.zero
                        task.wait(0.2)
                    end
                    
                    if totalOpened > 0 then
                        notify("Chests", "📦 Opened " .. totalOpened .. "/" .. #chests .. "x " .. chestName .. " (+" .. totalLoot .. " loot)", 3, "success")
                    else
                        notify("Chests", "❌ Failed to open " .. chestName, 2, "warning")
                    end
                end)
            end
        )
    end
end

-- ============================================
-- TARGET RESOLVER: workspace = username (no Health>0 requirement)
-- ============================================
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local function getRootPart(model)
    if not model or not model:IsA("Model") then return nil end
    local root = model:FindFirstChild("HumanoidRootPart")
        or model.PrimaryPart
        or model:FindFirstChild("Head", true)
        or model:FindFirstChild("Torso", true)
    return root
end

local function isLocalPlayerModel(v)
    if v == LocalPlayer.Character then return true end
    if v.Name == LocalPlayer.Name then return true end
    local plr = Players:GetPlayerFromCharacter(v)
    return plr == LocalPlayer
end

-- 🔥 STRICT: scan workspace for ALIVE player model by EXACT username match
local function findAliveWorkspacePlayerModel()
    for _, v in ipairs(workspace:GetChildren()) do
        if v:IsA("Model") then
   
            if not isLocalPlayerModel(v) then
      
                if not isBodyItem(v.Name) then
      
                    local matchedPlayer = nil
                    for _, p in ipairs(Players:GetPlayers()) do
                        if p ~= LocalPlayer and p.Name == v.Name then
                            matchedPlayer = p
                            break
                        end
                    end
                    
                    if matchedPlayer then
                        local root = getRootPart(v)
                        local hum = v:FindFirstChildOfClass("Humanoid")
                        
                
                        if root and hum and hum.Health > 0 then
                            return root, matchedPlayer.Name, matchedPlayer.DisplayName, v.Name
                        end
                    end
                end
            end
        end
    end
    return nil
end

-- priority: 1) my alive char  2) ALIVE player in workspace (strict)
local function resolveBringTarget()
    local myChar = LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum  = myChar and myChar:FindFirstChildOfClass("Humanoid")
    
    -- Priority 1: My alive character
    if myRoot and myHum and myHum.Health > 0 then
        return myRoot, "self", LocalPlayer.Name, LocalPlayer.DisplayName
    end
    
    -- Priority 2: Any ALIVE player in workspace (must match exact username)
    local root, uname, dname, modelName = findAliveWorkspacePlayerModel()
    if root then
        return root, uname, dname, modelName
    end
    
    -- ❌ No target found (player dead + no alive fallback)
    return nil
end

-- ============================================
-- 🔥 BRING BODIES TO EXPLICIT TARGET HRP (with drag/stop sequence)
-- ============================================
local function bringBodiesToTarget(names, targetHRP)
    if not targetHRP or not targetHRP.Parent then
        notify("Bodies", "❌ No character found", 2, "warning")
        return 0
    end

    local nameSet = {}
    for _, n in ipairs(names) do nameSet[n] = true end

    local basePos = targetHRP.Position
    local baseCF  = targetHRP.CFrame

    -- 🔥 Collect all matching bodies first
    local bodies = {}
    local charactersFolder = workspace:FindFirstChild("Characters")
    if charactersFolder then
        for _, obj in ipairs(charactersFolder:GetChildren()) do
            if obj:IsA("Model") and nameSet[obj.Name] then
                table.insert(bodies, obj)
            end
        end
    else
        -- Fallback: scan workspace directly
        for _, obj in ipairs(workspace:GetChildren()) do
            if obj:IsA("Model") and nameSet[obj.Name] and isBodyItem and isBodyItem(obj.Name) then
                table.insert(bodies, obj)
            end
        end
    end

    if #bodies == 0 then return 0 end

    local remoteEvents = game:GetService("ReplicatedStorage"):FindFirstChild("RemoteEvents")
    local startDragRemote = remoteEvents and remoteEvents:FindFirstChild("RequestStartDraggingItem")
    local stopDragRemote = remoteEvents and remoteEvents:FindFirstChild("StopDraggingItem")

    -- 🔥 PER-ITEM: full sequence (forceRelease → teleport → drag → stop)
    local brought = 0
    for _, body in ipairs(bodies) do
        if not body.Parent then continue end

        -- Phase 1: Force release (removes player welds, unanchors)
        forceRelease(body, true)

        -- Phase 2: Teleport with random offset
        local targetCF = baseCF * CFrame.new(
            math.random(-3, 3),
            math.random(1, 3),
            math.random(-3, 3)
        )
        local teleportOK = false
        local ok = pcall(function()
            body:PivotTo(targetCF)
            teleportOK = true
        end)
        if not ok then
            local hrp = body:FindFirstChild("HumanoidRootPart")
            if hrp then
                pcall(function()
                    hrp.CFrame = CFrame.new(basePos + Vector3.new(
                        math.random(-3, 3), 2, math.random(-3, 3)
                    ))
                    teleportOK = true
                end)
            end
        end

        if not teleportOK then continue end

        -- Phase 3: Wait for server to register new position
        task.wait(0.12)

        -- Phase 4: StartDrag (register "held" state)
        if startDragRemote then
            pcall(function() startDragRemote:FireServer(body) end)
            task.wait(0.08)
        end

        -- Phase 5: 🔥 StopDrag (release — this is what was missing!)
        if stopDragRemote then
            pcall(function() stopDragRemote:FireServer(body) end)
        end

        brought = brought + 1
        task.wait(0.1) -- 🔥 delay between bodies (staggered fall)
    end

    return brought
end

-- ============================================
-- POPULATE: Dead Bodies (per-name · BATCH)
-- ============================================
local function populateBodiesTab(sortedBodies, bodyCounts)
    clearContentArea("Dead Bodies")

    if #sortedBodies == 0 then
        ItemsBodiesTab.createCustomButton("⏳ Waiting for bodies...", "Auto-refresh", function() end)
        return
    end

    for _, name in ipairs(sortedBodies) do
        local bodyName = name
        local count = bodyCounts[name]

        ItemsBodiesTab.createCustomButton(
            "💀 Bring " .. bodyName,
            count .. "x " .. bodyName .. " · BATCH",
            function()
                notify("Bodies", "⚡ Bringing " .. bodyName .. " (batch)...", 1.5, "info")
                task.spawn(function()
                    local target, source, dispName, modelName = resolveBringTarget()
                 

   if not target then
    notify("Bodies", "❌ You're dead & no alive player found in server", 3, "warning")
    return
end


         if source ~= "self" then
    notify("Bodies",
        "↪ Bringing to alive player: " .. tostring(dispName or source) ..
        " (@" .. tostring(source) .. ")", 2, "info")
end

                    local brought = bringBodiesToTarget({bodyName}, target)
                    if brought > 0 then
                        notify("Bodies", "⚡ Brought " .. brought .. "x " .. bodyName, 2, "success")
                    else
                        notify("Bodies", "❌ No " .. bodyName .. " found", 2, "warning")
                    end
                end)
            end
        )
    end
end

-- ============================================
-- AUTO-REFRESH LOOP (SILENT)
-- ============================================
local currentSignature = ""

task.spawn(function()
    while task.wait(1.5) do
        local anyPageExists = false
        for _, pageName in ipairs({"Bring Me", "Bring Grinder", "Bring Campfire", "Tp Chest", "Dead Bodies"}) do
            if pages[pageName] and pages[pageName].Parent then
                anyPageExists = true
                break
            end
        end
        if not anyPageExists then break end
        
        local itemsFolder = workspace:FindFirstChild("Items")
        local nameCounts = {}
        local chestCounts = {}
        
        if itemsFolder then
            for _, item in ipairs(getAllItemsInFolder(itemsFolder)) do
                pcall(function()
                    if isChestItem(item.Name) then
                        chestCounts[item.Name] = (chestCounts[item.Name] or 0) + 1
                    else
                        nameCounts[item.Name] = (nameCounts[item.Name] or 0) + 1
                    end
                end)
            end
        end
        
        local bodyCounts = {}
        local charactersFolder = workspace:FindFirstChild("Characters")
        if charactersFolder then
            for _, obj in ipairs(charactersFolder:GetChildren()) do
                if obj:IsA("Model") and isBodyItem(obj.Name) then
                    bodyCounts[obj.Name] = (bodyCounts[obj.Name] or 0) + 1
                end
            end
        end
        
        local sortedNames = {}
        for name, _ in pairs(nameCounts) do table.insert(sortedNames, name) end
        table.sort(sortedNames)
        
        local sortedChests = {}
        for name, _ in pairs(chestCounts) do table.insert(sortedChests, name) end
        table.sort(sortedChests)
        
        local sortedBodies = {}
        for name, _ in pairs(bodyCounts) do table.insert(sortedBodies, name) end
        table.sort(sortedBodies)
        
        local sigParts = {}
        for _, cat in ipairs(BringMeCategories) do
            local catTotal = 0
            for _, targetName in ipairs(cat.targets) do
                catTotal = catTotal + (nameCounts[targetName] or 0)
            end
            table.insert(sigParts, cat.label .. "=" .. catTotal)
        end
        table.insert(sigParts, "===FULL===")
        for _, name in ipairs(sortedNames) do
            table.insert(sigParts, name .. ":" .. nameCounts[name])
        end
        table.insert(sigParts, "===CHESTS===")
        for _, name in ipairs(sortedChests) do
            table.insert(sigParts, name .. ":" .. chestCounts[name])
        end
        table.insert(sigParts, "===BODIES===")
        for _, name in ipairs(sortedBodies) do
            table.insert(sigParts, name .. ":" .. bodyCounts[name])
        end
        local newSignature = table.concat(sigParts, "|")
        
        if newSignature ~= currentSignature then
            currentSignature = newSignature
            
            -- ❌ print() removed — UI rebuild ang feedback
            
            pcall(function() populateMeTab(sortedNames, nameCounts) end)
            pcall(function() populateGrinderTab(sortedNames, nameCounts) end)
            pcall(function() populateCampfireTab(sortedNames, nameCounts) end)
            pcall(function() populateChestsTab(sortedChests, chestCounts) end)
            pcall(function() populateBodiesTab(sortedBodies, bodyCounts) end)
        end
    end
end)

-- Load confirmation — one-time lang, safe i-keep
print("[IOHUB] Items tabs section loaded (BATCH mode) successfully!")


PlayerTab.createToggle(
    "Anti Trap (Supported Hazard)",
    "Destroys Trap parts in Landmarks + TrapSensor in Bear Trap models",
    (function()
        local active = false
        local watchHandle = nil
        
        -- Landmarks trap names (Pitfall / Lava / Snare)
        local TRAP_NAMES = {
            ["TouchZone"]  = true,   -- Pitfall Trap
            ["FirePart"]   = true,   -- Lava Lake
            ["SensorZone"] = true,   -- Snare Trap
        }
        
        -- Structures/Bear Trap → TrapSensor
        local BEAR_TRAP_MODEL  = "Bear Trap"
        local BEAR_TRAP_SENSOR = "TrapSensor"
        
        local function getLandmarks()
            local map = workspace:FindFirstChild("Map")
            return map and map:FindFirstChild("Landmarks")
        end
        
        local function getStructures()
            return workspace:FindFirstChild("Structures")
        end
        
        local function collectTraps()
            local traps = {}
            local breakdown = {}
            
            -- 1) Landmarks traps
            local landmarks = getLandmarks()
            if landmarks then
                for _, desc in ipairs(landmarks:GetDescendants()) do
                    if desc:IsA("BasePart") and TRAP_NAMES[desc.Name] then
                        table.insert(traps, desc)
                        breakdown[desc.Name] = (breakdown[desc.Name] or 0) + 1
                    end
                end
            end
            
            -- 2) Structures → Bear Trap models → all TrapSensor descendants
            local structures = getStructures()
            if structures then
                for _, child in ipairs(structures:GetChildren()) do
                    if child:IsA("Model") and child.Name == BEAR_TRAP_MODEL then
                        for _, desc in ipairs(child:GetDescendants()) do
                            if desc:IsA("BasePart") and desc.Name == BEAR_TRAP_SENSOR then
                                table.insert(traps, desc)
                                local key = BEAR_TRAP_MODEL .. "/" .. BEAR_TRAP_SENSOR
                                breakdown[key] = (breakdown[key] or 0) + 1
                            end
                        end
                    end
                end
            end
            
            return traps, breakdown
        end
        
        local function destroyTraps()
            local traps = collectTraps()
            local count = 0
            for _, part in ipairs(traps) do
                pcall(function()
                    part:Destroy()   -- pati TouchInterest/TouchTransmitter auto-destroyed
                    count = count + 1
                end)
            end
            return count
        end
        
        return function(state)
            active = state
            
            if watchHandle then
                task.cancel(watchHandle)
                watchHandle = nil
            end
            
            if not state then
                notify("Anti Trap", "🛡️ OFF — traps cannot be restored (destroyed)", 3, "warn")
                return
            end
            
            local traps, breakdown = collectTraps()
            local total = #traps
            local destroyed = destroyTraps()
            
            local parts = {}
            for name, c in pairs(breakdown) do
                table.insert(parts, name .. ": " .. c)
            end
            table.sort(parts)
            
            if total > 0 then
                notify("Anti Trap", "🛡️ ON — " .. destroyed .. " destroyed (" .. table.concat(parts, ", ") .. ")", 3, "success")
            else
                notify("Anti Trap", "🛡️ ON — no traps found", 2, "info")
            end
            
            -- Silent watcher (no print — safe sa mobile)
            watchHandle = task.spawn(function()
                while active do
                    task.wait(2)
                    if not active then break end
                    destroyTraps()
                end
            end)
        end
    end)()
)





local GuiService = game:GetService("GuiService")
local CoreGui    = game:GetService("CoreGui")
local RunService = game:GetService("RunService")


local env = (type(getgenv) == "function" and getgenv()) or _G


env.AstrixAntiPause = env.AstrixAntiPause ~= false


pcall(function()
    GuiService:SetGameplayPausedNotificationEnabled(false)
end)


local function attachHook()
    local robloxGui = CoreGui:FindFirstChild("RobloxGui")
    if not robloxGui then return nil end


    pcall(function()
        local existing = robloxGui:FindFirstChild("CoreScripts/NetworkPause")
        if existing then existing:Destroy() end
    end)

    return robloxGui.ChildAdded:Connect(function(obj)
        if not env.AstrixAntiPause then return end
        if obj.Name == "CoreScripts/NetworkPause"
            or obj.Name:find("NetworkPause")
            or obj.Name:find("Pause")
        then
            pcall(function() obj:Destroy() end)
        end
    end)
end


local connection = attachHook()
if not connection then
    local retry = RunService.Heartbeat:Connect(function()
        connection = attachHook()
        if connection then retry:Disconnect() end
    end)
end


if env.AstrixAntiPauseConn then
    pcall(function() env.AstrixAntiPauseConn:Disconnect() end)
end
env.AstrixAntiPauseConn = connection



-- ============================================================
-- GAMEPLAY TAB → DayTime/Morning (LOCKED — fights day/night cycle)
-- ============================================================
local Lighting = game:GetService("Lighting")

local isLocked = false
local connections = {}
local lockTask = nil
local originalLightingData = {
    ClockTime = Lighting.ClockTime,
    Brightness = Lighting.Brightness,
    OutdoorAmbient = Lighting.OutdoorAmbient,
    Ambient = Lighting.Ambient,
    GlobalShadows = Lighting.GlobalShadows,
    Atmosphere = {},
    ColorCorrection = {},
    Sky = {}
}

-- Capture current state bago mag-lock (para ma-restore pag OFF)
local function captureOriginals()
    originalLightingData.ClockTime = Lighting.ClockTime
    originalLightingData.Brightness = Lighting.Brightness
    originalLightingData.OutdoorAmbient = Lighting.OutdoorAmbient
    originalLightingData.Ambient = Lighting.Ambient
    originalLightingData.GlobalShadows = Lighting.GlobalShadows
    originalLightingData.Atmosphere = {}
    originalLightingData.ColorCorrection = {}
    originalLightingData.Sky = {}

    for _, child in ipairs(Lighting:GetChildren()) do
        if child:IsA("Atmosphere") then
            originalLightingData.Atmosphere[child] = {
                Density = child.Density, Haze = child.Haze,
                Color = child.Color, Decay = child.Decay
            }
        elseif child:IsA("ColorCorrectionEffect") then
            originalLightingData.ColorCorrection[child] = {
                TintColor = child.TintColor, Saturation = child.Saturation, Contrast = child.Contrast
            }
        elseif child:IsA("Sky") then
            originalLightingData.Sky[child] = child.StarCount
        end
    end
end

local function applyBright()
    pcall(function()
        if Lighting.ClockTime ~= 14 then Lighting.ClockTime = 14 end
        if Lighting.Brightness ~= 3 then Lighting.Brightness = 3 end
        if Lighting.GlobalShadows ~= false then Lighting.GlobalShadows = false end

        local targetOA = Color3.fromRGB(200, 200, 200)
        if Lighting.OutdoorAmbient ~= targetOA then Lighting.OutdoorAmbient = targetOA end

        local targetA = Color3.fromRGB(150, 150, 150)
        if Lighting.Ambient ~= targetA then Lighting.Ambient = targetA end

        for _, child in ipairs(Lighting:GetChildren()) do
            if child:IsA("Atmosphere") then
                if child.Density ~= 0 then child.Density = 0 end
                if child.Haze ~= 0 then child.Haze = 0 end
                local w = Color3.fromRGB(255, 255, 255)
                if child.Color ~= w then child.Color = w end
                if child.Decay ~= w then child.Decay = w end
            elseif child:IsA("ColorCorrectionEffect") then
                local w = Color3.fromRGB(255, 255, 255)
                if child.TintColor ~= w then child.TintColor = w end
                if child.Saturation ~= 0.1 then child.Saturation = 0.1 end
                if child.Contrast ~= 0.1 then child.Contrast = 0.1 end
            elseif child:IsA("Sky") then
                if child.StarCount ~= 0 then child.StarCount = 0 end
            end
        end
    end)
end

local function restoreOriginals()
    pcall(function()
        Lighting.ClockTime = originalLightingData.ClockTime
        Lighting.Brightness = originalLightingData.Brightness
        Lighting.OutdoorAmbient = originalLightingData.OutdoorAmbient
        Lighting.Ambient = originalLightingData.Ambient
        Lighting.GlobalShadows = originalLightingData.GlobalShadows

        for child, data in pairs(originalLightingData.Atmosphere) do
            if child and child.Parent then
                child.Density = data.Density
                child.Haze = data.Haze
                child.Color = data.Color
                child.Decay = data.Decay
            end
        end
        for child, data in pairs(originalLightingData.ColorCorrection) do
            if child and child.Parent then
                child.TintColor = data.TintColor
                child.Saturation = data.Saturation
                child.Contrast = data.Contrast
            end
        end
        for child, starCount in pairs(originalLightingData.Sky) do
            if child and child.Parent then
                child.StarCount = starCount
            end
        end
    end)
end

local function disconnectAll()
    for _, conn in ipairs(connections) do
        pcall(function() conn:Disconnect() end)
    end
    connections = {}
    if lockTask then
        task.cancel(lockTask)
        lockTask = nil
    end
end

local function startLock()
    disconnectAll()
    captureOriginals()
    applyBright()

    -- 🔥 Continuous loop — reapply every 0.3s (fights server day/night cycle)
    lockTask = task.spawn(function()
        while isLocked do
            task.wait(0.3)
            if not isLocked then break end
            applyBright()
        end
    end)

    -- 🔥 Property change listeners — reapply agad kapag server nag-update
    connections[#connections + 1] = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(function()
        if isLocked and Lighting.ClockTime ~= 14 then
            pcall(function() Lighting.ClockTime = 14 end)
        end
    end)
    connections[#connections + 1] = Lighting:GetPropertyChangedSignal("Brightness"):Connect(function()
        if isLocked and Lighting.Brightness ~= 3 then
            pcall(function() Lighting.Brightness = 3 end)
        end
    end)
    connections[#connections + 1] = Lighting:GetPropertyChangedSignal("Ambient"):Connect(function()
        if isLocked then
            pcall(function() Lighting.Ambient = Color3.fromRGB(150, 150, 150) end)
        end
    end)
    connections[#connections + 1] = Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(function()
        if isLocked then
            pcall(function() Lighting.OutdoorAmbient = Color3.fromRGB(200, 200, 200) end)
        end
    end)

    -- 🔥 New children — kung may bagong Atmosphere/ColorCorrection na dumagdag (weather system), auto-adjust
    connections[#connections + 1] = Lighting.DescendantAdded:Connect(function(desc)
        if not isLocked then return end
        task.defer(function()
            if not isLocked then return end
            if desc:IsA("Atmosphere") then
                pcall(function()
                    desc.Density = 0
                    desc.Haze = 0
                    desc.Color = Color3.fromRGB(255, 255, 255)
                    desc.Decay = Color3.fromRGB(255, 255, 255)
                end)
            elseif desc:IsA("ColorCorrectionEffect") then
                pcall(function()
                    desc.TintColor = Color3.fromRGB(255, 255, 255)
                    desc.Saturation = 0.1
                    desc.Contrast = 0.1
                end)
            end
        end)
    end)
end

GamePlayTab.createToggle(
    "DayTime/Morning",
    "Locks full brightness / removes darkness & red atmosphere (fights day/night cycle)",
    function(state)
        isLocked = state
        if state then
            startLock()
            notify("Success", "DayTime Morning Enabled (locked)", 2.5, "success")
        else
            disconnectAll()
            restoreOriginals()
            notify("Info", "Original Darkness Restored", 2.5, "info")
        end
    end
)


-- ====================================================================
-- 3. ANTI-LAG / LOW GRAPHICS TOGGLE
-- ====================================================================
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local antilagConnection = nil
local originalSettings = {}

GraphicsTab.createToggle("Anti-Lag", "Boosts FPS by disabling shadows, particles, and heavy textures", function(state)
    if state then
        notify("Info", "Enabling FPS Boost...", 2, "info")

        local Terrain = Workspace:FindFirstChildWhichIsA("Terrain")
        if Terrain then
            originalSettings.WaterWaveSize = Terrain.WaterWaveSize
            originalSettings.WaterWaveSpeed = Terrain.WaterWaveSpeed
            originalSettings.WaterReflectance = Terrain.WaterReflectance
            originalSettings.WaterTransparency = Terrain.WaterTransparency
            Terrain.WaterWaveSize = 0
            Terrain.WaterWaveSpeed = 0
            Terrain.WaterReflectance = 0
            Terrain.WaterTransparency = 1
        end

        originalSettings.GlobalShadows = Lighting.GlobalShadows
        originalSettings.FogEnd = Lighting.FogEnd
        originalSettings.FogStart = Lighting.FogStart
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 9e9
        Lighting.FogStart = 9e9

        for _, v in pairs(game:GetDescendants()) do
            if v:IsA("BasePart") then
                originalSettings[v] = {CastShadow = v.CastShadow, Material = v.Material, Reflectance = v.Reflectance}
                v.CastShadow = false
                v.Material = "Plastic"
                v.Reflectance = 0
            elseif v:IsA("Decal") then
                if originalSettings[v] == nil then originalSettings[v] = v.Transparency end
                v.Transparency = 1
            elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
                if originalSettings[v] == nil then originalSettings[v] = v.Lifetime end
                v.Lifetime = NumberRange.new(0)
            end
        end

        for _, v in pairs(Lighting:GetDescendants()) do
            if v:IsA("PostEffect") then
                originalSettings[v] = v.Enabled
                v.Enabled = false
            end
        end

        antilagConnection = Workspace.DescendantAdded:Connect(function(child)
            task.spawn(function()
                if child:IsA("ForceField") or child:IsA("Sparkles") or child:IsA("Smoke") or child:IsA("Fire") or child:IsA("Beam") then
                    RunService.Heartbeat:Wait()
                    child:Destroy()
                elseif child:IsA("BasePart") then
                    child.CastShadow = false
                end
            end)
        end)

        notify("Success", "Anti-Lag Enabled: Graphics Optimized", 3, "success")
    else
        if antilagConnection then
            antilagConnection:Disconnect()
            antilagConnection = nil
        end

        local Terrain = Workspace:FindFirstChildWhichIsA("Terrain")
        if Terrain and originalSettings.WaterTransparency then
            Terrain.WaterWaveSize = originalSettings.WaterWaveSize
            Terrain.WaterWaveSpeed = originalSettings.WaterWaveSpeed
            Terrain.WaterReflectance = originalSettings.WaterReflectance
            Terrain.WaterTransparency = originalSettings.WaterTransparency
        end

        Lighting.GlobalShadows = originalSettings.GlobalShadows ~= nil and originalSettings.GlobalShadows or true
        Lighting.FogEnd = originalSettings.FogEnd ~= nil and originalSettings.FogEnd or 100000
        Lighting.FogStart = originalSettings.FogStart ~= nil and originalSettings.FogStart or 0

        for _, v in pairs(game:GetDescendants()) do
            if originalSettings[v] then
                if v:IsA("BasePart") then
                    v.CastShadow = originalSettings[v].CastShadow
                    v.Material = originalSettings[v].Material
                    v.Reflectance = originalSettings[v].Reflectance
                elseif v:IsA("Decal") then
                    v.Transparency = originalSettings[v]
                elseif v:IsA("ParticleEmitter") or v:IsA("Trail") then
                    v.Lifetime = originalSettings[v]
                end
            end
        end

        for _, v in pairs(Lighting:GetDescendants()) do
            if originalSettings[v] ~= nil and v:IsA("PostEffect") then
                v.Enabled = originalSettings[v]
            end
        end

        originalSettings = {}
        notify("Info", "Anti-Lag Disabled: Original Graphics Restored", 2, "info")
    end
end)






-- latest global chat updated


do
    local chatPage = pages["Global Chat"]
    for _, c in ipairs(chatPage:GetChildren()) do
        if c:IsA("UIListLayout") then c:Destroy() end
    end
    chatPage.ScrollingEnabled = false
    chatPage.CanvasSize = UDim2.new(0, 0, 0, 0)
    chatPage.ScrollBarThickness = 0
    
  chatPage.Position = UDim2.new(0, 0, 0, 0)
chatPage.Size = UDim2.new(1, 0, 1, 0)

    local P = game:GetService("Players")
    local H = game:GetService("HttpService")
    local TS = game:GetService("TweenService")
    local MarketplaceService = game:GetService("MarketplaceService")
    local TeleportService = game:GetService("TeleportService")
    local L = P.LocalPlayer

-- [FIXED] Direct API Fetch para makuha ang tamang pangalan (The Mimic, etc.)
-- Direktang kukunin ang totoong pangalan ng laro gamit ang MarketplaceService
local MarketplaceService = game:GetService("MarketplaceService")
local success, info = pcall(function()
    return MarketplaceService:GetProductInfo(game.PlaceId, Enum.InfoType.Asset)
end)

-- Kung nag-success, kunin ang .Name, kung hindi, "Unknown Game" (pero walang ibang checks)
local GameName = success and info.Name or "Unknown Game"

-- ============================================================
-- 👑 OWNER CONFIG (Chat List Only)
-- ============================================================
local OWNER_USERNAME = "Moymoy212000"
local VERIFIED_ICON  = "rbxassetid://115069706142917"

local function isOwner(name)
    return tostring(name or ""):lower() == OWNER_USERNAME:lower()
end



local function applyRainbowShimmer(textLabel)
    local grad = Instance.new("UIGradient")
    grad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0.00, Color3.fromRGB(255,  80,  80)),  -- red
        ColorSequenceKeypoint.new(0.14, Color3.fromRGB(255, 180,  60)),  -- orange
        ColorSequenceKeypoint.new(0.28, Color3.fromRGB(255, 255, 100)),  -- yellow
        ColorSequenceKeypoint.new(0.42, Color3.fromRGB(120, 255, 120)),  -- green
        ColorSequenceKeypoint.new(0.57, Color3.fromRGB(100, 220, 255)),  -- cyan
        ColorSequenceKeypoint.new(0.71, Color3.fromRGB(160, 120, 255)),  -- purple
        ColorSequenceKeypoint.new(0.85, Color3.fromRGB(255, 100, 200)),  -- pink
        ColorSequenceKeypoint.new(1.00, Color3.fromRGB(255,  80,  80)),  -- red ulit (loop seamless)
    })
    grad.Parent = textLabel

    local SPEED     = 2       -- seconds per cycle
    local DIRECTION = -1      -- -1 = left→right | 1 = right→left
    local startTime = os.clock()

    task.spawn(function()
        while textLabel.Parent do
            -- Tuloy-tuloy na compute mula sa oras — WALANG reset
            local elapsed  = os.clock() - startTime
            local progress = (elapsed / SPEED) % 1
            grad.Offset = Vector2.new(progress * DIRECTION, 0)
            task.wait()
        end
    end)
    return grad
end

    local I = {
        info="rbxassetid://124560466474914", reply="rbxassetid://109788633497028",
        send="rbxassetid://127751956873796", x="rbxassetid://110786993356448",
        minus="rbxassetid://118026365011536", hash="rbxassetid://82890331678520",
        shield="rbxassetid://110987169760162", ["message-square"]="rbxassetid://83881670383280",
        user="rbxassetid://81589895647169",
    }

    local C = {
        DB="https://global-chat-bb7ef-default-rtdb.asia-southeast1.firebasedatabase.app",
        Poll=1.5, Max=180, History=40, Cool=1.2, PresTTL=20,
    }

    local S = {
        Main=nil, Input=nil, List=nil, Status=nil, ReplyBar=nil, ReplyLabel=nil,
        Msgs={}, Seen={}, LastCount=0, LastSend=0, Order=0,
        Alive=false, Mode="global", PrivTarget=nil, Online={}, DMList={}, ReplyTo=nil,
        OnlineCount = 1,
        PopupReady = false,
    }

    local function normalizeRobloxAsset(input)
        if not input or type(input) ~= "string" then return nil end
        local s = input:gsub("%s", "")
        if s == "" then return nil end
        if s:match("^%d+$") then return "rbxassetid://" .. s end
        local id = s:match("^rbxassetid://(%d+)")
        if id then return "rbxassetid://" .. id end
        id = s:match("^rbxassetid:(%d+)$")
        if id then return "rbxassetid://" .. id end
        id = s:match("roblox%.com/asset/?%?id=(%d+)")
        if id then return "rbxassetid://" .. id end
        id = s:match("roblox%.com/library/(%d+)")
        if id then return "rbxassetid://" .. id end
        id = s:match("roblox%.com/catalog/(%d+)")
        if id then return "rbxassetid://" .. id end
        return nil
    end

    local function getClipboardText()
        if type(getclipboard) == "function" then
            local ok, r = pcall(getclipboard)
            if ok and r then return tostring(r) end
        end
        if type(syn) == "table" and type(syn.get_clipboard) == "function" then
            local ok, r = pcall(syn.get_clipboard)
            if ok and r then return tostring(r) end
        end
        if type(fluxus) == "table" and type(fluxus.getclipboard) == "function" then
            local ok, r = pcall(fluxus.getclipboard)
            if ok and r then return tostring(r) end
        end
        return ""
    end

    local popupQueue = {}
    local popupActive = false

    local function ShowMentionPopup(title, subtitle, accentColor)
        table.insert(popupQueue, {t=title, s=subtitle, c=accentColor or Color3.fromRGB(88,101,242)})
        if popupActive then return end
        task.spawn(function()
            popupActive = true
            while #popupQueue > 0 do
                local data = table.remove(popupQueue, 1)
                local popup = Instance.new("Frame")
                popup.Size = UDim2.new(0, 340, 0, 56)
                popup.Position = UDim2.new(0.5, -170, 0, -80)
                popup.BackgroundColor3 = Color3.fromRGB(30, 32, 40)
                popup.BackgroundTransparency = 1
                popup.BorderSizePixel = 0
                popup.ZIndex = 2000
                popup.Parent = screenGui

                local corner = Instance.new("UICorner")
                corner.CornerRadius = UDim.new(0, 10)
                corner.Parent = popup
                local stroke = Instance.new("UIStroke")
                stroke.Color = data.c; stroke.Thickness = 1.5
                stroke.Transparency = 1; stroke.Parent = popup

                local accent = Instance.new("Frame")
                accent.Size = UDim2.new(0, 4, 1, -16)
                accent.Position = UDim2.new(0, 0, 0, 8)
                accent.BackgroundColor3 = data.c
                accent.BorderSizePixel = 0
                accent.ZIndex = 2001
                accent.Parent = popup
                Instance.new("UICorner", accent).CornerRadius = UDim.new(0, 2)

                local titleLbl = Instance.new("TextLabel")
                titleLbl.Size = UDim2.new(1, -24, 0, 22)
                titleLbl.Position = UDim2.new(0, 14, 0, 8)
                titleLbl.BackgroundTransparency = 1
                titleLbl.Text = data.t
                titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
                titleLbl.Font = Enum.Font.GothamBold
                titleLbl.TextSize = 13
                titleLbl.TextXAlignment = Enum.TextXAlignment.Left
                titleLbl.TextTruncate = Enum.TextTruncate.AtEnd
                titleLbl.TextTransparency = 1
                titleLbl.ZIndex = 2001
                titleLbl.Parent = popup

                local subLbl = Instance.new("TextLabel")
                subLbl.Size = UDim2.new(1, -24, 0, 18)
                subLbl.Position = UDim2.new(0, 14, 0, 30)
                subLbl.BackgroundTransparency = 1
                subLbl.Text = data.s or ""
                subLbl.TextColor3 = Color3.fromRGB(180, 185, 195)
                subLbl.Font = Enum.Font.Gotham
                subLbl.TextSize = 11
                subLbl.TextXAlignment = Enum.TextXAlignment.Left
                subLbl.TextTruncate = Enum.TextTruncate.AtEnd
                subLbl.TextTransparency = 1
                subLbl.ZIndex = 2001
                subLbl.Parent = popup

                local tIn = TweenInfo.new(0.35, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                TweenService:Create(popup, tIn, {Position = UDim2.new(0.5, -170, 0, 20), BackgroundTransparency = 0}):Play()
                TweenService:Create(stroke, tIn, {Transparency = 0.2}):Play()
                TweenService:Create(accent, tIn, {BackgroundTransparency = 0}):Play()
                TweenService:Create(titleLbl, tIn, {TextTransparency = 0}):Play()
                TweenService:Create(subLbl, tIn, {TextTransparency = 0}):Play()

                task.wait(4)

                local tOut = TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In)
                TweenService:Create(popup, tOut, {Position = UDim2.new(0.5, -170, 0, -80), BackgroundTransparency = 1}):Play()
                TweenService:Create(stroke, tOut, {Transparency = 1}):Play()
                TweenService:Create(accent, tOut, {BackgroundTransparency = 1}):Play()
                TweenService:Create(titleLbl, tOut, {TextTransparency = 1}):Play()
                TweenService:Create(subLbl, tOut, {TextTransparency = 1}):Play()
                task.wait(0.3)
                if popup and popup.Parent then popup:Destroy() end
            end
            popupActive = false
        end)
    end

local function showProfilePopup(data)
    local panel = S.ProfilePanel
    if not panel then return end
    
    panel:ClearAllChildren()

    -- Background Gradient
    panel.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
    local pGrad = Instance.new("UIGradient")
    pGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
    })
    pGrad.Rotation = 90
    pGrad.Parent = panel
    Instance.new("UICorner", panel).CornerRadius = UDim.new(0, 12)

    -- Close Button (X) - Nasa pinakataas
    local closeX = Instance.new("TextButton")
    closeX.Size = UDim2.fromOffset(28, 28)
    closeX.Position = UDim2.new(1, -38, 0, 15)
    closeX.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    closeX.Text = "X"
    closeX.TextColor3 = Color3.fromRGB(200, 200, 200)
    closeX.Font = Enum.Font.GothamBold
    closeX.TextSize = 12
    closeX.AutoButtonColor = true
    closeX.ZIndex = 22
    closeX.Parent = panel
    Instance.new("UICorner", closeX).CornerRadius = UDim.new(1, 0)

    closeX.MouseButton1Click:Connect(function()
        TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
            Position = UDim2.new(1, 0, 0, 0)
        }):Play()
    end)

    -- =====================================================================
    -- TOP ROW (Avatar + Join Button)
    -- =====================================================================
    local topRow = Instance.new("Frame")
    topRow.Size = UDim2.new(1, -40, 0, 64)
    topRow.Position = UDim2.new(0, 20, 0, 40) -- Inadjust pababa ng konti
    topRow.BackgroundTransparency = 1
    topRow.ZIndex = 21
    topRow.Parent = panel

    -- Profile Icon
    local avatar = Instance.new("ImageLabel")
    avatar.Size = UDim2.fromOffset(64, 64)
    avatar.Position = UDim2.new(0, 0, 0, 0)
    avatar.BackgroundColor3 = Color3.fromRGB(47, 49, 54)
    avatar.BorderSizePixel = 0
    avatar.Image = ""
    avatar.ZIndex = 22
    avatar.Parent = topRow
    Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
    
    local aStroke = Instance.new("UIStroke")
    aStroke.Color = Color3.fromRGB(60, 60, 60)
    aStroke.Thickness = 2
    aStroke.Parent = avatar

    if data.userId and data.userId > 0 then
        task.spawn(function()
            local ok, url = pcall(P.GetUserThumbnailAsync, P, data.userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
            if ok and url and avatar.Parent then avatar.Image = url end
        end)
    end

    -- Join Button (Nilagyan ng Stroke at inayos ang posisyon)
    local joinBtn = Instance.new("TextButton")
    joinBtn.Size = UDim2.fromOffset(90, 34)
    joinBtn.Position = UDim2.new(1, 0, 1, 0) -- Nakaposisyon sa ilalim ng topRow para hindi umabot sa X
    joinBtn.AnchorPoint = Vector2.new(1, 1)
    joinBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    joinBtn.Text = "JOIN GAME"
    joinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    joinBtn.Font = Enum.Font.GothamBold
    joinBtn.TextSize = 12
    joinBtn.AutoButtonColor = false
    joinBtn.ZIndex = 22
    joinBtn.Parent = topRow
    
    Instance.new("UICorner", joinBtn).CornerRadius = UDim.new(0, 6)
    
    -- [BAGONG DAGDAG] Stroke para sa Join Button
    local jStroke = Instance.new("UIStroke")
    jStroke.Color = Color3.fromRGB(80, 80, 80)
    jStroke.Thickness = 1
    jStroke.Parent = joinBtn

    joinBtn.MouseEnter:Connect(function()
        TweenService:Create(jStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(150, 150, 150)}):Play()
    end)
    joinBtn.MouseLeave:Connect(function()
        TweenService:Create(jStroke, TweenInfo.new(0.2), {Color = Color3.fromRGB(80, 80, 80)}):Play()
    end)

    joinBtn.MouseButton1Click:Connect(function()
        if data.placeId and data.jobId and tostring(data.jobId) ~= "Not Available" then
            local ok = pcall(function()
                TeleportService:TeleportToPlaceInstance(tonumber(data.placeId), tostring(data.jobId), L)
            end)
            if not ok then notify("Teleport Failed", "Executor blocked the teleport.") end
        elseif data.placeId then
            local ok = pcall(function()
                TeleportService:Teleport(tonumber(data.placeId), L)
            end)
            if not ok then notify("Teleport Failed", "Could not join the game.") end
        else
            notify("Cannot Join", "This message is old.")
        end
    end)

    -- =====================================================================
    -- NAME (Below Icon)
    -- =====================================================================
    local nameLbl = Instance.new("TextLabel")
    nameLbl.Size = UDim2.new(1, -40, 0, 24)
    nameLbl.Position = UDim2.new(0, 20, 0, 115) -- Inadjust pababa
    nameLbl.BackgroundTransparency = 1
    nameLbl.Text = "@" .. tostring(data.name or "?")
    nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLbl.Font = Enum.Font.GothamBold
    nameLbl.TextSize = 18
    nameLbl.TextXAlignment = Enum.TextXAlignment.Left
    nameLbl.ZIndex = 21
    nameLbl.Parent = panel
    
    local nGrad = Instance.new("UIGradient")
    nGrad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 150)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 100)),
    }
    nGrad.Parent = nameLbl

    -- =====================================================================
    -- INFO CARD (Compact)
    -- =====================================================================
    local infoCard = Instance.new("Frame")
    infoCard.Size = UDim2.new(1, -40, 0, 80) -- Dinagdagan ng konting height para sa gradient text
    infoCard.Position = UDim2.new(0, 20, 0, 150)
    infoCard.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    infoCard.BorderSizePixel = 0
    infoCard.ZIndex = 21
    infoCard.Parent = panel
    Instance.new("UICorner", infoCard).CornerRadius = UDim.new(0, 8)
    
    local icStroke = Instance.new("UIStroke")
    icStroke.Color = Color3.fromRGB(50, 50, 50)
    icStroke.Thickness = 1
    icStroke.Parent = infoCard

    local icPad = Instance.new("UIPadding")
    icPad.PaddingTop = UDim.new(0, 10)
    icPad.PaddingBottom = UDim.new(0, 10)
    icPad.PaddingLeft = UDim.new(0, 12)
    icPad.PaddingRight = UDim.new(0, 12)
    icPad.Parent = infoCard
    
    local icLayout = Instance.new("UIListLayout")
    icLayout.Padding = UDim.new(0, 4)
    icLayout.SortOrder = Enum.SortOrder.LayoutOrder
    icLayout.Parent = infoCard

    local function infoRow(labelText, valueText, order)
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(1, 0, 0, 12)
        lbl.BackgroundTransparency = 1
        lbl.Text = labelText
        lbl.TextColor3 = Color3.fromRGB(140, 145, 155)
        lbl.Font = Enum.Font.GothamBold
        lbl.TextSize = 10
        lbl.TextXAlignment = Enum.TextXAlignment.Left
        lbl.LayoutOrder = order
        lbl.ZIndex = 22
        lbl.Parent = infoCard

        local val = Instance.new("TextLabel")
        val.Size = UDim2.new(1, 0, 0, 16)
        val.BackgroundTransparency = 1
        val.Text = tostring(valueText or "N/A")
        val.TextColor3 = Color3.fromRGB(255, 255, 255) -- Base white
        val.Font = Enum.Font.GothamMedium
        val.TextSize = 12
        val.TextXAlignment = Enum.TextXAlignment.Left
        val.TextTruncate = Enum.TextTruncate.AtEnd
        val.LayoutOrder = order + 1
        val.ZIndex = 22
        val.Parent = infoCard
        
        -- [BAGONG DAGDAG] Gradient sa Values ng Info para maging colorful
        local vGrad = Instance.new("UIGradient")
        vGrad.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 255, 150)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 200, 255))
        }
        vGrad.Parent = val
    end

    infoRow("GAME NAME", tostring(data.gameName or "Unknown Game"), 1)
    infoRow("JOB ID", data.jobId and tostring(data.jobId) or "Not Available", 3)

    -- I-slide pabalik sa screen
    TweenService:Create(panel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()
end

    local function showImageDialog(imageUrl)
        local backdrop = Instance.new("TextButton")
        backdrop.Size = UDim2.new(1, 0, 1, 0)
        backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        backdrop.BackgroundTransparency = 0.6
        backdrop.Text = ""
        backdrop.AutoButtonColor = false
        backdrop.ZIndex = 500
        backdrop.Parent = screenGui

        local dialog = Instance.new("Frame")
        dialog.Size = UDim2.new(0, 480, 0, 380)
        dialog.Position = UDim2.new(0.5, -240, 0.5, -190)
        dialog.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
        dialog.BorderSizePixel = 0
        dialog.ZIndex = 501
        dialog.Parent = screenGui
        Instance.new("UICorner", dialog).CornerRadius = UDim.new(0, 12)
        local dStroke = Instance.new("UIStroke")
        dStroke.Color = Color3.fromRGB(88, 101, 242)
        dStroke.Thickness = 1.5
        dStroke.Transparency = 0.3
        dStroke.Parent = dialog

        local img = Instance.new("ImageLabel")
        img.Size = UDim2.new(1, -24, 1, -72)
        img.Position = UDim2.new(0, 12, 0, 12)
        img.BackgroundColor3 = Color3.fromRGB(12, 12, 16)
        img.BorderSizePixel = 0
        img.Image = imageUrl
        img.ScaleType = Enum.ScaleType.Fit
        img.ZIndex = 502
        img.Parent = dialog
        Instance.new("UICorner", img).CornerRadius = UDim.new(0, 8)

        local function destroy()
            if backdrop and backdrop.Parent then backdrop:Destroy() end
            if dialog and dialog.Parent then dialog:Destroy() end
        end
        backdrop.MouseButton1Click:Connect(destroy)

        local closeBtn = Instance.new("TextButton")
        closeBtn.Size = UDim2.new(0, 100, 0, 32)
        closeBtn.Position = UDim2.new(0.5, -50, 1, -42)
        closeBtn.BackgroundColor3 = Color3.fromRGB(60, 63, 70)
        closeBtn.Text = "Close"
        closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        closeBtn.Font = Enum.Font.GothamBold
        closeBtn.TextSize = 12
        closeBtn.AutoButtonColor = true
        closeBtn.ZIndex = 503
        closeBtn.Parent = dialog
        Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 6)
        closeBtn.MouseButton1Click:Connect(destroy)

        local copyBtn = Instance.new("TextButton")
        copyBtn.Size = UDim2.new(0, 110, 0, 32)
        copyBtn.Position = UDim2.new(1, -122, 1, -42)
        copyBtn.BackgroundColor3 = Color3.fromRGB(88, 101, 242)
        copyBtn.Text = "Copy ID"
        copyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        copyBtn.Font = Enum.Font.GothamBold
        copyBtn.TextSize = 12
        copyBtn.AutoButtonColor = true
        copyBtn.ZIndex = 503
        copyBtn.Parent = dialog
        Instance.new("UICorner", copyBtn).CornerRadius = UDim.new(0, 6)
        copyBtn.MouseButton1Click:Connect(function()
            local id = imageUrl:match("(%d+)")
            if setclipboard then pcall(setclipboard, id or imageUrl)
            elseif toclipboard then pcall(toclipboard, id or imageUrl)
            elseif type(syn) == "table" and syn.write_clipboard then pcall(syn.write_clipboard, id or imageUrl) end
            notify("IOHUB", "Asset ID copied!", 2)
        end)
    end

    local function showOnlinePlayersDialog(others)
        local backdrop = Instance.new("TextButton")
        backdrop.Size = UDim2.new(1, 0, 1, 0)
        backdrop.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        backdrop.BackgroundTransparency = 0.45
        backdrop.Text = ""
        backdrop.AutoButtonColor = false
        backdrop.ZIndex = 500
        backdrop.Parent = screenGui

        local dialog = Instance.new("Frame")
        dialog.Size = UDim2.new(0, 340, 0, 360)
        dialog.Position = UDim2.new(0.5, -170, 0.5, -180)
        dialog.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        dialog.BorderSizePixel = 0
        dialog.ZIndex = 501
        dialog.Parent = screenGui
        Instance.new("UICorner", dialog).CornerRadius = UDim.new(0, 12)
        local dStroke = Instance.new("UIStroke")
        dStroke.Color = Color3.fromRGB(88, 101, 242)
        dStroke.Thickness = 1.5
        dStroke.Transparency = 0.3
        dStroke.Parent = dialog

        local dTitle = Instance.new("TextLabel")
        dTitle.Size = UDim2.new(1, -60, 0, 32)
        dTitle.Position = UDim2.new(0, 14, 0, 12)
        dTitle.BackgroundTransparency = 1
        dTitle.Text = "Online Players ("..(1 + #others)..")"
        dTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
        dTitle.Font = Enum.Font.GothamBold
        dTitle.TextSize = 16
        dTitle.TextXAlignment = Enum.TextXAlignment.Left
        dTitle.ZIndex = 502
        dTitle.Parent = dialog

        local closeX = Instance.new("TextButton")
        closeX.Size = UDim2.fromOffset(24, 24)
        closeX.Position = UDim2.new(1, -36, 0, 14)
        closeX.BackgroundColor3 = Color3.fromRGB(60, 62, 70)
        closeX.Text = "X"
        closeX.TextColor3 = Color3.fromRGB(230, 230, 230)
        closeX.Font = Enum.Font.GothamBold
        closeX.TextSize = 12
        closeX.AutoButtonColor = true
        closeX.ZIndex = 502
        closeX.Parent = dialog
        Instance.new("UICorner", closeX).CornerRadius = UDim.new(0, 6)

        local function destroy()
            if backdrop and backdrop.Parent then backdrop:Destroy() end
            if dialog and dialog.Parent then dialog:Destroy() end
        end
        closeX.MouseButton1Click:Connect(destroy)
        backdrop.MouseButton1Click:Connect(destroy)

        local listFrame = Instance.new("ScrollingFrame")
        listFrame.Size = UDim2.new(1, -28, 1, -110)
        listFrame.Position = UDim2.new(0, 14, 0, 50)
        listFrame.BackgroundTransparency = 1
        listFrame.BorderSizePixel = 0
        listFrame.ScrollBarThickness = 4
        listFrame.ScrollBarImageColor3 = Color3.fromRGB(80, 82, 88)
        listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
        listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
        listFrame.ZIndex = 502
        listFrame.Parent = dialog

        local listLayout = Instance.new("UIListLayout")
        listLayout.Padding = UDim.new(0, 8)
        listLayout.SortOrder = Enum.SortOrder.LayoutOrder
        listLayout.Parent = listFrame

        local function makePlayerCard(name, gameName, isMe, userId, order)
            local card = Instance.new("Frame")
            card.Size = UDim2.new(1, 0, 0, 56)
            card.BackgroundColor3 = isMe and Color3.fromRGB(44, 46, 56) or Color3.fromRGB(36, 38, 46)
            card.BorderSizePixel = 0
            card.LayoutOrder = order
            card.ZIndex = 503
            card.Parent = listFrame
            Instance.new("UICorner", card).CornerRadius = UDim.new(0, 8)
            local cStroke = Instance.new("UIStroke")
            cStroke.Color = isMe and Color3.fromRGB(88, 101, 242) or Color3.fromRGB(60, 62, 70)
            cStroke.Thickness = 1
            cStroke.Transparency = isMe and 0.4 or 0.5
            cStroke.Parent = card

            local avatar = Instance.new("ImageLabel")
            avatar.Size = UDim2.fromOffset(38, 38)
            avatar.Position = UDim2.new(0, 8, 0.5, -19)
            avatar.BackgroundColor3 = Color3.fromRGB(47, 49, 54)
            avatar.BorderSizePixel = 0
            avatar.Image = ""
            avatar.ZIndex = 504
            avatar.Parent = card
            Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
            if userId and userId > 0 then
                task.spawn(function()
                    local ok, url = pcall(P.GetUserThumbnailAsync, P, userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
                    if ok and url and avatar.Parent then avatar.Image = url end
                end)
            end

            local nameLbl = Instance.new("TextLabel")
            nameLbl.Size = UDim2.new(1, -62, 0, 18)
            nameLbl.Position = UDim2.new(0, 54, 0, 8)
            nameLbl.BackgroundTransparency = 1
            nameLbl.Text = "@" .. name .. (isMe and " (You)" or "")
            nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
            nameLbl.Font = Enum.Font.GothamBold
            nameLbl.TextSize = 13
            nameLbl.TextXAlignment = Enum.TextXAlignment.Left
            nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            nameLbl.ZIndex = 504
            nameLbl.Parent = card
            local nGrad = Instance.new("UIGradient")
            nGrad.Color = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 150)),
                ColorSequenceKeypoint.new(0.5, Color3.fromRGB(200, 150, 255)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 200, 255))
            }
            nGrad.Parent = nameLbl

            local gameLbl = Instance.new("TextLabel")
            gameLbl.Size = UDim2.new(1, -62, 0, 16)
            gameLbl.Position = UDim2.new(0, 54, 0, 28)
            gameLbl.BackgroundTransparency = 1
            gameLbl.Text = "🎮 " .. tostring(gameName or "Unknown Game")
            gameLbl.TextColor3 = Color3.fromRGB(100, 255, 150)
            gameLbl.Font = Enum.Font.GothamMedium
            gameLbl.TextSize = 11
            gameLbl.TextXAlignment = Enum.TextXAlignment.Left
            gameLbl.TextTruncate = Enum.TextTruncate.AtEnd
            gameLbl.ZIndex = 504
            gameLbl.Parent = card
            local gGrad = Instance.new("UIGradient")
            gGrad.Color = ColorSequence.new{
                ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 255, 150)),
                ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 200, 255))
            }
            gGrad.Parent = gameLbl
        end

        makePlayerCard(L.Name, GameName, true, L.UserId, 0)
        for i, info in ipairs(others) do
            makePlayerCard(info.n or "?", info.g or "Unknown Game", false, tonumber(info.uid), i)
        end

        if #others == 0 then
            local empty = Instance.new("TextLabel")
            empty.Size = UDim2.new(1, 0, 0, 40)
            empty.BackgroundTransparency = 1
            empty.Text = "Walang ibang online users ngayon."
            empty.TextColor3 = Color3.fromRGB(150, 150, 160)
            empty.Font = Enum.Font.Gotham
            empty.TextSize = 12
            empty.LayoutOrder = 999
            empty.ZIndex = 504
            empty.Parent = listFrame
        end
    end

    local function Req()
        if type(request)=="function" then return request end
        if type(http_request)=="function" then return http_request end
        if type(syn)=="table" and type(syn.request)=="function" then return syn.request end
        if type(fluxus)=="table" and type(fluxus.request)=="function" then return fluxus.request end
        local ok,g=pcall(function() return type(getgenv)=="function" and getgenv() or nil end)
        if ok and type(g)=="table" then
            if type(g.request)=="function" then return g.request end
            if type(g.http_request)=="function" then return g.http_request end
        end
        return nil
    end

    local RQ = Req()

    local function Http(o)
        if not RQ then return nil, "no request" end
        local ok,r=pcall(RQ,o)
        if not ok or type(r)~="table" then return nil, tostring(r) end
        local s=tonumber(r.StatusCode or r.Status or r.status_code or r.status)
        local b=tostring(r.Body or r.body or r.Data or r.data or "")
        local suc=r.Success; if suc==nil then suc=r.success end
        if suc==false then return nil, "fail" end
        if s and s~=0 and (s<200 or s>=300) then return nil, "HTTP "..tostring(s) end
        return b
    end

    local function Enc(v)
        local ok,r=pcall(H.JSONEncode,H,v); return ok and r or "{}"
    end
    local function Dec(v)
        local ok,r=pcall(H.JSONDecode,H,v); return ok and r or nil
    end
    local function Url(v) return H:UrlEncode(tostring(v)) end
    local function Tw(o,t,p)
        return TS:Create(o,TweenInfo.new(t or 0.12,Enum.EasingStyle.Quad,Enum.EasingDirection.Out),p)
    end

    local function AddBorder(obj,ic,oc,it,ot)
        local o=Instance.new("UIStroke"); o.Name="OuterStroke"
        o.Color=oc or Color3.fromRGB(88,101,242); o.Thickness=ot or 1.5
        o.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; o.Parent=obj
        local i=Instance.new("UIStroke"); i.Name="InnerStroke"
        i.Color=ic or Color3.fromRGB(0,0,0); i.Thickness=it or 1
        i.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; i.Parent=obj
        return o
    end

    local function BindBorder(btn,baseT,hoverT,clickT)
        baseT=baseT or 1.5; hoverT=hoverT or 2.4; clickT=clickT or 3
        local outer=btn:FindFirstChild("OuterStroke")
        if not outer then return end
        btn.MouseEnter:Connect(function() Tw(outer,0.1,{Thickness=hoverT}):Play() end)
        btn.MouseLeave:Connect(function() Tw(outer,0.1,{Thickness=baseT}):Play() end)
        btn.MouseButton1Down:Connect(function() Tw(outer,0.08,{Thickness=clickT}):Play() end)
        btn.MouseButton1Up:Connect(function() Tw(outer,0.08,{Thickness=hoverT}):Play() end)
    end

    local function RelTime(ts)
        local t=tonumber(ts) or 0
        if t>1e12 then t=math.floor(t/1000) end
        local d=os.time()-t
        if d<60 then return "just now"
        elseif d<3600 then return math.floor(d/60).."m"
        elseif d<86400 then return math.floor(d/3600).."h"
        else return os.date("%m/%d",t) end
    end

    local function fmtName(dn,un)
        dn,un=tostring(dn or "?"),tostring(un or "?")
        if dn:lower()==un:lower() then return dn end
        return dn.." (@"..un..")"
    end

    function S:_base() return C.DB:gsub("/+$","") end

    function S:_o(t,p)
        local o=Instance.new(t[1])
        for k,v in pairs(t[2] or {}) do o[k]=v end
        o.Parent=p
        return o
    end

    function S:_ico(name,size,col)
        local img=Instance.new("ImageLabel")
        img.BackgroundTransparency=1
        img.Size=UDim2.fromOffset(size or 14,size or 14)
        img.Image=I[name] or ""
        img.ImageColor3=col or Color3.new(1,1,1)
        img.ScaleType=Enum.ScaleType.Fit
        return img
    end

    function S:_notice(t,c)
        if not self.Status then return end
        self.Status.Text=t
        self.Status.TextColor3=c or Color3.fromRGB(160,165,175)
        local s=os.clock(); self._ns=s
        task.delay(2,function()
            if self.Alive and self._ns==s and self.Status then
                self.Status.Text="● Active Now ("..(self.OnlineCount or 1)..")"
                self.Status.TextColor3=Color3.new(1,1,1)
            end
        end)
    end

    function S:_bottom()
        task.defer(function()
            if self.List then
                self.List.CanvasPosition=Vector2.new(0,math.max(0,self.List.AbsoluteCanvasSize.Y-self.List.AbsoluteWindowSize.Y))
            end
        end)
    end

    function S:_isBottom()
        if not self.List then return true end
        local m=math.max(0,self.List.AbsoluteCanvasSize.Y-self.List.AbsoluteWindowSize.Y)
        return m-self.List.CanvasPosition.Y<70
    end

    function S:SetReply(d)
        self.ReplyTo=d
        if self.ReplyBar and self.ReplyLabel then
            if d then
                self.ReplyBar.Visible=true
                self.ReplyLabel.Text="Reply: @"..(d.Username or d.username or "?")
            else
                self.ReplyBar.Visible=false
            end
        end
    end

    function S:ShowOnlineList()
    if not self.ActivePanel then return end
    
    -- Linisin ang lumang listahan
    for _, child in ipairs(self.ActivePanel:GetChildren()) do
        if child:IsA("ScrollingFrame") then child:Destroy() end
    end

    local others = {}
    for _, info in pairs(self.Online or {}) do
        table.insert(others, info)
    end
    table.sort(others, function(a, b) return (a.n or "") < (b.n or "") end)

    -- Gumawa ng ScrollingFrame
    local listFrame = Instance.new("ScrollingFrame")
    listFrame.Size = UDim2.new(1, -20, 1, -70) 
    listFrame.Position = UDim2.new(0, 10, 0, 55)
    listFrame.BackgroundTransparency = 1
    listFrame.BorderSizePixel = 0
    listFrame.ScrollBarThickness = 0 -- [INAYOS] GINAWANG 0 PARA HINDI KITA
    listFrame.CanvasSize = UDim2.new(0, 0, 0, 0)
    listFrame.AutomaticCanvasSize = Enum.AutomaticSize.Y
    listFrame.ZIndex = 12
    listFrame.Parent = self.ActivePanel

    local listPadding = Instance.new("UIPadding")
    listPadding.PaddingLeft = UDim.new(0, 4)
    listPadding.PaddingRight = UDim.new(0, 4)
    listPadding.PaddingTop = UDim.new(0, 4)
    listPadding.Parent = listFrame

    local listLayout = Instance.new("UIListLayout")
    listLayout.Padding = UDim.new(0, 6) -- [INAYOS] Ginawang 6 lang para hindi masikip
    listLayout.SortOrder = Enum.SortOrder.LayoutOrder
    listLayout.Parent = listFrame

    -- Function para gumawa ng player card
    local function makePlayerCard(name, gameName, isMe, userId, order)
        local card = Instance.new("Frame")
        card.Size = UDim2.new(1, 0, 0, 52) -- [INAYOS] Height 52 (dating 60)
        card.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        card.BorderSizePixel = 0
        card.LayoutOrder = order
        card.ZIndex = 13
        card.Parent = listFrame
        
        local cCorner = Instance.new("UICorner", card)
        cCorner.CornerRadius = UDim.new(0, 8)
        
        local cardGrad = Instance.new("UIGradient")
        if isMe then
            cardGrad.Color = ColorSequence.new(Color3.fromRGB(40, 45, 60), Color3.fromRGB(25, 30, 45))
        else
            cardGrad.Color = ColorSequence.new(Color3.fromRGB(35, 35, 35), Color3.fromRGB(22, 22, 22))
        end
        cardGrad.Rotation = 90
        cardGrad.Parent = card

        local cStroke = Instance.new("UIStroke", card)
        cStroke.Color = isMe and Color3.fromRGB(88, 101, 242) or Color3.fromRGB(55, 55, 55)
        cStroke.Thickness = 1
        cStroke.Transparency = 0.5

        local avatar = Instance.new("ImageLabel")
        avatar.Size = UDim2.fromOffset(36, 36) -- [INAYOS] 36x36 (dating 40x40)
        avatar.Position = UDim2.new(0, 8, 0.5, -18)
        avatar.BackgroundColor3 = Color3.fromRGB(47, 49, 54)
        avatar.BorderSizePixel = 0
        avatar.Image = ""
        avatar.ZIndex = 14
        avatar.Parent = card
        Instance.new("UICorner", avatar).CornerRadius = UDim.new(1, 0)
        
        if userId and userId > 0 then
            task.spawn(function()
                local ok, url = pcall(P.GetUserThumbnailAsync, P, userId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size48x48)
                if ok and url and avatar.Parent then avatar.Image = url end
            end)
        end

        local nameLbl = Instance.new("TextLabel")
        nameLbl.Size = UDim2.new(1, -55, 0, 16)
        nameLbl.Position = UDim2.new(0, 52, 0, 8) 
        nameLbl.BackgroundTransparency = 1
        nameLbl.Text = "@" .. name .. (isMe and " (You)" or "")
        nameLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLbl.Font = Enum.Font.GothamBold
        nameLbl.TextSize = 12 -- [INAYOS] 12 (dating 13)
        nameLbl.TextXAlignment = Enum.TextXAlignment.Left
        nameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        nameLbl.ZIndex = 14
        nameLbl.Parent = card

        local gameLbl = Instance.new("TextLabel")
        gameLbl.Size = UDim2.new(1, -55, 0, 14)
        gameLbl.Position = UDim2.new(0, 52, 0, 26)
        gameLbl.BackgroundTransparency = 1
        gameLbl.Text = "🎮 " .. tostring(gameName or "Unknown Game")
        gameLbl.TextColor3 = Color3.fromRGB(100, 255, 150)
        gameLbl.Font = Enum.Font.GothamMedium
        gameLbl.TextSize = 10 -- [INAYOS] 10 (dating 11)
        gameLbl.TextXAlignment = Enum.TextXAlignment.Left
        gameLbl.TextTruncate = Enum.TextTruncate.AtEnd
        gameLbl.ZIndex = 14
        gameLbl.Parent = card
    end

    makePlayerCard(L.Name, GameName, true, L.UserId, 0)
    for i, info in ipairs(others) do
        makePlayerCard(info.n or "?", info.g or "Unknown Game", false, tonumber(info.uid), i)
    end
    
    TweenService:Create(self.ActivePanel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Position = UDim2.new(0, 0, 0, 0)
    }):Play()
end

    function S:_postMessage(body)
        local path = self:_base() .. "/public_chat.json"
        local ok = false
        local res = select(1, Http({Url=path, Method="POST", Headers={["Content-Type"]="application/json"}, Body=Enc(body)}))
        if res then ok = true end
        if not ok then
            local id = tostring(L.UserId).."_"..tostring(os.time()).."_"..tostring(math.random(10000,99999))
            res = select(1, Http({Url=path:gsub("%.json$","").."/"..Url(id)..".json", Method="PUT", Headers={["Content-Type"]="application/json"}, Body=Enc(body)}))
            ok = res ~= nil
        end
        return ok
    end

    function S:SendImage(imageInput)
        local normalized = normalizeRobloxAsset(imageInput)
        if not normalized then
            self:_notice("Roblox asset ID lang ang pwede", Color3.fromRGB(237, 66, 69))
            return false
        end
        if os.clock() - self.LastSend < C.Cool then
            self:_notice("Slow down!", Color3.fromRGB(237, 66, 69))
            return false
        end
        self.LastSend = os.clock()

        local body = {
            sender = L.Name, Username = L.Name, DisplayName = L.DisplayName,
            msg = "[image]", Text = "[image]",
            imageUrl = normalized,
            userId = L.UserId, UserId = L.UserId,
            time = os.time(), timestamp = os.time(),
            gameName = GameName, JobId = game.JobId, PlaceId = game.PlaceId,
        }
        if self.ReplyTo then
            body.replyUser = fmtName(self.ReplyTo.DisplayName, self.ReplyTo.Username)
            body.replyText = tostring(self.ReplyTo.Text or ""):sub(1, 40)
            body.replyTo = self.ReplyTo.Id
            body.replyToUserId = self.ReplyTo.UserId
        end

        if not self:_postMessage(body) then
            self:_notice("Image send failed", Color3.fromRGB(237, 66, 69))
            return false
        end

        self:NewMessage(body)
        self.LastCount = self.LastCount + 1
        self:SetReply(nil)
        return true
    end

    function S:NewMessage(d)
        if not self.Alive or not self.List then return end
        if type(d)~="table" then return end
        local id=tostring(d.Id or d.id or d._key or "")
        local uid=tonumber(d.UserId or d.userId or d.userId or 0) or 0
        local un=tostring(d.Username or d.username or d.sender or "?")
        local raw=tostring(d.Text or d.text or d.msg or "")
        local ts=tonumber(d.timestamp or d.time or 0) or 0
        local gName=tostring(d.gameName or d.GameName or "Unknown Game")
        local msgPlaceId=d.PlaceId or d.placeId
        local msgJobId=d.JobId or d.jobId

        local msgImageUrl = ""
        local rawImageField = tostring(d.imageUrl or d.ImageUrl or "")
        if rawImageField ~= "" then
            msgImageUrl = normalizeRobloxAsset(rawImageField) or ""
        end
        if msgImageUrl == "" then
            local auto = normalizeRobloxAsset(raw)
            if auto then msgImageUrl = auto end
        end

        if #raw>C.Max then raw=raw:sub(1,C.Max).."…" end

        local fp=tostring(uid).."|"..tostring(ts).."|"..raw:sub(1,40)
        if (id~="" and self.Seen[id]) or self.Seen[fp] then
            if id~="" then self.Seen[id]=true end
            self.Seen[fp]=true
            return
        end
        if id~="" then self.Seen[id]=true end
        self.Seen[fp]=true

        local stick=self:_isBottom()
        self.Order=self.Order+1
        local mine=(uid==L.UserId) or (un:lower()==L.Name:lower())

        if self.PopupReady then
    local isEveryoneMsg = raw:lower():find("@everyone", 1, true) ~= nil
    local replyTargetUid = tonumber(d.replyToUserId or 0) or 0
    local replyToMe = (replyTargetUid > 0 and replyTargetUid == L.UserId)

    -- Gagamitin na natin yung custom notify() mo
    if isEveryoneMsg and not mine then
        notify("@everyone Mention", "@"..un..": "..raw:sub(1, 40).."...", 4, "warning")
    end
    
    if replyToMe then
        local preview
        if msgImageUrl ~= "" then
            preview = "📷 Sent you an image"
        elseif raw ~= "" then
            preview = '"'..raw:sub(1, 40)..'"'
        else
            preview = "Replied to your message"
        end
        notify("New Reply", "@"..un.." replied:\n"..preview, 4, "info")
    end
end

        local wrap=self:_o({"Frame",{
            Size=UDim2.new(1,-2,0,0),AutomaticSize=Enum.AutomaticSize.Y,
            BackgroundTransparency=1,BorderSizePixel=0,LayoutOrder=self.Order
        }},self.List)

        local row=self:_o({"Frame",{
    Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
    BackgroundColor3=Color3.fromRGB(255,255,255), -- Base white
    BorderSizePixel=0
}},wrap)
self:_o({"UICorner",{CornerRadius=UDim.new(0,6)}},row)

-- Gradient para sa Message Bubbles
local rowGrad = Instance.new("UIGradient")
if mine then
    -- Sariling message (Medyo mas maliwanag at blue-ish)
    rowGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 45, 60)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(28, 32, 45))
    })
else
    -- Iba pang tao (Dark gray)
    rowGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(22, 22, 22))
    })
end
rowGrad.Rotation = 90
rowGrad.Parent = row

local stroke=Instance.new("UIStroke")
stroke.Color=mine and Color3.fromRGB(88,101,242) or Color3.fromRGB(60,60,60)
stroke.Thickness=1
stroke.Transparency=mine and 0.6 or 0.7
stroke.Parent=row
        
        -- ✅ PINALIT: Pinaliit ang padding sa 4 (dating 6)
        self:_o({"UIPadding",{
            PaddingTop=UDim.new(0,4),PaddingBottom=UDim.new(0,4),
            PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,6)
        }},row)
        
        self:_o({"UIListLayout",{
            FillDirection=Enum.FillDirection.Vertical,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder
        }},row)

        local lo=0
        if d.replyUser or d.replyText then
            lo=lo+1
            local rq=self:_o({"Frame",{
                Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,
                BackgroundColor3=Color3.fromRGB(48,50,56),BorderSizePixel=0,LayoutOrder=lo
            }},row)
            self:_o({"UICorner",{CornerRadius=UDim.new(0,4)}},rq)
            self:_o({"UIPadding",{
                PaddingTop=UDim.new(0,3),PaddingBottom=UDim.new(0,3),
                PaddingLeft=UDim.new(0,6),PaddingRight=UDim.new(0,4)
            }},rq)
            self:_o({"TextLabel",{
                Size=UDim2.new(1,-4,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
                Text=tostring(d.replyUser or "?").."\n"..tostring(d.replyText or ""):sub(1,50),
                TextColor3=Color3.fromRGB(160,170,190),Font=Enum.Font.Gotham,TextSize=10,
                TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left
            }},rq)
        end

        lo=lo+1
        local mainContainer = self:_o({"Frame",{Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=lo}},row)
        self:_o({"UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Top}},mainContainer)

        -- ✅ PINALIT: Avatar size 28x28 (dating 36x36)
        local av = self:_o({"ImageButton",{
            Size=UDim2.fromOffset(28,28),BackgroundColor3=Color3.fromRGB(47,49,54),BorderSizePixel=0,Image="",LayoutOrder=1,
            AutoButtonColor=false
        }},mainContainer)
        self:_o({"UICorner",{CornerRadius=UDim.new(1,0)}},av)
        if uid>0 then
            task.spawn(function()
                local ok,url=pcall(P.GetUserThumbnailAsync,P,uid,Enum.ThumbnailType.HeadShot,Enum.ThumbnailSize.Size48x48)
                if ok and url and av.Parent then av.Image=url end
            end)
        end

        local function OpenProfilePopup()
            showProfilePopup({
                name = un, gameName = gName,
                placeId = msgPlaceId, jobId = msgJobId,
                userId = uid,
            })
        end

        av.MouseButton1Click:Connect(OpenProfilePopup)

        -- ✅ PINALIT: Content width -36 (dating -44)
        local contentColumn = self:_o({"Frame",{Size=UDim2.new(1,-36,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,LayoutOrder=2}},mainContainer)
        self:_o({"UIListLayout",{FillDirection=Enum.FillDirection.Vertical,Padding=UDim.new(0,2),SortOrder=Enum.SortOrder.LayoutOrder}},contentColumn)

        local headerRow = self:_o({"Frame",{Size=UDim2.new(1,0,0,20),BackgroundTransparency=1,LayoutOrder=1}},contentColumn)
        local leftHeader = self:_o({"Frame",{Size=UDim2.new(1,-50,1,0),BackgroundTransparency=1}},headerRow)
        self:_o({"UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),SortOrder=Enum.SortOrder.LayoutOrder,VerticalAlignment=Enum.VerticalAlignment.Center}},leftHeader)

local isMsgOwner = isOwner(un)
local displayText = isMsgOwner and "OWNER" or ("@"..un)
local curOrder = 1

local userLabel = self:_o({"TextButton",{
    Size=UDim2.new(0, 0, 1, 0),
    AutomaticSize=Enum.AutomaticSize.X,
    BackgroundTransparency=1,
    Text=displayText,
    TextColor3=Color3.new(1,1,1),
    Font=Enum.Font.GothamBold,
    TextSize=isMsgOwner and 14 or 12,
    AutoButtonColor=false,
    LayoutOrder=curOrder,
    TextXAlignment=Enum.TextXAlignment.Left,
    TextTruncate=Enum.TextTruncate.AtEnd
}},leftHeader)
curOrder = curOrder + 1

if isMsgOwner then
    applyRainbowShimmer(userLabel)
else
    local uGrad = Instance.new("UIGradient")
    uGrad.Color = ColorSequence.new{
        ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 120, 150)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 200, 100))
    }
    uGrad.Parent = userLabel
end

userLabel.MouseButton1Click:Connect(OpenProfilePopup)

if isMsgOwner then
    local badge = Instance.new("ImageLabel")
    badge.Size = UDim2.fromOffset(15, 15)
    badge.BackgroundTransparency = 1
    badge.Image = VERIFIED_ICON
    badge.ImageColor3 = Color3.new(1, 1, 1)   -- ⬅️ PURO PUTI muna (para hindi mag-multiply)
    badge.ScaleType = Enum.ScaleType.Fit
    badge.LayoutOrder = curOrder
    badge.ZIndex = 10                          -- ⬅️ Force render sa ibabaw
    badge.Parent = leftHeader                  -- ⬅️ DAPAT leftHeader, HINDI userLabel
    curOrder = curOrder + 1

    -- Siguraduhing walang gradient/stroke na sumama
    for _, c in ipairs(badge:GetChildren()) do
        if c:IsA("UIGradient") or c:IsA("UIStroke") then
            c:Destroy()
        end
    end
end

self:_o({"TextLabel",{
    Size=UDim2.new(0,0,1,0),
    AutomaticSize=Enum.AutomaticSize.X,
    BackgroundTransparency=1,
    Text="|",
    TextColor3=Color3.fromRGB(150,150,150),
    Font=Enum.Font.Gotham,
    TextSize=12,
    LayoutOrder=curOrder
}},leftHeader) 

        -- ✅ PINALIT: TextSize 12 (dating 13)
        local gameLabel = self:_o({"TextLabel",{
            Size=UDim2.new(1, -100, 1, 0), -- Kakainin yung natitirang space
            BackgroundTransparency=1,Text=gName,TextColor3=Color3.new(1,1,1),
            Font=Enum.Font.GothamBold,TextSize=12,LayoutOrder=3,
            TextTruncate=Enum.TextTruncate.AtEnd, TextXAlignment=Enum.TextXAlignment.Left
        }},leftHeader)
        local gGrad = Instance.new("UIGradient")
        gGrad.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(100, 255, 150)), ColorSequenceKeypoint.new(1, Color3.fromRGB(100, 200, 255))}
        gGrad.Parent = gameLabel

        local rightHeader = self:_o({"Frame",{AnchorPoint=Vector2.new(1,0),Position=UDim2.new(1,0,0,0),Size=UDim2.fromOffset(50,20),BackgroundTransparency=1}},headerRow)
        self:_o({"UIListLayout",{FillDirection=Enum.FillDirection.Horizontal,Padding=UDim.new(0,4),HorizontalAlignment=Enum.HorizontalAlignment.Right,VerticalAlignment=Enum.VerticalAlignment.Center}},rightHeader)

        local replyBtn = self:_o({"ImageButton",{Size=UDim2.fromOffset(14,14),BackgroundTransparency=1,Image=I.reply,ImageColor3=Color3.fromRGB(130,135,145),AutoButtonColor=false,LayoutOrder=1}},rightHeader)
        replyBtn.MouseButton1Click:Connect(function()
            self:SetReply({Id=id,Username=un,DisplayName=un,Text=raw,UserId=uid})
        end)
        replyBtn.MouseEnter:Connect(function() replyBtn.ImageColor3=Color3.fromRGB(88,150,255) end)
        replyBtn.MouseLeave:Connect(function() replyBtn.ImageColor3=Color3.fromRGB(130,135,145) end)

        self:_o({"TextLabel",{Size=UDim2.new(0,0,1,0),AutomaticSize=Enum.AutomaticSize.X,BackgroundTransparency=1,Text=RelTime(ts),TextColor3=Color3.fromRGB(120,125,135),Font=Enum.Font.Gotham,TextSize=10,LayoutOrder=2}},rightHeader)

        -- ✅ PINALIT: TextSize 12 (dating 14)
        local txt=self:_o({"TextLabel",{
            Size=UDim2.new(1,0,0,0),AutomaticSize=Enum.AutomaticSize.Y,BackgroundTransparency=1,
            Text=raw,TextColor3=Color3.fromRGB(235,235,235),Font=Enum.Font.GothamBold,TextSize=12,
            TextWrapped=true,TextXAlignment=Enum.TextXAlignment.Left,TextYAlignment=Enum.TextYAlignment.Top,LayoutOrder=2
        }},contentColumn)
        local chatStroke = Instance.new("UIStroke")
        chatStroke.Color = Color3.fromRGB(0, 0, 0)
        chatStroke.Thickness = 1.2
        chatStroke.Transparency = 0.3
        chatStroke.Parent = txt

        if msgImageUrl ~= "" then
            local imgBtn = Instance.new("ImageButton")
            imgBtn.Size = UDim2.new(1, 0, 0, 140) -- ✅ PINALIT: Height 140 (dating 170)
            imgBtn.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
            imgBtn.BorderSizePixel = 0
            imgBtn.Image = msgImageUrl
            imgBtn.ScaleType = Enum.ScaleType.Crop
            imgBtn.AutoButtonColor = false
            imgBtn.LayoutOrder = 3
            imgBtn.ClipsDescendants = true
            imgBtn.Parent = contentColumn
            Instance.new("UICorner", imgBtn).CornerRadius = UDim.new(0, 6)
            local iStroke = Instance.new("UIStroke")
            iStroke.Color = Color3.fromRGB(60, 62, 70)
            iStroke.Thickness = 1
            iStroke.Transparency = 0.5
            iStroke.Parent = imgBtn

            imgBtn.MouseEnter:Connect(function()
                TweenService:Create(imgBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(30, 30, 40)}):Play()
            end)
            imgBtn.MouseLeave:Connect(function()
                TweenService:Create(imgBtn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(15, 15, 20)}):Play()
            end)
            imgBtn.MouseButton1Click:Connect(function()
                showImageDialog(msgImageUrl)
            end)

            if raw == "[image]" or raw == msgImageUrl then
                txt.Visible = false
            end
        end

        self.Msgs[#self.Msgs+1]=wrap
        while #self.Msgs>C.History+8 do
            local old=table.remove(self.Msgs,1)
            if old then pcall(function() old:Destroy() end) end
        end
        if stick then self:_bottom() end
    end

    function S:Clear()
        for i=#self.Msgs,1,-1 do
            local x=self.Msgs[i]
            if x then pcall(function() x:Destroy() end) end
            self.Msgs[i]=nil
        end
        for k in pairs(self.Seen) do self.Seen[k]=nil end
        self.LastCount=0
        self.Order=0
        self:SetReply(nil)
    end

    function S:_loadChat(full)
        local path=self:_base().."/public_chat.json"
        local body=Http({Url=path,Method="GET",Headers={["Content-Type"]="application/json"}})
        if not body or body=="" or body=="null" then return end
        local data=Dec(body)
        if type(data)~="table" then return end
        local list={}
        for k,v in pairs(data) do
            if type(v)=="table" then
                v._key=tostring(k); v.Id=tostring(k)
                if not v.Text and v.msg then v.Text=v.msg end
                if not v.Username and v.sender then v.Username=v.sender end
                if not v.UserId and v.userId then v.UserId=v.userId end
                if not v.timestamp and v.time then v.timestamp=v.time end
                list[#list+1]=v
            end
        end
        table.sort(list,function(a,b)
            return (tonumber(a.timestamp or a.time) or 0)<(tonumber(b.timestamp or b.time) or 0)
        end)
        if #list>C.History then
            local sliced={}
            for i=#list-C.History+1,#list do sliced[#sliced+1]=list[i] end
            list=sliced
        end
        if full then
            for _,v in ipairs(list) do self:NewMessage(v) end
            self.LastCount=#list; self:_bottom()
        else
            if #list>self.LastCount then
                for i=self.LastCount+1,#list do self:NewMessage(list[i]) end
                self.LastCount=#list
            elseif #list<self.LastCount then
                self:Clear()
                for _,v in ipairs(list) do self:NewMessage(v) end
                self.LastCount=#list
            end
        end
    end

    function S:Send(text)
        if os.clock()-self.LastSend<C.Cool then return false end
        text=tostring(text==nil and (self.Input and self.Input.Text or "") or text or "")
        text=text:gsub("\r",""):gsub("\0",""):gsub("^%s+",""):gsub("%s+$","")
        
        if text=="" then
            self:_notice("Type something",Color3.fromRGB(237,66,69))
            return false
        end

        -- ✅ BAGO: Auto-detect kung Image ID/URL ang tinype sa textbox
        local normalizedImage = normalizeRobloxAsset(text)
        if normalizedImage then
            if self.Input then self.Input.Text = "" end
            return self:SendImage(normalizedImage)
        end

        if #text>C.Max then
            text=text:sub(1,C.Max)
            self:_notice("Trimmed to "..C.Max,Color3.fromRGB(250,200,80))
        end
        self.LastSend=os.clock()
        if self.Input then self.Input.Text="" end

        local body={
            sender=L.Name, Username=L.Name, DisplayName=L.DisplayName,
            msg=text, Text=text, userId=L.UserId, UserId=L.UserId,
            time=os.time(), timestamp=os.time(),
            gameName=GameName, JobId=game.JobId, PlaceId=game.PlaceId
        }
        if self.ReplyTo then
            body.replyUser=fmtName(self.ReplyTo.DisplayName,self.ReplyTo.Username)
            body.replyText=tostring(self.ReplyTo.Text or ""):sub(1,40)
            body.replyTo=self.ReplyTo.Id
            body.replyToUserId=self.ReplyTo.UserId
        end

        if not self:_postMessage(body) then
            self:_notice("Send failed",Color3.fromRGB(237,66,69))
            return false
        end

        self:NewMessage(body)
        self.LastCount=self.LastCount+1
        self:SetReply(nil)
        return true
    end

    function S:_presence()
    -- [BAGONG DAGDAG] Hintayin makuha muna yung tamang pangalan ng laro bago mag-send
    if GameName == "Fetching..." then
        local timeout = 0
        repeat 
            task.wait(0.2) 
            timeout = timeout + 1
        until GameName ~= "Fetching..." or timeout > 25 or not self.Alive -- Max 5 seconds na hintay
    end

    pcall(function()
        Http({
            Url=self:_base().."/presence/"..Url(tostring(L.UserId))..".json",
            Method="PUT", Headers={["Content-Type"]="application/json"},
            Body=Enc({
                t=os.time(), n=L.Name, d=L.DisplayName,
                g=GameName, pid=game.PlaceId, jid=game.JobId,
            }),
        })
    end)
end

    function S:_cleanIfAlone()
        local body=select(1,Http({Url=self:_base().."/presence.json",Method="GET",Headers={["Content-Type"]="application/json"}}))
        if not body or body=="" or body=="null" then
            pcall(function() Http({Url=self:_base().."/public_chat.json",Method="DELETE"}) end)
            self:Clear(); return true
        end
        local d=Dec(body)
        if type(d)~="table" then return false end
        local now,any=os.time(),false
        self.Online={}
        local onlineCount = 1
        for uid,v in pairs(d) do
            if type(v)=="table" and tonumber(v.t) and (now-tonumber(v.t))<=C.PresTTL then
                any=true
                if tostring(uid)~=tostring(L.UserId) then
                    self.Online[tostring(uid)]={
                        n=tostring(v.n or "?"),
                        d=tostring(v.d or v.n or "?"),
                        t=v.t,
                        g=tostring(v.g or "Unknown Game"),
                        pid=v.pid, jid=v.jid,
                        uid=tonumber(uid),
                    }
                    onlineCount = onlineCount + 1
                end
            end
        end
        self.OnlineCount = onlineCount
        if self.Status then
            self.Status.Text = "● Active Now ("..onlineCount..")"
            self.Status.TextColor3 = Color3.new(1,1,1)
        end
        if not any then
            pcall(function() Http({Url=self:_base().."/public_chat.json",Method="DELETE"}) end)
            self:Clear(); return true
        end
        return false
    end

    function S:Destroy()
        self.Alive=false
        pcall(function()
            Http({Url=self:_base().."/presence/"..Url(tostring(L.UserId))..".json",Method="DELETE"})
        end)
        task.wait(0.3)
        pcall(function()
            local body=select(1,Http({Url=self:_base().."/presence.json",Method="GET",Headers={["Content-Type"]="application/json"}}))
            local alone=true
            if body and body~="" and body~="null" then
                local d=Dec(body)
                if type(d)=="table" then
                    local now=os.time()
                    for uid,v in pairs(d) do
                        if type(v)=="table" and tonumber(v.t) and (now-tonumber(v.t))<=C.PresTTL and tostring(uid)~=tostring(L.UserId) then
                            alone=false; break
                        end
                    end
                end
            end
            if alone then Http({Url=self:_base().."/public_chat.json",Method="DELETE"}) end
        end)
        if self.Main then pcall(function() self.Main:Destroy() end) end
        self.Main=nil
    end
 
    function S:Init()
        if self.Alive and self.Main then return self end
        self:Destroy()
        self.Alive=true
        self.PopupReady = false

        local container = pages["Global Chat"]
        local old = container:FindFirstChild("GlobalChatEmbedded")
        if old then old:Destroy() end

          local main=self:_o({"Frame",{
    Name="GlobalChatEmbedded",
    Size=UDim2.new(1, 0, 1, 0),
    Position=UDim2.new(0, 0, 0, 0),
    BackgroundColor3=Color3.fromRGB(255,255,255), -- Base white para sa gradient
    BorderSizePixel=0,ClipsDescendants=true
}},container)
self.Main=main
self:_o({"UICorner",{CornerRadius=UDim.new(0,12)}},main)

-- BAGONG DAGDAG: Main Gradient
local mainGrad = Instance.new("UIGradient")
mainGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(26, 26, 26)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 14))
})
mainGrad.Rotation = 90
mainGrad.Parent = main

-- ❌ TINANGGAL NATIN YUNG AddBorder(main, ...) para hindi na lumabas yung makapal na border sa gilid

local top=self:_o({"Frame",{
    Position=UDim2.new(0,0,0,0),Size=UDim2.new(1,0,0,40),
    BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0
}},main)

local topGrad = Instance.new("UIGradient")
topGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(35, 35, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(20, 20, 20))
})
topGrad.Rotation = 90
topGrad.Parent = top





        local state=self:_o({"TextButton",{
            Position=UDim2.fromOffset(12,10),Size=UDim2.new(1,-24,0,20),
            BackgroundTransparency=1,
            Text="● Active Now (1)",TextColor3=Color3.new(1,1,1),
            Font=Enum.Font.GothamBold,TextSize=16,TextXAlignment=Enum.TextXAlignment.Left,
            AutoButtonColor=false
        }},top)
        local statusGrad = Instance.new("UIGradient")
        statusGrad.Color = ColorSequence.new{
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 200)),
            ColorSequenceKeypoint.new(0.5, Color3.fromRGB(100, 150, 255)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(200, 100, 255))
        }
        statusGrad.Parent = state
        self.Status = state
        state.MouseButton1Click:Connect(function() self:ShowOnlineList() end)
        state.MouseEnter:Connect(function()
            TweenService:Create(state, TweenInfo.new(0.15), {TextTransparency = 0.3}):Play()
        end)
        state.MouseLeave:Connect(function()
            TweenService:Create(state, TweenInfo.new(0.15), {TextTransparency = 0}):Play()
        end)

        local list=self:_o({"ScrollingFrame",{
            Position=UDim2.new(0,4,0,44),Size=UDim2.new(1,-8,1,-112),
            BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=3,
            ScrollBarImageColor3=Color3.fromRGB(80,82,88),AutomaticCanvasSize=Enum.AutomaticSize.Y,
            CanvasSize=UDim2.fromScale(0,0),ScrollingDirection=Enum.ScrollingDirection.Y,ClipsDescendants=true
        }},main)
       self.List=list
self:_o({"UIPadding",{PaddingTop=UDim.new(0,2),PaddingBottom=UDim.new(0,4),PaddingLeft=UDim.new(0,2),PaddingRight=UDim.new(0,2)}},list)
self:_o({"UIListLayout",{Padding=UDim.new(0,5),SortOrder=Enum.SortOrder.LayoutOrder}},list)

-- [BAGONG DAGDAG] SLIDE PANEL PARA SA ACTIVE PLAYERS
local activePanel = self:_o({"Frame",{
    Name = "ActivePanel",
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(1, 0, 0, 0),
    BackgroundColor3 = Color3.fromRGB(255, 255, 255), -- PALITAN TO PUTI PARA LUMABAS GRADIENT
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 10
}}, main)

self:_o({"UICorner",{CornerRadius=UDim.new(0, 12)}},activePanel)

-- Ito yung gradient, kaya dapat puti yung base
local actGrad = Instance.new("UIGradient")
actGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 28)), -- Mas madilim na gray
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 14))
})
actGrad.Rotation = 90
actGrad.Parent = activePanel
self.ActivePanel = activePanel



-- [BAGONG DAGDAG] PROFILE SLIDE PANEL
local profilePanel = self:_o({"Frame",{
    Name = "ProfilePanel",
    Size = UDim2.new(1, 0, 1, 0),
    Position = UDim2.new(1, 0, 0, 0), -- Nakatago sa kanan
    BackgroundColor3 = Color3.fromRGB(255, 255, 255),
    BorderSizePixel = 0,
    ClipsDescendants = true,
    ZIndex = 20 -- Mas mataas sa ActivePanel para hindi mag-overlap
}}, main)

self:_o({"UICorner",{CornerRadius=UDim.new(0, 12)}},profilePanel)

local pGrad = Instance.new("UIGradient")
pGrad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 28)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 14))
})
pGrad.Rotation = 90
pGrad.Parent = profilePanel
self.ProfilePanel = profilePanel



-- PANSAMANTALANG AYUSIN: Ilagay natin yung UIStroke sa labas (hindi sa loob) para hindi magka-cube
-- Actually, yung UIStroke na may ApplyStrokeMode.Border minsan nagca-cause nito.
-- Pero dahil gradient at UICorner tayo, hayaan na natin walang UIStroke yung panel para super smooth.

-- Close Button sa Slide Panel
local closePanelBtn = self:_o({"TextButton",{
    Size=UDim2.fromOffset(30,30), Position=UDim2.new(1,-40,0,10),
    BackgroundColor3=Color3.fromRGB(50,50,50), Text="X", TextColor3=Color3.fromRGB(255,255,255),
    Font=Enum.Font.GothamBold, TextSize=14, ZIndex=11
}},activePanel)
self:_o({"UICorner",{CornerRadius=UDim.new(0,6)}},closePanelBtn)

closePanelBtn.MouseButton1Click:Connect(function()
    TweenService:Create(activePanel, TweenInfo.new(0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.In), {
        Position = UDim2.new(1, 0, 0, 0) -- I-slide pabalik sa kanan
    }):Play()
end)

-- Title ng Slide Panel
self:_o({"TextLabel",{
    Size=UDim2.new(1,-60,0,30), Position=UDim2.new(0,15,0,10),
    BackgroundTransparency=1, Text="Active Players", TextColor3=Color3.fromRGB(255,255,255),
    Font=Enum.Font.GothamBold, TextSize=16, TextXAlignment=Enum.TextXAlignment.Left, ZIndex=11
}},activePanel)

        local replyBar=self:_o({"Frame",{
            AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,-52),Size=UDim2.new(1,0,0,22),
            BackgroundColor3=Color3.fromRGB(42,45,55),BorderSizePixel=0,Visible=false
        }},main)
        self.ReplyBar=replyBar
        local rI=self:_ico("reply",11,Color3.fromRGB(88,150,255))
        rI.Position=UDim2.fromOffset(6,5); rI.Parent=replyBar
        local rLab=self:_o({"TextLabel",{
            Position=UDim2.fromOffset(22,2),Size=UDim2.new(1,-48,1,-4),BackgroundTransparency=1,Text="",
            TextColor3=Color3.fromRGB(170,180,200),Font=Enum.Font.Gotham,TextSize=10,
            TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd
        }},replyBar)
        self.ReplyLabel=rLab
        local rX=self:_o({"ImageButton",{
            AnchorPoint=Vector2.new(1,0.5),Position=UDim2.new(1,-4,0.5,0),Size=UDim2.fromOffset(16,16),
            BackgroundTransparency=1,Image=I.x,ImageColor3=Color3.fromRGB(180,90,90),AutoButtonColor=false
        }},replyBar)
        rX.MouseButton1Click:Connect(function() self:SetReply(nil) end)

    -- =====================================================================
    -- BOTTOM BAR (Input & Send Button)
    -- =====================================================================
    local bottom=self:_o({"Frame",{
        AnchorPoint=Vector2.new(0,1),Position=UDim2.new(0,0,1,0),Size=UDim2.new(1,0,0,54), -- Pinalaki height
        BackgroundColor3=Color3.fromRGB(255,255,255),BorderSizePixel=0
    }},main)

    local botGrad = Instance.new("UIGradient")
    botGrad.Color = ColorSequence.new({
        ColorSequenceKeypoint.new(0, Color3.fromRGB(30, 30, 30)),
        ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 15))
    })
    botGrad.Rotation = 90
    botGrad.Parent = bottom

    -- 1. GLASS INPUT BOX (Pill Shape)
    local input=self:_o({"TextBox",{
        Position=UDim2.fromOffset(10, 10), -- Margins
        Size=UDim2.new(1, -60, 0, 34), -- Height 34
        BackgroundColor3=Color3.fromRGB(40, 40, 40), 
        BackgroundTransparency=0.4, -- Glass effect (translucent)
        BorderSizePixel=0,
        ClearTextOnFocus=false,
        MultiLine=false,
        Text="",
        PlaceholderText="Message or Image ID...",
        PlaceholderColor3=Color3.fromRGB(150, 150, 150), 
        TextColor3=Color3.fromRGB(230,232,235),
        Font=Enum.Font.Gotham,
        TextSize=13,
        TextXAlignment=Enum.TextXAlignment.Left,
        TextYAlignment=Enum.TextYAlignment.Center
    }},bottom)
    
    self.Input=input
    -- [BAGONG DAGDAG] Bilog na dulo (Pill shape)
    self:_o({"UICorner",{CornerRadius=UDim.new(1, 0)}},input)
    self:_o({"UIPadding",{PaddingLeft=UDim.new(0,14),PaddingRight=UDim.new(0,14)}},input)

    -- [BAGONG DAGDAG] Faint Glass Stroke
    local inStroke = Instance.new("UIStroke")
    inStroke.Color = Color3.fromRGB(255, 255, 255)
    inStroke.Thickness = 1
    inStroke.Transparency = 0.85 -- Napaka-faint
    inStroke.Parent = input

    -- 2. SEND BUTTON (Icon Only)
    local send=self:_o({"ImageButton",{
        AnchorPoint=Vector2.new(1,0.5), 
        Position=UDim2.new(1,-10,0.5,0), -- Naka-center vertically sa kanan
        Size=UDim2.fromOffset(38, 38),
        BackgroundTransparency=1, -- WALANG BACKGROUND
        BorderSizePixel=0,
        Image=I.send,
        ImageColor3=Color3.fromRGB(100, 150, 255), -- Asul na icon
        ScaleType=Enum.ScaleType.Fit,
        AutoButtonColor=false
    }},bottom)
    
    self.SendBtn=send
    
    -- Hover effect
    send.MouseEnter:Connect(function()
        TweenService:Create(send, TweenInfo.new(0.15), {ImageColor3 = Color3.fromRGB(150, 180, 255)}):Play()
    end)
    send.MouseLeave:Connect(function()
        TweenService:Create(send, TweenInfo.new(0.15), {ImageColor3 = Color3.fromRGB(100, 150, 255)}):Play()
    end)
    
    send.MouseButton1Click:Connect(function() self:Send() end)
    input.FocusLost:Connect(function(e) if e then self:Send() end end)
    input.MouseEnter:Connect(function() self:_bottom() end)

    task.spawn(function()
        self:_presence()
        local alone=self:_cleanIfAlone()
        pcall(function() self:_loadChat(true) end)
        task.wait(0.5)
        self.PopupReady = true
        self:_notice(alone and "● Fresh" or "● Connected",Color3.fromRGB(87,242,135))
        local tick=0
        while self.Alive and self.Main and self.Main.Parent do
            tick=tick+1
            if tick%3==0 then
                self:_presence()
                self:_cleanIfAlone()
            end
            pcall(function() self:_loadChat(false) end)
            task.wait(C.Poll)
        end
    end)
    return self
end

        

    TeleportService.TeleportInitFailed:Connect(function(player, teleportResult, errorMessage, placeId, teleportOptions)
        if player == L then
            if teleportResult == Enum.TeleportResult.GameFull then
                notify("Server Is Full", "Cannot join the server. Please try again later.", 5)
            elseif teleportResult == Enum.TeleportResult.Fail then
                notify("Teleport Failed", tostring(errorMessage), 3)
            end
        end
    end)

    task.spawn(function()
        task.wait(0.5)
        S:Init()
    end)
end




