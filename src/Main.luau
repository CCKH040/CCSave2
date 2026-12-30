-- CCSave2 Real adapter v0.3. For places you own or have permission to archive.
-- Uses Real's native saveinstance. Does not claim to retrieve server-only or unloaded objects.
local Players=game:GetService('Players')
local player=assert(Players.LocalPlayer,'LocalPlayer required')
local pg=player:WaitForChild('PlayerGui')
local previous=pg:FindFirstChild('CCSave2'); if previous then previous:Destroy() end
local gui=Instance.new('ScreenGui'); gui.Name='CCSave2';gui.ResetOnSpawn=false;gui.Parent=pg
local function ui(class,props,parent)
 local o=Instance.new(class)
 for k,v in pairs(props) do o[k]=v end
 o.Parent=parent;return o
end
local colors={bg=Color3.fromRGB(20,24,34),row=Color3.fromRGB(35,42,58),text=Color3.fromRGB(241,244,252),accent=Color3.fromRGB(73,124,234)}
local panel=ui('Frame',{Size=UDim2.fromOffset(400,415),Position=UDim2.new(.5,-200,.5,-207),BackgroundColor3=colors.bg,BorderSizePixel=0},gui)
ui('UICorner',{CornerRadius=UDim.new(0,14)},panel)
local heading=ui('TextLabel',{Size=UDim2.new(1,-60,0,46),Position=UDim2.fromOffset(16,4),BackgroundTransparency=1,Text='CCSave2  |  Real',TextColor3=colors.text,Font=Enum.Font.GothamBold,TextSize=19,TextXAlignment=Enum.TextXAlignment.Left},panel)
local close=ui('TextButton',{Size=UDim2.fromOffset(32,30),Position=UDim2.new(1,-42,0,12),Text='X',TextColor3=colors.text,BackgroundColor3=colors.row,Font=Enum.Font.GothamBold,TextSize=14},panel)
close.Activated:Connect(function() gui:Destroy() end)
local content=ui('Frame',{Position=UDim2.fromOffset(12,55),Size=UDim2.new(1,-24,0,260),BackgroundTransparency=1},panel)
ui('UIListLayout',{Padding=UDim.new(0,8)},content)
local function line(title,description)
 local f=ui('Frame',{Size=UDim2.new(1,0,0,52),BackgroundColor3=colors.row,BorderSizePixel=0},content)
 ui('UICorner',{CornerRadius=UDim.new(0,8)},f)
 ui('TextLabel',{Size=UDim2.new(1,-120,0,23),Position=UDim2.fromOffset(10,3),Text=title,TextColor3=colors.text,Font=Enum.Font.GothamMedium,TextSize=13,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1},f)
 ui('TextLabel',{Size=UDim2.new(1,-120,0,20),Position=UDim2.fromOffset(10,26),Text=description,TextColor3=Color3.fromRGB(170,180,200),Font=Enum.Font.Gotham,TextSize=11,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1},f)
 return f
end
local opts={Decompile=false,scriptcache=true,IgnoreDefaultProperties=true,EmbedBytecode=false}
local function toggle(key,title,description)
 local f=line(title,description)
 local b=ui('TextButton',{Size=UDim2.fromOffset(80,32),Position=UDim2.new(1,-90,.5,-16),Font=Enum.Font.GothamBold,TextSize=12,TextColor3=colors.text},f)
 local function draw() b.Text=opts[key] and 'ON' or 'OFF';b.BackgroundColor3=opts[key] and colors.accent or Color3.fromRGB(85,91,105) end
 b.Activated:Connect(function() opts[key]=not opts[key];draw() end);draw()
end
toggle('Decompile','Decompile scripts','Only accessible client-side code')
toggle('scriptcache','Script cache','Reuse decompiled source')
toggle('IgnoreDefaultProperties','Skip default properties','Smaller output')
toggle('EmbedBytecode','Embed bytecode','When available')
local nameRow=line('Output filename','Default uses place ID and name')
local name=ui('TextBox',{Size=UDim2.fromOffset(160,32),Position=UDim2.new(1,-170,.5,-16),Text='',PlaceholderText='Automatic',ClearTextOnFocus=false,TextColor3=colors.text,PlaceholderColor3=Color3.fromRGB(160,170,185),BackgroundColor3=colors.bg,Font=Enum.Font.Gotham,TextSize=12},nameRow)
local status=ui('TextLabel',{Position=UDim2.fromOffset(14,325),Size=UDim2.new(1,-28,0,30),Text='Ready. Client coverage may be incomplete.',TextColor3=colors.text,Font=Enum.Font.Gotham,TextSize=12,TextTruncate=Enum.TextTruncate.AtEnd,TextXAlignment=Enum.TextXAlignment.Left,BackgroundTransparency=1},panel)
local save=ui('TextButton',{Position=UDim2.fromOffset(12,360),Size=UDim2.new(1,-24,0,42),Text='Export accessible place',TextColor3=colors.text,Font=Enum.Font.GothamBold,TextSize=14,BackgroundColor3=colors.accent},panel)
ui('UICorner',{CornerRadius=UDim.new(0,8)},save)
local busy=false
save.Activated:Connect(function()
 if busy then return end
 busy=true;save.Text='Exporting...';status.Text='Starting Real saveinstance'
 task.spawn(function()
  local ok,result=pcall(function()
   local env=type(getgenv)=='function' and getgenv() or _G
   local exporter=env.saveinstance or saveinstance
   assert(type(exporter)=='function','Real saveinstance function unavailable')
   local placeName='Unknown'
   pcall(function() placeName=game:GetService('MarketplaceService'):GetProductInfo(game.PlaceId).Name end)
   local safeName=tostring(placeName):gsub('[\\/:*?"<>|%c]','_')
   local filename='place '..tostring(game.PlaceId)..' '..safeName..'.rbxlx'
   if name.Text:match('%S') then filename=name.Text end
   local args={FilePath=filename,Decompile=opts.Decompile,scriptcache=opts.scriptcache,IgnoreDefaultProperties=opts.IgnoreDefaultProperties,EmbedBytecode=opts.EmbedBytecode}
   return exporter(game,args)
  end)
  status.Text=ok and ('Saved: '..tostring(result)..' | Verify in Studio') or ('Error: '..tostring(result))
  save.Text='Export accessible place';busy=false
 end)
end)
