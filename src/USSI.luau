-- CCSave2 experimental USSI adapter. Only archive places you are authorized to save.
-- Requires UniversalSynSaveInstance installed as getgenv().synsaveinstance.
-- This adapter does NOT fix serializer freezes or guarantee all streamed regions.
local env=type(getgenv)=='function' and getgenv() or _G
local exporter=env.synsaveinstance
assert(type(exporter)=='function','Load UniversalSynSaveInstance first and assign its returned save function to getgenv().synsaveinstance')
local Players=game:GetService('Players')
local player=Players.LocalPlayer
local function count()
 local ok,n=pcall(function() return #game:GetDescendants() end)
 return ok and n or -1
end
local before=count()
local streaming=workspace.StreamingEnabled
warn(('[CCSave2] Starting USSI export; client descendants: %d; StreamingEnabled: %s'):format(before,tostring(streaming)))
if streaming then warn('[CCSave2] Streaming is enabled. Unloaded regions may be missing. This export cannot be verified as whole-map.') end
local start=os.clock()
local options={mode='full',Decompile=false,ShowStatus=true}
local ok,err=pcall(function() exporter(options) end)
local after=count()
local elapsed=os.clock()-start
warn(('[CCSave2] USSI returned: %s; duration: %.2fs; descendants before/after: %d/%d'):format(tostring(ok),elapsed,before,after))
if not ok then warn('[CCSave2] Export failed: '..tostring(err)) else warn('[CCSave2] Exporter returned; verify file in Studio. Completeness not guaranteed.') end
