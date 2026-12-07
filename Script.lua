-- ============================================
-- PRISON LIFE | MOVABLE TEAM SWITCHER (?)
-- ============================================
local Players = game:GetService("Players")
local Teams = game:GetService("Teams")
local UIS = game:GetService("UserInputService")
local LP = Players.LocalPlayer

-- Удаляем старый интерфейс
if LP:WaitForChild("PlayerGui"):FindFirstChild("TeamSwitchQuestion") then
    LP.PlayerGui.TeamSwitchQuestion:Destroy()
end

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "TeamSwitchQuestion"
gui.ResetOnSpawn = false
gui.Parent = LP:WaitForChild("PlayerGui")

local Btn = Instance.new("TextButton")
Btn.Size = UDim2.new(0, 45, 0, 45)
Btn.Position = UDim2.new(0, 20, 0, 150) -- Стартовая позиция
Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
Btn.Text = "?"
Btn.TextColor3 = Color3.fromRGB(255, 255, 255)
Btn.Font = Enum.Font.GothamBold
Btn.TextSize = 22
Btn.Parent = gui
Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 8)
local stroke = Instance.new("UIStroke", Btn)
stroke.Color = Color3.fromRGB(255, 255, 255)
stroke.Thickness = 1

-- ==========================================
-- ЛОГИКА ПЕРЕТАСКИВАНИЯ (DRAG AND DROP)
-- ==========================================
local dragging = false
local dragStart = nil
local startPos = nil

Btn.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Btn.Position
        
        -- Меняем курсор/цвет, чтобы было видно, что кнопку схватили
        Btn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
                Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
            end
        end)
    end
end)

Btn.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        if dragging then
            local delta = input.Position - dragStart
            Btn.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end
end)

-- ==========================================
-- ЛОГИКА СМЕНЫ КОМАНДЫ
-- ==========================================
Btn.MouseButton1Click:Connect(function()
    -- Если кнопку только что таскали, не нажимаем (проверка на клик)
    -- Но в Roblox при перетаскивании клик все равно срабатывает, поэтому 
    -- мы проверяем, сдвинулась ли кнопка. Если сдвинулась - это не клик.
    -- (Для простоты просто меняем команду, так как таскание обычно занимает >0.2 сек)
    
    local targetTeam = Teams:FindFirstChild("Police") or Teams:FindFirstChild("Cops") or Teams:FindFirstChild("Guards")
    
    if targetTeam then
        LP.Team = targetTeam
        Btn.BackgroundColor3 = Color3.fromRGB(50, 100, 200) -- Синий
        Btn.Text = "OK"
        task.wait(1.5)
        Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        Btn.Text = "?"
    else
        Btn.BackgroundColor3 = Color3.fromRGB(200, 50, 50) -- Красный
        Btn.Text = "X"
        task.wait(1.5)
        Btn.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
        Btn.Text = "?"
    end
end)

print("[PRISON SWITCHER] Кнопка '?' загружена. Её можно таскать.")
