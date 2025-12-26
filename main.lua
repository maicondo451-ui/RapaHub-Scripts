-- RAPA HUB - VERSÃO ULTRA COMPATÍVEL (DELTA)
repeat task.wait() until game:IsLoaded()

local player = game.Players.LocalPlayer
local coreGui = game:GetService("CoreGui")
local runService = game:GetService("RunService")
local userInputService = game:GetService("UserInputService")
local virtualUser = game:GetService("VirtualUser")

-- Limpar versões antigas para não travar
if coreGui:FindFirstChild("RapaHubGui") then coreGui.RapaHubGui:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RapaHubGui"
ScreenGui.Parent = coreGui
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

-- --- BOTÃO FLUTUANTE (CÍRCULO PRETO COM RAIO) ---
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Parent = ScreenGui
ToggleBtn.Size = UDim2.new(0, 55, 0, 55)
ToggleBtn.Position = UDim2.new(0.1, 0, 0.1, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
ToggleBtn.Text = "⚡"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 0)
ToggleBtn.TextSize = 35
ToggleBtn.Active = true
ToggleBtn.Draggable = true -- Podes mover pelo ecrã

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(1, 0)
BtnCorner.Parent = ToggleBtn

-- --- PAINEL PRINCIPAL ---
local MainFrame = Instance.new("Frame")
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.Position = UDim2.new(0.5, -100, 0.3, 0)
MainFrame.Size = UDim2.new(0, 210, 0, 260)
MainFrame.Visible = true
MainFrame.Active = true
MainFrame.Draggable = true
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 12)

-- Abrir/Fechar ao clicar no Raio
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
Title.Text = "RAPA HUB"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 22
Title.Font = Enum.Font.GothamBold
Instance.new("UICorner", Title).CornerRadius = UDim.new(0, 12)

local Container = Instance.new("ScrollingFrame")
Container.Parent = MainFrame
Container.Position = UDim2.new(0, 5, 0, 50)
Container.Size = UDim2.new(1, -10, 1, -55)
Container.BackgroundTransparency = 1
Container.CanvasSize = UDim2.new(0, 0, 1.5, 0)
Container.ScrollBarThickness = 0
Instance.new("UIListLayout", Container).Padding = UDim.new(0, 6)

-- Criador de Botões (Verde/Cinza)
local function CreateBtn(text, func)
    local b = Instance.new("TextButton")
    local active = false
    b.Size = UDim2.new(1, 0, 0, 45)
    b.BackgroundColor3 = Color3.fromRGB(100, 100, 100) -- Cinza inicial
    b.Text = text
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.Font = Enum.Font.GothamBold
    b.Parent = Container
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 8)

    b.MouseButton1Click:Connect(function()
        active = not active
        b.BackgroundColor3 = active and Color3.fromRGB(0, 180, 0) or Color3.fromRGB(100, 100, 100)
        func(active)
    end)
end

-- 1. AFK V5 (Anti-Kick + Pulo 2s)
CreateBtn("AFK V5", function(state)
    _G.AFKV5 = state
    spawn(function()
        while _G.AFKV5 do
            virtualUser:CaptureController()
            virtualUser:ClickButton2(Vector2.new())
            if player.Character and player.Character:FindFirstChild("Humanoid") then
                player.Character.Humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
            end
            task.wait(2)
        end
    end)
end)

-- 2. JUMP (VOAR / INFINITO)
local JumpConn
CreateBtn("JUMP (VOAR)", function(state)
    _G.InfJump = state
    if state then
        JumpConn = userInputService.JumpRequest:Connect(function()
            if _G.InfJump and player.Character then
                player.Character:FindFirstChildOfClass("Humanoid"):ChangeState(Enum.HumanoidStateType.Jumping)
            end
        end)
    else
        if JumpConn then JumpConn:Disconnect() end
    end
end)

-- 3. AUTO CLICKER (INSTANTÂNEO)
CreateBtn("AUTO CLICKER", function(state)
    _G.Clicking = state
    spawn(function()
        while _G.Clicking do
            virtualUser:Button1Down(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(0.001)
            virtualUser:Button1Up(Vector2.new(0,0), workspace.CurrentCamera.CFrame)
            task.wait(0.001)
        end
    end)
end)

-- NOTIFICAÇÃO
game:GetService("StarterGui"):SetCore("SendNotification", {
    Title = "RAPA HUB";
    Text = "ATUALIZAÇÃO CONCLUÍDA";
    Duration = 5;
})
