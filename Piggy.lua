local islclosure = islclosure or is_l_closure
local getinfo = getinfo or debug.getinfo
local getconstants = getconstants or debug.getconstants
print("getgc", typeof(getgc), "islclosure", typeof(islclosure), "getinfo", typeof(getinfo), "getconstants", typeof(getconstants))

local fw, kd, ku
for _, v in ipairs(getgc(true)) do
    if typeof(v) == "table" and rawget(v, "GameUI") then fw = v end
    if typeof(v) == "function" and islclosure(v) then
        local d = getinfo(v)
        if d.name ~= "" and d.source:match("%.Arrows$") then
            local c = getconstants(v)
            if table.find(c, "Right") and table.find(c, "NewThread") then kd = v end
            if table.find(c, "Multiplier") and table.find(c, "MuteVoices") then ku = v end
        end
    end
end
print("Framework", fw ~= nil, "UI", fw ~= nil and fw.UI ~= nil, "KeyDown", kd ~= nil, "KeyUp", ku ~= nil)
