-- CCSave2 UI v0.2 | Export only content you own or have permission to archive.
-- UI adapter: requires a compatible saveinstance function already installed.
local Players=game:GetService('Players')
local UIS=game:GetService('UserInputService')
local player=Players.LocalPlayer
assert(player,'LocalPlayer required')
local parent=player:WaitForChild('PlayerGui')
local old=parent:FindFirstChild('CCSave2'); if old then old:Destroy() end
local C={bg=Color3.fromRGB(17,21,31),surface=Color3.fromRGB(29,35,49),muted=Color3.fromRGB(145,156,179),text=Color3.fromRGB(240,244,252),accent=Color3.fromRGB(78,133,245)}
local function make(class,props,into)
 local o=Instance.new(class)
 for k,v in pairs(props or {}) do o[k]=v end
 if into then o.Parent=into end
 return o
end
local gui=make('ScreenGui',{Name='CCSave2',ResetOnSpawn=false,ZIndexBehavior=Enum.ZIndexBehavior.Sibling},parent)
local window=make('Frame',{Size=UDim2.fromOffset(440,480),Position=UDim2.new(.5,-220,.5,-240),BackgroundColor3=C.bg,BorderSizePixel=0},gui)
make('UICorner',{CornerRadius=UDim.new(0,14)},window)
make('UIStroke',{Color=Color3.fromRGB(64,76,99),Thickness=1},window)
local head=make('Frame',{Size=UDim2.new(1,0,0,56),BackgroundTransparency=1},window)
make('TextLabel',{Size=UDim2.new(1,-100,1,0),Position=UDim2.fromOffset(18,0),BackgroundTransparency=1,Text='CCSave2  /  Export',Font=Enum.Font.GothamBold,TextSize=19,TextColor3=C.text,TextXAlignment=Enum.TextXAlignment.Left},head)
local close=make('TextButton',{Size=UDim2.fromOffset(36,32),Position=UDim2.new(1,-44,0,12),Text='X',Font=Enum.Font.GothamBold,TextSize=15,BackgroundColor3=C.surface,TextColor3=C.text},head)
make('UICorner',{CornerRadius=UDim.new(0,8)},close)
close.Activated:Connect(function() gui:Destroy() end)
local drag=false; local startPos; local origin
head.InputBegan:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=true;startPos=i.Position;origin=window.Position end end)
UIS.InputChanged:Connect(function(i) if drag and (i.UserInputType==Enum.UserInputType.MouseMovement or i.UserInputType==Enum.UserInputType.Touch) then local d=i.Position-startPos;window.Position=UDim2.new(origin.X.Scale,origin.X.Offset+d.X,origin.Y.Scale,origin.Y.Offset+d.Y) end end)
UIS.InputEnded:Connect(function(i) if i.UserInputType==Enum.UserInputType.MouseButton1 or i.UserInputType==Enum.UserInputType.Touch then drag=false end end)
local scroll=make('ScrollingFrame',{Position=UDim2.fromOffset(12,60),Size=UDim2.new(1,-24,1,-155),BackgroundTransparency=1,BorderSizePixel=0,ScrollBarThickness=4,ScrollBarImageColor3=C.accent,CanvasSize=UDim2.fromOffset(0,0),AutomaticCanvasSize=Enum.AutomaticSize.Y},window)
make('UIListLayout',{Padding=UDim.new(0,8),SortOrder=Enum.SortOrder.LayoutOrder},scroll)
local options={Mode='full',Decompile=false,SaveTerrain=true,ShowStatus=true,RemovePlayerCharacters=true,NilInstances=false,IsolateLocalPlayer=false,IgnoreDefaultProps=true,FilePath='',RequestStreaming=true}
local function row(text,desc)
 local f=make('Frame',{Size=UDim2.new(1,-8,0,56),BackgroundColor3=C.surface,BorderSizePixel=0},scroll)
 make('UICorner',{CornerRadius=UDim.new(0,9)},f)
 make('TextLabel',{Size=UDim2.new(1,-120,0,25),Position=UDim2.fromOffset(12,5),BackgroundTransparency=1,Text=text,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=C.text,TextSize=14,Font=Enum.Font.GothamMedium},f)
 make('TextLabel',{Size=UDim2.new(1,-120,0,20),Position=UDim2.fromOffset(12,29),BackgroundTransparency=1,Text=desc,TextXAlignment=Enum.TextXAlignment.Left,TextColor3=C.muted,TextSize=11,Font=Enum.Font.Gotham},f)
 return f
end
local function switch(key,title,desc)
 local f=row(title,desc)
 local b=make('TextButton',{Size=UDim2.fromOffset(78,32),Position=UDim2.new(1,-90,.5,-16),TextSize=12,Font=Enum.Font.GothamBold,TextColor3=C.text},f)
 local function refresh() b.Text=options[key] and 'ON' or 'OFF';b.BackgroundColor3=options[key] and C.accent or Color3.fromRGB(69,77,94) end
 make('UICorner',{CornerRadius=UDim.new(0,8)},b)
 b.Activated:Connect(function() options[key]=not options[key];refresh() end);refresh()
end
local mode=row('Export mode','Choose export scope')
local modeButton=make('TextButton',{Size=UDim2.fromOffset(98,32),Position=UDim2.new(1,-110,.5,-16),Text='full',TextColor3=C.text,BackgroundColor3=C.accent,Font=Enum.Font.GothamBold,TextSize=12},mode)
make('UICorner',{CornerRadius=UDim.new(0,8)},modeButton)
local modes={'full','optimized','scripts'};local modeIndex=1
modeButton.Activated:Connect(function() modeIndex=modeIndex%#modes+1;options.Mode=modes[modeIndex];modeButton.Text=options.Mode end)
switch('SaveTerrain','Terrain','Pass terrain option to exporter')
switch('Decompile','Script decompilation','Attempt accessible script sources')
switch('RequestStreaming','Nearby streaming','Request area around character only')
switch('RemovePlayerCharacters','Remove characters','Exclude player avatars')
switch('NilInstances','Nil instances','Only if exporter supports it')
switch('IsolateLocalPlayer','Local player data','Only if exporter supports it')
switch('IgnoreDefaultProps','Ignore default properties','Smaller output when supported')
switch('ShowStatus','Exporter status','Show exporter progress if available')
local fileRow=row('Output name','Optional filename without extension')
local file=make('TextBox',{Size=UDim2.fromOffset(140,32),Position=UDim2.new(1,-152,.5,-16),BackgroundColor3=C.bg,TextColor3=C.text,PlaceholderText='Automatic',PlaceholderColor3=C.muted,Text='',TextSize=12,Font=Enum.Font.Gotham,ClearTextOnFocus=false},fileRow)
make('UICorner',{CornerRadius=UDim.new(0,7)},file)
local footer=make('Frame',{Position=UDim2.new(0,12,1,-90),Size=UDim2.new(1,-24,0,80),BackgroundTransparency=1},window)
local status=make('TextLabel',{Size=UDim2.new(1,0,0,30),BackgroundTransparency=1,Text='Ready | Full map coverage cannot be guaranteed',TextColor3=C.muted,TextSize=12,Font=Enum.Font.Gotham,TextXAlignment=Enum.TextXAlignment.Left,TextTruncate=Enum.TextTruncate.AtEnd},footer)
local save=make('TextButton',{Position=UDim2.fromOffset(0,34),Size=UDim2.new(1,0,0,42),BackgroundColor3=C.accent,Text='Save accessible map',TextColor3=C.text,Font=Enum.Font.GothamBold,TextSize=15},footer)
make('UICorner',{CornerRadius=UDim.new(0,9)},save)
local busy=false
save.Activated:Connect(function()
 if busy then return end
 busy=true;save.Text='Working...';status.Text='Preparing export'
 task.spawn(function()
  local ok,err=pcall(function()
   local env=type(getgenv)=='function' and getgenv() or _G
   local exporter=env.saveinstance or saveinstance
   assert(type(exporter)=='function','Install a compatible saveinstance function first')
   if options.RequestStreaming and workspace.StreamingEnabled and player.Character then
    status.Text='Requesting nearby streaming (not whole map)'
    pcall(function() player:RequestStreamAroundAsync(player.Character:GetPivot().Position,10) end)
   end
   local args={}
   for k,v in pairs(options) do if k~='RequestStreaming' and k~='FilePath' then args[k]=v end end
   if file.Text~='' then args.FilePath=file.Text end
   status.Text='Exporting accessible objects...'
   exporter(args)
  end)
  status.Text=ok and 'Exporter returned; verify map in Studio' or ('Error: '..tostring(err):sub(1,110))
  busy=false;save.Text='Save accessible map'
 end)
end)
