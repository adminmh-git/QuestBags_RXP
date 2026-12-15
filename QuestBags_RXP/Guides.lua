-- Quest Bags for RestedXP: the guides.
--
-- Bag sizes come from the client item data of WoW Forever build 1.60.1.71427 (ItemSparse.ContainerSlots).
-- Quest IDs, NPCs and coordinates come from QuestieDB Forever 1.1.14. Which quest rewards a bag comes from
-- QuestieDB (questRewards) and the outof.games Forever database.
--
--   0) Overview: every bag over 16 slots and where it comes from
--   1) 18 slots: Hyjal Postal Satchel (Top of the Post, Mount Hyjal)
--   2) 18 slots: Supply Bag (Superior Armaments of Battle, Argent Dawn, Insignia turn-ins)
--   3) 16 slots, bonus: Demon Hide Sack (Fallen Hero chain, Swamp of Sorrows / Blasted Lands)
local _, ns = ...
if not ns.enabled then return end
local GROUP = ns.GROUP

-------------------------------------------------------------------------------
-- 0) Overview
--    Only "+" lines and text: a step with nothing but ">>" text counts as done at once in RXP,
--    the "+" lines keep the steps open until you tick them.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#name 0) Overview - quest bags over 16 slots
#next 1) 18 slots - Hyjal Postal Satchel

step
    >>|cRXP_WARN_Quest bags with MORE than 16 slots in WoW Forever. Only two quest lines give one, both are 18-slot bags:|r
    +|cffffffff|Hitem:260307|h[Hyjal Postal Satchel]|h|r - |cRXP_WARN_18 slots|r. Quest line Top of the Post, Mount Hyjal, level 56+. 3 quests, no elites, no prerequisite. You also get the |cff1eff00|Hitem:260308|h[Hyjal Postal Clasp]|h|r trinket. Guide 1.
    +|cff0070dd|Hitem:22679|h[Supply Bag]|h|r - |cRXP_WARN_18 slots|r. Superior Armaments of Battle at the Argent Dawn quartermaster, Light's Hope Chapel, level 55+. Costs Insignia: 60 at Friendly, 40 at Honored, 14 at Revered, 12 at Exalted. Guide 2.
    +Bonus, exactly 16 slots: |cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r. Fallen Hero chain, Swamp of Sorrows + Blasted Lands, level 45+. 22 quests, 4 elite fights (group). Guide 3.
step
    >>|cRXP_WARN_For comparison: big bags that do NOT come from a quest|r
    +18 slots: |cff1eff00|Hitem:262801|h[Barkskin Satchel]|h|r (Mount Hyjal, Barkskin Burrow; no source known in any database yet), |cff1eff00|Hitem:17966|h[Onyxia Hide Backpack]|h|r (Onyxia drop), |cff0070dd|Hitem:19914|h[Panther Hide Sack]|h|r (High Priestess Arlokk drop, Zul'Gurub)
    +Crafted by tailors (auction house): |cff1eff00|Hitem:14155|h[Mooncloth Bag]|h|r 18, |cff0070dd|Hitem:227844|h[Leather-Reinforced Runecloth Bag]|h|r 18, |cff0070dd|Hitem:14156|h[Bottomless Bag]|h|r 20, |cff0070dd|Hitem:239147|h[Crusader's Knapsack]|h|r 24, |cffa335ee|Hitem:239148|h[Crimson Dawnwoven Bag]|h|r 30
    +Class-only quest bags (no normal items): |cffa335ee|Hitem:18714|h[Ancient Sinew Wrapped Lamina]|h|r (Hunter quiver, 18, quest after a Molten Core drop), |cff1eff00|Hitem:22244|h[Box of Souls]|h|r (Warlock soul bag, 16, quest The Binding)
]])

-------------------------------------------------------------------------------
-- 1) 18 slots: Hyjal Postal Satchel
--    Mending Communications 93197 (no prerequisite, level 56) -> Unfrozen Deliveries 93406
--    -> Top of the Post 93269. Satchel + Clasp are both given on the last turn-in.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#name 1) 18 slots - Hyjal Postal Satchel
#next 2) 18 slots - Supply Bag (Argent Dawn)

step
    .goto Mount Hyjal,70.9,51.5
    >>|cRXP_WARN_Reward:|r |cffffffff|Hitem:260307|h[Hyjal Postal Satchel]|h|r |cRXP_WARN_(18-slot bag, binds when picked up) +|r |cff1eff00|Hitem:260308|h[Hyjal Postal Clasp]|h|r |cRXP_WARN_(trinket, +5% run and swim speed). Both are given, no choice. Needs level 56; 3 quests, no elites, no prerequisite quest.|r
    >>Mount Hyjal is reached from Winterspring through Darkwhisper Gorge. Go up to the Summit of Eternity camp in the north-east and talk to |cRXP_FRIENDLY_Sebelia|r (innkeeper).
    .accept 93197 >>Accept Mending Communications
    .target Sebelia
step
    .goto Mount Hyjal,68.7,46.8
    >>Talk to |cRXP_FRIENDLY_Fayran Elthas|r and fly to Everlook (via Bluebell in the Tainted Foothills). No flight path yet? Take it here and ride back to Winterspring through Darkwhisper Gorge.
    .fly Everlook >>Fly to Everlook
    .target Fayran Elthas
step
    .goto Winterspring,61.4,38.8
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r in Everlook
    .turnin 93197 >>Turn in Mending Communications
    .accept 93406 >>Accept Unfrozen Deliveries
    .target Innkeeper Vizzie
step
    .goto Winterspring,66.5,40.5
    >>Kill |cRXP_ENEMY_Ice Thistle Yetis|r, |cRXP_ENEMY_Matriarchs|r and |cRXP_ENEMY_Patriarchs|r east of Everlook for 4 |cRXP_LOOT_Missing Mail|r
    >>|cRXP_WARN_The quest text says "hills north of Everlook", but the drop data points to the Ice Thistle yetis east of town (Rogue Ice Thistles further west drop it too).|r
    .complete 93406,1
    .mob Ice Thistle Yeti
    .mob Ice Thistle Matriarch
    .mob Ice Thistle Patriarch
step
    .goto Winterspring,61.4,38.8
    >>Talk to |cRXP_FRIENDLY_Innkeeper Vizzie|r
    .turnin 93406 >>Turn in Unfrozen Deliveries
    .accept 93269 >>Accept Top of the Post
    .target Innkeeper Vizzie
step
    .goto Mount Hyjal,70.9,51.5
    >>Fly back to Mount Hyjal (Everlook > Tainted Foothills > Summit of Eternity) and talk to |cRXP_FRIENDLY_Sebelia|r
    >>|cRXP_WARN_Reward:|r |cffffffff|Hitem:260307|h[Hyjal Postal Satchel]|h|r |cRXP_WARN_(18 slots) +|r |cff1eff00|Hitem:260308|h[Hyjal Postal Clasp]|h|r
    .turnin 93269 >>Turn in Top of the Post
    .target Sebelia
]])

-------------------------------------------------------------------------------
-- 2) 18 slots: Supply Bag (Argent Dawn)
--    Quartermaster Miranda Breechlock offers one quest per reputation band, all with the Supply Bag as one
--    of six choice rewards: 9221 Friendly (30+30 Insignia), 9223 Honored (20+20), 9226 Revered (7+7),
--    9227 Exalted (6+6). Insignia of the Dawn 22523 / of the Crusade 22524 come from the repeatable
--    turn-ins of five NPCs at Light's Hope; each turn-in pays 1 Insignia of your choice.
--    These NPCs are Naxxramas-patch content; not confirmed in game for Forever yet, hence the check step.
--    Rep-gated quests: no .accept/.turnin here, only "+" lines, so no step waits for a quest you can't take.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#name 2) 18 slots - Supply Bag (Argent Dawn)
#next 3) 16 slots (bonus) - Demon Hide Sack

step
    .goto Eastern Plaguelands,71.8,50.3
    >>|cRXP_WARN_Reward:|r |cff0070dd|Hitem:22679|h[Supply Bag]|h|r |cRXP_WARN_(18-slot bag, rare, binds when picked up). You pick it from six choice rewards. Level 55+, Argent Dawn Friendly or better.|r
    >>|cRXP_FRIENDLY_Quartermaster Miranda Breechlock|r in Light's Hope Chapel has one Superior Armaments of Battle quest per Argent Dawn standing. Price in Insignia of the Dawn + Insignia of the Crusade:
    >>Friendly 30 + 30, Honored 20 + 20, Revered 7 + 7, Exalted 6 + 6
    >>|cRXP_WARN_Tip: wait for Revered if you can. At Friendly the bag costs 60 Insignia, at Revered only 14.|r
    +Talk to Miranda Breechlock and check which Superior Armaments quest she offers you
    .target Quartermaster Miranda Breechlock
step
    .goto Eastern Plaguelands,71.6,48.9
    >>Five NPCs right here in Light's Hope pay the Insignia. Each one first has a one-time quest (+200 Argent Dawn reputation), after that a repeatable one: every bundle of items = 1 Insignia of your choice (Dawn or Crusade).
    >>|cRXP_FRIENDLY_Rohan the Assassin|r: Bone Fragments from skeletons (Scholomance, Stratholme, Eastern + Western Plaguelands)
    >>|cRXP_FRIENDLY_Huntsman Leopold|r: Crypt Fiend Parts from crypt fiends (Eastern Plaguelands, Stratholme)
    >>|cRXP_FRIENDLY_Archmage Angela Dosantos|r: Core of Elements from elementals (Silithus, Un'Goro, Felwood, Burning Steppes)
    >>|cRXP_FRIENDLY_Korfax|r: Dark Iron Scraps from Dark Iron dwarves (Blackrock Depths and Spire, Burning Steppes, Searing Gorge)
    >>|cRXP_FRIENDLY_Rayne|r: Savage Fronds from plant and treant mobs (Dire Maul, Un'Goro, Felwood, Feralas)
    >>|cRXP_WARN_These five NPCs come from the Naxxramas patch. If they are not standing here on your realm yet, the Supply Bag can't be earned yet either.|r
    +Take the quest of the NPC whose items drop where you farm anyway, and collect Insignia
step
    .goto Eastern Plaguelands,71.8,50.3
    >>Bring the Insignia to |cRXP_FRIENDLY_Quartermaster Miranda Breechlock|r and choose the |cff0070dd|Hitem:22679|h[Supply Bag]|h|r
    +Turn in Superior Armaments of Battle and pick the Supply Bag
    .target Quartermaster Miranda Breechlock
]])

-------------------------------------------------------------------------------
-- 3) 16 slots, bonus: Demon Hide Sack
--    Fallen Hero chain 2784 -> ... -> 3628 You Are Rakh'likh, Demon. Long: Swamp of Sorrows -> Blasted Lands
--    -> Azshara -> Stranglethorn -> Blasted Lands. The three amulet lieutenants and Razelikh are elites.
-------------------------------------------------------------------------------
RXPGuides.RegisterGuide(GROUP, [[
#forever
#version 1
<< Horde
#name 3) 16 slots (bonus) - Demon Hide Sack

step
    .goto Swamp of Sorrows,34.3,66.1
    >>|cRXP_WARN_Bonus: exactly 16 slots, so not "over 16". Final reward of this long chain:|r |cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r |cRXP_WARN_(16-slot bag) +|r |cff1eff00|Hitem:10778|h[Necklace of Sanctuary]|h|r |cRXP_WARN_+|r |cff1eff00|Hitem:10779|h[Demon's Blood]|h|r
    >>|cRXP_WARN_Level 45+, 22 quests across Swamp of Sorrows, Blasted Lands, Azshara and Stranglethorn. Three elite lieutenants and the elite Razelikh at the end: bring a group.|r
    >>Go to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r at the border between the Swamp of Sorrows and the Blasted Lands and listen to his story
    .accept 2784 >>Accept Fall From Grace
    .complete 2784,1
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2784 >>Turn in Fall From Grace
    .accept 2621 >>Accept The Disgraced One
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,47.8,54.9
    >>Ride to Stonard and talk to |cRXP_FRIENDLY_Dispatch Commander Ruag|r
    .turnin 2621 >>Turn in The Disgraced One
    .accept 2622 >>Accept The Missing Orders
    .target Dispatch Commander Ruag
step
    .goto Swamp of Sorrows,45.0,57.4
    >>Talk to |cRXP_FRIENDLY_Bengor|r in Stonard
    .turnin 2622 >>Turn in The Missing Orders
    .accept 2623 >>Accept The Swamp Talker
    .target Bengor
step
    .goto Swamp of Sorrows,64.0,83.7
    >>Kill |cRXP_ENEMY_Swamp Talkers|r in the south-east of the swamp until you have the |cRXP_LOOT_Warchief's Orders|r
    .complete 2623,1
    .mob Swamp Talker
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r. Listen to the rest of his story.
    .turnin 2623 >>Turn in The Swamp Talker
    .accept 2801 >>Accept A Tale of Sorrow
    .complete 2801,1
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2801 >>Turn in A Tale of Sorrow
    .accept 2681 >>Accept The Stones That Bind Us
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,42.5,12.5
    >>The Stones That Bind Us: click a |cRXP_PICK_Stone of Binding|r, kill the servant that appears and stay near the stone. Start with |cRXP_ENEMY_Grol|r's stones in the north (41.5,13.1 and 43.6,11.9; a third one is at 49.9,43.9).
    .complete 2681,2
    .mob Servant of Grol
step
    .goto Blasted Lands,41.3,39.7
    >>Free 3 |cRXP_ENEMY_Servants of Sevine|r at the stones in the west (38.1,33.5 / 41.3,39.7 / 42.8,41.4)
    .complete 2681,4
    .mob Servant of Sevine
step
    .goto Blasted Lands,57.4,54.4
    >>Free 9 |cRXP_ENEMY_Servants of Razelikh|r at the seven stones around the middle-south (between 51,48 and 64,60)
    .complete 2681,1
    .mob Servant of Razelikh
step
    .goto Blasted Lands,64.0,40.5
    >>Free 3 |cRXP_ENEMY_Servants of Allistarj|r at the stones in the east (64.9,34.5 / 63.9,40.5 / 64.5,46.8)
    .complete 2681,3
    .mob Servant of Allistarj
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 2681 >>Turn in The Stones That Bind Us
    .accept 2702 >>Accept Heroes of Old
    .target Fallen Hero of the Horde
step
    .goto Swamp of Sorrows,33.5,66.0
    >>Talk to |cRXP_FRIENDLY_Corporal Thund Splithoof|r right next to him, then open the |cRXP_PICK_Spectral Lockbox|r (33.3,66.2)
    .turnin 2702 >>Turn in Heroes of Old
    .accept 2701 >>Accept Heroes of Old
    .turnin 2701 >>Open the Spectral Lockbox
    .target Corporal Thund Splithoof
step
    .goto Swamp of Sorrows,34.3,66.1
    .accept 2721 >>Accept Kirith
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,68.8,31.1
    >>Find out what became of Kirith in the east of the Blasted Lands. Talk to the |cRXP_FRIENDLY_Spirit of Kirith|r.
    >>|cRXP_WARN_If only a demon (Kirith the Damned) is there, kill it first; the spirit appears afterwards.|r
    .turnin 2721 >>Turn in Kirith
    .accept 2743 >>Accept The Cover of Darkness
    .target Spirit of Kirith
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 2743 >>Turn in The Cover of Darkness
    .accept 2744 >>Accept The Demon Hunter
    .target Fallen Hero of the Horde
step
    .goto Azshara,60.8,66.3
    >>Travel to Azshara and talk to |cRXP_FRIENDLY_Loramus Thalipedes|r. Listen to his story and wait while he breaks the ward.
    .turnin 2744 >>Turn in The Demon Hunter
    .accept 3141 >>Accept Loramus
    .complete 3141,1
    .target Loramus Thalipedes
step
    .goto Azshara,60.8,66.3
    .turnin 3141 >>Turn in Loramus
    .accept 3508 >>Accept Breaking the Ward
    .target Loramus Thalipedes
step
    .goto Azshara,60.8,66.3
    >>Wait until Loramus has finished the enlightenment spell
    .turnin 3508 >>Turn in Breaking the Ward
    .accept 3509 >>Accept The Name of the Beast
    .target Loramus Thalipedes
step
    .goto Azshara,77.1,42.8
    >>Find the Temple of Arkkoran at the water's edge in the east and talk to |cRXP_FRIENDLY_Lord Arkkoroc|r
    .turnin 3509 >>Turn in The Name of the Beast
    .accept 3510 >>Accept The Name of the Beast
    .target Lord Arkkoroc
step
    .goto Azshara,56.7,44.8
    >>Kill the hydra |cRXP_ENEMY_Hetaera|r and loot all three of her heads
    .complete 3510,1
    .complete 3510,2
    .complete 3510,3
    .mob Hetaera
step
    .goto Azshara,77.1,42.8
    .turnin 3510 >>Turn in The Name of the Beast
    .accept 3511 >>Accept The Name of the Beast
    .target Lord Arkkoroc
step
    .goto Azshara,60.8,66.3
    >>Back to |cRXP_FRIENDLY_Loramus Thalipedes|r
    .turnin 3511 >>Turn in The Name of the Beast
    .accept 3602 >>Accept Azsharite
    .target Loramus Thalipedes
step
    .goto Azshara,54.5,83.8
    >>Mine 20 |cRXP_LOOT_Crystallized Azsharite|r from the |cRXP_PICK_Azsharite Formations|r in southern Azshara (between roughly 45,69 and 64,90). The Felhound helps you sniff out hidden deposits.
    .complete 3602,1
step
    .goto Azshara,60.8,66.3
    .turnin 3602 >>Turn in Azsharite
    .accept 3621 >>Accept The Formation of Felbane
    .target Loramus Thalipedes
step
    .goto Stranglethorn Vale,50.6,20.5
    >>Take the shipment to |cRXP_FRIENDLY_Galvan the Ancient|r in northern Stranglethorn and wait while he forges the weapons
    .turnin 3621 >>Turn in The Formation of Felbane
    .accept 3625 >>Accept Enchanted Azsharite Fel Weaponry
    .complete 3625,1
    .target Galvan the Ancient
step
    .goto Stranglethorn Vale,50.6,20.5
    .turnin 3625 >>Turn in Enchanted Azsharite Fel Weaponry
    .accept 3626 >>Accept Return to the Blasted Lands
    .target Galvan the Ancient
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r
    .turnin 3626 >>Turn in Return to the Blasted Lands
    .accept 3627 >>Accept Uniting the Shattered Amulet
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,42.6,13.0
    >>Kill the three elite lieutenants and take their amulets. USE one of the Felbane weapons on each of them first, or they can't be killed: |cRXP_ENEMY_Grol the Destroyer|r (here), |cRXP_ENEMY_Lady Sevine|r (40.8,30.0), |cRXP_ENEMY_Archmage Allistarj|r (66.7,29.2)
    >>|cRXP_WARN_Elites: bring a group. One weapon per boss, so don't waste them.|r
    .use 10696
    .use 10697
    .use 10698
    .complete 3627,1
    .complete 3627,2
    .complete 3627,3
    .mob Grol the Destroyer
    .mob Lady Sevine
    .mob Archmage Allistarj
step
    .goto Swamp of Sorrows,34.3,66.1
    .turnin 3627 >>Turn in Uniting the Shattered Amulet
    .accept 3628 >>Accept You Are Rakh'likh, Demon
    .target Fallen Hero of the Horde
step
    .goto Blasted Lands,48.2,23.1
    >>Use the |cRXP_PICK_Rune of the Defiler|r next to the |cRXP_FRIENDLY_Deathly Usher|r to teleport to the top of the mountain. Use the |cRXP_LOOT_Ward of the Defiler|r at the |cRXP_PICK_Altar of the Defiler|r (47.4,30.5) to summon |cRXP_ENEMY_Razelikh the Defiler|r, then kill him and take the |cRXP_LOOT_Severed Horn of the Defiler|r.
    >>|cRXP_WARN_Elite boss: group strongly recommended.|r
    .use 10757
    .complete 3628,1
    .mob Razelikh the Defiler
step
    .goto Swamp of Sorrows,34.3,66.1
    >>Back to the |cRXP_FRIENDLY_Fallen Hero of the Horde|r: |cff1eff00|Hitem:10959|h[Demon Hide Sack]|h|r |cRXP_WARN_(16 slots),|r |cff1eff00|Hitem:10778|h[Necklace of Sanctuary]|h|r and |cff1eff00|Hitem:10779|h[Demon's Blood]|h|r
    .turnin 3628 >>Turn in You Are Rakh'likh, Demon
    .target Fallen Hero of the Horde
]])
