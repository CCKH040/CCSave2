-- CCSave2 metadata formatting. Must be integrated into a serializer to affect exported files.
local M={}
M.Credit='-- Saved by CCSave Instance https://<scrubbed-url-domain>/qckHumfRSQ'
M.ServerNotice='-- [FilteringEnabled] Server Scripts are IMPOSSIBLE to save'
M.DecompileOff='-- Script decompilation was turned off'
-- kind: 'server' or 'client'; path: instance full path; durationMs: measured elapsed milliseconds.
-- Never invent a duration. If unavailable, mark it unavailable.
function M.ScriptSource(kind,decompile,source,path,durationMs)
 if kind=='server' then return M.Credit..'\n'..M.ServerNotice end
 if not decompile then return M.Credit..'\n'..M.DecompileOff end
 local safePath=tostring(path or 'Unknown'):gsub('[\r\n]',' ')
 local timing='unavailable'
 if type(durationMs)=='number' and durationMs>=0 and durationMs<math.huge then timing=string.format('%.2f ms',durationMs) end
 local header=M.Credit..'\n-- Script path: '..safePath..'\n-- Decompile time: '..timing
 if type(source)=='string' and source~='' then return header..'\n'..source end
 return header..'\n-- Script source unavailable'
end
function M.DefaultFilename(placeId,placeName)
 local id=tostring(placeId or 0):gsub('[^%d]','')
 local name=tostring(placeName or 'Unknown'):gsub('[\\/:*?"<>|%c]','_'):gsub('%s+',' ')
 if name=='' then name='Unknown' end
 return 'place '..id..' '..name..'.rbxl'
end
return M
