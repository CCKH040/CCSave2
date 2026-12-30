-- CCSave2 export metadata and script-source formatting helpers.
-- These functions must be integrated into a serializer to affect .rbxl/.rbxlx output.
local M={}
M.Credit='-- Saved by CCSave Instance https://<scrubbed-url-domain>/qckHumfRSQ'
M.ServerNotice='-- [FilteringEnabled] Server Scripts are IMPOSSIBLE to save'
M.DecompileOff='-- Script decompilation was turned off'
function M.ScriptSource(kind, decompile, source)
 if kind=='server' then return M.Credit..'\n'..M.ServerNotice end
 if not decompile then return M.Credit..'\n'..M.DecompileOff end
 if type(source)=='string' and source~='' then return M.Credit..'\n'..source end
 return M.Credit..'\n-- Script source unavailable'
end
function M.DefaultFilename(placeId,placeName)
 local id=tostring(placeId or 0):gsub('[^%d]','')
 local name=tostring(placeName or 'Unknown'):gsub('[\\/:*?"<>|%c]','_'):gsub('%s+',' ')
 if name=='' then name='Unknown' end
 return 'place '..id..' '..name..'.rbxl'
end
return M
