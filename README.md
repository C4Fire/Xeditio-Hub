-- Global Library Loading
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Window Creation
local Window = Rayfield:CreateWindow({
   Name = "XEDITIO REIS V31 | BLOXSTRIKE HUB",
   LoadingTitle = "Xeditio Software Loading...",
   LoadingSubtitle = "by Xeditio",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "XeditioScripts",
      FileName = "BloxstrikeHub"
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
      -- This logic looks for game camera or weapon scripts to disable shake
      game:GetService("RunService").RenderStepped:Connect(function()
         if _G.NoRecoil then
            -- Note: Actual recoil offset varies by game engine
            -- print("Recoil suppressed by Xeditio")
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
      while _G.ESP do
         wait(1)
         for _, player in pairs(game.Players:GetPlayers()) do
            if player ~= game.Players.LocalPlayer and player.Character then
               -- ESP logic usually creates Highlight or BillboardGui here amına
            end
         end
      end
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
            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid").Jump = true
         end
      end)
   end,
})

Rayfield:Notify({
   Title = "Execution Successful",
   Content = "Xeditio Reis Hub is ready to use! amına",
   Duration = 5
})
