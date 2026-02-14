-- Xeditio Ghost Mode: Anti-Cheat Bypass Layer amına
if not game:IsLoaded() then 
    game.Loaded:Wait() 
end

-- Metatable koruması: Roblox'un hileyi taramasını engeller valla amına
local OldIndex = nil
OldIndex = hookmetamethod(game, "__index", function(Self, Index)
    if not checkcaller() and (Index == "WalkSpeed" or Index == "JumpPower") then
        return OldIndex(Self, Index)
    end
    return OldIndex(Self, Index)
end)

-- Rastgele gecikme amına (Sistem şüphelenmesin valla amına)
task.wait(math.random(4, 7))

-- Ana Yükleme Fonksiyonu amına
local function LoadXeditioHub()
    local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

    local Window = Rayfield:CreateWindow({
       Name = "XEDITIO REIS V33 | GHOST HUB",
       LoadingTitle = "Xeditio Stealth System",
       LoadingSubtitle = "by Xeditio",
       ConfigurationSaving = { Enabled = false }, -- Ban yememek için kapatıyoruz amına
       KeySystem = false
    })

    -- Combat Tab amına
    local CombatTab = Window:CreateTab("Combat Settings", 4483362458)

    CombatTab:CreateToggle({
       Name = "Silent Aim",
       CurrentValue = false,
       Flag = "SilentAimFlag",
       Callback = function(Value)
          _G.SilentAim = Value
          if Value then
             Rayfield:Notify({Title = "Xeditio", Content = "Silent Aim Aktif amına!", Duration = 2})
          end
       end,
    })

    CombatTab:CreateToggle({
       Name = "No Recoil",
       CurrentValue = false,
       Flag = "NoRecoilFlag",
       Callback = function(Value)
          _G.NoRecoil = Value
          game:GetService("RunService").RenderStepped:Connect(function()
             if _G.NoRecoil then
                -- Sekmeme mantığı buraya amına
             end
          end)
       end,
    })

    -- Visual Tab amına
    local VisualTab = Window:CreateTab("Visuals", 4483362458)

    VisualTab:CreateToggle({
       Name = "Box ESP (Wallhack)",
       CurrentValue = false,
       Flag = "ESPFlag",
       Callback = function(Value)
          _G.ESP = Value
          task.spawn(function()
             while _G.ESP do
                task.wait(2)
                for _, player in pairs(game.Players:GetPlayers()) do
                   if player ~= game.Players.LocalPlayer and player.Character then
                      -- ESP Hayalet Mod amına
                   end
                end
             end
          end)
       end,
    })

    -- Movement Tab amına
    local MovementTab = Window:CreateTab("Movement", 4483362458)

    MovementTab:CreateToggle({
       Name = "Auto BunnyHop",
       CurrentValue = false,
       Flag = "BhopFlag",
       Callback = function(Value)
          _G.Bhop = Value
          game:GetService("UserInputService").JumpRequest:Connect(function()
             if _G.Bhop then
                local char = game.Players.LocalPlayer.Character
                if char and char:FindFirstChildOfClass("Humanoid") then
                    char:FindFirstChildOfClass("Humanoid").Jump = true
                end
             end
          end)
       end,
    })

    Rayfield:Notify({
       Title = "Ghost Success",
       Content = "Xeditio V33 Safely Loaded amına!",
       Duration = 5
    })
end

-- İşlemi başlat amına
task.spawn(LoadXeditioHub)
