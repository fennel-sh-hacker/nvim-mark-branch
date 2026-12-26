local M = {}
function M.encode(path, branch)
  local fh = io.open(path or "", "r")
  local body = fh and fh:read("*a") or ""
  if fh then fh:close() end
  local count = 0
  for _ in body:gmatch("[^\r\n]+") do count = count + 1 end
  return string.format('{"branch":"%s","bookmarks":%d}', branch or "", count)
end
return M