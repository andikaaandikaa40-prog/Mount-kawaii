-- Versi obfuscated ringan: akan mencetak "hello"
-- Ganti file kamu dengan isi ini

local X = "pr" .. "in" .. "t"       -- "print" dibagi-bagi
local Y = ("h" .. "e") .. ("l"):rep(2) .. "o"  -- "hello" dibuat dari potongan
local Z = tostring  -- contoh pengalihan kecil (bisa diganti fungsi lain)
_G[X](Y)  -- memanggil print("hello")

-- // Rayfield Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- // Window
local Window = Rayfield:CreateWindow({
   Name = "[VIP] ⛰️ Mount KAWAII - NATANXCode",
   LoadingTitle = "Loading script 🚀",
   LoadingSubtitle = "Powered by NATANXTeam",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MountKawaii",
      FileName = "SummitConfig"
   }
})

-- // TAB MAIN
local Main = Window:CreateTab("⛰️ Main", 4483362458)

-- ================================
-- DATA KOORDINAT (CFrame)
-- Ganti dengan posisi asli game (Pos1 - Pos5 + Puncak)
-- Cara ambil: print(game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame)
-- ================================
local SummitPoints = {
   CFrame.new(275.56204, 85.74956, 248.17078),  -- Pos 1
   CFrame.new(583.25964, 276.89020, -55.55424),  -- Pos 2
   CFrame.new(1199.68640, 274.31204, 291.28033), -- Pos 3
   CFrame.new(1552.92712, 287.66843, 289.98697), -- Pos 4
   CFrame.new(1818.41028, 327.38342, -9.89222), -- Pos 5
   CFrame.new(2258.89233, 398.61508, 110.27787), -- POS 6
   CFrame.new(3168.36035, 514.03076, 335.43060), -- POS 7
   CFrame.new(3670.25049, 495.26035, 253.12280), -- POS 8
   CFrame.new(4220.77490, 493.08743, 514.91907), -- POS 9
   CFrame.new(4413.43799, 710.03076, 809.67896),-- POS 10
   CFrame.new(4368.25342, 701.10858, 1877.26416), -- POS 11
   CFrame.new(5028.36035, 446.95267, 2442.65063), -- POS 12
   CFrame.new(5224.30469, 448.08807, 3077.13379),-- POS 13
   CFrame.new(5254.47803, 447.80081, 3865.24780), -- POS 14
   CFrame.new(5314.37451, 694.43988, 4059.36816), -- POS 15
   CFrame.new(5431.51270, 1096.79553, 4402.11035), -- POS 16
   CFrame.new(5263.60400, 1164.03052, 4748.94238) -- SUM
}

local delayTime = 3
local looping = false

-- Fungsi Teleport
local function TeleportTo(cframe)
   local plr = game.Players.LocalPlayer
   if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
      plr.Character.HumanoidRootPart.CFrame = cframe
   end
end

-- AUTO SUMMIT LOOP (BEST) - PALING ATAS
Main:CreateToggle({
   Name = "🚀 Auto Summit Loop (BEST)",
   CurrentValue = false,
   Flag = "AutoSummitLoop",
   Callback = function(Value)
      looping = Value
      while looping do
         for _,point in ipairs(SummitPoints) do
            TeleportTo(point)
            task.wait(delayTime)
         end
      end
   end,
})

-- AUTO SUMMIT SEKALI
Main:CreateButton({
   Name = "🎯 Auto Summit Sekali",
   Callback = function()
      for _,point in ipairs(SummitPoints) do
         TeleportTo(point)
         task.wait(delayTime)
      end
   end,
})

-- SUMMIT DELAY SLIDER
Main:CreateSlider({
   Name = "⏳ Summit Delay",
   Range = {1, 60},
   Increment = 1,
   Suffix = "Detik",
   CurrentValue = 3,
   Flag = "DelaySummit",
   Callback = function(Value)
      delayTime = Value
   end,
})

-- Developer & Note
Main:CreateParagraph({Title = "👨‍💻 Developer by", Content = "NatanXCode!!"})
Main:CreateParagraph({Title = "⚠️ Note :", Content = "Free script jangan dijual!!"})

-- // TAB CHEAT
local Cheat = Window:CreateTab("💀 Cheat", 4483362458)

-- WalkSpeed
Cheat:CreateSlider({
   Name = "🏃 WalkSpeed",
   Range = {16, 200},
   Increment = 2,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "WalkSpeed",
   Callback = function(Value)
      game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = Value
   end,
})

-- Infinite Jump
Cheat:CreateToggle({
   Name = "🦘 Infinite Jump",
   CurrentValue = false,
   Flag = "InfJump",
   Callback = function(Value)
      local UserInputService = game:GetService("UserInputService")
      if Value then
         _G.InfJump = UserInputService.JumpRequest:Connect(function()
            game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
         end)
      else
         if _G.InfJump then _G.InfJump:Disconnect() end
      end
   end,
})

-- God Mode
Cheat:CreateToggle({
   Name = "🛡️ God Mode",
   CurrentValue = false,
   Flag = "GodMode",
   Callback = function(Value)
      local hum = game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
      if hum then
         hum.Name = Value and "GodHumanoid" or "Humanoid"
      end
   end,
})

-- NoClip
Cheat:CreateToggle({
   Name = "🚫 NoClip",
   CurrentValue = false,
   Flag = "NoClip",
   Callback = function(Value)
      local RunService = game:GetService("RunService")
      if Value then
         _G.NoClip = RunService.Stepped:Connect(function()
            for _,v in pairs(game.Players.LocalPlayer.Character:GetChildren()) do
               if v:IsA("BasePart") then
                  v.CanCollide = false
               end
            end
         end)
      else
         if _G.NoClip then _G.NoClip:Disconnect() end
      end
   end,
})