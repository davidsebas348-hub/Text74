--== Noclip Automático Toggle ==--
local Players = game:GetService("Players")
local plr = Players.LocalPlayer
local RunService = game:GetService("RunService")

-- Guardamos estado global
if _G.NoclipActivo == nil then
    _G.NoclipActivo = false
end

-- Cambiamos estado
_G.NoclipActivo = not _G.NoclipActivo

-- Guardamos la conexión para poder desconectarla
if not _G.NoclipConn then
    _G.NoclipConn = nil
end

local function activateNoclip()
    if _G.NoclipConn then return end  -- Evita duplicar
    _G.NoclipConn = RunService.Stepped:Connect(function()
        if not _G.NoclipActivo then
            _G.NoclipConn:Disconnect()
            _G.NoclipConn = nil
            return
        end
        local char = plr.Character
        if char then
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.CanCollide = false
                end
            end
        end
    end)
end

if _G.NoclipActivo then
    print("Noclip ACTIVADO ✅")
    activateNoclip()
else
    print("Noclip DESACTIVADO ❌")
    if _G.NoclipConn then
        _G.NoclipConn:Disconnect()
        _G.NoclipConn = nil
    end
end

-- Reinicia noclip si reaparece el personaje
plr.CharacterAdded:Connect(function(char)
    task.wait(0.1)
    if _G.NoclipActivo then
        activateNoclip()
    end
end)
