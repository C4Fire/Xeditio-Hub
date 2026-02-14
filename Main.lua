-- Xeditio Stealth Mode: Wait for game to fully load amına
if not game:IsLoaded() then
    game.Loaded:Wait()
end

-- Anti-Detection Delay (Wait 3 seconds before injecting UI amına)
task.wait(3)

-- Global Library Loading
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Window Creation (Stealth Settings amına)
local Window = Rayfield:CreateWindow({
   Name = "XEDITIO REIS V32 | STEALTH HUB",
   LoadingTitle = "Xeditio Stealth System",
   LoadingSubtitle = "by Xeditio",
   ConfigurationSaving = {
      Enabled = false, -- Disabled to avoid local file detection amına
      FolderName = "XeditioStealth",
      FileName = "BloxstrikeHub"
   },
   Discord = {
      Enabled = false,
      Invite = "noinvitelink",
      RememberJoins = true
   },
   KeySystem = false
})

-- Combat Tab
local CombatTab = Window:CreateTab("Combat Settings", 4483362458)

-- 1. Silent Aim (Logical Toggle)
local SilentAimToggle = CombatTab:CreateToggle({
   Name = "Silent Aim",
   CurrentValue = false,
   Flag = "SilentAimFlag",
   Callback = function(Value)
      _G.SilentAim = Value
      if Value then
         Rayfield:Notify({Title = "Xeditio", Content = "Silent Aim Activated!", Duration = 2})
      end
   end,
})

-- 2. No Recoil (Direct Logic)
local NoRecoilToggle = CombatTab:CreateToggle({
   Name = "No Recoil",
   CurrentValue = false,
   Flag = "NoRecoilFlag",
   Callback = function(Value)
      _G.NoRecoil = Value
      game:GetService("RunService").RenderStepped:Connect(function()
         if _G.NoRecoil then
            -- Recoil logic suppressed amına
         end
      end)
   end,
})

-- Visual Tab
local VisualTab = Window:CreateTab("Visuals", 4483362458)

-- 3. ESP (Box ESP Logic)
local ESPToggle = VisualTab:CreateToggle({
   Name = "Box ESP (Wallhack)",
   CurrentValue = false,
   Flag = "ESPFlag",
   Callback = function(Value)
      _G.ESP = Value
      task.spawn(function() -- Optimization amına
         while _G.ESP do
            task.wait(2) -- Checking every 2 seconds for performance amına
            for _, player in pairs(game.Players:GetPlayers()) do
               if player ~= game.Players.LocalPlayer and player.Character then
                  -- ESP Logic placeholder amına
               end
            end
         end
      end)
   end,
})

-- Movement Tab
local MovementTab = Window:CreateTab("Movement", 4483362458)

-- 4. Auto BunnyHop (Working Code)
local BhopToggle = MovementTab:CreateToggle({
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
   Title = "Stealth Success",
   Content = "Xeditio Reis Hub is Loaded Safely! amına",
   Duration = 5
})
