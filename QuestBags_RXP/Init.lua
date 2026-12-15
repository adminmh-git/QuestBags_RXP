-- Quest Bags for RestedXP: shared setup for Guides.lua.
-- RestedXP menu: Quest Bags > <guide>. The guides themselves are Horde-only (<< Horde in each header).
local _, ns = ...

ns.GROUP = "Quest Bags"
ns.enabled = type(RXPGuides) == "table" and type(RXPGuides.RegisterGuide) == "function"

local RXP = _G.RXP -- RestedXP's debug global (the addon table); missing on very old versions

-- RXP's Forever map table has no entry for Mount Hyjal yet, so ".goto Mount Hyjal,x,y" would fail.
if ns.enabled and RXP and RXP.mapId and not RXP.mapId["Mount Hyjal"] then
    RXP.mapId["Mount Hyjal"] = 2482
end

-- Item names in the guide text use the item quality colours. RXP swaps every |c<hex> colour it
-- doesn't know for its error colour, so register these as known colours.
local colours = ns.enabled and RXP and RXP.guideTextColors
if type(colours) == "table" then
    for _, hex in ipairs({ "ff9d9d9d", "ffffffff", "ff1eff00", "ff0070dd", "ffa335ee", "ffff8000" }) do
        colours[hex] = colours[hex] or hex
    end
end
