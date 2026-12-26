# The cutscene actor. @s = the player, at the stage marker, rotated as the stage (hr_design.md §5.3). The root and the
# displays in the avatar's idle pose with the skin she wears (rlk:chars cur.k: char/load_cur) and the one sword; the avatar's rig hidden. Called again it
# only moves the actor to the new stage.
scoreboard objectives add cine dummy
execute if entity 524c4b4d-4349-4e45-8000-000000000000 if entity 524c4b4d-4349-4e45-8000-000000000001 if entity 524c4b4d-4349-4e45-8000-000000000002 if entity 524c4b4d-4349-4e45-8000-000000000003 if entity 524c4b4d-4349-4e45-8000-000000000004 if entity 524c4b4d-4349-4e45-8000-000000000005 if entity 524c4b4d-4349-4e45-8000-000000000006 if entity 524c4b4d-4349-4e45-8000-000000000007 if entity 524c4b4d-4349-4e45-8000-000000000008 if entity 524c4b4d-4349-4e45-8000-000000000009 if entity 524c4b4d-4349-4e45-8000-00000000000a if entity @e[type=minecraft:marker,tag=rlk_cine_root,limit=1] if score #cavCh cine = #charN tmp run return run function rlk:char/cine/place
function rlk:char/cine/clear
summon minecraft:marker ~ ~ ~ {Tags:["rlk_room","rlk_mb_aux","rlk_cine_root"]}
function rlk:char/cine/parts with storage rlk:chars cur
execute if data storage rlk:chars cur{k:"eve"} run function rlk:char/cine/hair/eve
scoreboard players operation #cavCh cine = #charN tmp
scoreboard players set #cavP cine -99
scoreboard players set #cavR cine -1
scoreboard players set #cavW cine 0
scoreboard players set #cavF cine 0
function rlk:char/cine/place
