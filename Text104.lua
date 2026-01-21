--// TELETRANSPORTAR TOUCHPARTS A NOSOTROS
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local LocalPlayer = Players.LocalPlayer

-- Configuración
local followDistance = Vector3.new(0, 3, 0) -- arriba de nosotros

-- Función para teletransportar y modificar TouchPart
local function setupTouchPart(part)
    if part.Name:lower() ~= "touchpart" then return end
    if part:FindFirstChild("TPSetupDone") then return end -- evitar duplicar

    -- Marcar que ya fue configurado
    local marker = Instance.new("BoolValue")
    marker.Name = "TPSetupDone"
    marker.Parent = part

    -- Hacer invisible y sin colisiones
    part.Transparency = 1
    part.CanCollide = false
    part.Anchored = false

    -- Loop para seguir al jugador
    RunService.RenderStepped:Connect(function()
        local hrp = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if hrp and part.Parent then
            part.CFrame = CFrame.new(hrp.Position + followDistance)
        end
    end)
end

-- Detectar TouchParts existentes
for _, obj in ipairs(Workspace:GetDescendants()) do
    if obj:IsA("BasePart") and obj.Name:lower() == "touchpart" then
        setupTouchPart(obj)
    end
end

-- Detectar TouchParts nuevos
Workspace.DescendantAdded:Connect(function(obj)
    task.wait(0.05)
    if obj:IsA("BasePart") and obj.Name:lower() == "touchpart" then
        setupTouchPart(obj)
    end
end)
