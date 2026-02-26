-- [[ CONFIGURATION ]]
local AllowedIDs = {
    12345678, -- Твой ID
    1,        -- Пример ID
}

local MainScriptURL = "https://raw.githubusercontent.com/Ragalic/Ragalic1/refs/heads/main/Thunder.lua"
local Player = game:GetService("Players").LocalPlayer
local UserID = Player.UserId

-- [[ GUI CREATION ]]
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "ThunderAuthSystem"

local MainFrame = Instance.new("Frame", ScreenGui)
MainFrame.Size = UDim2.new(0, 350, 0, 350)
MainFrame.Position = UDim2.new(0.5, -175, 0.5, -175)
MainFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
MainFrame.BorderSizePixel = 0
MainFrame.ClipsDescendants = true

local UICorner = Instance.new("UICorner", MainFrame)
UICorner.CornerRadius = UDim.new(0, 15)

-- Фоновая молния
local BackgroundImage = Instance.new("ImageLabel", MainFrame)
BackgroundImage.Size = UDim2.new(1, 0, 1, 0)
BackgroundImage.Image = "rbxassetid://10575307015"
BackgroundImage.BackgroundTransparency = 1
BackgroundImage.ImageTransparency = 0.5
BackgroundImage.ScaleType = Enum.ScaleType.Crop

-- Затемнение для читаемости текста
local Overlay = Instance.new("Frame", MainFrame)
Overlay.Size = UDim2.new(1, 0, 1, 0)
Overlay.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
Overlay.BackgroundTransparency = 0.3
Overlay.ZIndex = 1

-- Элементы интерфейса
local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 60)
Title.Text = "THUNDER AUTH"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 22
Title.BackgroundTransparency = 1
Title.ZIndex = 2

local StatusLabel = Instance.new("TextLabel", MainFrame)
StatusLabel.Size = UDim2.new(1, 0, 0, 30)
StatusLabel.Position = UDim2.new(0, 0, 0.25, 0)
StatusLabel.Font = Enum.Font.GothamMedium
StatusLabel.TextSize = 16
StatusLabel.BackgroundTransparency = 1
StatusLabel.ZIndex = 2

local IDLabel = Instance.new("TextLabel", MainFrame)
IDLabel.Size = UDim2.new(1, 0, 0, 20)
IDLabel.Position = UDim2.new(0, 0, 0.4, 0)
IDLabel.Text = "Ваш ID: " .. UserID
IDLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
IDLabel.Font = Enum.Font.Gotham
IDLabel.TextSize = 14
IDLabel.BackgroundTransparency = 1
IDLabel.ZIndex = 2

local TGLabel = Instance.new("TextLabel", MainFrame)
TGLabel.Size = UDim2.new(1, 0, 0, 30)
TGLabel.Position = UDim2.new(0, 0, 0.55, 0)
TGLabel.Text = "Получить ключ: Телеграм @Akirra4"
TGLabel.TextColor3 = Color3.fromRGB(0, 170, 255)
TGLabel.Font = Enum.Font.GothamBold
TGLabel.TextSize = 14
TGLabel.BackgroundTransparency = 1
TGLabel.ZIndex = 2

local ActionButton = Instance.new("TextButton", MainFrame)
ActionButton.Size = UDim2.new(0, 240, 0, 50)
ActionButton.Position = UDim2.new(0.5, -120, 0.75, 0)
ActionButton.TextColor3 = Color3.fromRGB(255, 255, 255)
ActionButton.Font = Enum.Font.GothamBold
ActionButton.TextSize = 14
ActionButton.ZIndex = 2
Instance.new("UICorner", ActionButton).CornerRadius = UDim.new(0, 8)

-- [[ LOGIC: АВТО-ПРОВЕРКА ]]
local function CheckAuthorization()
    local authorized = false
    for _, id in pairs(AllowedIDs) do
        if UserID == id then
            authorized = true
            break
        end
    end
    return authorized
end

local function UpdateUI()
    local isAuthorized = CheckAuthorization()
    if isAuthorized then
        StatusLabel.Text = "Статус: Доступ разрешен ✅"
        StatusLabel.TextColor3 = Color3.fromRGB(0, 255, 127)
        ActionButton.Text = "ЗАПУСТИТЬ ТУТ"
        ActionButton.BackgroundColor3 = Color3.fromRGB(0, 120, 255)
    else
        StatusLabel.Text = "Статус: Доступ ограничен ❌"
        StatusLabel.TextColor3 = Color3.fromRGB(255, 85, 85)
        ActionButton.Text = "СКОПИРОВАТЬ ID"
        ActionButton.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end
end

-- Кнопка действия
ActionButton.MouseButton1Click:Connect(function()
    if CheckAuthorization() then
        ActionButton.Text = "ЗАГРУЗКА..."
        wait(0.5)
        ScreenGui:Destroy()
        -- ЗАГРУЗКА ТВОЕГО СКРИПТА
        loadstring(game:HttpGet(MainScriptURL))()
    else
        setclipboard(tostring(UserID))
        ActionButton.Text = "ID СКОПИРОВАН!"
        spawn(function()
            wait(2)
            UpdateUI()
        end)
    end
end)

-- Запуск начального обновления
UpdateUI()
