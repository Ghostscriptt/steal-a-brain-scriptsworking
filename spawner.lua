-- Kütüphane linki düzeltildi (Kavo Library kullanıldı)
local Library = loadstring(game:HttpGet("https://githubusercontent.com"))()
local Window = Library.CreateLib("Brainot Control - Steal a Brain", "DarkTheme")

local Tab = Window:NewTab("Ana Menü")
local Section = Tab:NewSection("Spawn & Duplicate")

-- 1. SEÇMELİ SPAWN VE MUTASYON
local selectedBrainot = "Common Brainot"
local selectedMutation = "None"

Section:NewTextBox("Brainot Adı", "Örn: Golden Brainot", function(text)
    selectedBrainot = text
end)

Section:NewDropdown("Mutasyon Seç", "Görsel mutasyon ekler", {"None", "Shiny", "Giant", "Negative", "Golden"}, function(value)
    selectedMutation = value
end)

Section:NewButton("Brainot Spawn Et", "Seçilen Brainot'u yanına getirir", function()
    local source = game:GetService("ReplicatedStorage"):FindFirstChild(selectedBrainot, true) or game.Workspace:FindFirstChild(selectedBrainot, true)
    if source then
        local clone = source:Clone()
        clone.Parent = game.Workspace
        clone:MoveTo(game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 10, 0))
        
        if selectedMutation ~= "None" then
            local tag = Instance.new("StringValue")
            tag.Name = "Mutation"
            tag.Value = selectedMutation
            tag.Parent = clone
        end
    else
        print("Brainot bulunamadı: " .. selectedBrainot)
    end
end)

-- 2. DUPLICATE (ELİNDEKİNİ KOPYALA)
Section:NewButton("Elimdekini Kopyala (x5)", "Elinde tuttuğun şeyi 5 tane yapar", function()
    local char = game.Players.LocalPlayer.Character
    local tool = char:FindFirstChildOfClass("Tool")
    
    if tool then
        for i = 1, 5 do
            local clone = tool:Clone()
            clone.Parent = game.Workspace
            clone:MoveTo(char.HumanoidRootPart.Position + Vector3.new(i*3, 5, 0))
        end
    else
        print("Lütfen elinize bir Brainot alın!")
    end
end)
