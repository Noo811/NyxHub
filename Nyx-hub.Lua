local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib("Nyx Hub 🌑", "DarkScene")

-- --- VARIABLES ---
local player = game.Players.LocalPlayer
_G.NyxDelay = 0.6
_G.BasePos = nil

-- --- ONGLETS ---
local Main = Window:NewTab("Main")
local PlayerTab = Window:NewTab("Joueur")

-- --- SECTION PRINCIPALE ---
local MainSection = Main:NewSection("Steal a Brainrot")

MainSection:NewButton("1. Enregistrer ma Base", "Sauvegarde ta position actuelle", function()
    if player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        _G.BasePos = player.Character.HumanoidRootPart.CFrame
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Nyx Hub", 
            Text = "Base enregistrée ! 🏠",
            Duration = 3
        })
    end
end)

MainSection:NewButton("2. Voler & TP (Éclair)", "Utilise l'éclair et rentre à la base", function()
    local char = player.Character
    local hrp = char:FindFirstChild("HumanoidRootPart")
    local tool = player.Backpack:FindFirstChild("Lightning") or char:FindFirstChild("Lightning")
    
    if tool and _G.BasePos then
        tool.Parent = char
        task.wait(0.1)
        tool:Activate()
        task.wait(_G.NyxDelay)
        hrp.CFrame = _G.BasePos
    else
        game:GetService("StarterGui"):SetCore("SendNotification", {
            Title = "Nyx Hub", 
            Text = "Manque l'Éclair ou la Base ! ❌",
            Duration = 3
        })
    end
end)

-- ✅ CORRIGÉ
MainSection:NewSlider("Délai de l'Éclair", "Ajuste selon ton ping", 0.1, 2, 0.6, function(s)
    _G.NyxDelay = s
end)

-- --- SECTION JOUEUR ---
local PlayerSection = PlayerTab:NewSection("Améliorations")

-- ✅ CORRIGÉ
PlayerSection:NewSlider("Vitesse (WalkSpeed)", "Cours plus vite", 16, 250, 16, function(s)
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = s
    end
end)

PlayerSection:NewButton("Reset Speed", "Vitesse normale", function()
    if player.Character and player.Character:FindFirstChild("Humanoid") then
        player.Character.Humanoid.WalkSpeed = 16
    end
end)
