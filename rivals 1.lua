-- KalyScript - Interface avec bordures rainbow
-- À placer dans StarterGui ou StarterPlayerScripts

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

-- Créer le ScreenGui principal
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "KalyScript"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

-- Effet de blur en arrière-plan
local blurEffect = Instance.new("Frame")
blurEffect.Name = "BlurBackground"
blurEffect.Size = UDim2.new(1, 0, 1, 0)
blurEffect.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
blurEffect.BackgroundTransparency = 1
blurEffect.BorderSizePixel = 0
blurEffect.Visible = false
blurEffect.ZIndex = 0
blurEffect.Parent = screenGui

-- Conteneur pour l'effet rainbow (frame extérieure)
local rainbowContainer = Instance.new("Frame")
rainbowContainer.Name = "RainbowContainer"
rainbowContainer.Size = UDim2.new(0, 0, 0, 0)
rainbowContainer.Position = UDim2.new(0.5, 0, 0.5, 0)
rainbowContainer.AnchorPoint = Vector2.new(0.5, 0.5)
rainbowContainer.BackgroundTransparency = 1
rainbowContainer.Visible = false
rainbowContainer.ZIndex = 0
rainbowContainer.Parent = screenGui

-- Bordure rainbow (UIStroke animée)
local rainbowStroke = Instance.new("UIStroke")
rainbowStroke.Thickness = 3
rainbowStroke.Color = Color3.fromRGB(255, 0, 0)
rainbowStroke.Transparency = 0
rainbowStroke.Parent = rainbowContainer

local rainbowCorner = Instance.new("UICorner")
rainbowCorner.CornerRadius = UDim.new(0, 12)
rainbowCorner.Parent = rainbowContainer

-- Frame principale (intérieure)
local mainFrame = Instance.new("Frame")
mainFrame.Name = "MainFrame"
mainFrame.Size = UDim2.new(1, -6, 1, -6)
mainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
mainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
mainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.ZIndex = 1
mainFrame.Parent = rainbowContainer

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

-- Barre de titre
local titleBar = Instance.new("Frame")
titleBar.Name = "TitleBar"
titleBar.Size = UDim2.new(1, 0, 0, 50)
titleBar.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
titleBar.BorderSizePixel = 0
titleBar.ZIndex = 2
titleBar.Parent = mainFrame

local titleCorner = Instance.new("UICorner")
titleCorner.CornerRadius = UDim.new(0, 10)
titleCorner.Parent = titleBar

-- Masquer le bas de la barre de titre
local titleMask = Instance.new("Frame")
titleMask.Size = UDim2.new(1, 0, 0, 10)
titleMask.Position = UDim2.new(0, 0, 1, -10)
titleMask.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
titleMask.BorderSizePixel = 0
titleMask.ZIndex = 2
titleMask.Parent = titleBar

-- Titre avec effet rainbow
local titleLabel = Instance.new("TextLabel")
titleLabel.Size = UDim2.new(1, -100, 1, 0)
titleLabel.Position = UDim2.new(0, 20, 0, 0)
titleLabel.BackgroundTransparency = 1
titleLabel.Text = "KalyScript"
titleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
titleLabel.TextSize = 24
titleLabel.Font = Enum.Font.GothamBold
titleLabel.TextXAlignment = Enum.TextXAlignment.Left
titleLabel.ZIndex = 3
titleLabel.Parent = titleBar

-- Ajouter UIStroke rainbow au titre
local titleStroke = Instance.new("UIStroke")
titleStroke.Thickness = 2
titleStroke.Color = Color3.fromRGB(255, 0, 0)
titleStroke.Parent = titleLabel

-- Bouton fermer
local closeButton = Instance.new("TextButton")
closeButton.Size = UDim2.new(0, 40, 0, 40)
closeButton.Position = UDim2.new(1, -45, 0, 5)
closeButton.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
closeButton.Text = "X"
closeButton.TextColor3 = Color3.fromRGB(255, 255, 255)
closeButton.TextSize = 20
closeButton.Font = Enum.Font.GothamBold
closeButton.ZIndex = 3
closeButton.Parent = titleBar

local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 8)
closeCorner.Parent = closeButton

local closeStroke = Instance.new("UIStroke")
closeStroke.Thickness = 2
closeStroke.Color = Color3.fromRGB(255, 50, 50)
closeStroke.Transparency = 0.3
closeStroke.Parent = closeButton

closeButton.MouseEnter:Connect(function()
    TweenService:Create(closeButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    }):Play()
    TweenService:Create(closeStroke, TweenInfo.new(0.2), {
        Transparency = 0
    }):Play()
end)

closeButton.MouseLeave:Connect(function()
    TweenService:Create(closeButton, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    }):Play()
    TweenService:Create(closeStroke, TweenInfo.new(0.2), {
        Transparency = 0.3
    }):Play()
end)

-- Menu latéral (sidebar)
local sidebar = Instance.new("Frame")
sidebar.Name = "Sidebar"
sidebar.Size = UDim2.new(0, 180, 1, -50)
sidebar.Position = UDim2.new(0, 0, 0, 50)
sidebar.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
sidebar.BorderSizePixel = 0
sidebar.ZIndex = 2
sidebar.Parent = mainFrame

-- Ligne de séparation avec effet rainbow
local separator = Instance.new("Frame")
separator.Size = UDim2.new(0, 2, 1, 0)
separator.Position = UDim2.new(1, -2, 0, 0)
separator.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
separator.BorderSizePixel = 0
separator.ZIndex = 3
separator.Parent = sidebar

-- Conteneur principal (content area)
local contentFrame = Instance.new("Frame")
contentFrame.Name = "ContentFrame"
contentFrame.Size = UDim2.new(1, -180, 1, -50)
contentFrame.Position = UDim2.new(0, 180, 0, 50)
contentFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
contentFrame.BorderSizePixel = 0
contentFrame.ZIndex = 2
contentFrame.Parent = mainFrame

-- Variables
local hitboxesEnabled = false
local hitboxColor = Color3.fromRGB(255, 0, 0)
local usernamesEnabled = false
local boxESPEnabled = false
local fovSliderEnabled = false
local currentFOV = 70
local defaultFOV = 70
local activeHitboxes = {}
local activeUsernames = {}
local activeBoxESP = {}
local isMenuOpen = false
local rainbowHue = 0
local camera = workspace.CurrentCamera
local sliderRainbowElements = {}
local aimbotCircleRainbowElements = {}

-- Fonction pour créer les hitbox (ESP sur tout le corps)
local function createHitbox(character)
    if not character then return end

    local plr = Players:GetPlayerFromCharacter(character)
    if not plr or plr == player then return end -- Ne pas créer pour soi-même

    local humanoid = character:FindFirstChild("Humanoid")
    if not humanoid then return end

    -- Nettoyer les anciennes hitbox pour ce personnage
    if activeHitboxes[character] then
        for _, partData in pairs(activeHitboxes[character]) do
            if partData.highlight and partData.highlight.Parent then
                partData.highlight:Destroy()
            end
        end
    end

    activeHitboxes[character] = {}

    -- Créer un Highlight pour tout le personnage
    local highlight = Instance.new("Highlight")
    highlight.Name = "HitboxHighlight"
    highlight.Adornee = character
    highlight.FillColor = hitboxColor
    highlight.OutlineColor = hitboxColor
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = character

    activeHitboxes[character]["main"] = {highlight = highlight}

    -- Nettoyer quand le personnage meurt ou est supprimé
    humanoid.Died:Connect(function()
        if highlight and highlight.Parent then
            highlight:Destroy()
        end
        activeHitboxes[character] = nil
    end)

    character.AncestryChanged:Connect(function(_, parent)
        if not parent then
            if highlight and highlight.Parent then
                highlight:Destroy()
            end
            activeHitboxes[character] = nil
        end
    end)

    return highlight
end

-- Variable pour contrôler le rainbow UI (définie ici pour la boucle)
local rainbowUIEnabled = true

-- Animation Rainbow continue
spawn(function()
    while true do
        rainbowHue = rainbowHue + 0.5
        if rainbowHue >= 360 then
            rainbowHue = 0
        end

        local color = Color3.fromHSV(rainbowHue / 360, 1, 1)

        -- Animer les bordures seulement si Rainbow UI est activé
        if rainbowUIEnabled then
            if rainbowContainer.Visible then
                rainbowStroke.Color = color
                titleStroke.Color = color
                separator.BackgroundColor3 = color
            end
        end

        -- Animer les éléments du slider FOV rainbow
        if rainbowUIEnabled then
            for _, element in pairs(sliderRainbowElements) do
                if element and element.Parent then
                    if element:IsA("UIStroke") then
                        element.Color = color
                    elseif element:IsA("Frame") then
                        element.BackgroundColor3 = color
                    end
                end
            end

            -- Animer les éléments du cercle aimbot rainbow
            for _, element in pairs(aimbotCircleRainbowElements) do
                if element and element.Parent then
                    if element:IsA("UIStroke") then
                        element.Color = color
                    elseif element:IsA("Frame") then
                        element.BackgroundColor3 = color
                    end
                end
            end
        end

        task.wait(0.03)
    end
end)

-- Fonction pour créer un bouton de catégorie
local function createCategoryButton(name, position, icon)
    local button = Instance.new("TextButton")
    button.Name = name .. "Button"
    button.Size = UDim2.new(1, -20, 0, 50)
    button.Position = UDim2.new(0, 10, 0, 10 + (position * 60))
    button.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
    button.Text = ""
    button.ZIndex = 3
    button.AutoButtonColor = false
    button.Parent = sidebar

    local btnCorner = Instance.new("UICorner")
    btnCorner.CornerRadius = UDim.new(0, 8)
    btnCorner.Parent = button

    local btnStroke = Instance.new("UIStroke")
    btnStroke.Color = Color3.fromRGB(50, 50, 60)
    btnStroke.Thickness = 1
    btnStroke.Transparency = 0.5
    btnStroke.Parent = button

    local iconLabel = Instance.new("TextLabel")
    iconLabel.Size = UDim2.new(0, 35, 1, 0)
    iconLabel.Position = UDim2.new(0, 15, 0, 0)
    iconLabel.BackgroundTransparency = 1
    iconLabel.Text = icon or "?"
    iconLabel.TextSize = 24
    iconLabel.ZIndex = 4
    iconLabel.Parent = button

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -55, 1, 0)
    textLabel.Position = UDim2.new(0, 50, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = name
    textLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
    textLabel.TextSize = 16
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextXAlignment = Enum.TextXAlignment.Left
    textLabel.ZIndex = 4
    textLabel.Parent = button

    button.MouseEnter:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(35, 35, 45)
        }):Play()
        TweenService:Create(btnStroke, TweenInfo.new(0.2), {
            Thickness = 2,
            Transparency = 0
        }):Play()
        TweenService:Create(textLabel, TweenInfo.new(0.2), {
            TextColor3 = Color3.fromRGB(255, 255, 255)
        }):Play()
    end)

    button.MouseLeave:Connect(function()
        TweenService:Create(button, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(25, 25, 30)
        }):Play()
        TweenService:Create(btnStroke, TweenInfo.new(0.2), {
            Thickness = 1,
            Transparency = 0.5
        }):Play()
        TweenService:Create(textLabel, TweenInfo.new(0.2), {
            TextColor3 = Color3.fromRGB(200, 200, 220)
        }):Play()
    end)

    return button
end

-- Fonction pour créer une checkbox
local function createCheckbox(parent, text, yPos, callback)
    local checkFrame = Instance.new("Frame")
    checkFrame.Size = UDim2.new(1, -30, 0, 45)
    checkFrame.Position = UDim2.new(0, 15, 0, yPos)
    checkFrame.BackgroundTransparency = 1
    checkFrame.ZIndex = 3
    checkFrame.Parent = parent

    local checkbox = Instance.new("TextButton")
    checkbox.Size = UDim2.new(0, 30, 0, 30)
    checkbox.Position = UDim2.new(0, 0, 0, 7)
    checkbox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    checkbox.Text = ""
    checkbox.ZIndex = 4
    checkbox.AutoButtonColor = false
    checkbox.Parent = checkFrame

    local checkCorner = Instance.new("UICorner")
    checkCorner.CornerRadius = UDim.new(0, 6)
    checkCorner.Parent = checkbox

    local checkStroke = Instance.new("UIStroke")
    checkStroke.Color = Color3.fromRGB(60, 60, 70)
    checkStroke.Thickness = 2
    checkStroke.Parent = checkbox

    local checkmark = Instance.new("TextLabel")
    checkmark.Size = UDim2.new(1, 0, 1, 0)
    checkmark.BackgroundTransparency = 1
    checkmark.Text = "V"
    checkmark.TextColor3 = Color3.fromRGB(100, 255, 100)
    checkmark.TextSize = 22
    checkmark.Font = Enum.Font.GothamBold
    checkmark.TextTransparency = 1
    checkmark.ZIndex = 5
    checkmark.Parent = checkbox

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -45, 1, 0)
    label.Position = UDim2.new(0, 45, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = text
    label.TextColor3 = Color3.fromRGB(220, 220, 240)
    label.TextSize = 15
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 4
    label.Parent = checkFrame

    local isChecked = false

    checkbox.MouseEnter:Connect(function()
        TweenService:Create(checkbox, TweenInfo.new(0.15), {
            Size = UDim2.new(0, 32, 0, 32)
        }):Play()
    end)

    checkbox.MouseLeave:Connect(function()
        TweenService:Create(checkbox, TweenInfo.new(0.15), {
            Size = UDim2.new(0, 30, 0, 30)
        }):Play()
    end)

    checkbox.MouseButton1Click:Connect(function()
        isChecked = not isChecked

        if isChecked then
            TweenService:Create(checkbox, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                BackgroundColor3 = Color3.fromRGB(60, 120, 60)
            }):Play()
            TweenService:Create(checkStroke, TweenInfo.new(0.2), {
                Color = Color3.fromRGB(100, 255, 100)
            }):Play()
            TweenService:Create(checkmark, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
                TextTransparency = 0
            }):Play()
        else
            TweenService:Create(checkbox, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            }):Play()
            TweenService:Create(checkStroke, TweenInfo.new(0.2), {
                Color = Color3.fromRGB(60, 60, 70)
            }):Play()
            TweenService:Create(checkmark, TweenInfo.new(0.15), {
                TextTransparency = 1
            }):Play()
        end

        if callback then callback(isChecked) end
    end)

    return checkFrame
end

-- Fonction pour créer un sélecteur de couleur
local function createColorPicker(parent, yPos, callback)
    local colorFrame = Instance.new("Frame")
    colorFrame.Size = UDim2.new(1, -30, 0, 100)
    colorFrame.Position = UDim2.new(0, 15, 0, yPos)
    colorFrame.BackgroundTransparency = 1
    colorFrame.ZIndex = 3
    colorFrame.Parent = parent

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 30)
    label.BackgroundTransparency = 1
    label.Text = "Hitbox Color"
    label.TextColor3 = Color3.fromRGB(220, 220, 240)
    label.TextSize = 16
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.ZIndex = 4
    label.Parent = colorFrame

    local colors = {
        {Color3.fromRGB(255, 70, 70), "Rouge"},
        {Color3.fromRGB(70, 255, 70), "Vert"},
        {Color3.fromRGB(70, 150, 255), "Bleu"},
        {Color3.fromRGB(255, 220, 70), "Jaune"},
        {Color3.fromRGB(255, 70, 255), "Magenta"},
        {Color3.fromRGB(255, 255, 255), "Blanc"}
    }

    for i, colorData in ipairs(colors) do
        local colorBtn = Instance.new("TextButton")
        colorBtn.Size = UDim2.new(0, 48, 0, 48)
        colorBtn.Position = UDim2.new(0, (i-1) * 56, 0, 40)
        colorBtn.BackgroundColor3 = colorData[1]
        colorBtn.Text = ""
        colorBtn.ZIndex = 4
        colorBtn.AutoButtonColor = false
        colorBtn.Parent = colorFrame

        local colorCorner = Instance.new("UICorner")
        colorCorner.CornerRadius = UDim.new(0, 8)
        colorCorner.Parent = colorBtn

        local stroke = Instance.new("UIStroke")
        stroke.Color = Color3.fromRGB(255, 255, 255)
        stroke.Thickness = 2
        stroke.Transparency = 0.7
        stroke.Parent = colorBtn

        local selectedIcon = Instance.new("TextLabel")
        selectedIcon.Size = UDim2.new(1, 0, 1, 0)
        selectedIcon.BackgroundTransparency = 1
        selectedIcon.Text = "V"
        selectedIcon.TextColor3 = Color3.fromRGB(255, 255, 255)
        selectedIcon.TextSize = 28
        selectedIcon.Font = Enum.Font.GothamBold
        selectedIcon.TextStrokeTransparency = 0
        selectedIcon.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        selectedIcon.Visible = false
        selectedIcon.ZIndex = 5
        selectedIcon.Parent = colorBtn

        colorBtn.MouseEnter:Connect(function()
            TweenService:Create(colorBtn, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
                Size = UDim2.new(0, 52, 0, 52)
            }):Play()
            TweenService:Create(stroke, TweenInfo.new(0.2), {
                Thickness = 3,
                Transparency = 0
            }):Play()
        end)

        colorBtn.MouseLeave:Connect(function()
            TweenService:Create(colorBtn, TweenInfo.new(0.2), {
                Size = UDim2.new(0, 48, 0, 48)
            }):Play()
            TweenService:Create(stroke, TweenInfo.new(0.2), {
                Thickness = 2,
                Transparency = 0.7
            }):Play()
        end)

        colorBtn.MouseButton1Click:Connect(function()
            hitboxColor = colorData[1]

            for _, child in ipairs(colorFrame:GetChildren()) do
                if child:IsA("TextButton") then
                    local icon = child:FindFirstChild("TextLabel")
                    if icon then icon.Visible = false end
                end
            end

            selectedIcon.Visible = true
            selectedIcon.TextTransparency = 1
            TweenService:Create(selectedIcon, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
                TextTransparency = 0
            }):Play()

            if callback then callback(colorData[1]) end

            -- Mettre à jour toutes les hitbox existantes avec la nouvelle couleur
            for _, hitboxParts in pairs(activeHitboxes) do
                if hitboxParts then
                    for _, partData in pairs(hitboxParts) do
                        if partData.highlight and partData.highlight.Parent then
                            TweenService:Create(partData.highlight, TweenInfo.new(0.3), {
                                FillColor = hitboxColor,
                                OutlineColor = hitboxColor
                            }):Play()
                        end
                    end
                end
            end
        end)
    end

    return colorFrame
end

-- Fonction pour créer le Box ESP avec barre de vie
local function createBoxESP(character)
    if not character or not character:FindFirstChild("HumanoidRootPart") or not character:FindFirstChild("Humanoid") then return end

    local hrp = character.HumanoidRootPart
    local humanoid = character.Humanoid

    -- Supprimer l'ancien ESP si il existe
    local oldESP = hrp:FindFirstChild("BoxESP")
    if oldESP then oldESP:Destroy() end

    -- Créer le BillboardGui pour l'ESP
    local espGui = Instance.new("BillboardGui")
    espGui.Name = "BoxESP"
    espGui.Adornee = hrp
    espGui.Size = UDim2.new(4, 0, 5, 0)
    espGui.AlwaysOnTop = true
    espGui.Parent = hrp

    -- Frame principale (le rectangle)
    local boxFrame = Instance.new("Frame")
    boxFrame.Size = UDim2.new(1, 0, 1, 0)
    boxFrame.BackgroundTransparency = 1
    boxFrame.BorderSizePixel = 0
    boxFrame.Parent = espGui

    -- Bordures du rectangle (4 côtés)
    local function createBorder(size, position, anchorPoint)
        local border = Instance.new("Frame")
        border.Size = size
        border.Position = position
        border.AnchorPoint = anchorPoint or Vector2.new(0, 0)
        border.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        border.BorderSizePixel = 0
        border.ZIndex = 10
        border.Parent = boxFrame
        return border
    end

    -- Top
    local topBorder = createBorder(UDim2.new(1, 0, 0, 2), UDim2.new(0, 0, 0, 0))
    -- Bottom
    local bottomBorder = createBorder(UDim2.new(1, 0, 0, 2), UDim2.new(0, 0, 1, 0), Vector2.new(0, 1))
    -- Left
    local leftBorder = createBorder(UDim2.new(0, 2, 1, 0), UDim2.new(0, 0, 0, 0))
    -- Right
    local rightBorder = createBorder(UDim2.new(0, 2, 1, 0), UDim2.new(1, 0, 0, 0), Vector2.new(1, 0))

    local borders = {topBorder, bottomBorder, leftBorder, rightBorder}

    -- Conteneur de la barre de vie (à gauche du rectangle)
    local healthBarContainer = Instance.new("Frame")
    healthBarContainer.Size = UDim2.new(0, 4, 1, 0)
    healthBarContainer.Position = UDim2.new(0, -8, 0, 0)
    healthBarContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    healthBarContainer.BorderSizePixel = 0
    healthBarContainer.ZIndex = 9
    healthBarContainer.Parent = boxFrame

    local healthBarContainerCorner = Instance.new("UICorner")
    healthBarContainerCorner.CornerRadius = UDim.new(0, 2)
    healthBarContainerCorner.Parent = healthBarContainer

    -- Barre de vie (verte/jaune/rouge selon la santé)
    local healthBar = Instance.new("Frame")
    healthBar.Size = UDim2.new(1, 0, 1, 0)
    healthBar.Position = UDim2.new(0, 0, 1, 0)
    healthBar.AnchorPoint = Vector2.new(0, 1)
    healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
    healthBar.BorderSizePixel = 0
    healthBar.ZIndex = 10
    healthBar.Parent = healthBarContainer

    local healthBarCorner = Instance.new("UICorner")
    healthBarCorner.CornerRadius = UDim.new(0, 2)
    healthBarCorner.Parent = healthBar

    -- Fonction pour vérifier si le joueur est visible (pas derrière un mur)
    local function isVisible(targetChar)
        if not targetChar or not targetChar:FindFirstChild("HumanoidRootPart") then return false end

        local myChar = player.Character
        if not myChar or not myChar:FindFirstChild("HumanoidRootPart") then return true end

        local myPos = myChar.HumanoidRootPart.Position
        local targetPos = targetChar.HumanoidRootPart.Position

        local raycastParams = RaycastParams.new()
        raycastParams.FilterDescendantsInstances = {myChar, targetChar}
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude

        local result = workspace:Raycast(myPos, (targetPos - myPos), raycastParams)

        return result == nil
    end

    -- Mise à jour continue de l'ESP
    spawn(function()
        while espGui and espGui.Parent and humanoid and humanoid.Health > 0 do
            -- Mettre à jour la couleur selon la visibilité
            local visible = isVisible(character)
            local color = visible and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 0, 0)

            for _, border in ipairs(borders) do
                if border then
                    border.BackgroundColor3 = color
                end
            end

            -- Mettre à jour la barre de vie
            local healthPercent = humanoid.Health / humanoid.MaxHealth
            healthBar.Size = UDim2.new(1, 0, healthPercent, 0)

            -- Couleur de la barre de vie selon le pourcentage
            if healthPercent > 0.6 then
                healthBar.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
            elseif healthPercent > 0.3 then
                healthBar.BackgroundColor3 = Color3.fromRGB(255, 255, 0)
            else
                healthBar.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
            end

            task.wait(0.1)
        end

        if espGui then
            espGui:Destroy()
        end
    end)

    table.insert(activeBoxESP, espGui)
    return espGui
end

-- Fonction pour créer le username
local function createUsername(character)
    if not character or not character:FindFirstChild("Head") then return end

    local head = character.Head
    local oldLabel = head:FindFirstChild("UsernameDisplay")
    if oldLabel then oldLabel:Destroy() end

    local plr = Players:GetPlayerFromCharacter(character)
    if not plr then return end

    local billboard = Instance.new("BillboardGui")
    billboard.Name = "UsernameDisplay"
    billboard.Adornee = head
    billboard.Size = UDim2.new(0, 200, 0, 50)
    billboard.StudsOffset = Vector3.new(0, 2.5, 0)
    billboard.AlwaysOnTop = true
    billboard.Parent = head

    local background = Instance.new("Frame")
    background.Size = UDim2.new(0, 0, 0, 35)
    background.Position = UDim2.new(0.5, 0, 0.5, 0)
    background.AnchorPoint = Vector2.new(0.5, 0.5)
    background.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
    background.BackgroundTransparency = 0.2
    background.BorderSizePixel = 0
    background.Parent = billboard

    local bgCorner = Instance.new("UICorner")
    bgCorner.CornerRadius = UDim.new(0, 8)
    bgCorner.Parent = background

    local bgStroke = Instance.new("UIStroke")
    bgStroke.Color = Color3.fromRGB(100, 100, 150)
    bgStroke.Thickness = 2
    bgStroke.Parent = background

    local textLabel = Instance.new("TextLabel")
    textLabel.Size = UDim2.new(1, -12, 1, 0)
    textLabel.Position = UDim2.new(0, 6, 0, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = plr.Name
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    textLabel.TextSize = 18
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextStrokeTransparency = 0.5
    textLabel.TextTransparency = 1
    textLabel.Parent = background

    local targetSize = UDim2.new(0, textLabel.TextBounds.X + 20, 0, 35)
    TweenService:Create(background, TweenInfo.new(0.3, Enum.EasingStyle.Back), {
        Size = targetSize
    }):Play()
    TweenService:Create(textLabel, TweenInfo.new(0.3), {
        TextTransparency = 0
    }):Play()

    table.insert(activeUsernames, billboard)
    return billboard
end

-- Fonctions de mise à jour
local function updateAllHitboxes()
    -- Nettoyer les anciennes hitbox
    for _, hitboxParts in pairs(activeHitboxes) do
        if hitboxParts then
            for _, partData in pairs(hitboxParts) do
                if partData.highlight and partData.highlight.Parent then
                    partData.highlight:Destroy()
                end
            end
        end
    end
    activeHitboxes = {}

    if hitboxesEnabled then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= player and plr.Character then
                createHitbox(plr.Character)
            end
        end
    end
end

local function updateAllUsernames()
    for _, username in pairs(activeUsernames) do
        if username and username.Parent then username:Destroy() end
    end
    activeUsernames = {}

    if usernamesEnabled then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= player and plr.Character then
                createUsername(plr.Character)
            end
        end
    end
end

local function updateAllBoxESP()
    for _, esp in pairs(activeBoxESP) do
        if esp and esp.Parent then esp:Destroy() end
    end
    activeBoxESP = {}

    if boxESPEnabled then
        for _, plr in pairs(Players:GetPlayers()) do
            if plr ~= player and plr.Character then
                createBoxESP(plr.Character)
            end
        end
    end
end

-- Fonction pour appliquer le FOV
local function applyFOV(value)
    if camera then
        TweenService:Create(camera, TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
            FieldOfView = value
        }):Play()
    end
end

-- Créer le contenu Visuals
local visualsContent = Instance.new("ScrollingFrame")
visualsContent.Name = "VisualsContent"
visualsContent.Size = UDim2.new(1, -30, 1, -30)
visualsContent.Position = UDim2.new(0, 15, 0, 15)
visualsContent.BackgroundTransparency = 1
visualsContent.BorderSizePixel = 0
visualsContent.ScrollBarThickness = 8
visualsContent.CanvasSize = UDim2.new(0, 0, 0, 450)
visualsContent.Visible = false
visualsContent.ZIndex = 3
visualsContent.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
visualsContent.Parent = contentFrame

local yOffset = 10

local sectionTitle = Instance.new("TextLabel")
sectionTitle.Size = UDim2.new(1, -30, 0, 40)
sectionTitle.Position = UDim2.new(0, 15, 0, yOffset)
sectionTitle.BackgroundTransparency = 1
sectionTitle.Text = "Visual Settings"
sectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
sectionTitle.TextSize = 20
sectionTitle.Font = Enum.Font.GothamBold
sectionTitle.TextXAlignment = Enum.TextXAlignment.Left
sectionTitle.ZIndex = 4
sectionTitle.Parent = visualsContent

local titleUnderline = Instance.new("Frame")
titleUnderline.Size = UDim2.new(0, 100, 0, 2)
titleUnderline.Position = UDim2.new(0, 15, 0, yOffset + 38)
titleUnderline.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
titleUnderline.BorderSizePixel = 0
titleUnderline.ZIndex = 4
titleUnderline.Parent = visualsContent

yOffset = yOffset + 55

-- Checkbox Box ESP (3SP)
local boxESPCheck = createCheckbox(visualsContent, "Box ESP (3SP)", yOffset, function(checked)
    boxESPEnabled = checked
    updateAllBoxESP()
end)

yOffset = yOffset + 55

-- Checkbox ESP Enabled (Hitbox classique)
local espEnabledCheck = createCheckbox(visualsContent, "ESP Enabled", yOffset, function(checked)
    hitboxesEnabled = checked
    updateAllHitboxes()

    -- Afficher/cacher le sélecteur de couleur
    local colorPicker = visualsContent:FindFirstChild("ColorPickerFrame")
    if colorPicker then
        colorPicker.Visible = checked
    end
end)

yOffset = yOffset + 55

-- Color Picker (caché par défaut)
local colorPickerFrame = createColorPicker(visualsContent, yOffset, function(color)
    hitboxColor = color
    updateAllHitboxes()
end)
colorPickerFrame.Name = "ColorPickerFrame"
colorPickerFrame.Visible = false

yOffset = yOffset + 110

-- Checkbox Show Username
local usernameCheck = createCheckbox(visualsContent, "Show Username", yOffset, function(checked)
    usernamesEnabled = checked
    updateAllUsernames()
end)

-- Mettre à jour la taille du canvas
visualsContent.CanvasSize = UDim2.new(0, 0, 0, yOffset + 50)

-- ==================== SECTION FOV ====================

-- Créer le contenu FOV
local fovContent = Instance.new("ScrollingFrame")
fovContent.Name = "FOVContent"
fovContent.Size = UDim2.new(1, -30, 1, -30)
fovContent.Position = UDim2.new(0, 15, 0, 15)
fovContent.BackgroundTransparency = 1
fovContent.BorderSizePixel = 0
fovContent.ScrollBarThickness = 8
fovContent.CanvasSize = UDim2.new(0, 0, 0, 300)
fovContent.Visible = false
fovContent.ZIndex = 3
fovContent.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
fovContent.Parent = contentFrame

local fovYOffset = 10

-- Titre FOV
local fovSectionTitle = Instance.new("TextLabel")
fovSectionTitle.Size = UDim2.new(1, -30, 0, 40)
fovSectionTitle.Position = UDim2.new(0, 15, 0, fovYOffset)
fovSectionTitle.BackgroundTransparency = 1
fovSectionTitle.Text = "FOV Settings"
fovSectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
fovSectionTitle.TextSize = 20
fovSectionTitle.Font = Enum.Font.GothamBold
fovSectionTitle.TextXAlignment = Enum.TextXAlignment.Left
fovSectionTitle.ZIndex = 4
fovSectionTitle.Parent = fovContent

local fovTitleUnderline = Instance.new("Frame")
fovTitleUnderline.Size = UDim2.new(0, 100, 0, 2)
fovTitleUnderline.Position = UDim2.new(0, 15, 0, fovYOffset + 38)
fovTitleUnderline.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
fovTitleUnderline.BorderSizePixel = 0
fovTitleUnderline.ZIndex = 4
fovTitleUnderline.Parent = fovContent

fovYOffset = fovYOffset + 55

-- Container pour le slider FOV (initialement caché)
local fovSliderContainer = Instance.new("Frame")
fovSliderContainer.Name = "FOVSliderContainer"
fovSliderContainer.Size = UDim2.new(1, -30, 0, 120)
fovSliderContainer.Position = UDim2.new(0, 15, 0, fovYOffset + 55)
fovSliderContainer.BackgroundTransparency = 1
fovSliderContainer.ZIndex = 3
fovSliderContainer.Visible = false
fovSliderContainer.Parent = fovContent

-- Label du slider
local fovSliderLabel = Instance.new("TextLabel")
fovSliderLabel.Size = UDim2.new(1, 0, 0, 30)
fovSliderLabel.Position = UDim2.new(0, 0, 0, 0)
fovSliderLabel.BackgroundTransparency = 1
fovSliderLabel.Text = "FOV Value"
fovSliderLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
fovSliderLabel.TextSize = 16
fovSliderLabel.Font = Enum.Font.GothamBold
fovSliderLabel.TextXAlignment = Enum.TextXAlignment.Left
fovSliderLabel.ZIndex = 4
fovSliderLabel.Parent = fovSliderContainer

-- Affichage de la valeur FOV
local fovValueLabel = Instance.new("TextLabel")
fovValueLabel.Size = UDim2.new(0, 60, 0, 30)
fovValueLabel.Position = UDim2.new(1, -60, 0, 0)
fovValueLabel.BackgroundTransparency = 1
fovValueLabel.Text = tostring(currentFOV)
fovValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fovValueLabel.TextSize = 18
fovValueLabel.Font = Enum.Font.GothamBold
fovValueLabel.TextXAlignment = Enum.TextXAlignment.Right
fovValueLabel.ZIndex = 4
fovValueLabel.Parent = fovSliderContainer

-- Barre de fond du slider
local sliderBackground = Instance.new("Frame")
sliderBackground.Size = UDim2.new(1, 0, 0, 16)
sliderBackground.Position = UDim2.new(0, 0, 0, 45)
sliderBackground.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
sliderBackground.BorderSizePixel = 0
sliderBackground.ZIndex = 4
sliderBackground.Parent = fovSliderContainer

local sliderBgCorner = Instance.new("UICorner")
sliderBgCorner.CornerRadius = UDim.new(0, 8)
sliderBgCorner.Parent = sliderBackground

local sliderBgStroke = Instance.new("UIStroke")
sliderBgStroke.Color = Color3.fromRGB(255, 0, 0)
sliderBgStroke.Thickness = 2
sliderBgStroke.Parent = sliderBackground
table.insert(sliderRainbowElements, sliderBgStroke)

-- Barre de remplissage du slider (rainbow)
local sliderFill = Instance.new("Frame")
sliderFill.Size = UDim2.new((currentFOV - 10) / 290, 0, 1, 0)
sliderFill.Position = UDim2.new(0, 0, 0, 0)
sliderFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
sliderFill.BorderSizePixel = 0
sliderFill.ZIndex = 5
sliderFill.Parent = sliderBackground
table.insert(sliderRainbowElements, sliderFill)

local sliderFillCorner = Instance.new("UICorner")
sliderFillCorner.CornerRadius = UDim.new(0, 8)
sliderFillCorner.Parent = sliderFill

-- Bouton du slider (thumb)
local sliderThumb = Instance.new("Frame")
sliderThumb.Size = UDim2.new(0, 24, 0, 24)
sliderThumb.Position = UDim2.new((currentFOV - 10) / 290, -12, 0.5, 0)
sliderThumb.AnchorPoint = Vector2.new(0, 0.5)
sliderThumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderThumb.BorderSizePixel = 0
sliderThumb.ZIndex = 6
sliderThumb.Parent = sliderBackground

local thumbCorner = Instance.new("UICorner")
thumbCorner.CornerRadius = UDim.new(1, 0)
thumbCorner.Parent = sliderThumb

local thumbStroke = Instance.new("UIStroke")
thumbStroke.Color = Color3.fromRGB(255, 0, 0)
thumbStroke.Thickness = 3
thumbStroke.Parent = sliderThumb
table.insert(sliderRainbowElements, thumbStroke)

-- Effet de glow sur le thumb
local thumbGlow = Instance.new("Frame")
thumbGlow.Size = UDim2.new(0, 32, 0, 32)
thumbGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
thumbGlow.AnchorPoint = Vector2.new(0.5, 0.5)
thumbGlow.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
thumbGlow.BackgroundTransparency = 0.7
thumbGlow.BorderSizePixel = 0
thumbGlow.ZIndex = 5
thumbGlow.Parent = sliderThumb
table.insert(sliderRainbowElements, thumbGlow)

local thumbGlowCorner = Instance.new("UICorner")
thumbGlowCorner.CornerRadius = UDim.new(1, 0)
thumbGlowCorner.Parent = thumbGlow

-- Labels min/max
local minLabel = Instance.new("TextLabel")
minLabel.Size = UDim2.new(0, 40, 0, 20)
minLabel.Position = UDim2.new(0, 0, 0, 70)
minLabel.BackgroundTransparency = 1
minLabel.Text = "10"
minLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
minLabel.TextSize = 14
minLabel.Font = Enum.Font.Gotham
minLabel.TextXAlignment = Enum.TextXAlignment.Left
minLabel.ZIndex = 4
minLabel.Parent = fovSliderContainer

local maxLabel = Instance.new("TextLabel")
maxLabel.Size = UDim2.new(0, 40, 0, 20)
maxLabel.Position = UDim2.new(1, -40, 0, 70)
maxLabel.BackgroundTransparency = 1
maxLabel.Text = "300"
maxLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
maxLabel.TextSize = 14
maxLabel.Font = Enum.Font.Gotham
maxLabel.TextXAlignment = Enum.TextXAlignment.Right
maxLabel.ZIndex = 4
maxLabel.Parent = fovSliderContainer

-- Logique du slider
local isDraggingSlider = false

local function updateSlider(inputX)
    local sliderAbsPos = sliderBackground.AbsolutePosition.X
    local sliderAbsSize = sliderBackground.AbsoluteSize.X

    local relativeX = math.clamp((inputX - sliderAbsPos) / sliderAbsSize, 0, 1)
    local newFOV = math.floor(10 + (relativeX * 290))

    currentFOV = newFOV
    fovValueLabel.Text = tostring(currentFOV)

    -- Animation du slider
    TweenService:Create(sliderFill, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Size = UDim2.new(relativeX, 0, 1, 0)
    }):Play()

    TweenService:Create(sliderThumb, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Position = UDim2.new(relativeX, -12, 0.5, 0)
    }):Play()

    -- Appliquer le FOV si activé
    if fovSliderEnabled then
        applyFOV(currentFOV)
    end
end

sliderBackground.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingSlider = true
        updateSlider(input.Position.X)

        -- Animation du thumb quand on clique
        TweenService:Create(sliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 28, 0, 28)
        }):Play()
        TweenService:Create(thumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 40, 0, 40),
            BackgroundTransparency = 0.5
        }):Play()
    end
end)

sliderBackground.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingSlider = false

        -- Animation de retour du thumb
        TweenService:Create(sliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 24, 0, 24)
        }):Play()
        TweenService:Create(thumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 32, 0, 32),
            BackgroundTransparency = 0.7
        }):Play()
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if isDraggingSlider and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateSlider(input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if isDraggingSlider then
            isDraggingSlider = false

            -- Animation de retour du thumb
            TweenService:Create(sliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Size = UDim2.new(0, 24, 0, 24)
            }):Play()
            TweenService:Create(thumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Size = UDim2.new(0, 32, 0, 32),
                BackgroundTransparency = 0.7
            }):Play()
        end
    end
end)

-- Hover effect sur le thumb
sliderThumb.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        TweenService:Create(sliderThumb, TweenInfo.new(0.15, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 26, 0, 26)
        }):Play()
    end
end)

sliderThumb.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement and not isDraggingSlider then
        TweenService:Create(sliderThumb, TweenInfo.new(0.15, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 24, 0, 24)
        }):Play()
    end
end)

-- Checkbox FOV Slider avec animation
local fovCheckFrame = Instance.new("Frame")
fovCheckFrame.Size = UDim2.new(1, -30, 0, 45)
fovCheckFrame.Position = UDim2.new(0, 15, 0, fovYOffset)
fovCheckFrame.BackgroundTransparency = 1
fovCheckFrame.ZIndex = 3
fovCheckFrame.Parent = fovContent

local fovCheckbox = Instance.new("TextButton")
fovCheckbox.Size = UDim2.new(0, 30, 0, 30)
fovCheckbox.Position = UDim2.new(0, 0, 0, 7)
fovCheckbox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
fovCheckbox.Text = ""
fovCheckbox.ZIndex = 4
fovCheckbox.AutoButtonColor = false
fovCheckbox.Parent = fovCheckFrame

local fovCheckCorner = Instance.new("UICorner")
fovCheckCorner.CornerRadius = UDim.new(0, 6)
fovCheckCorner.Parent = fovCheckbox

local fovCheckStroke = Instance.new("UIStroke")
fovCheckStroke.Color = Color3.fromRGB(60, 60, 70)
fovCheckStroke.Thickness = 2
fovCheckStroke.Parent = fovCheckbox

local fovCheckmark = Instance.new("TextLabel")
fovCheckmark.Size = UDim2.new(1, 0, 1, 0)
fovCheckmark.BackgroundTransparency = 1
fovCheckmark.Text = "V"
fovCheckmark.TextColor3 = Color3.fromRGB(100, 255, 100)
fovCheckmark.TextSize = 22
fovCheckmark.Font = Enum.Font.GothamBold
fovCheckmark.TextTransparency = 1
fovCheckmark.ZIndex = 5
fovCheckmark.Parent = fovCheckbox

local fovLabel = Instance.new("TextLabel")
fovLabel.Size = UDim2.new(1, -45, 1, 0)
fovLabel.Position = UDim2.new(0, 45, 0, 0)
fovLabel.BackgroundTransparency = 1
fovLabel.Text = "FOV SLIDER"
fovLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
fovLabel.TextSize = 15
fovLabel.Font = Enum.Font.Gotham
fovLabel.TextXAlignment = Enum.TextXAlignment.Left
fovLabel.ZIndex = 4
fovLabel.Parent = fovCheckFrame

-- Animations hover pour la checkbox FOV
fovCheckbox.MouseEnter:Connect(function()
    TweenService:Create(fovCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 32, 0, 32)
    }):Play()
end)

fovCheckbox.MouseLeave:Connect(function()
    TweenService:Create(fovCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 30, 0, 30)
    }):Play()
end)

-- Logique de la checkbox FOV
fovCheckbox.MouseButton1Click:Connect(function()
    fovSliderEnabled = not fovSliderEnabled

    if fovSliderEnabled then
        -- Animation d'activation
        TweenService:Create(fovCheckbox, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            BackgroundColor3 = Color3.fromRGB(60, 120, 60)
        }):Play()
        TweenService:Create(fovCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(100, 255, 100)
        }):Play()
        TweenService:Create(fovCheckmark, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            TextTransparency = 0
        }):Play()

        -- Afficher le slider avec animation
        fovSliderContainer.Visible = true
        fovSliderContainer.Size = UDim2.new(1, -30, 0, 0)
        TweenService:Create(fovSliderContainer, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, -30, 0, 120)
        }):Play()

        -- Appliquer le FOV actuel
        applyFOV(currentFOV)

        -- Mettre à jour la taille du canvas
        fovContent.CanvasSize = UDim2.new(0, 0, 0, fovYOffset + 200)
    else
        -- Animation de désactivation
        TweenService:Create(fovCheckbox, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        }):Play()
        TweenService:Create(fovCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(60, 60, 70)
        }):Play()
        TweenService:Create(fovCheckmark, TweenInfo.new(0.15), {
            TextTransparency = 1
        }):Play()

        -- Cacher le slider avec animation
        local hideTween = TweenService:Create(fovSliderContainer, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(1, -30, 0, 0)
        })
        hideTween:Play()
        hideTween.Completed:Connect(function()
            fovSliderContainer.Visible = false
        end)

        -- Réinitialiser le FOV à la valeur par défaut
        applyFOV(defaultFOV)

        -- Mettre à jour la taille du canvas
        fovContent.CanvasSize = UDim2.new(0, 0, 0, fovYOffset + 80)
    end
end)

-- Mettre à jour la taille initiale du canvas FOV
fovContent.CanvasSize = UDim2.new(0, 0, 0, fovYOffset + 80)

-- ==================== FIN SECTION FOV ====================

-- ==================== SECTION AIM ====================

-- Variables AIMBOT
local aimbotEnabled = false
local aimbotFOVSize = 150

-- Créer le cercle FOV sur l'écran
local aimbotCircle = Instance.new("Frame")
aimbotCircle.Name = "AimbotFOVCircle"
aimbotCircle.Size = UDim2.new(0, aimbotFOVSize * 2, 0, aimbotFOVSize * 2)
aimbotCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
aimbotCircle.AnchorPoint = Vector2.new(0.5, 0.5)
aimbotCircle.BackgroundTransparency = 1
aimbotCircle.BorderSizePixel = 0
aimbotCircle.Visible = false
aimbotCircle.ZIndex = 100
aimbotCircle.Parent = screenGui

local aimbotCircleCorner = Instance.new("UICorner")
aimbotCircleCorner.CornerRadius = UDim.new(1, 0)
aimbotCircleCorner.Parent = aimbotCircle

local aimbotCircleStroke = Instance.new("UIStroke")
aimbotCircleStroke.Color = Color3.fromRGB(255, 0, 0)
aimbotCircleStroke.Thickness = 2
aimbotCircleStroke.Transparency = 0.3
aimbotCircleStroke.Parent = aimbotCircle
table.insert(aimbotCircleRainbowElements, aimbotCircleStroke)

-- Créer le contenu AIM
local aimContent = Instance.new("ScrollingFrame")
aimContent.Name = "AIMContent"
aimContent.Size = UDim2.new(1, -30, 1, -30)
aimContent.Position = UDim2.new(0, 15, 0, 15)
aimContent.BackgroundTransparency = 1
aimContent.BorderSizePixel = 0
aimContent.ScrollBarThickness = 8
aimContent.CanvasSize = UDim2.new(0, 0, 0, 400)
aimContent.Visible = false
aimContent.ZIndex = 3
aimContent.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
aimContent.Parent = contentFrame

local aimYOffset = 10

-- Titre AIM
local aimSectionTitle = Instance.new("TextLabel")
aimSectionTitle.Size = UDim2.new(1, -30, 0, 40)
aimSectionTitle.Position = UDim2.new(0, 15, 0, aimYOffset)
aimSectionTitle.BackgroundTransparency = 1
aimSectionTitle.Text = "AIMBOT Settings"
aimSectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
aimSectionTitle.TextSize = 20
aimSectionTitle.Font = Enum.Font.GothamBold
aimSectionTitle.TextXAlignment = Enum.TextXAlignment.Left
aimSectionTitle.ZIndex = 4
aimSectionTitle.Parent = aimContent

local aimTitleUnderline = Instance.new("Frame")
aimTitleUnderline.Size = UDim2.new(0, 100, 0, 2)
aimTitleUnderline.Position = UDim2.new(0, 15, 0, aimYOffset + 38)
aimTitleUnderline.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
aimTitleUnderline.BorderSizePixel = 0
aimTitleUnderline.ZIndex = 4
aimTitleUnderline.Parent = aimContent

aimYOffset = aimYOffset + 55

-- Container pour les options AIMBOT (initialement caché)
local aimbotOptionsContainer = Instance.new("Frame")
aimbotOptionsContainer.Name = "AimbotOptionsContainer"
aimbotOptionsContainer.Size = UDim2.new(1, -30, 0, 150)
aimbotOptionsContainer.Position = UDim2.new(0, 15, 0, aimYOffset + 55)
aimbotOptionsContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
aimbotOptionsContainer.BorderSizePixel = 0
aimbotOptionsContainer.ZIndex = 3
aimbotOptionsContainer.Visible = false
aimbotOptionsContainer.Parent = aimContent

local aimbotOptionsCorner = Instance.new("UICorner")
aimbotOptionsCorner.CornerRadius = UDim.new(0, 10)
aimbotOptionsCorner.Parent = aimbotOptionsContainer

local aimbotOptionsStroke = Instance.new("UIStroke")
aimbotOptionsStroke.Color = Color3.fromRGB(60, 60, 70)
aimbotOptionsStroke.Thickness = 2
aimbotOptionsStroke.Parent = aimbotOptionsContainer

-- Titre du slider FOV Circle
local fovCircleTitle = Instance.new("TextLabel")
fovCircleTitle.Size = UDim2.new(1, -20, 0, 30)
fovCircleTitle.Position = UDim2.new(0, 10, 0, 10)
fovCircleTitle.BackgroundTransparency = 1
fovCircleTitle.Text = "FOV Circle Size"
fovCircleTitle.TextColor3 = Color3.fromRGB(220, 220, 240)
fovCircleTitle.TextSize = 16
fovCircleTitle.Font = Enum.Font.GothamBold
fovCircleTitle.TextXAlignment = Enum.TextXAlignment.Left
fovCircleTitle.ZIndex = 4
fovCircleTitle.Parent = aimbotOptionsContainer

-- Affichage de la valeur FOV Circle
local fovCircleValueLabel = Instance.new("TextLabel")
fovCircleValueLabel.Size = UDim2.new(0, 60, 0, 30)
fovCircleValueLabel.Position = UDim2.new(1, -70, 0, 10)
fovCircleValueLabel.BackgroundTransparency = 1
fovCircleValueLabel.Text = tostring(aimbotFOVSize)
fovCircleValueLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
fovCircleValueLabel.TextSize = 18
fovCircleValueLabel.Font = Enum.Font.GothamBold
fovCircleValueLabel.TextXAlignment = Enum.TextXAlignment.Right
fovCircleValueLabel.ZIndex = 4
fovCircleValueLabel.Parent = aimbotOptionsContainer

-- Barre de fond du slider FOV Circle
local fovCircleSliderBg = Instance.new("Frame")
fovCircleSliderBg.Size = UDim2.new(1, -30, 0, 16)
fovCircleSliderBg.Position = UDim2.new(0, 15, 0, 50)
fovCircleSliderBg.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
fovCircleSliderBg.BorderSizePixel = 0
fovCircleSliderBg.ZIndex = 4
fovCircleSliderBg.Parent = aimbotOptionsContainer

local fovCircleSliderBgCorner = Instance.new("UICorner")
fovCircleSliderBgCorner.CornerRadius = UDim.new(0, 8)
fovCircleSliderBgCorner.Parent = fovCircleSliderBg

local fovCircleSliderBgStroke = Instance.new("UIStroke")
fovCircleSliderBgStroke.Color = Color3.fromRGB(255, 0, 0)
fovCircleSliderBgStroke.Thickness = 2
fovCircleSliderBgStroke.Parent = fovCircleSliderBg
table.insert(aimbotCircleRainbowElements, fovCircleSliderBgStroke)

-- Barre de remplissage du slider FOV Circle (rainbow)
local fovCircleSliderFill = Instance.new("Frame")
fovCircleSliderFill.Size = UDim2.new((aimbotFOVSize - 50) / 350, 0, 1, 0)
fovCircleSliderFill.Position = UDim2.new(0, 0, 0, 0)
fovCircleSliderFill.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
fovCircleSliderFill.BorderSizePixel = 0
fovCircleSliderFill.ZIndex = 5
fovCircleSliderFill.Parent = fovCircleSliderBg
table.insert(aimbotCircleRainbowElements, fovCircleSliderFill)

local fovCircleSliderFillCorner = Instance.new("UICorner")
fovCircleSliderFillCorner.CornerRadius = UDim.new(0, 8)
fovCircleSliderFillCorner.Parent = fovCircleSliderFill

-- Bouton du slider FOV Circle (thumb)
local fovCircleSliderThumb = Instance.new("Frame")
fovCircleSliderThumb.Size = UDim2.new(0, 24, 0, 24)
fovCircleSliderThumb.Position = UDim2.new((aimbotFOVSize - 50) / 350, -12, 0.5, 0)
fovCircleSliderThumb.AnchorPoint = Vector2.new(0, 0.5)
fovCircleSliderThumb.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
fovCircleSliderThumb.BorderSizePixel = 0
fovCircleSliderThumb.ZIndex = 6
fovCircleSliderThumb.Parent = fovCircleSliderBg

local fovCircleThumbCorner = Instance.new("UICorner")
fovCircleThumbCorner.CornerRadius = UDim.new(1, 0)
fovCircleThumbCorner.Parent = fovCircleSliderThumb

local fovCircleThumbStroke = Instance.new("UIStroke")
fovCircleThumbStroke.Color = Color3.fromRGB(255, 0, 0)
fovCircleThumbStroke.Thickness = 3
fovCircleThumbStroke.Parent = fovCircleSliderThumb
table.insert(aimbotCircleRainbowElements, fovCircleThumbStroke)

-- Effet de glow sur le thumb FOV Circle
local fovCircleThumbGlow = Instance.new("Frame")
fovCircleThumbGlow.Size = UDim2.new(0, 32, 0, 32)
fovCircleThumbGlow.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircleThumbGlow.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircleThumbGlow.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
fovCircleThumbGlow.BackgroundTransparency = 0.7
fovCircleThumbGlow.BorderSizePixel = 0
fovCircleThumbGlow.ZIndex = 5
fovCircleThumbGlow.Parent = fovCircleSliderThumb
table.insert(aimbotCircleRainbowElements, fovCircleThumbGlow)

local fovCircleThumbGlowCorner = Instance.new("UICorner")
fovCircleThumbGlowCorner.CornerRadius = UDim.new(1, 0)
fovCircleThumbGlowCorner.Parent = fovCircleThumbGlow

-- Labels min/max FOV Circle
local fovCircleMinLabel = Instance.new("TextLabel")
fovCircleMinLabel.Size = UDim2.new(0, 40, 0, 20)
fovCircleMinLabel.Position = UDim2.new(0, 15, 0, 75)
fovCircleMinLabel.BackgroundTransparency = 1
fovCircleMinLabel.Text = "50"
fovCircleMinLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
fovCircleMinLabel.TextSize = 14
fovCircleMinLabel.Font = Enum.Font.Gotham
fovCircleMinLabel.TextXAlignment = Enum.TextXAlignment.Left
fovCircleMinLabel.ZIndex = 4
fovCircleMinLabel.Parent = aimbotOptionsContainer

local fovCircleMaxLabel = Instance.new("TextLabel")
fovCircleMaxLabel.Size = UDim2.new(0, 40, 0, 20)
fovCircleMaxLabel.Position = UDim2.new(1, -55, 0, 75)
fovCircleMaxLabel.BackgroundTransparency = 1
fovCircleMaxLabel.Text = "400"
fovCircleMaxLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
fovCircleMaxLabel.TextSize = 14
fovCircleMaxLabel.Font = Enum.Font.Gotham
fovCircleMaxLabel.TextXAlignment = Enum.TextXAlignment.Right
fovCircleMaxLabel.ZIndex = 4
fovCircleMaxLabel.Parent = aimbotOptionsContainer

-- Info text
local aimbotInfoText = Instance.new("TextLabel")
aimbotInfoText.Size = UDim2.new(1, -30, 0, 30)
aimbotInfoText.Position = UDim2.new(0, 15, 0, 105)
aimbotInfoText.BackgroundTransparency = 1
aimbotInfoText.Text = "Les joueurs dans le cercle seront ciblés automatiquement"
aimbotInfoText.TextColor3 = Color3.fromRGB(150, 150, 170)
aimbotInfoText.TextSize = 12
aimbotInfoText.Font = Enum.Font.Gotham
aimbotInfoText.TextXAlignment = Enum.TextXAlignment.Center
aimbotInfoText.ZIndex = 4
aimbotInfoText.Parent = aimbotOptionsContainer

-- Logique du slider FOV Circle
local isDraggingFOVCircle = false

local function updateFOVCircleSlider(inputX)
    local sliderAbsPos = fovCircleSliderBg.AbsolutePosition.X
    local sliderAbsSize = fovCircleSliderBg.AbsoluteSize.X

    local relativeX = math.clamp((inputX - sliderAbsPos) / sliderAbsSize, 0, 1)
    local newSize = math.floor(50 + (relativeX * 350))

    aimbotFOVSize = newSize
    fovCircleValueLabel.Text = tostring(aimbotFOVSize)

    -- Mettre à jour le cercle
    aimbotCircle.Size = UDim2.new(0, aimbotFOVSize * 2, 0, aimbotFOVSize * 2)

    -- Animation du slider
    TweenService:Create(fovCircleSliderFill, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Size = UDim2.new(relativeX, 0, 1, 0)
    }):Play()

    TweenService:Create(fovCircleSliderThumb, TweenInfo.new(0.1, Enum.EasingStyle.Quad), {
        Position = UDim2.new(relativeX, -12, 0.5, 0)
    }):Play()
end

fovCircleSliderBg.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingFOVCircle = true
        updateFOVCircleSlider(input.Position.X)

        TweenService:Create(fovCircleSliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 28, 0, 28)
        }):Play()
        TweenService:Create(fovCircleThumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            Size = UDim2.new(0, 40, 0, 40),
            BackgroundTransparency = 0.5
        }):Play()
    end
end)

fovCircleSliderBg.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingFOVCircle = false

        TweenService:Create(fovCircleSliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 24, 0, 24)
        }):Play()
        TweenService:Create(fovCircleThumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
            Size = UDim2.new(0, 32, 0, 32),
            BackgroundTransparency = 0.7
        }):Play()
    end
end)

-- Ajouter la mise à jour du slider FOV Circle au InputChanged global
local originalInputChanged = nil

-- Fonction pour trouver le joueur le plus proche dans le FOV
local function getPlayerInFOV()
    local closestPlayer = nil
    local closestDistance = math.huge
    local screenCenter = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)

    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character then
            local character = plr.Character
            local humanoid = character:FindFirstChild("Humanoid")
            local head = character:FindFirstChild("Head")

            if humanoid and humanoid.Health > 0 and head then
                local screenPos, onScreen = camera:WorldToScreenPoint(head.Position)

                if onScreen then
                    local screenPos2D = Vector2.new(screenPos.X, screenPos.Y)
                    local distanceFromCenter = (screenPos2D - screenCenter).Magnitude

                    if distanceFromCenter <= aimbotFOVSize and distanceFromCenter < closestDistance then
                        closestDistance = distanceFromCenter
                        closestPlayer = plr
                    end
                end
            end
        end
    end

    return closestPlayer
end

-- Boucle Aimbot
local aimbotConnection = nil

local function startAimbot()
    if aimbotConnection then return end

    aimbotConnection = game:GetService("RunService").RenderStepped:Connect(function()
        if not aimbotEnabled then return end

        -- Vérifier si le joueur maintient le clic droit (pour viser)
        if UserInputService:IsMouseButtonPressed(Enum.UserInputType.MouseButton2) then
            local targetPlayer = getPlayerInFOV()
            if targetPlayer and targetPlayer.Character then
                local head = targetPlayer.Character:FindFirstChild("Head")
                if head and camera then
                    -- Aim vers la tête du joueur
                    local targetPos = head.Position
                    camera.CFrame = CFrame.new(camera.CFrame.Position, targetPos)
                end
            end
        end
    end)
end

local function stopAimbot()
    if aimbotConnection then
        aimbotConnection:Disconnect()
        aimbotConnection = nil
    end
end

-- Checkbox AIMBOT
local aimCheckFrame = Instance.new("Frame")
aimCheckFrame.Size = UDim2.new(1, -30, 0, 45)
aimCheckFrame.Position = UDim2.new(0, 15, 0, aimYOffset)
aimCheckFrame.BackgroundTransparency = 1
aimCheckFrame.ZIndex = 3
aimCheckFrame.Parent = aimContent

local aimCheckbox = Instance.new("TextButton")
aimCheckbox.Size = UDim2.new(0, 30, 0, 30)
aimCheckbox.Position = UDim2.new(0, 0, 0, 7)
aimCheckbox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
aimCheckbox.Text = ""
aimCheckbox.ZIndex = 4
aimCheckbox.AutoButtonColor = false
aimCheckbox.Parent = aimCheckFrame

local aimCheckCorner = Instance.new("UICorner")
aimCheckCorner.CornerRadius = UDim.new(0, 6)
aimCheckCorner.Parent = aimCheckbox

local aimCheckStroke = Instance.new("UIStroke")
aimCheckStroke.Color = Color3.fromRGB(60, 60, 70)
aimCheckStroke.Thickness = 2
aimCheckStroke.Parent = aimCheckbox

local aimCheckmark = Instance.new("TextLabel")
aimCheckmark.Size = UDim2.new(1, 0, 1, 0)
aimCheckmark.BackgroundTransparency = 1
aimCheckmark.Text = "V"
aimCheckmark.TextColor3 = Color3.fromRGB(100, 255, 100)
aimCheckmark.TextSize = 22
aimCheckmark.Font = Enum.Font.GothamBold
aimCheckmark.TextTransparency = 1
aimCheckmark.ZIndex = 5
aimCheckmark.Parent = aimCheckbox

local aimLabel = Instance.new("TextLabel")
aimLabel.Size = UDim2.new(1, -45, 1, 0)
aimLabel.Position = UDim2.new(0, 45, 0, 0)
aimLabel.BackgroundTransparency = 1
aimLabel.Text = "AIMBOT"
aimLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
aimLabel.TextSize = 15
aimLabel.Font = Enum.Font.Gotham
aimLabel.TextXAlignment = Enum.TextXAlignment.Left
aimLabel.ZIndex = 4
aimLabel.Parent = aimCheckFrame

-- Animations hover pour la checkbox AIMBOT
aimCheckbox.MouseEnter:Connect(function()
    TweenService:Create(aimCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 32, 0, 32)
    }):Play()
end)

aimCheckbox.MouseLeave:Connect(function()
    TweenService:Create(aimCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 30, 0, 30)
    }):Play()
end)

-- Logique de la checkbox AIMBOT
aimCheckbox.MouseButton1Click:Connect(function()
    aimbotEnabled = not aimbotEnabled

    if aimbotEnabled then
        -- Animation d'activation
        TweenService:Create(aimCheckbox, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            BackgroundColor3 = Color3.fromRGB(60, 120, 60)
        }):Play()
        TweenService:Create(aimCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(100, 255, 100)
        }):Play()
        TweenService:Create(aimCheckmark, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            TextTransparency = 0
        }):Play()

        -- Afficher le cercle avec animation
        aimbotCircle.Visible = true
        aimbotCircle.Size = UDim2.new(0, 0, 0, 0)
        TweenService:Create(aimbotCircle, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(0, aimbotFOVSize * 2, 0, aimbotFOVSize * 2)
        }):Play()

        -- Afficher les options avec animation
        aimbotOptionsContainer.Visible = true
        aimbotOptionsContainer.Size = UDim2.new(1, -30, 0, 0)
        aimbotOptionsContainer.BackgroundTransparency = 1
        TweenService:Create(aimbotOptionsContainer, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
            Size = UDim2.new(1, -30, 0, 150),
            BackgroundTransparency = 0
        }):Play()

        -- Démarrer l'aimbot
        startAimbot()

        -- Mettre à jour la taille du canvas
        aimContent.CanvasSize = UDim2.new(0, 0, 0, aimYOffset + 230)
    else
        -- Animation de désactivation
        TweenService:Create(aimCheckbox, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        }):Play()
        TweenService:Create(aimCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(60, 60, 70)
        }):Play()
        TweenService:Create(aimCheckmark, TweenInfo.new(0.15), {
            TextTransparency = 1
        }):Play()

        -- Cacher le cercle avec animation
        local hideCircleTween = TweenService:Create(aimbotCircle, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(0, 0, 0, 0)
        })
        hideCircleTween:Play()
        hideCircleTween.Completed:Connect(function()
            aimbotCircle.Visible = false
        end)

        -- Cacher les options avec animation
        local hideTween = TweenService:Create(aimbotOptionsContainer, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
            Size = UDim2.new(1, -30, 0, 0),
            BackgroundTransparency = 1
        })
        hideTween:Play()
        hideTween.Completed:Connect(function()
            aimbotOptionsContainer.Visible = false
        end)

        -- Arrêter l'aimbot
        stopAimbot()

        -- Mettre à jour la taille du canvas
        aimContent.CanvasSize = UDim2.new(0, 0, 0, aimYOffset + 80)
    end
end)

-- Mettre à jour la taille initiale du canvas AIM
aimContent.CanvasSize = UDim2.new(0, 0, 0, aimYOffset + 80)

-- ==================== FIN SECTION AIM ====================

-- ==================== SECTION UTILS ====================

-- Variables UTILS
local lowQualityEnabled = false
local fpsBoostEnabled = false
-- rainbowUIEnabled est déjà défini plus haut dans le script

-- Créer le contenu UTILS
local utilsContent = Instance.new("ScrollingFrame")
utilsContent.Name = "UtilsContent"
utilsContent.Size = UDim2.new(1, -30, 1, -30)
utilsContent.Position = UDim2.new(0, 15, 0, 15)
utilsContent.BackgroundTransparency = 1
utilsContent.BorderSizePixel = 0
utilsContent.ScrollBarThickness = 8
utilsContent.CanvasSize = UDim2.new(0, 0, 0, 400)
utilsContent.Visible = false
utilsContent.ZIndex = 3
utilsContent.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
utilsContent.Parent = contentFrame

local utilsYOffset = 10

-- Titre UTILS
local utilsSectionTitle = Instance.new("TextLabel")
utilsSectionTitle.Size = UDim2.new(1, -30, 0, 40)
utilsSectionTitle.Position = UDim2.new(0, 15, 0, utilsYOffset)
utilsSectionTitle.BackgroundTransparency = 1
utilsSectionTitle.Text = "Utilities Settings"
utilsSectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
utilsSectionTitle.TextSize = 20
utilsSectionTitle.Font = Enum.Font.GothamBold
utilsSectionTitle.TextXAlignment = Enum.TextXAlignment.Left
utilsSectionTitle.ZIndex = 4
utilsSectionTitle.Parent = utilsContent

local utilsTitleUnderline = Instance.new("Frame")
utilsTitleUnderline.Size = UDim2.new(0, 100, 0, 2)
utilsTitleUnderline.Position = UDim2.new(0, 15, 0, utilsYOffset + 38)
utilsTitleUnderline.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
utilsTitleUnderline.BorderSizePixel = 0
utilsTitleUnderline.ZIndex = 4
utilsTitleUnderline.Parent = utilsContent

utilsYOffset = utilsYOffset + 55

-- Fonction pour appliquer la qualité basse (Potato Graphics)
local function applyLowQuality(enabled)
    local Lighting = game:GetService("Lighting")
    local settingsService = UserSettings():GetService("UserGameSettings")

    if enabled then
        -- Désactiver les effets de lumière
        for _, effect in pairs(Lighting:GetChildren()) do
            if effect:IsA("BlurEffect") or effect:IsA("BloomEffect") or effect:IsA("SunRaysEffect") or effect:IsA("ColorCorrectionEffect") or effect:IsA("DepthOfFieldEffect") then
                effect.Enabled = false
            end
        end

        -- Réduire la qualité graphique au minimum
        settingsService.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel1

        -- Désactiver les ombres et effets
        Lighting.GlobalShadows = false
        Lighting.FogEnd = 100000

        -- Supprimer les particules et effets visuels
        for _, desc in pairs(workspace:GetDescendants()) do
            if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Beam") or desc:IsA("Fire") or desc:IsA("Smoke") or desc:IsA("Sparkles") then
                desc.Enabled = false
            end
            if desc:IsA("Decal") or desc:IsA("Texture") then
                desc.Transparency = 1
            end
        end

    else
        -- Réactiver les effets de lumière
        for _, effect in pairs(Lighting:GetChildren()) do
            if effect:IsA("BlurEffect") or effect:IsA("BloomEffect") or effect:IsA("SunRaysEffect") or effect:IsA("ColorCorrectionEffect") or effect:IsA("DepthOfFieldEffect") then
                effect.Enabled = true
            end
        end

        -- Remettre la qualité par défaut
        settingsService.SavedQualityLevel = Enum.SavedQualitySetting.Automatic

        -- Réactiver les ombres
        Lighting.GlobalShadows = true

        -- Réactiver les particules
        for _, desc in pairs(workspace:GetDescendants()) do
            if desc:IsA("ParticleEmitter") or desc:IsA("Trail") or desc:IsA("Beam") or desc:IsA("Fire") or desc:IsA("Smoke") or desc:IsA("Sparkles") then
                desc.Enabled = true
            end
            if desc:IsA("Decal") or desc:IsA("Texture") then
                desc.Transparency = 0
            end
        end
    end
end

-- Fonction pour le FPS Boost
local function applyFPSBoost(enabled)
    local Lighting = game:GetService("Lighting")
    local settingsService = UserSettings():GetService("UserGameSettings")

    if enabled then
        -- Désactiver le motion blur et autres effets coûteux
        for _, effect in pairs(Lighting:GetChildren()) do
            if effect:IsA("BlurEffect") or effect:IsA("DepthOfFieldEffect") then
                effect.Enabled = false
            end
        end

        -- Réduire la qualité
        settingsService.SavedQualityLevel = Enum.SavedQualitySetting.QualityLevel3

        -- Désactiver les ombres
        Lighting.GlobalShadows = false

        -- Réduire les particules
        for _, desc in pairs(workspace:GetDescendants()) do
            if desc:IsA("ParticleEmitter") then
                desc.Rate = math.floor(desc.Rate / 2)
            end
            if desc:IsA("PointLight") or desc:IsA("SpotLight") or desc:IsA("SurfaceLight") then
                desc.Enabled = false
            end
        end

    else
        -- Remettre les paramètres par défaut
        for _, effect in pairs(Lighting:GetChildren()) do
            if effect:IsA("BlurEffect") or effect:IsA("DepthOfFieldEffect") then
                effect.Enabled = true
            end
        end

        settingsService.SavedQualityLevel = Enum.SavedQualitySetting.Automatic
        Lighting.GlobalShadows = true

        -- Réactiver les lumières
        for _, desc in pairs(workspace:GetDescendants()) do
            if desc:IsA("PointLight") or desc:IsA("SpotLight") or desc:IsA("SurfaceLight") then
                desc.Enabled = true
            end
        end
    end
end

-- Checkbox Qualité Basse (Potato Graphics)
local lowQualityCheckFrame = Instance.new("Frame")
lowQualityCheckFrame.Size = UDim2.new(1, -30, 0, 45)
lowQualityCheckFrame.Position = UDim2.new(0, 15, 0, utilsYOffset)
lowQualityCheckFrame.BackgroundTransparency = 1
lowQualityCheckFrame.ZIndex = 3
lowQualityCheckFrame.Parent = utilsContent

local lowQualityCheckbox = Instance.new("TextButton")
lowQualityCheckbox.Size = UDim2.new(0, 30, 0, 30)
lowQualityCheckbox.Position = UDim2.new(0, 0, 0, 7)
lowQualityCheckbox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
lowQualityCheckbox.Text = ""
lowQualityCheckbox.ZIndex = 4
lowQualityCheckbox.AutoButtonColor = false
lowQualityCheckbox.Parent = lowQualityCheckFrame

local lowQualityCheckCorner = Instance.new("UICorner")
lowQualityCheckCorner.CornerRadius = UDim.new(0, 6)
lowQualityCheckCorner.Parent = lowQualityCheckbox

local lowQualityCheckStroke = Instance.new("UIStroke")
lowQualityCheckStroke.Color = Color3.fromRGB(60, 60, 70)
lowQualityCheckStroke.Thickness = 2
lowQualityCheckStroke.Parent = lowQualityCheckbox

local lowQualityCheckmark = Instance.new("TextLabel")
lowQualityCheckmark.Size = UDim2.new(1, 0, 1, 0)
lowQualityCheckmark.BackgroundTransparency = 1
lowQualityCheckmark.Text = "V"
lowQualityCheckmark.TextColor3 = Color3.fromRGB(100, 255, 100)
lowQualityCheckmark.TextSize = 22
lowQualityCheckmark.Font = Enum.Font.GothamBold
lowQualityCheckmark.TextTransparency = 1
lowQualityCheckmark.ZIndex = 5
lowQualityCheckmark.Parent = lowQualityCheckbox

local lowQualityLabel = Instance.new("TextLabel")
lowQualityLabel.Size = UDim2.new(1, -45, 0, 20)
lowQualityLabel.Position = UDim2.new(0, 45, 0, 5)
lowQualityLabel.BackgroundTransparency = 1
lowQualityLabel.Text = "QUALITE BASSE"
lowQualityLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
lowQualityLabel.TextSize = 15
lowQualityLabel.Font = Enum.Font.GothamBold
lowQualityLabel.TextXAlignment = Enum.TextXAlignment.Left
lowQualityLabel.ZIndex = 4
lowQualityLabel.Parent = lowQualityCheckFrame

local lowQualityDesc = Instance.new("TextLabel")
lowQualityDesc.Size = UDim2.new(1, -45, 0, 15)
lowQualityDesc.Position = UDim2.new(0, 45, 0, 25)
lowQualityDesc.BackgroundTransparency = 1
lowQualityDesc.Text = "Mode Potato - Performance maximale"
lowQualityDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
lowQualityDesc.TextSize = 11
lowQualityDesc.Font = Enum.Font.Gotham
lowQualityDesc.TextXAlignment = Enum.TextXAlignment.Left
lowQualityDesc.ZIndex = 4
lowQualityDesc.Parent = lowQualityCheckFrame

lowQualityCheckbox.MouseEnter:Connect(function()
    TweenService:Create(lowQualityCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 32, 0, 32)
    }):Play()
end)

lowQualityCheckbox.MouseLeave:Connect(function()
    TweenService:Create(lowQualityCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 30, 0, 30)
    }):Play()
end)

utilsYOffset = utilsYOffset + 55

-- Checkbox FPS Boost
local fpsBoostCheckFrame = Instance.new("Frame")
fpsBoostCheckFrame.Name = "FPSBoostCheckFrame"
fpsBoostCheckFrame.Size = UDim2.new(1, -30, 0, 45)
fpsBoostCheckFrame.Position = UDim2.new(0, 15, 0, utilsYOffset)
fpsBoostCheckFrame.BackgroundTransparency = 1
fpsBoostCheckFrame.ZIndex = 3
fpsBoostCheckFrame.Parent = utilsContent

local fpsBoostCheckbox = Instance.new("TextButton")
fpsBoostCheckbox.Size = UDim2.new(0, 30, 0, 30)
fpsBoostCheckbox.Position = UDim2.new(0, 0, 0, 7)
fpsBoostCheckbox.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
fpsBoostCheckbox.Text = ""
fpsBoostCheckbox.ZIndex = 4
fpsBoostCheckbox.AutoButtonColor = false
fpsBoostCheckbox.Parent = fpsBoostCheckFrame

local fpsBoostCheckCorner = Instance.new("UICorner")
fpsBoostCheckCorner.CornerRadius = UDim.new(0, 6)
fpsBoostCheckCorner.Parent = fpsBoostCheckbox

local fpsBoostCheckStroke = Instance.new("UIStroke")
fpsBoostCheckStroke.Color = Color3.fromRGB(60, 60, 70)
fpsBoostCheckStroke.Thickness = 2
fpsBoostCheckStroke.Parent = fpsBoostCheckbox

local fpsBoostCheckmark = Instance.new("TextLabel")
fpsBoostCheckmark.Size = UDim2.new(1, 0, 1, 0)
fpsBoostCheckmark.BackgroundTransparency = 1
fpsBoostCheckmark.Text = "V"
fpsBoostCheckmark.TextColor3 = Color3.fromRGB(100, 255, 100)
fpsBoostCheckmark.TextSize = 22
fpsBoostCheckmark.Font = Enum.Font.GothamBold
fpsBoostCheckmark.TextTransparency = 1
fpsBoostCheckmark.ZIndex = 5
fpsBoostCheckmark.Parent = fpsBoostCheckbox

local fpsBoostLabel = Instance.new("TextLabel")
fpsBoostLabel.Size = UDim2.new(1, -45, 0, 20)
fpsBoostLabel.Position = UDim2.new(0, 45, 0, 5)
fpsBoostLabel.BackgroundTransparency = 1
fpsBoostLabel.Text = "FPS BOOST"
fpsBoostLabel.TextColor3 = Color3.fromRGB(220, 220, 240)
fpsBoostLabel.TextSize = 15
fpsBoostLabel.Font = Enum.Font.GothamBold
fpsBoostLabel.TextXAlignment = Enum.TextXAlignment.Left
fpsBoostLabel.ZIndex = 4
fpsBoostLabel.Parent = fpsBoostCheckFrame

local fpsBoostDesc = Instance.new("TextLabel")
fpsBoostDesc.Size = UDim2.new(1, -45, 0, 15)
fpsBoostDesc.Position = UDim2.new(0, 45, 0, 25)
fpsBoostDesc.BackgroundTransparency = 1
fpsBoostDesc.Text = "Optimise les performances du jeu"
fpsBoostDesc.TextColor3 = Color3.fromRGB(150, 150, 170)
fpsBoostDesc.TextSize = 11
fpsBoostDesc.Font = Enum.Font.Gotham
fpsBoostDesc.TextXAlignment = Enum.TextXAlignment.Left
fpsBoostDesc.ZIndex = 4
fpsBoostDesc.Parent = fpsBoostCheckFrame

fpsBoostCheckbox.MouseEnter:Connect(function()
    TweenService:Create(fpsBoostCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 32, 0, 32)
    }):Play()
end)

fpsBoostCheckbox.MouseLeave:Connect(function()
    TweenService:Create(fpsBoostCheckbox, TweenInfo.new(0.15), {
        Size = UDim2.new(0, 30, 0, 30)
    }):Play()
end)

utilsYOffset = utilsYOffset + 55

-- Logique des checkboxes UTILS
lowQualityCheckbox.MouseButton1Click:Connect(function()
    lowQualityEnabled = not lowQualityEnabled

    if lowQualityEnabled then
        TweenService:Create(lowQualityCheckbox, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            BackgroundColor3 = Color3.fromRGB(60, 120, 60)
        }):Play()
        TweenService:Create(lowQualityCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(100, 255, 100)
        }):Play()
        TweenService:Create(lowQualityCheckmark, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            TextTransparency = 0
        }):Play()

        -- Désactiver FPS Boost si activé
        if fpsBoostEnabled then
            fpsBoostEnabled = false
            TweenService:Create(fpsBoostCheckbox, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            }):Play()
            TweenService:Create(fpsBoostCheckStroke, TweenInfo.new(0.2), {
                Color = Color3.fromRGB(60, 60, 70)
            }):Play()
            TweenService:Create(fpsBoostCheckmark, TweenInfo.new(0.15), {
                TextTransparency = 1
            }):Play()
            applyFPSBoost(false)
        end

        applyLowQuality(true)
    else
        TweenService:Create(lowQualityCheckbox, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        }):Play()
        TweenService:Create(lowQualityCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(60, 60, 70)
        }):Play()
        TweenService:Create(lowQualityCheckmark, TweenInfo.new(0.15), {
            TextTransparency = 1
        }):Play()

        applyLowQuality(false)
    end
end)

fpsBoostCheckbox.MouseButton1Click:Connect(function()
    fpsBoostEnabled = not fpsBoostEnabled

    if fpsBoostEnabled then
        TweenService:Create(fpsBoostCheckbox, TweenInfo.new(0.2, Enum.EasingStyle.Back), {
            BackgroundColor3 = Color3.fromRGB(60, 120, 60)
        }):Play()
        TweenService:Create(fpsBoostCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(100, 255, 100)
        }):Play()
        TweenService:Create(fpsBoostCheckmark, TweenInfo.new(0.3, Enum.EasingStyle.Elastic), {
            TextTransparency = 0
        }):Play()

        -- Désactiver Qualité Basse si activé
        if lowQualityEnabled then
            lowQualityEnabled = false
            TweenService:Create(lowQualityCheckbox, TweenInfo.new(0.2), {
                BackgroundColor3 = Color3.fromRGB(30, 30, 35)
            }):Play()
            TweenService:Create(lowQualityCheckStroke, TweenInfo.new(0.2), {
                Color = Color3.fromRGB(60, 60, 70)
            }):Play()
            TweenService:Create(lowQualityCheckmark, TweenInfo.new(0.15), {
                TextTransparency = 1
            }):Play()
            applyLowQuality(false)
        end

        applyFPSBoost(true)
    else
        TweenService:Create(fpsBoostCheckbox, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        }):Play()
        TweenService:Create(fpsBoostCheckStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(60, 60, 70)
        }):Play()
        TweenService:Create(fpsBoostCheckmark, TweenInfo.new(0.15), {
            TextTransparency = 1
        }):Play()

        applyFPSBoost(false)
    end
end)

-- Mettre à jour la taille du canvas UTILS
utilsContent.CanvasSize = UDim2.new(0, 0, 0, utilsYOffset + 80)

-- ==================== FIN SECTION UTILS ====================

-- ==================== SECTION USERS ====================

-- Créer le contenu USERS
local usersContent = Instance.new("ScrollingFrame")
usersContent.Name = "UsersContent"
usersContent.Size = UDim2.new(1, -30, 1, -30)
usersContent.Position = UDim2.new(0, 15, 0, 15)
usersContent.BackgroundTransparency = 1
usersContent.BorderSizePixel = 0
usersContent.ScrollBarThickness = 8
usersContent.CanvasSize = UDim2.new(0, 0, 0, 400)
usersContent.Visible = false
usersContent.ZIndex = 3
usersContent.ScrollBarImageColor3 = Color3.fromRGB(60, 60, 70)
usersContent.Parent = contentFrame

local usersYOffset = 10

-- Titre USERS
local usersSectionTitle = Instance.new("TextLabel")
usersSectionTitle.Size = UDim2.new(1, -30, 0, 40)
usersSectionTitle.Position = UDim2.new(0, 15, 0, usersYOffset)
usersSectionTitle.BackgroundTransparency = 1
usersSectionTitle.Text = "Players in Server"
usersSectionTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
usersSectionTitle.TextSize = 20
usersSectionTitle.Font = Enum.Font.GothamBold
usersSectionTitle.TextXAlignment = Enum.TextXAlignment.Left
usersSectionTitle.ZIndex = 4
usersSectionTitle.Parent = usersContent

local usersTitleUnderline = Instance.new("Frame")
usersTitleUnderline.Size = UDim2.new(0, 100, 0, 2)
usersTitleUnderline.Position = UDim2.new(0, 15, 0, usersYOffset + 38)
usersTitleUnderline.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
usersTitleUnderline.BorderSizePixel = 0
usersTitleUnderline.ZIndex = 4
usersTitleUnderline.Parent = usersContent

-- Compteur de joueurs
local playerCountLabel = Instance.new("TextLabel")
playerCountLabel.Size = UDim2.new(0, 100, 0, 30)
playerCountLabel.Position = UDim2.new(1, -115, 0, usersYOffset + 5)
playerCountLabel.BackgroundTransparency = 1
playerCountLabel.Text = "0 joueurs"
playerCountLabel.TextColor3 = Color3.fromRGB(150, 150, 170)
playerCountLabel.TextSize = 14
playerCountLabel.Font = Enum.Font.Gotham
playerCountLabel.TextXAlignment = Enum.TextXAlignment.Right
playerCountLabel.ZIndex = 4
playerCountLabel.Parent = usersContent

usersYOffset = usersYOffset + 55

-- Container pour la liste des joueurs
local playersListContainer = Instance.new("Frame")
playersListContainer.Name = "PlayersListContainer"
playersListContainer.Size = UDim2.new(1, -30, 0, 0)
playersListContainer.Position = UDim2.new(0, 15, 0, usersYOffset)
playersListContainer.BackgroundTransparency = 1
playersListContainer.ZIndex = 3
playersListContainer.Parent = usersContent

-- Popup pour les infos du joueur
local userInfoPopup = Instance.new("Frame")
userInfoPopup.Name = "UserInfoPopup"
userInfoPopup.Size = UDim2.new(0, 350, 0, 280)
userInfoPopup.Position = UDim2.new(0.5, 0, 0.5, 0)
userInfoPopup.AnchorPoint = Vector2.new(0.5, 0.5)
userInfoPopup.BackgroundColor3 = Color3.fromRGB(25, 25, 30)
userInfoPopup.BorderSizePixel = 0
userInfoPopup.Visible = false
userInfoPopup.ZIndex = 50
userInfoPopup.Parent = screenGui

local popupCorner = Instance.new("UICorner")
popupCorner.CornerRadius = UDim.new(0, 12)
popupCorner.Parent = userInfoPopup

local popupStroke = Instance.new("UIStroke")
popupStroke.Color = Color3.fromRGB(100, 100, 150)
popupStroke.Thickness = 2
popupStroke.Parent = userInfoPopup

-- Header du popup
local popupHeader = Instance.new("Frame")
popupHeader.Size = UDim2.new(1, 0, 0, 50)
popupHeader.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
popupHeader.BorderSizePixel = 0
popupHeader.ZIndex = 51
popupHeader.Parent = userInfoPopup

local popupHeaderCorner = Instance.new("UICorner")
popupHeaderCorner.CornerRadius = UDim.new(0, 12)
popupHeaderCorner.Parent = popupHeader

local popupHeaderMask = Instance.new("Frame")
popupHeaderMask.Size = UDim2.new(1, 0, 0, 15)
popupHeaderMask.Position = UDim2.new(0, 0, 1, -15)
popupHeaderMask.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
popupHeaderMask.BorderSizePixel = 0
popupHeaderMask.ZIndex = 51
popupHeaderMask.Parent = popupHeader

local popupTitle = Instance.new("TextLabel")
popupTitle.Size = UDim2.new(1, -60, 1, 0)
popupTitle.Position = UDim2.new(0, 15, 0, 0)
popupTitle.BackgroundTransparency = 1
popupTitle.Text = "User Info"
popupTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
popupTitle.TextSize = 18
popupTitle.Font = Enum.Font.GothamBold
popupTitle.TextXAlignment = Enum.TextXAlignment.Left
popupTitle.ZIndex = 52
popupTitle.Parent = popupHeader

-- Bouton fermer popup
local popupCloseBtn = Instance.new("TextButton")
popupCloseBtn.Size = UDim2.new(0, 35, 0, 35)
popupCloseBtn.Position = UDim2.new(1, -42, 0, 7)
popupCloseBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
popupCloseBtn.Text = "X"
popupCloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
popupCloseBtn.TextSize = 16
popupCloseBtn.Font = Enum.Font.GothamBold
popupCloseBtn.ZIndex = 52
popupCloseBtn.Parent = popupHeader

local popupCloseBtnCorner = Instance.new("UICorner")
popupCloseBtnCorner.CornerRadius = UDim.new(0, 8)
popupCloseBtnCorner.Parent = popupCloseBtn

local popupCloseBtnStroke = Instance.new("UIStroke")
popupCloseBtnStroke.Color = Color3.fromRGB(255, 50, 50)
popupCloseBtnStroke.Thickness = 2
popupCloseBtnStroke.Transparency = 0.3
popupCloseBtnStroke.Parent = popupCloseBtn

popupCloseBtn.MouseEnter:Connect(function()
    TweenService:Create(popupCloseBtn, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(220, 50, 50)
    }):Play()
end)

popupCloseBtn.MouseLeave:Connect(function()
    TweenService:Create(popupCloseBtn, TweenInfo.new(0.2), {
        BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    }):Play()
end)

popupCloseBtn.MouseButton1Click:Connect(function()
    TweenService:Create(userInfoPopup, TweenInfo.new(0.2, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    }):Play()
    task.wait(0.2)
    userInfoPopup.Visible = false
end)

-- Contenu du popup
local popupContent = Instance.new("Frame")
popupContent.Size = UDim2.new(1, -30, 1, -65)
popupContent.Position = UDim2.new(0, 15, 0, 55)
popupContent.BackgroundTransparency = 1
popupContent.ZIndex = 51
popupContent.Parent = userInfoPopup

-- Avatar dans le popup
local popupAvatar = Instance.new("ImageLabel")
popupAvatar.Name = "PopupAvatar"
popupAvatar.Size = UDim2.new(0, 80, 0, 80)
popupAvatar.Position = UDim2.new(0.5, 0, 0, 10)
popupAvatar.AnchorPoint = Vector2.new(0.5, 0)
popupAvatar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
popupAvatar.BorderSizePixel = 0
popupAvatar.ZIndex = 52
popupAvatar.Parent = popupContent

local popupAvatarCorner = Instance.new("UICorner")
popupAvatarCorner.CornerRadius = UDim.new(1, 0)
popupAvatarCorner.Parent = popupAvatar

local popupAvatarStroke = Instance.new("UIStroke")
popupAvatarStroke.Color = Color3.fromRGB(100, 100, 150)
popupAvatarStroke.Thickness = 3
popupAvatarStroke.Parent = popupAvatar

-- Username dans le popup
local popupUsername = Instance.new("TextLabel")
popupUsername.Name = "PopupUsername"
popupUsername.Size = UDim2.new(1, 0, 0, 25)
popupUsername.Position = UDim2.new(0, 0, 0, 100)
popupUsername.BackgroundTransparency = 1
popupUsername.Text = "Username"
popupUsername.TextColor3 = Color3.fromRGB(255, 255, 255)
popupUsername.TextSize = 18
popupUsername.Font = Enum.Font.GothamBold
popupUsername.ZIndex = 52
popupUsername.Parent = popupContent

-- DisplayName dans le popup
local popupDisplayName = Instance.new("TextLabel")
popupDisplayName.Name = "PopupDisplayName"
popupDisplayName.Size = UDim2.new(1, 0, 0, 20)
popupDisplayName.Position = UDim2.new(0, 0, 0, 125)
popupDisplayName.BackgroundTransparency = 1
popupDisplayName.Text = "@username"
popupDisplayName.TextColor3 = Color3.fromRGB(150, 150, 170)
popupDisplayName.TextSize = 14
popupDisplayName.Font = Enum.Font.Gotham
popupDisplayName.ZIndex = 52
popupDisplayName.Parent = popupContent

-- Infos container
local popupInfoContainer = Instance.new("Frame")
popupInfoContainer.Size = UDim2.new(1, 0, 0, 80)
popupInfoContainer.Position = UDim2.new(0, 0, 0, 155)
popupInfoContainer.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
popupInfoContainer.BorderSizePixel = 0
popupInfoContainer.ZIndex = 52
popupInfoContainer.Parent = popupContent

local popupInfoContainerCorner = Instance.new("UICorner")
popupInfoContainerCorner.CornerRadius = UDim.new(0, 8)
popupInfoContainerCorner.Parent = popupInfoContainer

-- User ID
local popupUserIdLabel = Instance.new("TextLabel")
popupUserIdLabel.Size = UDim2.new(1, -20, 0, 25)
popupUserIdLabel.Position = UDim2.new(0, 10, 0, 10)
popupUserIdLabel.BackgroundTransparency = 1
popupUserIdLabel.Text = "User ID: ..."
popupUserIdLabel.TextColor3 = Color3.fromRGB(200, 200, 220)
popupUserIdLabel.TextSize = 14
popupUserIdLabel.Font = Enum.Font.Gotham
popupUserIdLabel.TextXAlignment = Enum.TextXAlignment.Left
popupUserIdLabel.ZIndex = 53
popupUserIdLabel.Parent = popupInfoContainer

-- Account Age
local popupAccountAge = Instance.new("TextLabel")
popupAccountAge.Name = "PopupAccountAge"
popupAccountAge.Size = UDim2.new(1, -20, 0, 25)
popupAccountAge.Position = UDim2.new(0, 10, 0, 35)
popupAccountAge.BackgroundTransparency = 1
popupAccountAge.Text = "Account Age: ... jours"
popupAccountAge.TextColor3 = Color3.fromRGB(200, 200, 220)
popupAccountAge.TextSize = 14
popupAccountAge.Font = Enum.Font.Gotham
popupAccountAge.TextXAlignment = Enum.TextXAlignment.Left
popupAccountAge.ZIndex = 53
popupAccountAge.Parent = popupInfoContainer

-- Date estimation
local popupCreationDate = Instance.new("TextLabel")
popupCreationDate.Name = "PopupCreationDate"
popupCreationDate.Size = UDim2.new(1, -20, 0, 25)
popupCreationDate.Position = UDim2.new(0, 10, 0, 55)
popupCreationDate.BackgroundTransparency = 1
popupCreationDate.Text = "Creation: ~..."
popupCreationDate.TextColor3 = Color3.fromRGB(150, 150, 170)
popupCreationDate.TextSize = 12
popupCreationDate.Font = Enum.Font.Gotham
popupCreationDate.TextXAlignment = Enum.TextXAlignment.Left
popupCreationDate.ZIndex = 53
popupCreationDate.Parent = popupInfoContainer

-- Fonction pour ouvrir le popup avec les infos d'un joueur
local function openUserPopup(plr)
    if not plr then return end

    -- Mettre à jour les infos
    popupAvatar.Image = Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size150x150)
    popupUsername.Text = plr.DisplayName
    popupDisplayName.Text = "@" .. plr.Name
    popupUserIdLabel.Text = "User ID: " .. tostring(plr.UserId)
    popupAccountAge.Text = "Account Age: " .. tostring(plr.AccountAge) .. " jours"

    -- Estimer la date de creation
    local creationDate = os.date("*t", os.time() - (plr.AccountAge * 86400))
    popupCreationDate.Text = "Creation: ~" .. string.format("%02d/%02d/%04d", creationDate.day, creationDate.month, creationDate.year)

    -- Afficher le popup avec animation
    userInfoPopup.Size = UDim2.new(0, 0, 0, 0)
    userInfoPopup.Visible = true
    TweenService:Create(userInfoPopup, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 350, 0, 280)
    }):Play()
end

-- Fonction pour creer une carte joueur
local function createPlayerCard(plr, index)
    local cardHeight = 70
    local cardY = (index - 1) * (cardHeight + 10)

    local card = Instance.new("TextButton")
    card.Name = "PlayerCard_" .. plr.Name
    card.Size = UDim2.new(1, 0, 0, cardHeight)
    card.Position = UDim2.new(0, 0, 0, cardY)
    card.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
    card.BorderSizePixel = 0
    card.Text = ""
    card.AutoButtonColor = false
    card.ZIndex = 4
    card.Parent = playersListContainer

    local cardCorner = Instance.new("UICorner")
    cardCorner.CornerRadius = UDim.new(0, 10)
    cardCorner.Parent = card

    local cardStroke = Instance.new("UIStroke")
    cardStroke.Color = Color3.fromRGB(50, 50, 60)
    cardStroke.Thickness = 2
    cardStroke.Parent = card

    -- Avatar du joueur
    local avatar = Instance.new("ImageLabel")
    avatar.Size = UDim2.new(0, 50, 0, 50)
    avatar.Position = UDim2.new(0, 10, 0.5, 0)
    avatar.AnchorPoint = Vector2.new(0, 0.5)
    avatar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
    avatar.BorderSizePixel = 0
    avatar.ZIndex = 5
    avatar.Parent = card

    local avatarCorner = Instance.new("UICorner")
    avatarCorner.CornerRadius = UDim.new(1, 0)
    avatarCorner.Parent = avatar

    -- Charger l'avatar
    spawn(function()
        local success, result = pcall(function()
            return Players:GetUserThumbnailAsync(plr.UserId, Enum.ThumbnailType.HeadShot, Enum.ThumbnailSize.Size100x100)
        end)
        if success then
            avatar.Image = result
        end
    end)

    -- DisplayName
    local displayName = Instance.new("TextLabel")
    displayName.Size = UDim2.new(1, -140, 0, 22)
    displayName.Position = UDim2.new(0, 70, 0, 15)
    displayName.BackgroundTransparency = 1
    displayName.Text = plr.DisplayName
    displayName.TextColor3 = Color3.fromRGB(255, 255, 255)
    displayName.TextSize = 16
    displayName.Font = Enum.Font.GothamBold
    displayName.TextXAlignment = Enum.TextXAlignment.Left
    displayName.TextTruncate = Enum.TextTruncate.AtEnd
    displayName.ZIndex = 5
    displayName.Parent = card

    -- @Username
    local username = Instance.new("TextLabel")
    username.Size = UDim2.new(1, -140, 0, 18)
    username.Position = UDim2.new(0, 70, 0, 37)
    username.BackgroundTransparency = 1
    username.Text = "@" .. plr.Name
    username.TextColor3 = Color3.fromRGB(150, 150, 170)
    username.TextSize = 13
    username.Font = Enum.Font.Gotham
    username.TextXAlignment = Enum.TextXAlignment.Left
    username.TextTruncate = Enum.TextTruncate.AtEnd
    username.ZIndex = 5
    username.Parent = card

    -- Indicateur "Vous" si c'est le joueur local
    if plr == player then
        local youBadge = Instance.new("TextLabel")
        youBadge.Size = UDim2.new(0, 40, 0, 20)
        youBadge.Position = UDim2.new(1, -55, 0.5, 0)
        youBadge.AnchorPoint = Vector2.new(0, 0.5)
        youBadge.BackgroundColor3 = Color3.fromRGB(60, 120, 60)
        youBadge.Text = "VOUS"
        youBadge.TextColor3 = Color3.fromRGB(255, 255, 255)
        youBadge.TextSize = 10
        youBadge.Font = Enum.Font.GothamBold
        youBadge.ZIndex = 5
        youBadge.Parent = card

        local youBadgeCorner = Instance.new("UICorner")
        youBadgeCorner.CornerRadius = UDim.new(0, 4)
        youBadgeCorner.Parent = youBadge
    else
        -- Fleche pour voir les infos
        local arrowIcon = Instance.new("TextLabel")
        arrowIcon.Size = UDim2.new(0, 30, 0, 30)
        arrowIcon.Position = UDim2.new(1, -40, 0.5, 0)
        arrowIcon.AnchorPoint = Vector2.new(0, 0.5)
        arrowIcon.BackgroundTransparency = 1
        arrowIcon.Text = ">"
        arrowIcon.TextColor3 = Color3.fromRGB(100, 100, 120)
        arrowIcon.TextSize = 20
        arrowIcon.Font = Enum.Font.GothamBold
        arrowIcon.ZIndex = 5
        arrowIcon.Parent = card
    end

    -- Animations hover
    card.MouseEnter:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(40, 40, 50)
        }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(100, 100, 150),
            Thickness = 2
        }):Play()
    end)

    card.MouseLeave:Connect(function()
        TweenService:Create(card, TweenInfo.new(0.2), {
            BackgroundColor3 = Color3.fromRGB(30, 30, 35)
        }):Play()
        TweenService:Create(cardStroke, TweenInfo.new(0.2), {
            Color = Color3.fromRGB(50, 50, 60),
            Thickness = 2
        }):Play()
    end)

    -- Clic pour ouvrir le popup
    card.MouseButton1Click:Connect(function()
        openUserPopup(plr)
    end)

    return card, cardHeight + 10
end

-- Fonction pour rafraichir la liste des joueurs
local function refreshPlayersList()
    -- Nettoyer l'ancienne liste
    for _, child in pairs(playersListContainer:GetChildren()) do
        child:Destroy()
    end

    -- Creer les cartes pour chaque joueur
    local players = Players:GetPlayers()
    local totalHeight = 0

    -- Mettre le joueur local en premier
    local index = 1
    local _, height = createPlayerCard(player, index)
    totalHeight = totalHeight + height
    index = index + 1

    -- Ajouter les autres joueurs
    for _, plr in pairs(players) do
        if plr ~= player then
            local _, height = createPlayerCard(plr, index)
            totalHeight = totalHeight + height
            index = index + 1
        end
    end

    -- Mettre a jour le compteur
    playerCountLabel.Text = #players .. " joueur" .. (#players > 1 and "s" or "")

    -- Mettre a jour la taille du container et du canvas
    playersListContainer.Size = UDim2.new(1, -30, 0, totalHeight)
    usersContent.CanvasSize = UDim2.new(0, 0, 0, usersYOffset + totalHeight + 20)
end

-- Rafraichir la liste quand un joueur rejoint ou quitte
Players.PlayerAdded:Connect(function()
    task.wait(0.5)
    if usersContent.Visible then
        refreshPlayersList()
    end
end)

Players.PlayerRemoving:Connect(function()
    task.wait(0.1)
    if usersContent.Visible then
        refreshPlayersList()
    end
end)

-- ==================== FIN SECTION USERS ====================

-- Bouton Visuals
local visualsButton = createCategoryButton("Visuals", 0, "👁️")
visualsButton.MouseButton1Click:Connect(function()
    visualsContent.Visible = true
    fovContent.Visible = false
    aimContent.Visible = false
    utilsContent.Visible = false
    usersContent.Visible = false
    TweenService:Create(visualsButton, TweenInfo.new(0.3), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    }):Play()
end)

-- Bouton FOV
local fovButton = createCategoryButton("FOV", 1, "🔭")
fovButton.MouseButton1Click:Connect(function()
    fovContent.Visible = true
    visualsContent.Visible = false
    aimContent.Visible = false
    utilsContent.Visible = false
    usersContent.Visible = false
    TweenService:Create(fovButton, TweenInfo.new(0.3), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    }):Play()
end)

-- Bouton AIM
local aimButton = createCategoryButton("AIM", 2, "🎯")
aimButton.MouseButton1Click:Connect(function()
    aimContent.Visible = true
    visualsContent.Visible = false
    fovContent.Visible = false
    utilsContent.Visible = false
    usersContent.Visible = false
    TweenService:Create(aimButton, TweenInfo.new(0.3), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    }):Play()
end)

-- Bouton UTILS
local utilsButton = createCategoryButton("UTILS", 3, "⚙️")
utilsButton.MouseButton1Click:Connect(function()
    utilsContent.Visible = true
    visualsContent.Visible = false
    fovContent.Visible = false
    aimContent.Visible = false
    usersContent.Visible = false
    TweenService:Create(utilsButton, TweenInfo.new(0.3), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    }):Play()
end)

-- Bouton USERS
local usersButton = createCategoryButton("USERS", 4, "👤")
usersButton.MouseButton1Click:Connect(function()
    usersContent.Visible = true
    visualsContent.Visible = false
    fovContent.Visible = false
    aimContent.Visible = false
    utilsContent.Visible = false
    TweenService:Create(usersButton, TweenInfo.new(0.3), {
        BackgroundColor3 = Color3.fromRGB(40, 40, 55)
    }):Play()

    -- Rafraichir la liste des joueurs quand on ouvre l'onglet
    refreshPlayersList()
end)

-- Fonction pour ouvrir le menu
local function openMenu()
    if isMenuOpen then return end
    isMenuOpen = true

    rainbowContainer.Visible = true
    blurEffect.Visible = true

    TweenService:Create(blurEffect, TweenInfo.new(0.3), {
        BackgroundTransparency = 0.5
    }):Play()

    TweenService:Create(rainbowContainer, TweenInfo.new(0.4, Enum.EasingStyle.Back, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 750, 0, 550)
    }):Play()
end

-- Fonction pour fermer le menu
local function closeMenu()
    if not isMenuOpen then return end
    isMenuOpen = false

    TweenService:Create(blurEffect, TweenInfo.new(0.3), {
        BackgroundTransparency = 1
    }):Play()

    local tween = TweenService:Create(rainbowContainer, TweenInfo.new(0.3, Enum.EasingStyle.Back, Enum.EasingDirection.In), {
        Size = UDim2.new(0, 0, 0, 0)
    })
    tween:Play()
    tween.Completed:Connect(function()
        rainbowContainer.Visible = false
        blurEffect.Visible = false
    end)
end

-- Toggle avec F8
UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed then return end
    if input.KeyCode == Enum.KeyCode.F8 then
        if isMenuOpen then
            closeMenu()
        else
            openMenu()
        end
    end
end)

-- Bouton fermer
closeButton.MouseButton1Click:Connect(function()
    closeMenu()
end)

-- Gestion des joueurs
Players.PlayerAdded:Connect(function(plr)
    plr.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if hitboxesEnabled and plr ~= player then createHitbox(char) end
        if usernamesEnabled and plr ~= player then createUsername(char) end
        if boxESPEnabled and plr ~= player then createBoxESP(char) end
    end)
end)

for _, plr in pairs(Players:GetPlayers()) do
    if plr.Character and plr ~= player then
        if hitboxesEnabled then createHitbox(plr.Character) end
        if usernamesEnabled then createUsername(plr.Character) end
        if boxESPEnabled then createBoxESP(plr.Character) end
    end

    plr.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if hitboxesEnabled and plr ~= player then createHitbox(char) end
        if usernamesEnabled and plr ~= player then createUsername(char) end
        if boxESPEnabled and plr ~= player then createBoxESP(char) end
    end)
end

-- Rendre draggable
local dragging
local dragInput
local dragStart
local startPos

local function update(input)
    local delta = input.Position - dragStart
    rainbowContainer.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
end

titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = rainbowContainer.Position

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

titleBar.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end

    -- Gestion du slider FOV Circle pendant le drag
    if isDraggingFOVCircle and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        updateFOVCircleSlider(input.Position.X)
    end
end)

-- Gestion de la fin du drag pour le slider FOV Circle
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        if isDraggingFOVCircle then
            isDraggingFOVCircle = false

            TweenService:Create(fovCircleSliderThumb, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Size = UDim2.new(0, 24, 0, 24)
            }):Play()
            TweenService:Create(fovCircleThumbGlow, TweenInfo.new(0.2, Enum.EasingStyle.Quad), {
                Size = UDim2.new(0, 32, 0, 32),
                BackgroundTransparency = 0.7
            }):Play()
        end
    end
end)

print("KalyScript charge avec succes! Appuyez sur F8 pour ouvrir/fermer")
