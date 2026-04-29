local Library = loadstring(game:HttpGet("https://githubusercontent.com"))() -- Kolay kullanım için hazır kütüphane
local Window = Library:CreateWindow("Brainot Control", "Steal a Brain", 10044538000)

local Tab = Window:CreateTab("Ana Menü")

-- 1. SEÇMELİ SPAWN VE MUTASYON
Tab:CreateLabel("Spawn Ayarları")
local selectedBrainot = "Common Brainot"
local selectedMutation = "None"

Tab:CreateInput("Brainot Adı", "Örn: Golden Brainot", function(text)
    selectedBrainot = text
end)

Tab:CreateDropdown("Mutasyon Seç", {"None", "Shiny", "Giant", "Negative", "Golden"}, function(value)
    selectedMutation = value
end)

Tab:CreateButton("Brainot Spawn Et", function()
    local source = game:GetService("ReplicatedStorage"):FindFirstChild(selectedBrainot, true) or game.Workspace:FindFirstChild(selectedBrainot, true)
    if source then
        local clone = source:Clone()
        clone.Parent = game.Workspace
        clone:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 10, 0))
        -- Efekt ve Mutasyon Etiketi Ekleme (Görsel)
        if selectedMutation ~= "None" then
            local tag = Instance.new("StringValue")
            tag.Name = "Mutation"
            tag.Value = selectedMutation
            tag.Parent = clone
        end
        print(selectedBrainot .. " (" .. selectedMutation .. ") Spawn Edildi!")
    else
        print("Brainot Bulunamadı!")
    end
end)

-- 2. DUPLICATE (EFEKTLERLE BERABER)
Tab:CreateLabel("Kopyalama")
Tab:CreateButton("Elimdeki Brainot'u Kopyala (x5)", function()
    local char = game.Players.LocalPlayer.Character
    local tool = char:FindFirstChildOfClass("Tool") -- Elinde tuttuğun eşyayı bulur
    
    if tool then
        for i = 1, 5 do
            local clone = tool:Clone()
            clone.Parent = game.Workspace
            clone:MoveTo(char.HumanoidRootPart.Position + Vector3.new(i*3, 2, 0))
            -- Efektleri (ParticleEmitter vb.) korur
        end
    else
        print("Lütfen bir Brainot tutun!")
    end
end)

Tab:CreateLabel("Görünüm")
Tab:CreateButton("Menüyü Kapat", function()
    Library:Destroy()
end)
