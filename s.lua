local t = os.time()
local u1 = "https://dsaryagamerz.github.io/storage_hunter/storage-hunters-decoded.lua?t="..t
local u2 = "https://raw.githubusercontent.com/dsaryagamerz/storage_hunter/main/storage-hunters-decoded.lua?t="..t
local ok, src = pcall(game.HttpGet, game, u1)
if not ok or type(src) ~= "string" or #src < 1000 then ok, src = pcall(game.HttpGet, game, u2) end
if ok and type(src) == "string" and #src > 1000 then
    local fn, err = loadstring(src)
    if fn then fn() else warn("[LoadError]", err) end
else warn("[DownloadError]", src) end
