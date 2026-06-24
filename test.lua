-- Murder Mystery 2 Wallhack Script (LocalScript)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer

-- Create highlight container
local highlights = Instance.new("Folder")
highlights.Name = "Highlights"
highlights.Parent = LocalPlayer

-- Function to update highlights
local function updateHighlights()
    for _, player in pairs(Players:GetPlayers()) do
        if player == LocalPlayer then continue end
        local char = player.Character
        if not char or not char.PrimaryPart then continue end
        
        local hl = highlights:FindFirstChild(player.Name)
        if not hl then
            hl = Instance.new("Highlight")
            hl.Name = player.Name
            hl.Parent = highlights
            hl.Adornee = char
            hl.FillTransparency = 0.3
            hl.OutlineTransparency = 0.1
        end
        hl.Adornee = char
        
        -- Check if murderer (detect by holding knife or specific tag)
        local isMurderer = false
        for _, tool in pairs(char:GetChildren()) do
            if tool:IsA("Tool") and (tool.Name:lower():find("knife") or tool.Name:lower():find("dagger")) then
                isMurderer = true
                break
            end
        end
        -- Alternative: check for Murderer tag if game uses it
        if char:FindFirstChild("MurdererTag") then isMurderer = true end
        
        if isMurderer then
            hl.FillColor = Color3.new(1, 0, 0)   -- Red
            hl.OutlineColor = Color3.new(1, 0, 0)
        else
            hl.FillColor = Color3.new(0, 1, 0)   -- Green
            hl.OutlineColor = Color3.new(0, 1, 0)
        end
    end
    
    -- Clean up deleted players
    for _, hl in pairs(highlights:GetChildren()) do
        if not Players:FindFirstChild(hl.Name) then
            hl:Destroy()
        end
    end
end

-- Run every frame
RunService.RenderStepped:Connect(updateHighlights)

-- Also run when players join/leave
Players.PlayerAdded:Connect(updateHighlights)
Players.PlayerRemoving:Connect(updateHighlights)
