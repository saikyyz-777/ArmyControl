-- ═══════════════════════════════════════════════════════════════
-- SELETOR DE HUB
-- ═══════════════════════════════════════════════════════════════

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- ═══════════════════════════════════════════════════════════════
-- TELA DE SELEÇÃO
-- ═══════════════════════════════════════════════════════════════

local selectorGui = Instance.new("ScreenGui", playerGui)
selectorGui.Name = "HubSelector"
selectorGui.ResetOnSpawn = false
selectorGui.IgnoreGuiInset = true
selectorGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- Fundo com blur escurecido
local overlay = Instance.new("Frame", selectorGui)
overlay.Size = UDim2.new(1, 0, 1, 0)
overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
overlay.BackgroundTransparency = 0.45
overlay.BorderSizePixel = 0
overlay.ZIndex = 1

-- Container principal
local container = Instance.new("Frame", selectorGui)
container.Size = UDim2.new(0, 520, 0, 340)
container.Position = UDim2.new(0.5, -260, 0.5, -170)
container.BackgroundColor3 = Color3.fromRGB(18, 18, 28)
container.BorderSizePixel = 0
container.ZIndex = 2

Instance.new("UICorner", container).CornerRadius = UDim.new(0, 22)

local containerStroke = Instance.new("UIStroke", container)
containerStroke.Color = Color3.fromRGB(90, 70, 160)
containerStroke.Thickness = 2
containerStroke.Transparency = 0.2

local containerGradient = Instance.new("UIGradient", container)
containerGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(22, 22, 35)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(14, 14, 22))
}
containerGradient.Rotation = 135

-- Linha decorativa no topo
local topBar = Instance.new("Frame", container)
topBar.Size = UDim2.new(1, 0, 0, 4)
topBar.BackgroundColor3 = Color3.fromRGB(120, 80, 220)
topBar.BorderSizePixel = 0
topBar.ZIndex = 3
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 4)

local topBarGradient = Instance.new("UIGradient", topBar)
topBarGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 120, 255)),
    ColorSequenceKeypoint.new(0.5, Color3.fromRGB(150, 80, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 120, 255))
}

-- Ícone principal
local mainIcon = Instance.new("TextLabel", container)
mainIcon.Size = UDim2.new(0, 60, 0, 50)
mainIcon.Position = UDim2.new(0.5, -30, 0, 18)
mainIcon.BackgroundTransparency = 1
mainIcon.Text = "🎮"
mainIcon.Font = Enum.Font.GothamBold
mainIcon.TextSize = 36
mainIcon.ZIndex = 3

-- Título
local titleLabel = Instance.new("TextLabel", container)
titleLabel.Size = UDim2.new(1, -40, 0, 36)
titleLabel.Position = UDim2.new(0, 20, 0, 68)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "SELECIONE SEU HUB"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextSize = 26
titleLabel.ZIndex = 3

local titleStroke = Instance.new("UIStroke", titleLabel)
titleStroke.Color = Color3.fromRGB(120, 80, 220)
titleStroke.Thickness = 1.5
titleStroke.Transparency = 0.5

-- Subtítulo
local subLabel = Instance.new("TextLabel", container)
subLabel.Size = UDim2.new(1, -40, 0, 20)
subLabel.Position = UDim2.new(0, 20, 0, 104)
subLabel.BackgroundTransparency = 1
subLabel.Text = "Escolha o modo de jogo que deseja utilizar"
subLabel.TextColor3 = Color3.fromRGB(160, 150, 190)
subLabel.Font = Enum.Font.Gotham
subLabel.TextSize = 13
subLabel.ZIndex = 3

-- Divisor
local divider = Instance.new("Frame", container)
divider.Size = UDim2.new(1, -40, 0, 1)
divider.Position = UDim2.new(0, 20, 0, 133)
divider.BackgroundColor3 = Color3.fromRGB(80, 70, 120)
divider.BorderSizePixel = 0
divider.ZIndex = 3

-- ═══ BOTÃO MULTIPLECHOICES ═══
local multipleBtn = Instance.new("TextButton", container)
multipleBtn.Size = UDim2.new(1, -40, 0, 72)
multipleBtn.Position = UDim2.new(0, 20, 0, 148)
multipleBtn.BackgroundColor3 = Color3.fromRGB(45, 65, 110)
multipleBtn.Text = ""
multipleBtn.BorderSizePixel = 0
multipleBtn.ZIndex = 3
Instance.new("UICorner", multipleBtn).CornerRadius = UDim.new(0, 14)

local multipleGradient = Instance.new("UIGradient", multipleBtn)
multipleGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(55, 78, 130)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 55, 100))
}
multipleGradient.Rotation = 90

local multipleStroke = Instance.new("UIStroke", multipleBtn)
multipleStroke.Color = Color3.fromRGB(100, 150, 255)
multipleStroke.Thickness = 1.5
multipleStroke.Transparency = 0.3

-- Ícone do botão Multiple
local multipleIcon = Instance.new("TextLabel", multipleBtn)
multipleIcon.Size = UDim2.new(0, 48, 1, 0)
multipleIcon.Position = UDim2.new(0, 14, 0, 0)
multipleIcon.BackgroundTransparency = 1
multipleIcon.Text = "📋"
multipleIcon.Font = Enum.Font.GothamBold
multipleIcon.TextSize = 30
multipleIcon.ZIndex = 4

-- Texto principal do botão Multiple
local multipleTitle = Instance.new("TextLabel", multipleBtn)
multipleTitle.Size = UDim2.new(1, -90, 0, 28)
multipleTitle.Position = UDim2.new(0, 68, 0, 11)
multipleTitle.BackgroundTransparency = 1
multipleTitle.Text = "MultipleChoices"
multipleTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
multipleTitle.Font = Enum.Font.GothamBold
multipleTitle.TextSize = 20
multipleTitle.TextXAlignment = Enum.TextXAlignment.Left
multipleTitle.ZIndex = 4

-- Subtexto do botão Multiple
local multipleSub = Instance.new("TextLabel", multipleBtn)
multipleSub.Size = UDim2.new(1, -90, 0, 20)
multipleSub.Position = UDim2.new(0, 68, 0, 39)
multipleSub.BackgroundTransparency = 1
multipleSub.Text = "Auto-raid com múltiplos mobs e profiles"
multipleSub.TextColor3 = Color3.fromRGB(140, 170, 220)
multipleSub.Font = Enum.Font.Gotham
multipleSub.TextSize = 12
multipleSub.TextXAlignment = Enum.TextXAlignment.Left
multipleSub.ZIndex = 4

-- Seta do botão Multiple
local multipleArrow = Instance.new("TextLabel", multipleBtn)
multipleArrow.Size = UDim2.new(0, 24, 1, 0)
multipleArrow.Position = UDim2.new(1, -32, 0, 0)
multipleArrow.BackgroundTransparency = 1
multipleArrow.Text = "›"
multipleArrow.TextColor3 = Color3.fromRGB(100, 150, 255)
multipleArrow.Font = Enum.Font.GothamBold
multipleArrow.TextSize = 28
multipleArrow.ZIndex = 4

-- ═══ BOTÃO ONECHOICE ═══
local oneBtn = Instance.new("TextButton", container)
oneBtn.Size = UDim2.new(1, -40, 0, 72)
oneBtn.Position = UDim2.new(0, 20, 0, 232)
oneBtn.BackgroundColor3 = Color3.fromRGB(55, 38, 90)
oneBtn.Text = ""
oneBtn.BorderSizePixel = 0
oneBtn.ZIndex = 3
Instance.new("UICorner", oneBtn).CornerRadius = UDim.new(0, 14)

local oneGradient = Instance.new("UIGradient", oneBtn)
oneGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(68, 48, 110)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(48, 32, 82))
}
oneGradient.Rotation = 90

local oneStroke = Instance.new("UIStroke", oneBtn)
oneStroke.Color = Color3.fromRGB(150, 100, 255)
oneStroke.Thickness = 1.5
oneStroke.Transparency = 0.3

-- Ícone do botão One
local oneIcon = Instance.new("TextLabel", oneBtn)
oneIcon.Size = UDim2.new(0, 48, 1, 0)
oneIcon.Position = UDim2.new(0, 14, 0, 0)
oneIcon.BackgroundTransparency = 1
oneIcon.Text = "⚡"
oneIcon.Font = Enum.Font.GothamBold
oneIcon.TextSize = 30
oneIcon.ZIndex = 4

-- Texto principal do botão One
local oneTitle = Instance.new("TextLabel", oneBtn)
oneTitle.Size = UDim2.new(1, -90, 0, 28)
oneTitle.Position = UDim2.new(0, 68, 0, 11)
oneTitle.BackgroundTransparency = 1
oneTitle.Text = "OneChoice"
oneTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
oneTitle.Font = Enum.Font.GothamBold
oneTitle.TextSize = 20
oneTitle.TextXAlignment = Enum.TextXAlignment.Left
oneTitle.ZIndex = 4

-- Subtexto do botão One
local oneSub = Instance.new("TextLabel", oneBtn)
oneSub.Size = UDim2.new(1, -90, 0, 20)
oneSub.Position = UDim2.new(0, 68, 0, 39)
oneSub.BackgroundTransparency = 1
oneSub.Text = "Farm com abas, skills e configurações"
oneSub.TextColor3 = Color3.fromRGB(180, 140, 240)
oneSub.Font = Enum.Font.Gotham
oneSub.TextSize = 12
oneSub.TextXAlignment = Enum.TextXAlignment.Left
oneSub.ZIndex = 4

-- Seta do botão One
local oneArrow = Instance.new("TextLabel", oneBtn)
oneArrow.Size = UDim2.new(0, 24, 1, 0)
oneArrow.Position = UDim2.new(1, -32, 0, 0)
oneArrow.BackgroundTransparency = 1
oneArrow.Text = "›"
oneArrow.TextColor3 = Color3.fromRGB(150, 100, 255)
oneArrow.Font = Enum.Font.GothamBold
oneArrow.TextSize = 28
oneArrow.ZIndex = 4

-- ═══ EFEITOS HOVER ═══
local function tweenColor(obj, props, t)
    TweenService:Create(obj, TweenInfo.new(t or 0.18, Enum.EasingStyle.Quad), props):Play()
end

multipleBtn.MouseEnter:Connect(function()
    tweenColor(multipleBtn, {BackgroundColor3 = Color3.fromRGB(60, 85, 145)})
    multipleStroke.Transparency = 0
    multipleStroke.Thickness = 2
    multipleArrow.TextColor3 = Color3.fromRGB(160, 200, 255)
end)
multipleBtn.MouseLeave:Connect(function()
    tweenColor(multipleBtn, {BackgroundColor3 = Color3.fromRGB(45, 65, 110)})
    multipleStroke.Transparency = 0.3
    multipleStroke.Thickness = 1.5
    multipleArrow.TextColor3 = Color3.fromRGB(100, 150, 255)
end)

oneBtn.MouseEnter:Connect(function()
    tweenColor(oneBtn, {BackgroundColor3 = Color3.fromRGB(75, 52, 120)})
    oneStroke.Transparency = 0
    oneStroke.Thickness = 2
    oneArrow.TextColor3 = Color3.fromRGB(200, 160, 255)
end)
oneBtn.MouseLeave:Connect(function()
    tweenColor(oneBtn, {BackgroundColor3 = Color3.fromRGB(55, 38, 90)})
    oneStroke.Transparency = 0.3
    oneStroke.Thickness = 1.5
    oneArrow.TextColor3 = Color3.fromRGB(150, 100, 255)
end)

-- ═══ ANIMAÇÃO DE ENTRADA ═══
container.Position = UDim2.new(0.5, -260, 0.5, -200)
container.BackgroundTransparency = 1
TweenService:Create(container, TweenInfo.new(0.45, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -260, 0.5, -170),
    BackgroundTransparency = 0
}):Play()

-- ═══ LÓGICA DE SELEÇÃO ═══
local hubSelected = false
local selectedHub = nil

multipleBtn.MouseButton1Click:Connect(function()
    if not hubSelected then
        hubSelected = true
        selectedHub = "MultipleChoices"
        TweenService:Create(container, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, -260, 0.5, -140),
            BackgroundTransparency = 1
        }):Play()
        task.wait(0.3)
        selectorGui:Destroy()
    end
end)

oneBtn.MouseButton1Click:Connect(function()
    if not hubSelected then
        hubSelected = true
        selectedHub = "OneChoice"
        TweenService:Create(container, TweenInfo.new(0.25, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Position = UDim2.new(0.5, -260, 0.5, -140),
            BackgroundTransparency = 1
        }):Play()
        task.wait(0.3)
        selectorGui:Destroy()
    end
end)

repeat task.wait(0.1) until hubSelected
task.wait(0.1)


-- ═══════════════════════════════════════════════════════════════
-- CARREGAR HUB SELECIONADO
-- ═══════════════════════════════════════════════════════════════

if selectedHub == "OneChoice" then
-- ═══════════════════════════════════════════════════════════
-- ONECHOICE HUB - v2.1 - Sistema de Abas Completo
-- ═══════════════════════════════════════════════════════════

local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local remote = ReplicatedStorage:WaitForChild("RemoteEvent")

local mainUI = playerGui:WaitForChild("MainUI")
local starterPack = mainUI:FindFirstChild("StarterPack")
if starterPack then starterPack:Destroy() end

-- VARIÁVEIS
local infResources = false
local autoMob = false
local targetName = ""
local currentMob = nil
local myPlotNumber = nil
local mobTime = 5
local zoneTime = 5
local searchMode = "flexible"
local tpwalkSpeed = 80
local jpower = 110
local infJumpEnabled = true
local antiAfkEnabled = false
local skillsEnabled = false

-- FUNÇÕES AUXILIARES
local function parseTimeInput(text)
    if text == "" then return nil end
    local num = tonumber(text)
    if num then return num end
    local minutes = text:match("(%d*%.?%d+)m")
    if minutes then return tonumber(minutes) * 60 end
    return nil
end

local function createTween(object, properties, time, style, direction)
    local tweenInfo = TweenInfo.new(time or 0.3, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
    local tween = TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    return tween
end

local function addHoverEffect(button, normalColor, hoverColor, scaleUp)
    scaleUp = scaleUp or false
    local originalSize = button.Size
    button.MouseEnter:Connect(function()
        createTween(button, {BackgroundColor3 = hoverColor}, 0.2)
        if scaleUp then
            createTween(button, {Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset + 5, originalSize.Y.Scale, originalSize.Y.Offset + 3)}, 0.2, Enum.EasingStyle.Back)
        end
    end)
    button.MouseLeave:Connect(function()
        createTween(button, {BackgroundColor3 = normalColor}, 0.2)
        if scaleUp then
            createTween(button, {Size = originalSize}, 0.2, Enum.EasingStyle.Quad)
        end
    end)
end

-- SCREEN GUI
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "FarmHub"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true

-- NOTIFICAÇÕES
local function createNotification(title, message, duration, color)
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 320, 0, 90)
    notif.BackgroundColor3 = color or Color3.fromRGB(40, 40, 60)
    notif.BorderSizePixel = 0
    notif.ZIndex = 100
    notif.Parent = screenGui
    Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", notif)
    stroke.Color = Color3.fromRGB(100, 100, 150)
    stroke.Thickness = 2
    local titleLabel = Instance.new("TextLabel", notif)
    titleLabel.Size = UDim2.new(1, -20, 0, 30)
    titleLabel.Position = UDim2.new(0, 10, 0, 10)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 18
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 101
    local msgLabel = Instance.new("TextLabel", notif)
    msgLabel.Size = UDim2.new(1, -20, 0, 40)
    msgLabel.Position = UDim2.new(0, 10, 0, 40)
    msgLabel.BackgroundTransparency = 1
    msgLabel.Text = message
    msgLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    msgLabel.Font = Enum.Font.Gotham
    msgLabel.TextSize = 14
    msgLabel.TextXAlignment = Enum.TextXAlignment.Left
    msgLabel.TextWrapped = true
    msgLabel.ZIndex = 101
    notif.Position = UDim2.new(1, 0, 0, 60)
    createTween(notif, {Position = UDim2.new(1, -340, 0, 60)}, 0.4, Enum.EasingStyle.Back)
    task.delay(duration or 3, function()
        createTween(notif, {Position = UDim2.new(1, 0, 0, 60)}, 0.3)
        task.wait(0.3)
        notif:Destroy()
    end)
end

-- TAMANHO DO HUB
local viewportSize = workspace.CurrentCamera.ViewportSize
local hubWidth = math.min(440, viewportSize.X - 40)
local hubHeight = math.min(520, viewportSize.Y - 80)

-- SHADOW
local shadowFrame = Instance.new("Frame", screenGui)
shadowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
shadowFrame.Size = UDim2.new(0, hubWidth, 0, hubHeight)
shadowFrame.Position = UDim2.new(0.5, 0, 0.5, 20)
shadowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadowFrame.BackgroundTransparency = 0.5
shadowFrame.BorderSizePixel = 0
Instance.new("UICorner", shadowFrame).CornerRadius = UDim.new(0, 18)

-- MAIN FRAME
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Size = UDim2.new(0, hubWidth, 0, hubHeight)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 15)
local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Color = Color3.fromRGB(80, 60, 120)
mainStroke.Thickness = 2
local mainGradient = Instance.new("UIGradient", mainFrame)
mainGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))}
mainGradient.Rotation = 45

-- DRAG SYSTEM
local dragging = false
local dragInput, dragStart, startPos

local function clampPosition(pos)
    local absSize = mainFrame.AbsoluteSize
    local screenSize = workspace.CurrentCamera.ViewportSize
    local anchorOffset = absSize * mainFrame.AnchorPoint
    local clampedX = math.clamp(pos.X.Offset, anchorOffset.X + 5, screenSize.X - absSize.X + anchorOffset.X - 5)
    local clampedY = math.clamp(pos.Y.Offset, anchorOffset.Y + 5, screenSize.Y - absSize.Y + anchorOffset.Y - 5)
    return UDim2.new(0, clampedX, 0, clampedY)
end

local function updateDrag(input)
    local delta = input.Position - dragStart
    local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    local clampedPos = clampPosition(targetPos)
    createTween(mainFrame, {Position = clampedPos}, 0.08)
    createTween(shadowFrame, {Position = clampedPos}, 0.08)
end

-- TITLE BAR
local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 55)
titleBar.BackgroundColor3 = Color3.fromRGB(35, 25, 50)
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 10
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 15)
local titleBottomFill = Instance.new("Frame", titleBar)
titleBottomFill.Size = UDim2.new(1, 0, 0, 15)
titleBottomFill.Position = UDim2.new(0, 0, 1, -15)
titleBottomFill.BackgroundColor3 = Color3.fromRGB(35, 25, 50)
titleBottomFill.BorderSizePixel = 0
titleBottomFill.ZIndex = 10
local titleGradient = Instance.new("UIGradient", titleBar)
titleGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 40, 90)), ColorSequenceKeypoint.new(1, Color3.fromRGB(40, 25, 60))}
titleGradient.Rotation = 90

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then updateDrag(input) end
end)

local iconLabel = Instance.new("TextLabel", titleBar)
iconLabel.Size = UDim2.new(0, 40, 0, 40)
iconLabel.Position = UDim2.new(0, 10, 0, 7)
iconLabel.BackgroundTransparency = 1
iconLabel.Text = "⚡"
iconLabel.TextColor3 = Color3.fromRGB(150, 100, 255)
iconLabel.Font = Enum.Font.GothamBold
iconLabel.TextSize = 32
iconLabel.ZIndex = 11

local titleLbl = Instance.new("TextLabel", titleBar)
titleLbl.Size = UDim2.new(1, -170, 1, 0)
titleLbl.Position = UDim2.new(0, 55, 0, -5)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "OneChoice Hub"
titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 22
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 11

local versionLabel = Instance.new("TextLabel", titleBar)
versionLabel.Size = UDim2.new(0, 80, 0, 20)
versionLabel.Position = UDim2.new(0, 55, 0, 32)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "v2.1 Tabs"
versionLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
versionLabel.Font = Enum.Font.Gotham
versionLabel.TextSize = 11
versionLabel.TextXAlignment = Enum.TextXAlignment.Left
versionLabel.ZIndex = 11

local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Size = UDim2.new(0, 36, 0, 28)
closeBtn.Position = UDim2.new(1, -82, 0, 13)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 12
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(closeBtn, Color3.fromRGB(180, 60, 60), Color3.fromRGB(220, 80, 80), true)
closeBtn.MouseButton1Click:Connect(function()
    createNotification("Hub Fechado", "Até logo! 👋", 2, Color3.fromRGB(180, 60, 60))
    createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
    createTween(shadowFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
    task.wait(0.5)
    screenGui:Destroy()
end)

local minimizeBtn = Instance.new("TextButton", titleBar)
minimizeBtn.Size = UDim2.new(0, 36, 0, 28)
minimizeBtn.Position = UDim2.new(1, -42, 0, 13)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 18
minimizeBtn.BorderSizePixel = 0
minimizeBtn.ZIndex = 12
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(minimizeBtn, Color3.fromRGB(60, 60, 80), Color3.fromRGB(80, 80, 110), true)

-- BOTÕES FLUTUANTES
local restoreBtn = Instance.new("TextButton", screenGui)
restoreBtn.Size = UDim2.new(0, 45, 0, 45)
restoreBtn.Position = UDim2.new(0, 15, 0, 200)
restoreBtn.BackgroundColor3 = Color3.fromRGB(70, 50, 110)
restoreBtn.Text = "⚡"
restoreBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
restoreBtn.Font = Enum.Font.GothamBold
restoreBtn.TextSize = 22
restoreBtn.Visible = false
restoreBtn.BorderSizePixel = 0
Instance.new("UICorner", restoreBtn).CornerRadius = UDim.new(0, 10)
local restoreStroke = Instance.new("UIStroke", restoreBtn)
restoreStroke.Color = Color3.fromRGB(150, 100, 255)
restoreStroke.Thickness = 2
local restoreGradient = Instance.new("UIGradient", restoreBtn)
restoreGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(90, 70, 140)), ColorSequenceKeypoint.new(1, Color3.fromRGB(70, 50, 110))}
restoreGradient.Rotation = 45

local baseTpBtn = Instance.new("TextButton", screenGui)
baseTpBtn.Size = UDim2.new(0, 80, 0, 35)
baseTpBtn.Position = UDim2.new(0, 70, 0, 205)
baseTpBtn.BackgroundColor3 = Color3.fromRGB(100, 70, 150)
baseTpBtn.Text = "🏠 Base"
baseTpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
baseTpBtn.Font = Enum.Font.GothamBold
baseTpBtn.TextSize = 16
baseTpBtn.Visible = false
baseTpBtn.BorderSizePixel = 0
Instance.new("UICorner", baseTpBtn).CornerRadius = UDim.new(0, 8)
local baseTpStroke = Instance.new("UIStroke", baseTpBtn)
baseTpStroke.Color = Color3.fromRGB(150, 100, 255)
baseTpStroke.Thickness = 2

local function fixCamera()
    local cam = workspace.CurrentCamera
    cam.CameraSubject = humanoid
    cam.CameraType = Enum.CameraType.Custom
end

minimizeBtn.MouseButton1Click:Connect(function()
    createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back)
    createTween(shadowFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back)
    task.wait(0.3)
    mainFrame.Visible = false
    shadowFrame.Visible = false
    restoreBtn.Visible = true
    baseTpBtn.Visible = true
end)

restoreBtn.MouseButton1Click:Connect(function()
    restoreBtn.Visible = false
    baseTpBtn.Visible = false
    mainFrame.Visible = true
    shadowFrame.Visible = true
    shadowFrame.Size = UDim2.new(0, 0, 0, 0)
    mainFrame.Size = UDim2.new(0, 0, 0, 0)
    createTween(shadowFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.3, Enum.EasingStyle.Back)
    createTween(mainFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.3, Enum.EasingStyle.Back)
end)

baseTpBtn.MouseButton1Click:Connect(function()
    if myPlotNumber then
        local myPlot = workspace:FindFirstChild("Plot" .. tostring(myPlotNumber))
        if myPlot and myPlot:FindFirstChild("ZONE") then
            humanoidRootPart.CFrame = myPlot.ZONE.CFrame + Vector3.new(0, 5, 0)
            fixCamera()
            createNotification("Teleporte", "Voltou para a base! 🏠", 2, Color3.fromRGB(100, 70, 150))
        end
    else
        createNotification("Erro", "Configure o número do plot primeiro!", 3, Color3.fromRGB(180, 60, 60))
    end
end)

-- CONTENT FRAME
local contentFrame = Instance.new("Frame", mainFrame)
contentFrame.Size = UDim2.new(1, -20, 1, -70)
contentFrame.Position = UDim2.new(0, 10, 0, 60)
contentFrame.BackgroundTransparency = 1
contentFrame.ClipsDescendants = true

-- TAB BUTTONS BAR
local tabButtons = Instance.new("Frame", contentFrame)
tabButtons.Size = UDim2.new(1, 0, 0, 42)
tabButtons.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
tabButtons.BorderSizePixel = 0
Instance.new("UICorner", tabButtons).CornerRadius = UDim.new(0, 10)
local tabLayout = Instance.new("UIListLayout", tabButtons)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 5)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

-- TAB FRAMES
local function makeScrollFrame(parent)
    local sf = Instance.new("ScrollingFrame", parent)
    sf.Size = UDim2.new(1, 0, 1, -50)
    sf.Position = UDim2.new(0, 0, 0, 47)
    sf.BackgroundTransparency = 1
    sf.ScrollBarThickness = 6
    sf.BorderSizePixel = 0
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.ScrollingDirection = Enum.ScrollingDirection.Y
    sf.ClipsDescendants = true
    sf.Visible = false
    local layout = Instance.new("UIListLayout", sf)
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local padding = Instance.new("UIPadding", sf)
    padding.PaddingTop = UDim.new(0, 5)
    padding.PaddingBottom = UDim.new(0, 10)
    padding.PaddingLeft = UDim.new(0, 3)
    padding.PaddingRight = UDim.new(0, 3)
    return sf
end

local farmFrame = makeScrollFrame(contentFrame)
farmFrame.Visible = true
local configFrame = makeScrollFrame(contentFrame)
local infoFrame = makeScrollFrame(contentFrame)

-- CRIAR TABS
local function createTab(name, icon, targetFrame)
    local btn = Instance.new("TextButton", tabButtons)
    btn.Size = UDim2.new(0, 120, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    btn.Text = icon .. " " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(function()
        farmFrame.Visible = false
        configFrame.Visible = false
        infoFrame.Visible = false
        for _, child in ipairs(tabButtons:GetChildren()) do
            if child:IsA("TextButton") then
                createTween(child, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
                child.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
        end
        targetFrame.Visible = true
        createTween(btn, {BackgroundColor3 = Color3.fromRGB(80, 60, 120)}, 0.2)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    addHoverEffect(btn, Color3.fromRGB(50, 50, 70), Color3.fromRGB(70, 70, 90), false)
    return btn
end

local farmTab = createTab("Farm", "🌾", farmFrame)
createTab("Config", "⚙️", configFrame)
createTab("Info", "ℹ️", infoFrame)
farmTab.BackgroundColor3 = Color3.fromRGB(80, 60, 120)
farmTab.TextColor3 = Color3.fromRGB(255, 255, 255)

-- HELPERS
local function createToggleButton(parent, labelText, initialState, order)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 50)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(1, -110, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 15
    label.TextXAlignment = Enum.TextXAlignment.Left
    local button = Instance.new("TextButton", container)
    button.Size = UDim2.new(0, 80, 0, 32)
    button.Position = UDim2.new(1, -90, 0.5, -16)
    button.BackgroundColor3 = initialState and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    button.Text = initialState and "ON" or "OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.BorderSizePixel = 0
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    local btnStroke = Instance.new("UIStroke", button)
    btnStroke.Color = Color3.fromRGB(255, 255, 255)
    btnStroke.Thickness = 2
    btnStroke.Transparency = 0.7
    return button, label, container
end

local function createInputBox(parent, placeholder, order, icon)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 60)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local iconLbl = Instance.new("TextLabel", container)
    iconLbl.Size = UDim2.new(0, 35, 0, 35)
    iconLbl.Position = UDim2.new(0, 10, 0, 12)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Text = icon or "📝"
    iconLbl.TextColor3 = Color3.fromRGB(150, 100, 255)
    iconLbl.Font = Enum.Font.GothamBold
    iconLbl.TextSize = 22
    local input = Instance.new("TextBox", container)
    input.Size = UDim2.new(1, -60, 0, 36)
    input.Position = UDim2.new(0, 50, 0, 12)
    input.PlaceholderText = placeholder
    input.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.PlaceholderColor3 = Color3.fromRGB(150, 150, 170)
    input.Font = Enum.Font.GothamBold
    input.TextSize = 14
    input.BorderSizePixel = 0
    input.ClearTextOnFocus = false
    Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)
    local inputStroke = Instance.new("UIStroke", input)
    inputStroke.Color = Color3.fromRGB(100, 100, 150)
    inputStroke.Thickness = 1
    inputStroke.Transparency = 0.5
    input.Focused:Connect(function()
        createTween(inputStroke, {Transparency = 0, Color = Color3.fromRGB(150, 100, 255)}, 0.2)
        createTween(input, {BackgroundColor3 = Color3.fromRGB(55, 55, 75)}, 0.2)
    end)
    input.FocusLost:Connect(function()
        createTween(inputStroke, {Transparency = 0.5, Color = Color3.fromRGB(100, 100, 150)}, 0.2)
        createTween(input, {BackgroundColor3 = Color3.fromRGB(45, 45, 65)}, 0.2)
    end)
    return input, container
end

local function createActionButton(parent, labelText, order, icon, color)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 55)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local button = Instance.new("TextButton", container)
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.new(0, 10, 0, 7)
    button.BackgroundColor3 = color or Color3.fromRGB(80, 120, 200)
    button.Text = icon .. " " .. labelText
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.BorderSizePixel = 0
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)
    addHoverEffect(button, color or Color3.fromRGB(80, 120, 200), Color3.fromRGB(100, 140, 220), true)
    return button, container
end

-- ═══════════════════════════════════════════════════════════
-- ABA FARM
-- ═══════════════════════════════════════════════════════════

local searchSection = Instance.new("Frame", farmFrame)
searchSection.Size = UDim2.new(1, -10, 0, 150)
searchSection.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
searchSection.BorderSizePixel = 0
searchSection.LayoutOrder = 1
Instance.new("UICorner", searchSection).CornerRadius = UDim.new(0, 12)
local searchStroke = Instance.new("UIStroke", searchSection)
searchStroke.Color = Color3.fromRGB(70, 70, 100)
searchStroke.Thickness = 1
local searchTitle = Instance.new("TextLabel", searchSection)
searchTitle.Size = UDim2.new(1, -20, 0, 28)
searchTitle.Position = UDim2.new(0, 10, 0, 5)
searchTitle.BackgroundTransparency = 1
searchTitle.Text = "🔍 Sistema de Busca"
searchTitle.TextColor3 = Color3.fromRGB(150, 100, 255)
searchTitle.Font = Enum.Font.GothamBold
searchTitle.TextSize = 15
searchTitle.TextXAlignment = Enum.TextXAlignment.Left
local searchModeFrame = Instance.new("Frame", searchSection)
searchModeFrame.Size = UDim2.new(1, -20, 0, 36)
searchModeFrame.Position = UDim2.new(0, 10, 0, 36)
searchModeFrame.BackgroundTransparency = 1
local flexibleBtn = Instance.new("TextButton", searchModeFrame)
flexibleBtn.Size = UDim2.new(0.48, 0, 1, 0)
flexibleBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
flexibleBtn.Text = "🔄 Flexível"
flexibleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flexibleBtn.Font = Enum.Font.GothamBold
flexibleBtn.TextSize = 14
flexibleBtn.BorderSizePixel = 0
Instance.new("UICorner", flexibleBtn).CornerRadius = UDim.new(0, 8)
local exactBtn = Instance.new("TextButton", searchModeFrame)
exactBtn.Size = UDim2.new(0.48, 0, 1, 0)
exactBtn.Position = UDim2.new(0.52, 0, 0, 0)
exactBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
exactBtn.Text = "🎯 Exata"
exactBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
exactBtn.Font = Enum.Font.GothamBold
exactBtn.TextSize = 14
exactBtn.BorderSizePixel = 0
Instance.new("UICorner", exactBtn).CornerRadius = UDim.new(0, 8)

local function updateSearchMode(mode)
    searchMode = mode
    if mode == "flexible" then
        createTween(flexibleBtn, {BackgroundColor3 = Color3.fromRGB(80, 120, 200)}, 0.2)
        createTween(exactBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
        flexibleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        exactBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    else
        createTween(exactBtn, {BackgroundColor3 = Color3.fromRGB(200, 80, 120)}, 0.2)
        createTween(flexibleBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
        exactBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        flexibleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
end

flexibleBtn.MouseButton1Click:Connect(function() updateSearchMode("flexible") end)
exactBtn.MouseButton1Click:Connect(function() updateSearchMode("exact") end)

local searchDesc = Instance.new("TextLabel", searchSection)
searchDesc.Size = UDim2.new(1, -20, 0, 55)
searchDesc.Position = UDim2.new(0, 10, 0, 78)
searchDesc.BackgroundTransparency = 1
searchDesc.Text = "💡 Flexível: Busca parcial (ex: 'gho' → Ghost)\n🎯 Exata: Nome completo necessário"
searchDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
searchDesc.Font = Enum.Font.Gotham
searchDesc.TextSize = 11
searchDesc.TextWrapped = true
searchDesc.TextXAlignment = Enum.TextXAlignment.Left
searchDesc.TextYAlignment = Enum.TextYAlignment.Top

local infBtn = createToggleButton(farmFrame, "⚡ InfResources", infResources, 2)
infBtn.MouseButton1Click:Connect(function()
    infResources = not infResources
    local newColor = infResources and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(infBtn, {BackgroundColor3 = newColor}, 0.3)
    infBtn.Text = infResources and "ON" or "OFF"
    createNotification(infResources and "InfResources Ativado" or "InfResources Desativado", infResources and "Farm automático iniciado!" or "Farm pausado", 2, newColor)
end)

local autoBtn = createToggleButton(farmFrame, "🎯 AutoMob", autoMob, 3)
autoBtn.MouseButton1Click:Connect(function()
    autoMob = not autoMob
    local newColor = autoMob and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(autoBtn, {BackgroundColor3 = newColor}, 0.3)
    autoBtn.Text = autoMob and "ON" or "OFF"
    createNotification(autoMob and "AutoMob Ativado" or "AutoMob Desativado", autoMob and "Atacando mob continuamente!" or "Ataque pausado", 2, newColor)
end)

local mobInput, _ = createInputBox(farmFrame, "Nome do mob (ex: Ghost, Zombie)", 4, "👹")
local plotInput, _ = createInputBox(farmFrame, "Número do seu plot", 5, "📍")
local mobTimeInput, _ = createInputBox(farmFrame, "Tempo no mob (ex: 30, 2m)", 6, "⏱️")
local zoneTimeInput, _ = createInputBox(farmFrame, "Tempo na zone (ex: 45, 1m)", 7, "🏠")

-- Histórico de mobs
local mobHistory = {}
local mobDropdown = Instance.new("Frame", farmFrame)
mobDropdown.BackgroundTransparency = 1
mobDropdown.LayoutOrder = 8
mobDropdown.Size = UDim2.new(1, -10, 0, 0)
local mobDropLayout = Instance.new("UIListLayout", mobDropdown)
mobDropLayout.Padding = UDim.new(0, 5)

local function updateMobHistory(name)
    if name ~= "" and not table.find(mobHistory, name) then
        table.insert(mobHistory, 1, name)
        if #mobHistory > 5 then table.remove(mobHistory) end
        mobDropdown.Size = UDim2.new(1, -10, 0, #mobHistory * 40)
        for _, child in ipairs(mobDropdown:GetChildren()) do
            if child:IsA("TextButton") then child:Destroy() end
        end
        for i, mobName in ipairs(mobHistory) do
            local btn = Instance.new("TextButton", mobDropdown)
            btn.Size = UDim2.new(1, 0, 0, 35)
            btn.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            btn.Font = Enum.Font.GothamBold
            btn.TextSize = 13
            btn.Text = "📌 " .. mobName
            btn.BorderSizePixel = 0
            Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)
            addHoverEffect(btn, Color3.fromRGB(45, 45, 65), Color3.fromRGB(65, 65, 85), false)
            btn.MouseButton1Click:Connect(function()
                mobInput.Text = mobName
                targetName = mobName
                createNotification("Mob Selecionado", mobName .. " selecionado!", 2, Color3.fromRGB(80, 120, 200))
            end)
        end
    end
end

mobInput.FocusLost:Connect(function()
    targetName = mobInput.Text
    if targetName ~= "" then
        updateMobHistory(targetName)
        createNotification("Alvo Definido", "Buscando: " .. targetName, 2, Color3.fromRGB(100, 70, 150))
    end
end)
plotInput.FocusLost:Connect(function()
    myPlotNumber = tonumber(plotInput.Text)
    if myPlotNumber then createNotification("Plot Configurado", "Plot #" .. myPlotNumber .. " salvo!", 2, Color3.fromRGB(100, 150, 80)) end
end)
mobTimeInput.FocusLost:Connect(function()
    local val = parseTimeInput(mobTimeInput.Text)
    if val then mobTime = val; createNotification("Tempo Atualizado", string.format("Tempo no mob: %.1fs", mobTime), 2, Color3.fromRGB(80, 120, 200)) end
end)
zoneTimeInput.FocusLost:Connect(function()
    local val = parseTimeInput(zoneTimeInput.Text)
    if val then zoneTime = val; createNotification("Tempo Atualizado", string.format("Tempo na zone: %.1fs", zoneTime), 2, Color3.fromRGB(80, 120, 200)) end
end)

-- STATUS
local statusContainer = Instance.new("Frame", farmFrame)
statusContainer.Size = UDim2.new(1, -10, 0, 70)
statusContainer.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
statusContainer.BorderSizePixel = 0
statusContainer.LayoutOrder = 9
Instance.new("UICorner", statusContainer).CornerRadius = UDim.new(0, 12)
local statusStroke = Instance.new("UIStroke", statusContainer)
statusStroke.Color = Color3.fromRGB(70, 70, 100)
statusStroke.Thickness = 1
local statusIcon = Instance.new("TextLabel", statusContainer)
statusIcon.Size = UDim2.new(0, 45, 0, 45)
statusIcon.Position = UDim2.new(0, 10, 0, 12)
statusIcon.BackgroundTransparency = 1
statusIcon.Text = "💤"
statusIcon.TextColor3 = Color3.fromRGB(150, 150, 170)
statusIcon.Font = Enum.Font.GothamBold
statusIcon.TextSize = 28
local statusLabel = Instance.new("TextLabel", statusContainer)
statusLabel.Size = UDim2.new(1, -70, 0, 22)
statusLabel.Position = UDim2.new(0, 65, 0, 12)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: Inativo"
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 16
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
local statusDesc = Instance.new("TextLabel", statusContainer)
statusDesc.Size = UDim2.new(1, -70, 0, 18)
statusDesc.Position = UDim2.new(0, 65, 0, 38)
statusDesc.BackgroundTransparency = 1
statusDesc.Text = "Aguardando configurações..."
statusDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
statusDesc.Font = Enum.Font.Gotham
statusDesc.TextSize = 12
statusDesc.TextXAlignment = Enum.TextXAlignment.Left

local function updateStatus(status, description, icon, color)
    statusLabel.Text = "Status: " .. status
    statusDesc.Text = description
    statusIcon.Text = icon
    createTween(statusIcon, {TextColor3 = color}, 0.3)
    createTween(statusLabel, {TextColor3 = color}, 0.3)
end

-- ═══════════════════════════════════════════════════════════
-- ABA CONFIG
-- ═══════════════════════════════════════════════════════════

local tpwalkInput, _ = createInputBox(configFrame, "TPWalk Speed (padrão: 80)", 1, "🏃")
tpwalkInput.Text = tostring(tpwalkSpeed)
tpwalkInput.FocusLost:Connect(function()
    local val = tonumber(tpwalkInput.Text)
    if val and val > 0 then
        tpwalkSpeed = val
        createNotification("TPWalk Atualizado", string.format("Velocidade: %d", tpwalkSpeed), 2, Color3.fromRGB(80, 120, 200))
    else
        tpwalkInput.Text = tostring(tpwalkSpeed)
    end
end)

local jumpPowerInput, _ = createInputBox(configFrame, "Jump Power (padrão: 110)", 2, "⬆️")
jumpPowerInput.Text = tostring(jpower)
jumpPowerInput.FocusLost:Connect(function()
    local val = tonumber(jumpPowerInput.Text)
    if val and val > 0 then
        jpower = val
        if humanoid.UseJumpPower then humanoid.JumpPower = jpower else humanoid.JumpHeight = jpower end
        createNotification("Jump Power Atualizado", string.format("Força: %d", jpower), 2, Color3.fromRGB(80, 120, 200))
    else
        jumpPowerInput.Text = tostring(jpower)
    end
end)

local infJumpBtn = createToggleButton(configFrame, "🦘 InfJump", infJumpEnabled, 3)
infJumpBtn.MouseButton1Click:Connect(function()
    infJumpEnabled = not infJumpEnabled
    local newColor = infJumpEnabled and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(infJumpBtn, {BackgroundColor3 = newColor}, 0.3)
    infJumpBtn.Text = infJumpEnabled and "ON" or "OFF"
    createNotification(infJumpEnabled and "InfJump Ativado" or "InfJump Desativado", infJumpEnabled and "Pule infinitamente!" or "InfJump desabilitado", 2, newColor)
end)

local antiAfkBtn, _ = createActionButton(configFrame, "AntiAFK", 4, "🛡️", Color3.fromRGB(100, 80, 180))
antiAfkBtn.MouseButton1Click:Connect(function()
    if not antiAfkEnabled then
        antiAfkEnabled = true
        createNotification("AntiAFK", "Script carregado!", 2, Color3.fromRGB(100, 80, 180))
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-AntiAFK-89852"))()
    else
        createNotification("AntiAFK", "Já está ativo!", 2, Color3.fromRGB(180, 60, 60))
    end
end)

local skillsBtn = createToggleButton(configFrame, "✨ Auto Skills", skillsEnabled, 5)
skillsBtn.MouseButton1Click:Connect(function()
    skillsEnabled = not skillsEnabled
    local newColor = skillsEnabled and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(skillsBtn, {BackgroundColor3 = newColor}, 0.3)
    skillsBtn.Text = skillsEnabled and "ON" or "OFF"
    createNotification(skillsEnabled and "Skills Ativadas" or "Skills Desativadas", skillsEnabled and "Shield/Heal automáticos!" or "Skills desabilitadas", 2, newColor)
end)

-- ═══════════════════════════════════════════════════════════
-- ABA INFO
-- ═══════════════════════════════════════════════════════════

local function makeInfoCard(parent, order, borderColor, titleText, titleColor, bodyText, height)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1, -10, 0, height)
    card.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    card.BorderSizePixel = 0
    card.LayoutOrder = order
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = borderColor
    stroke.Thickness = 2
    local t = Instance.new("TextLabel", card)
    t.Size = UDim2.new(1, -20, 0, 35)
    t.Position = UDim2.new(0, 10, 0, 5)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = titleColor
    t.Font = Enum.Font.GothamBold
    t.TextSize = 18
    t.TextXAlignment = Enum.TextXAlignment.Left
    local b = Instance.new("TextLabel", card)
    b.Size = UDim2.new(1, -30, 0, height - 50)
    b.Position = UDim2.new(0, 15, 0, 45)
    b.BackgroundTransparency = 1
    b.Text = bodyText
    b.TextColor3 = Color3.fromRGB(200, 200, 220)
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.TextWrapped = true
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextYAlignment = Enum.TextYAlignment.Top
    return card
end

makeInfoCard(infoFrame, 1, Color3.fromRGB(150, 100, 255), "📋 O que tem no Hub?", Color3.fromRGB(150, 100, 255), "🌾 ABA FARM:\n• Sistema de Busca: Flexível ou Exata\n• InfResources: Farm automático com ciclos\n• AutoMob: Ataque contínuo ao mob\n• Configuração de Tempos personalizáveis\n• Histórico de Mobs recentes\n\n⚙️ ABA CONFIG:\n• TPWalk Speed: Ajuste sua velocidade\n• Jump Power: Customize força do pulo\n• InfJump: Pule infinitamente\n• AntiAFK: Evite ser kickado\n• Auto Skills: Shield e Heal automáticos", 300)

makeInfoCard(infoFrame, 2, Color3.fromRGB(200, 150, 60), "🎯 Como Usar? - AutoMob", Color3.fromRGB(200, 150, 60), "O AutoMob ataca continuamente um mob.\n\n1. Modo de Busca: Flexível (parcial) ou Exata\n2. Nome do Mob: Digite o nome (ex: Ghost)\n3. Número do Plot: Seu plot/base\n4. Ative o AutoMob\n\n⚡ Teleporta até o mob, equipa ferramenta e ataca continuamente.", 210)

makeInfoCard(infoFrame, 3, Color3.fromRGB(60, 180, 100), "⚡ Como Usar? - InfResources", Color3.fromRGB(60, 180, 100), "O InfResources faz farm em ciclos automáticos.\n\n1. Modo de Busca: Flexível ou Exata\n2. Nome do Mob/Recurso\n3. Número do Plot (OBRIGATÓRIO)\n4. Tempo no Mob (ex: 30 ou 2m)\n5. Tempo na Zone (ex: 45 ou 1m)\n6. Ative o InfResources\n\n🔄 Ciclo: Mob → Ataca → Base → Espera → Repete!", 250)

makeInfoCard(infoFrame, 4, Color3.fromRGB(70, 70, 100), "👥 Créditos", Color3.fromRGB(150, 100, 255), "Desenvolvido por: João\nIAs: Claude, Cursor e Copilot\nObrigado por usar meu hub! ❤️", 110)

-- ═══════════════════════════════════════════════════════════
-- LÓGICA DE FARM
-- ═══════════════════════════════════════════════════════════

local function findMobByName(name)
    if name == "" then return nil end
    local objFolder = workspace:FindFirstChild("Objects")
    if not objFolder then return nil end
    local searchName = string.lower(name)
    for _, mob in ipairs(objFolder:GetChildren()) do
        local mobName = string.lower(mob.Name)
        if searchMode == "flexible" then
            if string.find(mobName, searchName, 1, true) then return mob end
        else
            if mobName == searchName then return mob end
        end
    end
    return nil
end

local function teleportToMyPlot()
    if myPlotNumber then
        local myPlot = workspace:FindFirstChild("Plot" .. tostring(myPlotNumber))
        if myPlot and myPlot:FindFirstChild("ZONE") then
            humanoidRootPart.CFrame = myPlot.ZONE.CFrame + Vector3.new(0, 5, 0)
            fixCamera()
        end
    end
end

local function teleportToMob()
    if targetName ~= "" then
        local mob = findMobByName(targetName)
        if mob then
            local part = mob.PrimaryPart or mob:FindFirstChildWhichIsA("BasePart")
            if part then
                humanoidRootPart.CFrame = part.CFrame * CFrame.new(0, 5, 9)
                currentMob = mob
                fixCamera()
                return true
            end
        end
    end
    return false
end

local function equipTool()
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        local tool = backpack:FindFirstChildWhichIsA("Tool")
        if tool then tool.Parent = character end
    end
end

local isCycling = false
RunService.RenderStepped:Connect(function()
    if infResources and not isCycling then
        isCycling = true
        updateStatus("InfResources Ativo", "Farmando recursos...", "⚡", Color3.fromRGB(60, 180, 100))
        task.spawn(function()
            local success = teleportToMob()
            if not success then
                updateStatus("Erro", "Mob não encontrado!", "❌", Color3.fromRGB(180, 60, 60))
                isCycling = false
                return
            end
            local start = tick()
            while tick() - start < mobTime do
                if not currentMob or not currentMob.Parent then teleportToMob() end
                if currentMob then equipTool(); remote:FireServer("Attack", currentMob) end
                task.wait(0.2)
            end
            updateStatus("Voltando", "Retornando para base...", "🏠", Color3.fromRGB(100, 150, 200))
            teleportToMyPlot()
            task.wait(zoneTime)
            isCycling = false
        end)
    elseif autoMob then
        updateStatus("AutoMob Ativo", "Atacando mob continuamente", "🎯", Color3.fromRGB(200, 150, 60))
        local success = teleportToMob()
        if success and currentMob then
            equipTool()
            remote:FireServer("Attack", currentMob)
        else
            updateStatus("Erro", "Mob não encontrado!", "❌", Color3.fromRGB(180, 60, 60))
        end
    else
        if not isCycling then
            updateStatus("Inativo", "Aguardando ativação...", "💤", Color3.fromRGB(150, 150, 170))
        end
    end
    if skillsEnabled then
        remote:FireServer("Use Shield Power")
        remote:FireServer("Use Heal Power")
    end
end)

-- ═══════════════════════════════════════════════════════════
-- MOVIMENTO
-- ═══════════════════════════════════════════════════════════

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoidRootPart = character:WaitForChild("HumanoidRootPart")
    humanoid = character:WaitForChild("Humanoid")
    fixCamera()
    createNotification("Respawn", "Personagem recarregado!", 2, Color3.fromRGB(100, 150, 200))
end)

local function JumpPowerChange()
    if humanoid.UseJumpPower then humanoid.JumpPower = jpower else humanoid.JumpHeight = jpower end
end
JumpPowerChange()
humanoid:GetPropertyChangedSignal("JumpPower"):Connect(JumpPowerChange)

local infJumpDebounce = false
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and not infJumpDebounce and character then
        local h = character:FindFirstChildWhichIsA("Humanoid")
        if h then
            infJumpDebounce = true
            h:ChangeState(Enum.HumanoidStateType.Jumping)
            task.wait()
            infJumpDebounce = false
        end
    end
end)

local tpwalking = nil
local function setupTpwalk(char)
    if tpwalking then tpwalking:Disconnect() tpwalking = nil end
    local h = char:WaitForChild("Humanoid")
    tpwalking = RunService.Heartbeat:Connect(function(delta)
        if h.MoveDirection.Magnitude > 0 then
            char:TranslateBy(h.MoveDirection * tpwalkSpeed * delta)
        end
    end)
end
setupTpwalk(character)

-- ANIMAÇÃO DE ENTRADA
mainFrame.Size = UDim2.new(0, 0, 0, 0)
shadowFrame.Size = UDim2.new(0, 0, 0, 0)
createTween(shadowFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.5, Enum.EasingStyle.Back)
createTween(mainFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.5, Enum.EasingStyle.Back)

createNotification("OneChoice Hub", "Carregado com sucesso! ⚡", 3, Color3.fromRGB(100, 70, 150))
print("🎉 OneChoice Hub v2.1 - Carregado com todas as abas!")

    return
end

-- -- ═══════════════════════════════════════════════════════════
-- MULTIPLECHOICES HUB - v2.2 - Profiles Completos + Lista Clicável
-- ═══════════════════════════════════════════════════════════

-- SERVIÇOS (CORREÇÃO: declarar antes de usar)
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local character = player.Character or player.CharacterAdded:Wait()
local humanoidRootPart = character:WaitForChild("HumanoidRootPart")
local humanoid = character:WaitForChild("Humanoid")
local remote = ReplicatedStorage:WaitForChild("RemoteEvent")

-- VARIÁVEIS
local autoRaid = false
local zoneTime = 0.001
local mobNames = {}
local mobDistance = 5
local flexibleSearch = true
local myPlotNumber = nil
local plotInput = nil

local tpwalkSpeed = 80
local jpower = 110
local infJumpEnabled = true
local antiAfkEnabled = false
local skillsEnabled = false

-- Estatísticas
local stats = {
    totalKills = 0,
    sessionKills = 0,
    startTime = 0,
    isRunning = false,
    currentMob = "Nenhum"
}

-- Sistema de Save
local saveFileName = "RaidHubConfig.json"
local profilesFileName = "RaidHubProfiles.json"

-- ==========================================
-- FUNÇÕES AUXILIARES
-- ==========================================
local function createTween(object, properties, time, style, direction)
    local tweenInfo = TweenInfo.new(time or 0.3, style or Enum.EasingStyle.Quad, direction or Enum.EasingDirection.Out)
    local tween = TweenService:Create(object, tweenInfo, properties)
    tween:Play()
    return tween
end

local function addHoverEffect(button, normalColor, hoverColor, scaleUp)
    scaleUp = scaleUp or false
    local originalSize = button.Size
    button.MouseEnter:Connect(function()
        createTween(button, {BackgroundColor3 = hoverColor}, 0.2)
        if scaleUp then
            createTween(button, {Size = UDim2.new(originalSize.X.Scale, originalSize.X.Offset + 5, originalSize.Y.Scale, originalSize.Y.Offset + 3)}, 0.2, Enum.EasingStyle.Back)
        end
    end)
    button.MouseLeave:Connect(function()
        createTween(button, {BackgroundColor3 = normalColor}, 0.2)
        if scaleUp then
            createTween(button, {Size = originalSize}, 0.2, Enum.EasingStyle.Quad)
        end
    end)
end

local function fixCamera()
    local cam = workspace.CurrentCamera
    cam.CameraSubject = humanoid
    cam.CameraType = Enum.CameraType.Custom
end

-- ==========================================
-- SISTEMA DE PROFILES
-- ==========================================
local ProfileSystem = {}
ProfileSystem.profiles = {}
ProfileSystem.currentProfile = "Default"

function ProfileSystem:SaveProfiles()
    if not writefile then return end
    pcall(function()
        writefile(profilesFileName, game:GetService("HttpService"):JSONEncode(self.profiles))
    end)
end

function ProfileSystem:LoadProfiles()
    if not isfile or not readfile then return end
    if isfile(profilesFileName) then
        local success, result = pcall(function()
            return game:GetService("HttpService"):JSONDecode(readfile(profilesFileName))
        end)
        if success and result then self.profiles = result; return true end
    end
    return false
end

function ProfileSystem:CreateProfile(name)
    if self.profiles[name] then return false end
    self.profiles[name] = {
        mobNames = {}, mobDistance = 5, flexibleSearch = true,
        tpwalkSpeed = 80, jpower = 110, infJumpEnabled = true
    }
    self:SaveProfiles()
    return true
end

function ProfileSystem:SaveCurrentProfile()
    if not self.profiles[self.currentProfile] then self.profiles[self.currentProfile] = {} end
    self.profiles[self.currentProfile] = {
        mobNames = mobNames,
        mobDistance = mobDistance,
        flexibleSearch = flexibleSearch,
        tpwalkSpeed = tpwalkSpeed,
        jpower = jpower,
        infJumpEnabled = infJumpEnabled
    }
    self:SaveProfiles()
end

function ProfileSystem:LoadProfile(name)
    if not self.profiles[name] then return false end
    local p = self.profiles[name]
    mobNames = p.mobNames or {}
    mobDistance = p.mobDistance or 5
    flexibleSearch = p.flexibleSearch ~= nil and p.flexibleSearch or true
    tpwalkSpeed = p.tpwalkSpeed or 80
    jpower = p.jpower or 110
    infJumpEnabled = p.infJumpEnabled ~= nil and p.infJumpEnabled or true
    self.currentProfile = name
    return true
end

function ProfileSystem:DeleteProfile(name)
    if name == "Default" or not self.profiles[name] then return false end
    self.profiles[name] = nil
    if self.currentProfile == name then self.currentProfile = "Default"; self:LoadProfile("Default") end
    self:SaveProfiles()
    return true
end

function ProfileSystem:GetProfileNames()
    local names = {}
    for n in pairs(self.profiles) do table.insert(names, n) end
    table.sort(names)
    return names
end

ProfileSystem:LoadProfiles()
if not ProfileSystem.profiles["Default"] then ProfileSystem:CreateProfile("Default") end

-- ==========================================
-- SAVE/LOAD
-- ==========================================
local function saveConfig()
    ProfileSystem:SaveCurrentProfile()
    if writefile and myPlotNumber then
        pcall(function()
            writefile("RaidHubPlot.json", game:GetService("HttpService"):JSONEncode({ plotNumber = myPlotNumber }))
        end)
    end
end

local function loadConfig()
    if isfile and isfile(saveFileName) then
        local success, result = pcall(function()
            return game:GetService("HttpService"):JSONDecode(readfile(saveFileName))
        end)
        if success and result then
            mobNames = result.mobNames or {}
            mobDistance = result.mobDistance or 5
            flexibleSearch = result.flexibleSearch ~= nil and result.flexibleSearch or true
        end
    end
    if isfile and isfile("RaidHubPlot.json") then
        local success, result = pcall(function()
            return game:GetService("HttpService"):JSONDecode(readfile("RaidHubPlot.json"))
        end)
        if success and result and result.plotNumber then
            myPlotNumber = result.plotNumber
            if plotInput then plotInput.Text = tostring(myPlotNumber) end
        end
    end
end

-- ==========================================
-- SCREEN GUI
-- ==========================================
local screenGui = Instance.new("ScreenGui", playerGui)
screenGui.Name = "MultipleChoices"
screenGui.ResetOnSpawn = false
screenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
screenGui.IgnoreGuiInset = true

-- ==========================================
-- NOTIFICAÇÕES
-- ==========================================
local function createNotification(title, message, duration, color)
    local notif = Instance.new("Frame")
    notif.Size = UDim2.new(0, 320, 0, 90)
    notif.BackgroundColor3 = color or Color3.fromRGB(40, 40, 60)
    notif.BorderSizePixel = 0
    notif.ZIndex = 100
    notif.Parent = screenGui
    Instance.new("UICorner", notif).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", notif)
    stroke.Color = Color3.fromRGB(100, 100, 150)
    stroke.Thickness = 2
    local titleLabel = Instance.new("TextLabel", notif)
    titleLabel.Size = UDim2.new(1, -20, 0, 30)
    titleLabel.Position = UDim2.new(0, 10, 0, 10)
    titleLabel.BackgroundTransparency = 1
    titleLabel.Text = title
    titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    titleLabel.Font = Enum.Font.GothamBold
    titleLabel.TextSize = 18
    titleLabel.TextXAlignment = Enum.TextXAlignment.Left
    titleLabel.ZIndex = 101
    local msgLabel = Instance.new("TextLabel", notif)
    msgLabel.Size = UDim2.new(1, -20, 0, 40)
    msgLabel.Position = UDim2.new(0, 10, 0, 40)
    msgLabel.BackgroundTransparency = 1
    msgLabel.Text = message
    msgLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
    msgLabel.Font = Enum.Font.Gotham
    msgLabel.TextSize = 14
    msgLabel.TextXAlignment = Enum.TextXAlignment.Left
    msgLabel.TextWrapped = true
    msgLabel.ZIndex = 101
    notif.Position = UDim2.new(1, 0, 0, 60)
    createTween(notif, {Position = UDim2.new(1, -340, 0, 60)}, 0.4, Enum.EasingStyle.Back)
    task.delay(duration or 3, function()
        createTween(notif, {Position = UDim2.new(1, 0, 0, 60)}, 0.3)
        task.wait(0.3)
        notif:Destroy()
    end)
end

-- ==========================================
-- TAMANHO DO HUB
-- ==========================================
local viewportSize = workspace.CurrentCamera.ViewportSize
local hubWidth = math.min(440, viewportSize.X - 40)
local hubHeight = math.min(520, viewportSize.Y - 80)

-- SHADOW
local shadowFrame = Instance.new("Frame", screenGui)
shadowFrame.AnchorPoint = Vector2.new(0.5, 0.5)
shadowFrame.Size = UDim2.new(0, hubWidth, 0, hubHeight)
shadowFrame.Position = UDim2.new(0.5, 0, 0.5, 20)
shadowFrame.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
shadowFrame.BackgroundTransparency = 0.5
shadowFrame.BorderSizePixel = 0
Instance.new("UICorner", shadowFrame).CornerRadius = UDim.new(0, 18)

-- MAIN FRAME
local mainFrame = Instance.new("Frame", screenGui)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.Size = UDim2.new(0, hubWidth, 0, hubHeight)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 20)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
Instance.new("UICorner", mainFrame).CornerRadius = UDim.new(0, 15)
local mainStroke = Instance.new("UIStroke", mainFrame)
mainStroke.Color = Color3.fromRGB(40, 80, 180)
mainStroke.Thickness = 2
local mainGradient = Instance.new("UIGradient", mainFrame)
mainGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(25, 25, 40)), ColorSequenceKeypoint.new(1, Color3.fromRGB(15, 15, 25))}
mainGradient.Rotation = 45

-- ==========================================
-- DRAG SYSTEM
-- ==========================================
local dragging = false
local dragInput, dragStart, startPos

local function clampPosition(pos)
    local absSize = mainFrame.AbsoluteSize
    local screenSize = workspace.CurrentCamera.ViewportSize
    local anchorOffset = absSize * mainFrame.AnchorPoint
    local clampedX = math.clamp(pos.X.Offset, anchorOffset.X + 5, screenSize.X - absSize.X + anchorOffset.X - 5)
    local clampedY = math.clamp(pos.Y.Offset, anchorOffset.Y + 5, screenSize.Y - absSize.Y + anchorOffset.Y - 5)
    return UDim2.new(0, clampedX, 0, clampedY)
end

local function updateDrag(input)
    local delta = input.Position - dragStart
    local targetPos = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    local clampedPos = clampPosition(targetPos)
    createTween(mainFrame, {Position = clampedPos}, 0.08)
    createTween(shadowFrame, {Position = clampedPos}, 0.08)
end

-- ==========================================
-- TITLE BAR
-- ==========================================
local titleBar = Instance.new("Frame", mainFrame)
titleBar.Size = UDim2.new(1, 0, 0, 55)
titleBar.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 10
Instance.new("UICorner", titleBar).CornerRadius = UDim.new(0, 15)
local titleBottomFill = Instance.new("Frame", titleBar)
titleBottomFill.Size = UDim2.new(1, 0, 0, 15)
titleBottomFill.Position = UDim2.new(0, 0, 1, -15)
titleBottomFill.BackgroundColor3 = Color3.fromRGB(25, 35, 55)
titleBottomFill.BorderSizePixel = 0
titleBottomFill.ZIndex = 10
local titleGradient = Instance.new("UIGradient", titleBar)
titleGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(40, 60, 100)), ColorSequenceKeypoint.new(1, Color3.fromRGB(25, 35, 60))}
titleGradient.Rotation = 90

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then updateDrag(input) end
end)

local iconLabel = Instance.new("TextLabel", titleBar)
iconLabel.Size = UDim2.new(0, 40, 0, 40)
iconLabel.Position = UDim2.new(0, 10, 0, 7)
iconLabel.BackgroundTransparency = 1
iconLabel.Text = "✨"
iconLabel.TextColor3 = Color3.fromRGB(100, 180, 255)
iconLabel.Font = Enum.Font.GothamBold
iconLabel.TextSize = 32
iconLabel.ZIndex = 11

local titleLbl = Instance.new("TextLabel", titleBar)
titleLbl.Size = UDim2.new(1, -170, 1, 0)
titleLbl.Position = UDim2.new(0, 55, 0, -5)
titleLbl.BackgroundTransparency = 1
titleLbl.Text = "MultipleChoices Hub"
titleLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLbl.Font = Enum.Font.GothamBold
titleLbl.TextSize = 22
titleLbl.TextXAlignment = Enum.TextXAlignment.Left
titleLbl.ZIndex = 11

local versionLabel = Instance.new("TextLabel", titleBar)
versionLabel.Size = UDim2.new(0, 100, 0, 20)
versionLabel.Position = UDim2.new(0, 55, 0, 32)
versionLabel.BackgroundTransparency = 1
versionLabel.Text = "v2.2 Profiles+"
versionLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
versionLabel.Font = Enum.Font.Gotham
versionLabel.TextSize = 11
versionLabel.TextXAlignment = Enum.TextXAlignment.Left
versionLabel.ZIndex = 11

local closeBtn = Instance.new("TextButton", titleBar)
closeBtn.Size = UDim2.new(0, 36, 0, 28)
closeBtn.Position = UDim2.new(1, -82, 0, 13)
closeBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 18
closeBtn.BorderSizePixel = 0
closeBtn.ZIndex = 12
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(closeBtn, Color3.fromRGB(180, 60, 60), Color3.fromRGB(220, 80, 80), true)
closeBtn.MouseButton1Click:Connect(function()
    createNotification("Hub Fechado", "Até logo! 👋", 2, Color3.fromRGB(180, 60, 60))
    createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
    createTween(shadowFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.4, Enum.EasingStyle.Back)
    task.wait(0.5)
    screenGui:Destroy()
end)

local minimizeBtn = Instance.new("TextButton", titleBar)
minimizeBtn.Size = UDim2.new(0, 36, 0, 28)
minimizeBtn.Position = UDim2.new(1, -42, 0, 13)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
minimizeBtn.Text = "—"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.TextSize = 18
minimizeBtn.BorderSizePixel = 0
minimizeBtn.ZIndex = 12
Instance.new("UICorner", minimizeBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(minimizeBtn, Color3.fromRGB(60, 60, 80), Color3.fromRGB(80, 80, 110), true)

-- ==========================================
-- BOTÕES FLUTUANTES
-- ==========================================
local restoreBtn = Instance.new("TextButton", screenGui)
restoreBtn.Size = UDim2.new(0, 45, 0, 45)
restoreBtn.Position = UDim2.new(0, 15, 0, 200)
restoreBtn.BackgroundColor3 = Color3.fromRGB(50, 70, 110)
restoreBtn.Text = "✨"
restoreBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
restoreBtn.Font = Enum.Font.GothamBold
restoreBtn.TextSize = 22
restoreBtn.Visible = false
restoreBtn.BorderSizePixel = 0
Instance.new("UICorner", restoreBtn).CornerRadius = UDim.new(0, 10)
local restoreStroke = Instance.new("UIStroke", restoreBtn)
restoreStroke.Color = Color3.fromRGB(100, 180, 255)
restoreStroke.Thickness = 2
local restoreGradient = Instance.new("UIGradient", restoreBtn)
restoreGradient.Color = ColorSequence.new{ColorSequenceKeypoint.new(0, Color3.fromRGB(60, 90, 140)), ColorSequenceKeypoint.new(1, Color3.fromRGB(45, 70, 110))}
restoreGradient.Rotation = 45

local floatingBaseTpBtn = Instance.new("TextButton", screenGui)
floatingBaseTpBtn.Size = UDim2.new(0, 80, 0, 35)
floatingBaseTpBtn.Position = UDim2.new(0, 70, 0, 205)
floatingBaseTpBtn.BackgroundColor3 = Color3.fromRGB(60, 150, 200)
floatingBaseTpBtn.Text = "🏠 Plot"
floatingBaseTpBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
floatingBaseTpBtn.Font = Enum.Font.GothamBold
floatingBaseTpBtn.TextSize = 16
floatingBaseTpBtn.Visible = false
floatingBaseTpBtn.BorderSizePixel = 0
Instance.new("UICorner", floatingBaseTpBtn).CornerRadius = UDim.new(0, 8)
local floatingTpStroke = Instance.new("UIStroke", floatingBaseTpBtn)
floatingTpStroke.Color = Color3.fromRGB(80, 180, 240)
floatingTpStroke.Thickness = 2

local function teleportToMyPlot()
    if not myPlotNumber then
        createNotification("Erro", "Configure o número do plot primeiro!", 3, Color3.fromRGB(180, 60, 60))
        return
    end
    local myPlot = workspace:FindFirstChild("Plot" .. tostring(myPlotNumber))
    if myPlot and myPlot:FindFirstChild("ZONE") then
        humanoidRootPart.CFrame = myPlot.ZONE.CFrame + Vector3.new(0, 5, 0)
        fixCamera()
        createNotification("Teleporte", "Voltou para o plot! 🏠", 2, Color3.fromRGB(60, 150, 200))
    else
        createNotification("Erro", "Plot #" .. myPlotNumber .. " não encontrado!", 2, Color3.fromRGB(180, 60, 60))
    end
end

floatingBaseTpBtn.MouseButton1Click:Connect(function() teleportToMyPlot() end)

minimizeBtn.MouseButton1Click:Connect(function()
    createTween(mainFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back)
    createTween(shadowFrame, {Size = UDim2.new(0, 0, 0, 0)}, 0.3, Enum.EasingStyle.Back)
    task.wait(0.3)
    mainFrame.Visible = false
    shadowFrame.Visible = false
    restoreBtn.Visible = true
    floatingBaseTpBtn.Visible = true
end)

restoreBtn.MouseButton1Click:Connect(function()
    restoreBtn.Visible = false
    floatingBaseTpBtn.Visible = false
    mainFrame.Visible = true
    shadowFrame.Visible = true
    shadowFrame.Size = UDim2.new(0, 0, 0, 0)
    mainFrame.Size = UDim2.new(0, 0, 0, 0)
    createTween(shadowFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.3, Enum.EasingStyle.Back)
    createTween(mainFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.3, Enum.EasingStyle.Back)
end)

-- ==========================================
-- CONTENT FRAME
-- ==========================================
local contentFrame = Instance.new("Frame", mainFrame)
contentFrame.Size = UDim2.new(1, -20, 1, -70)
contentFrame.Position = UDim2.new(0, 10, 0, 60)
contentFrame.BackgroundTransparency = 1
contentFrame.ClipsDescendants = true

-- TAB BUTTONS BAR
local tabButtons = Instance.new("Frame", contentFrame)
tabButtons.Size = UDim2.new(1, 0, 0, 42)
tabButtons.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
tabButtons.BorderSizePixel = 0
Instance.new("UICorner", tabButtons).CornerRadius = UDim.new(0, 10)
local tabLayout = Instance.new("UIListLayout", tabButtons)
tabLayout.FillDirection = Enum.FillDirection.Horizontal
tabLayout.Padding = UDim.new(0, 5)
tabLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
tabLayout.VerticalAlignment = Enum.VerticalAlignment.Center

-- TAB FRAMES HELPER
local function makeScrollFrame(parent)
    local sf = Instance.new("ScrollingFrame", parent)
    sf.Size = UDim2.new(1, 0, 1, -50)
    sf.Position = UDim2.new(0, 0, 0, 47)
    sf.BackgroundTransparency = 1
    sf.ScrollBarThickness = 6
    sf.BorderSizePixel = 0
    sf.CanvasSize = UDim2.new(0, 0, 0, 0)
    sf.AutomaticCanvasSize = Enum.AutomaticSize.Y
    sf.ScrollingDirection = Enum.ScrollingDirection.Y
    sf.ClipsDescendants = true
    sf.Visible = false
    local layout = Instance.new("UIListLayout", sf)
    layout.Padding = UDim.new(0, 10)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    local padding = Instance.new("UIPadding", sf)
    padding.PaddingTop = UDim.new(0, 5)
    padding.PaddingBottom = UDim.new(0, 10)
    padding.PaddingLeft = UDim.new(0, 3)
    padding.PaddingRight = UDim.new(0, 3)
    return sf
end

local farmFrame = makeScrollFrame(contentFrame)
farmFrame.Visible = true
local configFrame = makeScrollFrame(contentFrame)
local infoFrame = makeScrollFrame(contentFrame)

-- CRIAR TABS
local function createTab(name, icon, targetFrame)
    local btn = Instance.new("TextButton", tabButtons)
    btn.Size = UDim2.new(0, 120, 0, 32)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
    btn.Text = icon .. " " .. name
    btn.TextColor3 = Color3.fromRGB(200, 200, 200)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 13
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    btn.MouseButton1Click:Connect(function()
        farmFrame.Visible = false
        configFrame.Visible = false
        infoFrame.Visible = false
        for _, child in ipairs(tabButtons:GetChildren()) do
            if child:IsA("TextButton") then
                createTween(child, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
                child.TextColor3 = Color3.fromRGB(200, 200, 200)
            end
        end
        targetFrame.Visible = true
        createTween(btn, {BackgroundColor3 = Color3.fromRGB(40, 80, 160)}, 0.2)
        btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    end)
    addHoverEffect(btn, Color3.fromRGB(50, 50, 70), Color3.fromRGB(70, 70, 90), false)
    return btn
end

local farmTab = createTab("Farm", "⚔️", farmFrame)
createTab("Config", "⚙️", configFrame)
createTab("Info", "ℹ️", infoFrame)
farmTab.BackgroundColor3 = Color3.fromRGB(40, 80, 160)
farmTab.TextColor3 = Color3.fromRGB(255, 255, 255)

-- ==========================================
-- HELPERS DE COMPONENTES
-- ==========================================
local function createToggleButton(parent, labelText, initialState, order)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 50)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local label = Instance.new("TextLabel", container)
    label.Size = UDim2.new(1, -110, 1, 0)
    label.Position = UDim2.new(0, 15, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = labelText
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.Font = Enum.Font.GothamBold
    label.TextSize = 15
    label.TextXAlignment = Enum.TextXAlignment.Left
    local button = Instance.new("TextButton", container)
    button.Size = UDim2.new(0, 80, 0, 32)
    button.Position = UDim2.new(1, -90, 0.5, -16)
    button.BackgroundColor3 = initialState and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    button.Text = initialState and "ON" or "OFF"
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 15
    button.BorderSizePixel = 0
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)
    return button, label, container
end

local function createInputBox(parent, placeholder, order, icon)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 60)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local iconLbl = Instance.new("TextLabel", container)
    iconLbl.Size = UDim2.new(0, 35, 0, 35)
    iconLbl.Position = UDim2.new(0, 10, 0, 12)
    iconLbl.BackgroundTransparency = 1
    iconLbl.Text = icon or "📝"
    iconLbl.TextColor3 = Color3.fromRGB(100, 180, 255)
    iconLbl.Font = Enum.Font.GothamBold
    iconLbl.TextSize = 22
    local input = Instance.new("TextBox", container)
    input.Size = UDim2.new(1, -60, 0, 36)
    input.Position = UDim2.new(0, 50, 0, 12)
    input.PlaceholderText = placeholder
    input.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    input.TextColor3 = Color3.fromRGB(255, 255, 255)
    input.PlaceholderColor3 = Color3.fromRGB(150, 150, 170)
    input.Font = Enum.Font.GothamBold
    input.TextSize = 14
    input.BorderSizePixel = 0
    input.ClearTextOnFocus = false
    Instance.new("UICorner", input).CornerRadius = UDim.new(0, 8)
    local inputStroke = Instance.new("UIStroke", input)
    inputStroke.Color = Color3.fromRGB(100, 100, 150)
    inputStroke.Thickness = 1
    inputStroke.Transparency = 0.5
    input.Focused:Connect(function()
        createTween(inputStroke, {Transparency = 0, Color = Color3.fromRGB(100, 180, 255)}, 0.2)
        createTween(input, {BackgroundColor3 = Color3.fromRGB(55, 55, 75)}, 0.2)
    end)
    input.FocusLost:Connect(function()
        createTween(inputStroke, {Transparency = 0.5, Color = Color3.fromRGB(100, 100, 150)}, 0.2)
        createTween(input, {BackgroundColor3 = Color3.fromRGB(45, 45, 65)}, 0.2)
    end)
    return input, container
end

local function createActionButton(parent, labelText, order, icon, color)
    local container = Instance.new("Frame", parent)
    container.Size = UDim2.new(1, -10, 0, 55)
    container.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    container.BorderSizePixel = 0
    container.LayoutOrder = order
    Instance.new("UICorner", container).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", container)
    stroke.Color = Color3.fromRGB(70, 70, 100)
    stroke.Thickness = 1
    local button = Instance.new("TextButton", container)
    button.Size = UDim2.new(1, -20, 0, 40)
    button.Position = UDim2.new(0, 10, 0, 7)
    button.BackgroundColor3 = color or Color3.fromRGB(80, 120, 200)
    button.Text = icon .. " " .. labelText
    button.TextColor3 = Color3.fromRGB(255, 255, 255)
    button.Font = Enum.Font.GothamBold
    button.TextSize = 16
    button.BorderSizePixel = 0
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 10)
    addHoverEffect(button, color or Color3.fromRGB(80, 120, 200), Color3.fromRGB(100, 140, 220), true)
    return button, container
end

-- ═══════════════════════════════════════════════════════════
-- ABA FARM
-- ═══════════════════════════════════════════════════════════

-- Seção de configuração de plot
local plotSection = Instance.new("Frame", farmFrame)
plotSection.Size = UDim2.new(1, -10, 0, 90)
plotSection.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
plotSection.BorderSizePixel = 0
plotSection.LayoutOrder = 1
Instance.new("UICorner", plotSection).CornerRadius = UDim.new(0, 12)
local plotSectionStroke = Instance.new("UIStroke", plotSection)
plotSectionStroke.Color = Color3.fromRGB(70, 70, 100)
plotSectionStroke.Thickness = 1
local plotSectionTitle = Instance.new("TextLabel", plotSection)
plotSectionTitle.Size = UDim2.new(1, -20, 0, 28)
plotSectionTitle.Position = UDim2.new(0, 10, 0, 5)
plotSectionTitle.BackgroundTransparency = 1
plotSectionTitle.Text = "🏠 Meu Plot"
plotSectionTitle.TextColor3 = Color3.fromRGB(100, 255, 150)
plotSectionTitle.Font = Enum.Font.GothamBold
plotSectionTitle.TextSize = 15
plotSectionTitle.TextXAlignment = Enum.TextXAlignment.Left

plotInput = Instance.new("TextBox", plotSection)
plotInput.Size = UDim2.new(0.6, -10, 0, 34)
plotInput.Position = UDim2.new(0, 10, 0, 40)
plotInput.PlaceholderText = "Número do plot"
plotInput.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
plotInput.TextColor3 = Color3.fromRGB(255, 255, 255)
plotInput.PlaceholderColor3 = Color3.fromRGB(150, 150, 170)
plotInput.Font = Enum.Font.GothamBold
plotInput.TextSize = 14
plotInput.BorderSizePixel = 0
plotInput.ClearTextOnFocus = false
Instance.new("UICorner", plotInput).CornerRadius = UDim.new(0, 8)

local baseTpBtnFarm = Instance.new("TextButton", plotSection)
baseTpBtnFarm.Size = UDim2.new(0.4, -10, 0, 34)
baseTpBtnFarm.Position = UDim2.new(0.6, 0, 0, 40)
baseTpBtnFarm.BackgroundColor3 = Color3.fromRGB(60, 150, 200)
baseTpBtnFarm.Text = "🚀 Ir"
baseTpBtnFarm.TextColor3 = Color3.fromRGB(255, 255, 255)
baseTpBtnFarm.Font = Enum.Font.GothamBold
baseTpBtnFarm.TextSize = 15
baseTpBtnFarm.BorderSizePixel = 0
Instance.new("UICorner", baseTpBtnFarm).CornerRadius = UDim.new(0, 8)
addHoverEffect(baseTpBtnFarm, Color3.fromRGB(60, 150, 200), Color3.fromRGB(80, 170, 220), false)
baseTpBtnFarm.MouseButton1Click:Connect(function() teleportToMyPlot() end)
plotInput.FocusLost:Connect(function()
    myPlotNumber = tonumber(plotInput.Text)
    if myPlotNumber then
        saveConfig()
        createNotification("Plot Salvo", "Plot #" .. myPlotNumber .. " configurado!", 2, Color3.fromRGB(100, 255, 150))
    end
end)

-- Seção de busca + modo
local searchSection = Instance.new("Frame", farmFrame)
searchSection.Size = UDim2.new(1, -10, 0, 130)
searchSection.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
searchSection.BorderSizePixel = 0
searchSection.LayoutOrder = 2
Instance.new("UICorner", searchSection).CornerRadius = UDim.new(0, 12)
local searchStroke = Instance.new("UIStroke", searchSection)
searchStroke.Color = Color3.fromRGB(70, 70, 100)
searchStroke.Thickness = 1
local searchTitle = Instance.new("TextLabel", searchSection)
searchTitle.Size = UDim2.new(1, -20, 0, 28)
searchTitle.Position = UDim2.new(0, 10, 0, 5)
searchTitle.BackgroundTransparency = 1
searchTitle.Text = "🔍 Modo de Busca"
searchTitle.TextColor3 = Color3.fromRGB(100, 180, 255)
searchTitle.Font = Enum.Font.GothamBold
searchTitle.TextSize = 15
searchTitle.TextXAlignment = Enum.TextXAlignment.Left

local searchModeFrame = Instance.new("Frame", searchSection)
searchModeFrame.Size = UDim2.new(1, -20, 0, 36)
searchModeFrame.Position = UDim2.new(0, 10, 0, 36)
searchModeFrame.BackgroundTransparency = 1

local flexibleBtn = Instance.new("TextButton", searchModeFrame)
flexibleBtn.Size = UDim2.new(0.48, 0, 1, 0)
flexibleBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 160)
flexibleBtn.Text = "🔄 Flexível"
flexibleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flexibleBtn.Font = Enum.Font.GothamBold
flexibleBtn.TextSize = 14
flexibleBtn.BorderSizePixel = 0
Instance.new("UICorner", flexibleBtn).CornerRadius = UDim.new(0, 8)

local exactBtn = Instance.new("TextButton", searchModeFrame)
exactBtn.Size = UDim2.new(0.48, 0, 1, 0)
exactBtn.Position = UDim2.new(0.52, 0, 0, 0)
exactBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
exactBtn.Text = "🎯 Exata"
exactBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
exactBtn.Font = Enum.Font.GothamBold
exactBtn.TextSize = 14
exactBtn.BorderSizePixel = 0
Instance.new("UICorner", exactBtn).CornerRadius = UDim.new(0, 8)

local function updateSearchModeUI()
    if flexibleSearch then
        createTween(flexibleBtn, {BackgroundColor3 = Color3.fromRGB(40, 80, 160)}, 0.2)
        createTween(exactBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
        flexibleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        exactBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    else
        createTween(exactBtn, {BackgroundColor3 = Color3.fromRGB(200, 80, 120)}, 0.2)
        createTween(flexibleBtn, {BackgroundColor3 = Color3.fromRGB(50, 50, 70)}, 0.2)
        exactBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
        flexibleBtn.TextColor3 = Color3.fromRGB(200, 200, 200)
    end
end

flexibleBtn.MouseButton1Click:Connect(function() flexibleSearch = true; updateSearchModeUI(); saveConfig() end)
exactBtn.MouseButton1Click:Connect(function() flexibleSearch = false; updateSearchModeUI(); saveConfig() end)
updateSearchModeUI()

local searchDesc = Instance.new("TextLabel", searchSection)
searchDesc.Size = UDim2.new(1, -20, 0, 40)
searchDesc.Position = UDim2.new(0, 10, 0, 80)
searchDesc.BackgroundTransparency = 1
searchDesc.Text = "💡 Flexível: Busca parcial (ex: 'gho' → Ghost)\n🎯 Exata: Nome completo necessário"
searchDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
searchDesc.Font = Enum.Font.Gotham
searchDesc.TextSize = 11
searchDesc.TextWrapped = true
searchDesc.TextXAlignment = Enum.TextXAlignment.Left
searchDesc.TextYAlignment = Enum.TextYAlignment.Top

-- Toggle Multiple (Auto Raid)
local multipleBtn = createToggleButton(farmFrame, "⚔️ Multiple Farm", autoRaid, 3)
multipleBtn.MouseButton1Click:Connect(function()
    autoRaid = not autoRaid
    local newColor = autoRaid and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(multipleBtn, {BackgroundColor3 = newColor}, 0.3)
    multipleBtn.Text = autoRaid and "ON" or "OFF"
    if autoRaid then
        stats.isRunning = true
        stats.startTime = tick()
        createNotification("Farm Iniciado", "Multiple Farm ativado!", 2, Color3.fromRGB(60, 180, 100))
    else
        stats.isRunning = false
        createNotification("Farm Pausado", "Multiple Farm desativado!", 2, Color3.fromRGB(180, 60, 80))
    end
end)

-- Distância
local distSection = Instance.new("Frame", farmFrame)
distSection.Size = UDim2.new(1, -10, 0, 50)
distSection.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
distSection.BorderSizePixel = 0
distSection.LayoutOrder = 4
Instance.new("UICorner", distSection).CornerRadius = UDim.new(0, 12)
local distStroke = Instance.new("UIStroke", distSection)
distStroke.Color = Color3.fromRGB(70, 70, 100)
distStroke.Thickness = 1

local distLabel = Instance.new("TextLabel", distSection)
distLabel.Size = UDim2.new(0.5, -10, 1, 0)
distLabel.Position = UDim2.new(0.25, 5, 0, 0)
distLabel.Text = "📏 Distância: " .. mobDistance
distLabel.BackgroundTransparency = 1
distLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
distLabel.Font = Enum.Font.GothamBold
distLabel.TextSize = 15

local minusBtn = Instance.new("TextButton", distSection)
minusBtn.Size = UDim2.new(0.25, -8, 0, 34)
minusBtn.Position = UDim2.new(0, 4, 0.5, -17)
minusBtn.Text = "➖"
minusBtn.BackgroundColor3 = Color3.fromRGB(120, 60, 60)
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.Font = Enum.Font.GothamBold
minusBtn.TextSize = 16
minusBtn.BorderSizePixel = 0
Instance.new("UICorner", minusBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(minusBtn, Color3.fromRGB(120, 60, 60), Color3.fromRGB(150, 70, 70), false)

local plusBtn = Instance.new("TextButton", distSection)
plusBtn.Size = UDim2.new(0.25, -8, 0, 34)
plusBtn.Position = UDim2.new(0.75, 4, 0.5, -17)
plusBtn.Text = "➕"
plusBtn.BackgroundColor3 = Color3.fromRGB(60, 120, 60)
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.Font = Enum.Font.GothamBold
plusBtn.TextSize = 16
plusBtn.BorderSizePixel = 0
Instance.new("UICorner", plusBtn).CornerRadius = UDim.new(0, 8)
addHoverEffect(plusBtn, Color3.fromRGB(60, 120, 60), Color3.fromRGB(70, 150, 70), false)

plusBtn.MouseButton1Click:Connect(function()
    mobDistance = mobDistance + 1
    distLabel.Text = "📏 Distância: " .. mobDistance
    saveConfig()
end)
minusBtn.MouseButton1Click:Connect(function()
    if mobDistance > 1 then
        mobDistance = mobDistance - 1
        distLabel.Text = "📏 Distância: " .. mobDistance
        saveConfig()
    end
end)

-- Campos de mobs (20x)
local mobInputs = {}
local mobsSection = Instance.new("Frame", farmFrame)
mobsSection.Size = UDim2.new(1, -10, 0, 890)
mobsSection.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
mobsSection.BorderSizePixel = 0
mobsSection.LayoutOrder = 5
Instance.new("UICorner", mobsSection).CornerRadius = UDim.new(0, 12)
local mobsSectionStroke = Instance.new("UIStroke", mobsSection)
mobsSectionStroke.Color = Color3.fromRGB(70, 70, 100)
mobsSectionStroke.Thickness = 1
local mobsSectionTitle = Instance.new("TextLabel", mobsSection)
mobsSectionTitle.Size = UDim2.new(1, -20, 0, 28)
mobsSectionTitle.Position = UDim2.new(0, 10, 0, 5)
mobsSectionTitle.BackgroundTransparency = 1
mobsSectionTitle.Text = "👹 Mobs Alvo (1-20)"
mobsSectionTitle.TextColor3 = Color3.fromRGB(255, 150, 100)
mobsSectionTitle.Font = Enum.Font.GothamBold
mobsSectionTitle.TextSize = 15
mobsSectionTitle.TextXAlignment = Enum.TextXAlignment.Left

for i = 1, 20 do
    local mobBox = Instance.new("TextBox", mobsSection)
    mobBox.Size = UDim2.new(1, -20, 0, 36)
    mobBox.Position = UDim2.new(0, 10, 0, 30 + (i - 1) * 42)
    mobBox.BackgroundColor3 = Color3.fromRGB(45, 45, 65)
    mobBox.TextColor3 = Color3.fromRGB(255, 255, 255)
    mobBox.Font = Enum.Font.GothamBold
    mobBox.TextSize = 14
    mobBox.PlaceholderText = "Mob " .. i
    mobBox.PlaceholderColor3 = Color3.fromRGB(120, 120, 150)
    mobBox.Text = mobNames[i] or ""
    mobBox.BorderSizePixel = 0
    mobBox.ClearTextOnFocus = false
    Instance.new("UICorner", mobBox).CornerRadius = UDim.new(0, 8)
    local mobBoxStroke = Instance.new("UIStroke", mobBox)
    mobBoxStroke.Color = Color3.fromRGB(80, 80, 120)
    mobBoxStroke.Thickness = 1
    mobBoxStroke.Transparency = 0.5
    mobBox.Focused:Connect(function()
        createTween(mobBoxStroke, {Transparency = 0, Color = Color3.fromRGB(100, 180, 255)}, 0.2)
    end)
    mobBox.FocusLost:Connect(function()
        createTween(mobBoxStroke, {Transparency = 0.5, Color = Color3.fromRGB(80, 80, 120)}, 0.2)
        mobNames[i] = mobBox.Text
        saveConfig()
    end)
    mobInputs[i] = mobBox
end

-- STATUS
local statusContainer = Instance.new("Frame", farmFrame)
statusContainer.Size = UDim2.new(1, -10, 0, 70)
statusContainer.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
statusContainer.BorderSizePixel = 0
statusContainer.LayoutOrder = 6
Instance.new("UICorner", statusContainer).CornerRadius = UDim.new(0, 12)
local statusStroke = Instance.new("UIStroke", statusContainer)
statusStroke.Color = Color3.fromRGB(70, 70, 100)
statusStroke.Thickness = 1
local statusIcon = Instance.new("TextLabel", statusContainer)
statusIcon.Size = UDim2.new(0, 45, 0, 45)
statusIcon.Position = UDim2.new(0, 10, 0, 12)
statusIcon.BackgroundTransparency = 1
statusIcon.Text = "💤"
statusIcon.TextColor3 = Color3.fromRGB(150, 150, 170)
statusIcon.Font = Enum.Font.GothamBold
statusIcon.TextSize = 28
local statusLabel = Instance.new("TextLabel", statusContainer)
statusLabel.Size = UDim2.new(1, -70, 0, 22)
statusLabel.Position = UDim2.new(0, 65, 0, 12)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "Status: Inativo"
statusLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
statusLabel.Font = Enum.Font.GothamBold
statusLabel.TextSize = 16
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
local statusDesc = Instance.new("TextLabel", statusContainer)
statusDesc.Size = UDim2.new(1, -70, 0, 18)
statusDesc.Position = UDim2.new(0, 65, 0, 38)
statusDesc.BackgroundTransparency = 1
statusDesc.Text = "Aguardando ativação..."
statusDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
statusDesc.Font = Enum.Font.Gotham
statusDesc.TextSize = 12
statusDesc.TextXAlignment = Enum.TextXAlignment.Left

local function updateStatus(status, description, icon, color)
    statusLabel.Text = "Status: " .. status
    statusDesc.Text = description
    statusIcon.Text = icon
    createTween(statusIcon, {TextColor3 = color}, 0.3)
    createTween(statusLabel, {TextColor3 = color}, 0.3)
end

-- ═══════════════════════════════════════════════════════════
-- ABA CONFIG
-- ═══════════════════════════════════════════════════════════

-- Forward declarations (usadas em applyProfileToUI antes de serem criadas)
local tpwalkInput, jumpPowerInput, infJumpBtn

-- Seção de Profiles
local profileSectionCfg = Instance.new("Frame", configFrame)
profileSectionCfg.Size = UDim2.new(1, -10, 0, 320)
profileSectionCfg.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
profileSectionCfg.BorderSizePixel = 0
profileSectionCfg.LayoutOrder = 1
Instance.new("UICorner", profileSectionCfg).CornerRadius = UDim.new(0, 12)
local profileSectionStroke = Instance.new("UIStroke", profileSectionCfg)
profileSectionStroke.Color = Color3.fromRGB(70, 70, 100)
profileSectionStroke.Thickness = 1

local profileHeaderLbl = Instance.new("TextLabel", profileSectionCfg)
profileHeaderLbl.Size = UDim2.new(1, -20, 0, 28)
profileHeaderLbl.Position = UDim2.new(0, 10, 0, 5)
profileHeaderLbl.BackgroundTransparency = 1
profileHeaderLbl.Text = "⚙️ Profiles"
profileHeaderLbl.TextColor3 = Color3.fromRGB(255, 200, 100)
profileHeaderLbl.Font = Enum.Font.GothamBold
profileHeaderLbl.TextSize = 15
profileHeaderLbl.TextXAlignment = Enum.TextXAlignment.Left

local currentProfileLabel = Instance.new("TextLabel", profileSectionCfg)
currentProfileLabel.Size = UDim2.new(1, -20, 0, 20)
currentProfileLabel.Position = UDim2.new(0, 10, 0, 33)
currentProfileLabel.BackgroundTransparency = 1
currentProfileLabel.Text = "Atual: " .. ProfileSystem.currentProfile
currentProfileLabel.TextColor3 = Color3.fromRGB(180, 180, 200)
currentProfileLabel.Font = Enum.Font.Gotham
currentProfileLabel.TextSize = 13
currentProfileLabel.TextXAlignment = Enum.TextXAlignment.Left

-- Lista clicável de profiles
local profileListScroll = Instance.new("ScrollingFrame", profileSectionCfg)
profileListScroll.Size = UDim2.new(1, -20, 0, 100)
profileListScroll.Position = UDim2.new(0, 10, 0, 55)
profileListScroll.BackgroundColor3 = Color3.fromRGB(28, 28, 42)
profileListScroll.BorderSizePixel = 0
profileListScroll.ScrollBarThickness = 4
profileListScroll.CanvasSize = UDim2.new(0, 0, 0, 0)
profileListScroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
profileListScroll.ScrollingDirection = Enum.ScrollingDirection.Y
Instance.new("UICorner", profileListScroll).CornerRadius = UDim.new(0, 8)
local profileListStroke = Instance.new("UIStroke", profileListScroll)
profileListStroke.Color = Color3.fromRGB(70, 70, 100)
profileListStroke.Thickness = 1
local profileListLayout = Instance.new("UIListLayout", profileListScroll)
profileListLayout.Padding = UDim.new(0, 3)
profileListLayout.SortOrder = Enum.SortOrder.LayoutOrder
local profileListPadding = Instance.new("UIPadding", profileListScroll)
profileListPadding.PaddingTop = UDim.new(0, 4)
profileListPadding.PaddingLeft = UDim.new(0, 4)
profileListPadding.PaddingRight = UDim.new(0, 4)
profileListPadding.PaddingBottom = UDim.new(0, 4)

local profileInputCfg = Instance.new("TextBox", profileSectionCfg)
profileInputCfg.Size = UDim2.new(0.6, -5, 0, 30)
profileInputCfg.Position = UDim2.new(0, 10, 0, 165)
profileInputCfg.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
profileInputCfg.TextColor3 = Color3.fromRGB(255, 255, 255)
profileInputCfg.Font = Enum.Font.Gotham
profileInputCfg.TextSize = 14
profileInputCfg.PlaceholderText = "Nome do profile"
profileInputCfg.Text = ""
profileInputCfg.ClearTextOnFocus = false
profileInputCfg.BorderSizePixel = 0
Instance.new("UICorner", profileInputCfg).CornerRadius = UDim.new(0, 8)
local profileInputStroke = Instance.new("UIStroke", profileInputCfg)
profileInputStroke.Color = Color3.fromRGB(100, 100, 150)
profileInputStroke.Thickness = 1
profileInputCfg.Focused:Connect(function()
    createTween(profileInputStroke, {Color = Color3.fromRGB(100, 180, 255)}, 0.2)
end)
profileInputCfg.FocusLost:Connect(function()
    createTween(profileInputStroke, {Color = Color3.fromRGB(100, 100, 150)}, 0.2)
end)

local saveProfileBtnCfg = Instance.new("TextButton", profileSectionCfg)
saveProfileBtnCfg.Size = UDim2.new(0.4, -15, 0, 30)
saveProfileBtnCfg.Position = UDim2.new(0.6, 5, 0, 165)
saveProfileBtnCfg.BackgroundColor3 = Color3.fromRGB(60, 150, 60)
saveProfileBtnCfg.Text = "💾 Salvar"
saveProfileBtnCfg.TextColor3 = Color3.fromRGB(255, 255, 255)
saveProfileBtnCfg.Font = Enum.Font.GothamBold
saveProfileBtnCfg.TextSize = 14
saveProfileBtnCfg.BorderSizePixel = 0
Instance.new("UICorner", saveProfileBtnCfg).CornerRadius = UDim.new(0, 8)

local function makeSmallBtn(parent, text, color, xScale, xOff, y)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(0.33, -7, 0, 28)
    btn.Position = UDim2.new(xScale, xOff, 0, y)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.BorderSizePixel = 0
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 8)
    return btn
end

local loadProfileBtnCfg  = makeSmallBtn(profileSectionCfg, "📂 Carregar", Color3.fromRGB(60, 120, 200), 0,    10, 205)
local createProfileBtnCfg = makeSmallBtn(profileSectionCfg, "➕ Criar",    Color3.fromRGB(100, 200, 100), 0.33, 5,  205)
local deleteProfileBtnCfg = makeSmallBtn(profileSectionCfg, "🗑️ Deletar", Color3.fromRGB(200, 60, 60),   0.66, 5,  205)

-- Função central: aplica profile carregado a todos os controles da UI
local function applyProfileToUI()
    -- mobs
    for i = 1, 20 do
        if mobInputs[i] then mobInputs[i].Text = mobNames[i] or "" end
    end
    -- distância
    distLabel.Text = "📏 Distância: " .. mobDistance
    -- modo de busca
    updateSearchModeUI()
    -- tpwalk
    tpwalkInput.Text = tostring(tpwalkSpeed)
    -- jump power
    jumpPowerInput.Text = tostring(jpower)
    if humanoid.UseJumpPower then humanoid.JumpPower = jpower else humanoid.JumpHeight = jpower end
    -- infJump toggle
    local infColor = infJumpEnabled and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    infJumpBtn.BackgroundColor3 = infColor
    infJumpBtn.Text = infJumpEnabled and "ON" or "OFF"
    -- label atual
    currentProfileLabel.Text = "Atual: " .. ProfileSystem.currentProfile
end

-- Função que (re)constrói os botões clicáveis da lista
local function updateProfileList()
    -- limpa botões antigos
    for _, child in ipairs(profileListScroll:GetChildren()) do
        if child:IsA("TextButton") then child:Destroy() end
    end
    local names = ProfileSystem:GetProfileNames()
    for idx, name in ipairs(names) do
        local isActive = name == ProfileSystem.currentProfile
        local btn = Instance.new("TextButton", profileListScroll)
        btn.Size = UDim2.new(1, 0, 0, 28)
        btn.BackgroundColor3 = isActive and Color3.fromRGB(40, 80, 160) or Color3.fromRGB(45, 45, 65)
        btn.Text = (isActive and "▶ " or "   ") .. name
        btn.TextColor3 = isActive and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(200, 200, 220)
        btn.Font = Enum.Font.GothamBold
        btn.TextSize = 13
        btn.TextXAlignment = Enum.TextXAlignment.Left
        btn.BorderSizePixel = 0
        btn.LayoutOrder = idx
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 6)
        local btnPad = Instance.new("UIPadding", btn)
        btnPad.PaddingLeft = UDim.new(0, 8)
        btn.MouseEnter:Connect(function()
            if name ~= ProfileSystem.currentProfile then
                createTween(btn, {BackgroundColor3 = Color3.fromRGB(60, 60, 85)}, 0.15)
            end
        end)
        btn.MouseLeave:Connect(function()
            if name ~= ProfileSystem.currentProfile then
                createTween(btn, {BackgroundColor3 = Color3.fromRGB(45, 45, 65)}, 0.15)
            end
        end)
        btn.MouseButton1Click:Connect(function()
            -- clique preenche o campo de texto para facilitar ações
            profileInputCfg.Text = name
        end)
        btn.MouseButton2Click:Connect(function()
            -- clique direito carrega imediatamente
            if ProfileSystem:LoadProfile(name) then
                applyProfileToUI()
                updateProfileList()
                createNotification("Profile", "'" .. name .. "' carregado!", 2, Color3.fromRGB(100, 200, 255))
            end
        end)
    end
end
updateProfileList()

saveProfileBtnCfg.MouseButton1Click:Connect(function()
    ProfileSystem:SaveCurrentProfile()
    updateProfileList()
    createNotification("Profile", "Configurações salvas! ✅", 2, Color3.fromRGB(60, 180, 100))
end)
loadProfileBtnCfg.MouseButton1Click:Connect(function()
    local name = profileInputCfg.Text
    if name and name ~= "" then
        if ProfileSystem:LoadProfile(name) then
            applyProfileToUI()
            updateProfileList()
            createNotification("Profile", "'" .. name .. "' ativado!", 2, Color3.fromRGB(100, 200, 255))
        else
            createNotification("Erro", "Profile não encontrado!", 2, Color3.fromRGB(180, 60, 60))
        end
    else createNotification("Erro", "Digite o nome do profile!", 2, Color3.fromRGB(180, 60, 60)) end
end)
createProfileBtnCfg.MouseButton1Click:Connect(function()
    local name = profileInputCfg.Text
    if name and name ~= "" then
        if ProfileSystem:CreateProfile(name) then
            updateProfileList()
            createNotification("Profile", "'" .. name .. "' criado!", 2, Color3.fromRGB(100, 200, 100))
        else createNotification("Erro", "Profile já existe!", 2, Color3.fromRGB(180, 60, 60)) end
    else createNotification("Erro", "Digite o nome do profile!", 2, Color3.fromRGB(180, 60, 60)) end
end)
deleteProfileBtnCfg.MouseButton1Click:Connect(function()
    local name = profileInputCfg.Text
    if name and name ~= "" then
        if name == "Default" then
            createNotification("Erro", "Não pode deletar o Default!", 2, Color3.fromRGB(180, 60, 60))
        elseif ProfileSystem:DeleteProfile(name) then
            currentProfileLabel.Text = "Atual: " .. ProfileSystem.currentProfile
            updateProfileList()
            createNotification("Profile", "'" .. name .. "' deletado!", 2, Color3.fromRGB(255, 150, 100))
        else createNotification("Erro", "Profile não encontrado!", 2, Color3.fromRGB(180, 60, 60)) end
    else createNotification("Erro", "Digite o nome do profile!", 2, Color3.fromRGB(180, 60, 60)) end
end)

-- Dica de uso
local profileTip = Instance.new("TextLabel", profileSectionCfg)
profileTip.Size = UDim2.new(1, -20, 0, 22)
profileTip.Position = UDim2.new(0, 10, 0, 243)
profileTip.BackgroundTransparency = 1
profileTip.Text = "💡 Clique no nome → preenche campo  |  Clique direito → carrega direto"
profileTip.TextColor3 = Color3.fromRGB(120, 120, 150)
profileTip.Font = Enum.Font.Gotham
profileTip.TextSize = 10
profileTip.TextWrapped = true
profileTip.TextXAlignment = Enum.TextXAlignment.Left

-- TPWalk Speed
tpwalkInput = (createInputBox(configFrame, "TPWalk Speed (padrão: 80)", 2, "🏃"))
tpwalkInput.Text = tostring(tpwalkSpeed)
tpwalkInput.FocusLost:Connect(function()
    local val = tonumber(tpwalkInput.Text)
    if val and val > 0 then
        tpwalkSpeed = val
        createNotification("TPWalk", "Velocidade: " .. tpwalkSpeed, 2, Color3.fromRGB(80, 120, 200))
    else tpwalkInput.Text = tostring(tpwalkSpeed) end
end)

-- Jump Power
jumpPowerInput = (createInputBox(configFrame, "Jump Power (padrão: 110)", 3, "⬆️"))
jumpPowerInput.Text = tostring(jpower)
jumpPowerInput.FocusLost:Connect(function()
    local val = tonumber(jumpPowerInput.Text)
    if val and val > 0 then
        jpower = val
        if humanoid.UseJumpPower then humanoid.JumpPower = jpower else humanoid.JumpHeight = jpower end
        createNotification("Jump Power", "Força: " .. jpower, 2, Color3.fromRGB(80, 120, 200))
    else jumpPowerInput.Text = tostring(jpower) end
end)

-- InfJump
infJumpBtn = createToggleButton(configFrame, "🦘 InfJump", infJumpEnabled, 4)
infJumpBtn.MouseButton1Click:Connect(function()
    infJumpEnabled = not infJumpEnabled
    local newColor = infJumpEnabled and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(infJumpBtn, {BackgroundColor3 = newColor}, 0.3)
    infJumpBtn.Text = infJumpEnabled and "ON" or "OFF"
    createNotification(infJumpEnabled and "InfJump Ativado" or "InfJump Desativado", "", 2, newColor)
end)

-- AntiAFK
local antiAfkBtn, _ = createActionButton(configFrame, "AntiAFK", 5, "🛡️", Color3.fromRGB(100, 80, 180))
antiAfkBtn.MouseButton1Click:Connect(function()
    if not antiAfkEnabled then
        antiAfkEnabled = true
        createNotification("AntiAFK", "Script carregado!", 2, Color3.fromRGB(100, 80, 180))
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Universal-AntiAFK-89852"))()
    else
        createNotification("AntiAFK", "Já está ativo!", 2, Color3.fromRGB(180, 60, 60))
    end
end)

-- Auto Skills
local skillsBtn = createToggleButton(configFrame, "✨ Auto Skills", skillsEnabled, 6)
skillsBtn.MouseButton1Click:Connect(function()
    skillsEnabled = not skillsEnabled
    local newColor = skillsEnabled and Color3.fromRGB(60, 180, 100) or Color3.fromRGB(180, 60, 80)
    createTween(skillsBtn, {BackgroundColor3 = newColor}, 0.3)
    skillsBtn.Text = skillsEnabled and "ON" or "OFF"
    createNotification(skillsEnabled and "Skills Ativadas" or "Skills Desativadas", skillsEnabled and "Shield/Heal automáticos!" or "Skills desabilitadas", 2, newColor)
end)

-- ═══════════════════════════════════════════════════════════
-- ABA INFO
-- ═══════════════════════════════════════════════════════════

local function makeInfoCard(parent, order, borderColor, titleText, titleColor, bodyText, height)
    local card = Instance.new("Frame", parent)
    card.Size = UDim2.new(1, -10, 0, height)
    card.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
    card.BorderSizePixel = 0
    card.LayoutOrder = order
    Instance.new("UICorner", card).CornerRadius = UDim.new(0, 12)
    local stroke = Instance.new("UIStroke", card)
    stroke.Color = borderColor
    stroke.Thickness = 2
    local t = Instance.new("TextLabel", card)
    t.Size = UDim2.new(1, -20, 0, 35)
    t.Position = UDim2.new(0, 10, 0, 5)
    t.BackgroundTransparency = 1
    t.Text = titleText
    t.TextColor3 = titleColor
    t.Font = Enum.Font.GothamBold
    t.TextSize = 18
    t.TextXAlignment = Enum.TextXAlignment.Left
    local b = Instance.new("TextLabel", card)
    b.Size = UDim2.new(1, -30, 0, height - 50)
    b.Position = UDim2.new(0, 15, 0, 45)
    b.BackgroundTransparency = 1
    b.Text = bodyText
    b.TextColor3 = Color3.fromRGB(200, 200, 220)
    b.Font = Enum.Font.Gotham
    b.TextSize = 12
    b.TextWrapped = true
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.TextYAlignment = Enum.TextYAlignment.Top
    return card
end

makeInfoCard(infoFrame, 1, Color3.fromRGB(100, 180, 255), "📋 O que tem no Hub?", Color3.fromRGB(100, 180, 255),
    "⚔️ ABA FARM:\n• Plot: Configure e teleporte para seu plot\n• Modo de Busca: Flexível ou Exata\n• Multiple Farm: Ataca vários mobs em sequência\n• Distância: Ajuste a distância de ataque\n• 20 slots de mobs simultâneos\n\n⚙️ ABA CONFIG:\n• Profiles: Salve/carregue conjuntos de mobs\n• TPWalk Speed: Ajuste sua velocidade\n• Jump Power: Customize força do pulo\n• InfJump: Pule infinitamente\n• AntiAFK: Evite ser kickado\n• Auto Skills: Shield e Heal automáticos",
    310)

makeInfoCard(infoFrame, 2, Color3.fromRGB(255, 150, 60), "⚔️ Como Usar? - Multiple Farm", Color3.fromRGB(255, 150, 60),
    "O Multiple Farm ataca vários mobs em sequência.\n\n1. Configure seu plot (número) e clique 🚀\n2. Escolha Busca Flexível ou Exata\n3. Preencha os slots de mobs (1-20)\n4. Ajuste a Distância de ataque\n5. Ative o Multiple Farm\n\n🔄 O hub percorre todos os mobs preenchidos\nautomaticamente, em loop contínuo!",
    220)

makeInfoCard(infoFrame, 3, Color3.fromRGB(255, 200, 100), "⚙️ Como Usar? - Profiles", Color3.fromRGB(255, 200, 100),
    "Profiles salvam sua configuração de mobs.\n\n1. Configure os mobs e distância desejados\n2. Digite um nome no campo de profile\n3. Clique '💾 Salvar' para gravar\n4. Use '📂 Carregar' para restaurar\n5. '➕ Criar' cria um profile vazio\n6. '🗑️ Deletar' remove (exceto Default)\n\n💡 Use profiles diferentes para cada boss zone!",
    220)

makeInfoCard(infoFrame, 4, Color3.fromRGB(70, 70, 100), "👥 Créditos", Color3.fromRGB(150, 150, 255),
    "Desenvolvido por: João\nIAs: Claude, Cursor e Copilot\nObrigado por usar o MultipleChoices Hub! ❤️",
    100)

-- ═══════════════════════════════════════════════════════════
-- LÓGICA DE FARM
-- ═══════════════════════════════════════════════════════════

local function equipTool()
    local backpack = player:FindFirstChild("Backpack")
    if backpack then
        local tool = backpack:FindFirstChildWhichIsA("Tool")
        if tool then tool.Parent = character end
    end
end

local function findMob(mobName)
    if mobName == "" then return nil end
    local objFolder = workspace:FindFirstChild("Objects")
    if not objFolder then return nil end
    local searchName = string.lower(mobName)
    for _, mob in ipairs(objFolder:GetChildren()) do
        local mName = string.lower(mob.Name)
        if flexibleSearch then
            if string.find(mName, searchName, 1, true) then return mob end
        else
            if mName == searchName then return mob end
        end
    end
    return nil
end

local function attackMob(mobName)
    local mob = findMob(mobName)
    if mob then
        stats.currentMob = mob.Name
        local part = mob.PrimaryPart or mob:FindFirstChildWhichIsA("BasePart")
        if part then
            equipTool()
            local conn
            conn = RunService.RenderStepped:Connect(function()
                if not autoRaid or not mob or not mob.Parent then
                    if conn then conn:Disconnect() end
                    return
                end
                pcall(function()
                    humanoidRootPart.CFrame = part.CFrame * CFrame.new(0, 5, -mobDistance)
                    remote:FireServer("Attack", mob)
                end)
            end)
            repeat task.wait(0.2) until not mob or not mob.Parent or not autoRaid
            if conn then conn:Disconnect() end
            if not mob or not mob.Parent then
                stats.sessionKills = stats.sessionKills + 1
                stats.totalKills = stats.totalKills + 1
            end
        end
    else
        stats.currentMob = "Procurando..."
    end
end

-- Loop principal
task.spawn(function()
    while true do
        if autoRaid then
            updateStatus("Multiple Ativo", "Percorrendo mobs...", "⚔️", Color3.fromRGB(60, 180, 100))
            local hasAnyMob = false
            for _, mobName in ipairs(mobNames) do
                if mobName and mobName ~= "" then
                    hasAnyMob = true
                    if not autoRaid then break end
                    attackMob(mobName)
                    task.wait(zoneTime)
                end
            end
            if not hasAnyMob then
                updateStatus("Sem Mobs", "Configure os slots de mob!", "⚠️", Color3.fromRGB(255, 180, 60))
                task.wait(1)
            end
        else
            stats.currentMob = "Pausado"
            updateStatus("Inativo", "Aguardando ativação...", "💤", Color3.fromRGB(150, 150, 170))
            task.wait(1)
        end
        if skillsEnabled then
            remote:FireServer("Use Shield Power")
            remote:FireServer("Use Heal Power")
        end
    end
end)

-- ═══════════════════════════════════════════════════════════
-- MOVIMENTO E RESPAWN
-- ═══════════════════════════════════════════════════════════

local function JumpPowerChange()
    if humanoid.UseJumpPower then humanoid.JumpPower = jpower else humanoid.JumpHeight = jpower end
end
JumpPowerChange()
humanoid:GetPropertyChangedSignal("JumpPower"):Connect(JumpPowerChange)

local infJumpDebounce = false
UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and not infJumpDebounce and character then
        local h = character:FindFirstChildWhichIsA("Humanoid")
        if h then
            infJumpDebounce = true
            h:ChangeState(Enum.HumanoidStateType.Jumping)
            task.wait()
            infJumpDebounce = false
        end
    end
end)

local tpwalking = nil
local function setupTpwalk(char)
    if tpwalking then tpwalking:Disconnect() tpwalking = nil end
    local h = char:WaitForChild("Humanoid")
    tpwalking = RunService.Heartbeat:Connect(function(delta)
        if h.MoveDirection.Magnitude > 0 then
            char:TranslateBy(h.MoveDirection * tpwalkSpeed * delta)
        end
    end)
end
setupTpwalk(character)

player.CharacterAdded:Connect(function(newChar)
    character = newChar
    humanoidRootPart = character:WaitForChild("HumanoidRootPart")
    humanoid = character:WaitForChild("Humanoid")
    JumpPowerChange()
    humanoid:GetPropertyChangedSignal("JumpPower"):Connect(JumpPowerChange)
    setupTpwalk(character)
    fixCamera()
    task.wait(0.5)
    equipTool()
    createNotification("Respawn", "Personagem recarregado!", 2, Color3.fromRGB(100, 180, 255))
end)

-- ==========================================
-- CARREGAR CONFIG E ANIMAÇÃO DE ENTRADA
-- ==========================================
loadConfig()

mainFrame.Size = UDim2.new(0, 0, 0, 0)
shadowFrame.Size = UDim2.new(0, 0, 0, 0)
createTween(shadowFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.5, Enum.EasingStyle.Back)
createTween(mainFrame, {Size = UDim2.new(0, hubWidth, 0, hubHeight)}, 0.5, Enum.EasingStyle.Back)

createNotification("MultipleChoices Hub", "Carregado com sucesso! ✨", 3, Color3.fromRGB(60, 120, 220))
print("🎉 MultipleChoices Hub v2.1 - Carregado com sucesso!")
