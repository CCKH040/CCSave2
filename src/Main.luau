-- CCSave2 initial executor-side controller. Use only on experiences you own or are authorized to archive.
-- Requires an independently installed saveinstance function; does not download or execute remote code.
local Players = game:GetService("Players")
local player = Players.LocalPlayer
assert(player, "CCSave2 requires a local player")
local gui = Instance.new("ScreenGui")
gui.Name = "CCSave2"; gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")
local panel = Instance.new("Frame")
panel.Size = UDim2.fromOffset(340, 300); panel.Position = UDim2.new(0.5,-170,0.5,-150)
panel.BackgroundColor3 = Color3.fromRGB(27,31,43); panel.Parent = gui
Instance.new("UICorner",panel).CornerRadius = UDim.new(0,12)
local layout = Instance.new("UIListLayout",panel)
layout.Padding = UDim.new(0,8); layout.HorizontalAlignment = Enum.HorizontalAlignment.Center
local function label(text)
 local t=Instance.new("TextLabel"); t.Size=UDim2.new(1,-20,0,30); t.BackgroundTransparency=1
 t.TextColor3=Color3.new(1,1,1); t.Font=Enum.Font.Gotham; t.TextSize=14; t.Text=text; t.Parent=panel; return t
end
label("CCSave2 | Export")
local status=label("Idle")
local function toggle(title, initial)
 local state=initial
 local b=Instance.new("TextButton"); b.Size=UDim2.new(1,-24,0,32)
 b.BackgroundColor3=Color3.fromRGB(55,65,85); b.TextColor3=Color3.new(1,1,1)
 b.Font=Enum.Font.Gotham; b.TextSize=13; b.Parent=panel
 local function refresh() b.Text=title..": "..(state and "ON" or "OFF") end
 refresh(); b.Activated:Connect(function() state=not state; refresh() end)
 return function() return state end
end
local terrain=toggle("Include terrain",true)
local scripts=toggle("Attempt accessible scripts",false)
local streaming=toggle("Request streaming near player",true)
local save=Instance.new("TextButton"); save.Size=UDim2.new(1,-24,0,38)
save.Text="Save accessible place"; save.Font=Enum.Font.GothamBold; save.TextSize=14
save.TextColor3=Color3.new(1,1,1); save.BackgroundColor3=Color3.fromRGB(36,125,198); save.Parent=panel
local busy=false
save.Activated:Connect(function()
 if busy then return end
 busy=true; save.Active=false; status.Text="Preparing..."
 task.spawn(function()
  local ok,err=pcall(function()
   if streaming() and workspace.StreamingEnabled then
    status.Text="Requesting nearby region (not entire map)..."
    pcall(function() player:RequestStreamAroundAsync(player.Character and player.Character:GetPivot().Position or Vector3.zero, 10) end)
   end
   local exporter=(getgenv and getgenv().saveinstance) or saveinstance
   assert(type(exporter)=="function","No compatible saveinstance function installed")
   status.Text="Exporting accessible instances..."
   exporter({Mode="full", Decompile=scripts(), SaveTerrain=terrain(), ShowStatus=true})
  end)
  status.Text=ok and "Exporter returned. Verify output in Studio." or ("Error: "..tostring(err):sub(1,120))
  busy=false; save.Active=true
 end)
end)
