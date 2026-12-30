-- CCSave2: Run in Roblox Studio Command Bar on a copy of an exported place.
-- Studio-only: the client-side exporter cannot set Script.Source directly.
-- This does not fabricate decompilation timing; unavailable is shown if not recorded.
local Selection=game:GetService('Selection')
local CREDIT='-- Saved by CCSave Instance https://<scrubbed-url-domain>/qckHumfRSQ'
local README=[==[--[[
	Thank you for using CCSave Instance [https://<scrubbed-url-domain>/qckHumfRSQ]

	ServerStorage, ServerScriptService and server-only Script source cannot be saved from a normal client because it is not replicated.

	Images, meshes, textures, sounds etc. failed to load or look invisible? Those assets may be private. See https://<scrubbed-url-domain>/kartFr/Asset-Reuploader or similar; only use assets you are authorized to access.

	Player doesn't spawn? Review the scripts in StarterPlayer, then run game:GetService("Players").CharacterAutoLoads = true
	Use "Play Here" instead of "Play" to spawn where your Camera is.

	Chat broken? Review TextChatService/Chat. In a copy of your place, you can try:
	game:GetService("Chat"):ClearAllChildren()
	game:GetService("TextChatService"):ClearAllChildren()

	Union/MeshPart collisions broken? Run this in the Studio Command Bar:

	local C = game:GetService("CoreGui")
	local E = Enum.CollisionFidelity:GetEnumItems()
	local O = {}

	for _, v in game:GetDescendants() do
		if v:IsA("TriangleMeshPart") and not v:IsDescendantOf(C) then
			local c = v.CollisionFidelity
			O[v] = c
			v.CollisionFidelity = E[1] ~= c and E[1] or E[2]
		end
	end

	for v, c in O do
		v.CollisionFidelity = c
	end
	print("Done")

	Camera stuck? Run this in the Studio Command Bar:

	workspace.CurrentCamera.CameraType = Enum.CameraType.Fixed

	Or destroy the Camera.
]]]==]
local function isServer(s)
 return s:IsA('Script') and s.RunContext~=Enum.RunContext.Client
end
local function process(s)
 if s.Name=='README' then return end
 if not (s:IsA('Script') or s:IsA('LocalScript') or s:IsA('ModuleScript')) then return end
 local ok,source=pcall(function() return s.Source end)
 if not ok then warn('Cannot read '..s:GetFullName());return end
 if source:find(CREDIT,1,true)==1 then return end
 local header
 if isServer(s) then
  -- Only insert a warning if there is no existing source to preserve.
  if source:match('%S') then return end
  header=CREDIT..'\n-- [FilteringEnabled] Server Scripts are IMPOSSIBLE to save'
 elseif source:match('%S') then
  header=CREDIT..'\n-- Script path: '..s:GetFullName()..'\n-- Decompile time: unavailable\n\n'..source
 else
  header=CREDIT..'\n-- Script decompilation was turned off'
 end
 local written,err=pcall(function() s.Source=header end)
 if not written then warn('Could not update '..s:GetFullName()..': '..tostring(err)) end
end
local list=game:GetDescendants()
for i,s in ipairs(list) do
 process(s)
 if i%250==0 then task.wait() end
end
local existing=game:FindFirstChild('README')
if existing and not existing:IsA('Script') then error('An instance named README already exists at game root') end
local readme=existing or Instance.new('Script')
readme.Name='README';readme.Enabled=false
readme.Source=README
readme.Parent=game
Selection:Set({readme})
print('CCSave2 post-processing finished. Save the place from Studio. This does not verify completeness.')
