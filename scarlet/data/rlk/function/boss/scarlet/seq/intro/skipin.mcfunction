# The intro skip input (@s = the body, every tick of the sequence; v_brief VC 5): from 20 to 1270 the prompt
# ⊙ 건너뛰기 · (점프 키) 길게; holding the jump key (rlk:in_jump) brightens it in 4 steps of 5 t, a release
# resets the count; 20 t held -> the skip (skipgo: seq/intro/skip, then #sq = 1289: the next tick is 1290).
# The core's Shift input (core/skip) rests while #skip is -1.
scoreboard players set #skip hr -1
execute if score #sq_skd hr matches 1 run return 0
execute if score #skp hr matches 1.. if score #sq hr = #skp hr run return run function rlk:boss/scarlet/seq/intro/skipgo
execute if score #sq hr matches 1271.. run return run function rlk:boss/scarlet/seq/intro/skipoff
execute unless score #sq hr matches 20..1270 run return 0
execute as @a[tag=player,limit=1] if predicate rlk:in_jump run scoreboard players add #sq_sk hr 1
execute as @a[tag=player,limit=1] unless predicate rlk:in_jump run scoreboard players set #sq_sk hr 0
execute if score #sq_sk hr matches 20.. run return run function rlk:boss/scarlet/seq/intro/skipgo
execute if score #sq_sk hr matches 0 unless score #sq_sks hr matches 0 run data modify storage rlk:mboss camtx.hint set value {text:{text:"",extra:[{text:"⊙ 건너뛰기",color:"#A8A8B0"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]},background:-1207959552}
execute if score #sq_sk hr matches 0 unless score #sq_sks hr matches 0 run function rlk:mboss/cam/text
execute if score #sq_sk hr matches 0 unless entity @a[tag=player,tag=rlk_mb_camh] run title @a[tag=player] actionbar {text:"",extra:[{text:"⊙ 건너뛰기",color:"#A8A8B0"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]}
execute if score #sq_sk hr matches 0 run scoreboard players set #sq_sks hr 0
execute if score #sq_sk hr matches 1..5 unless score #sq_sks hr matches 1 run data modify storage rlk:mboss camtx.hint set value {text:{text:"",extra:[{text:"⊙ 건너뛰기",color:"#BEBEC5"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]},background:-1207959552}
execute if score #sq_sk hr matches 1..5 unless score #sq_sks hr matches 1 run function rlk:mboss/cam/text
execute if score #sq_sk hr matches 1..5 unless entity @a[tag=player,tag=rlk_mb_camh] run title @a[tag=player] actionbar {text:"",extra:[{text:"⊙ 건너뛰기",color:"#BEBEC5"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]}
execute if score #sq_sk hr matches 1..5 run scoreboard players set #sq_sks hr 1
execute if score #sq_sk hr matches 6..10 unless score #sq_sks hr matches 2 run data modify storage rlk:mboss camtx.hint set value {text:{text:"",extra:[{text:"⊙ 건너뛰기",color:"#D3D3D9"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]},background:-1207959552}
execute if score #sq_sk hr matches 6..10 unless score #sq_sks hr matches 2 run function rlk:mboss/cam/text
execute if score #sq_sk hr matches 6..10 unless entity @a[tag=player,tag=rlk_mb_camh] run title @a[tag=player] actionbar {text:"",extra:[{text:"⊙ 건너뛰기",color:"#D3D3D9"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]}
execute if score #sq_sk hr matches 6..10 run scoreboard players set #sq_sks hr 2
execute if score #sq_sk hr matches 11..15 unless score #sq_sks hr matches 3 run data modify storage rlk:mboss camtx.hint set value {text:{text:"",extra:[{text:"⊙ 건너뛰기",color:"#E9E9EC"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]},background:-1207959552}
execute if score #sq_sk hr matches 11..15 unless score #sq_sks hr matches 3 run function rlk:mboss/cam/text
execute if score #sq_sk hr matches 11..15 unless entity @a[tag=player,tag=rlk_mb_camh] run title @a[tag=player] actionbar {text:"",extra:[{text:"⊙ 건너뛰기",color:"#E9E9EC"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]}
execute if score #sq_sk hr matches 11..15 run scoreboard players set #sq_sks hr 3
execute if score #sq_sk hr matches 16..19 unless score #sq_sks hr matches 4 run data modify storage rlk:mboss camtx.hint set value {text:{text:"",extra:[{text:"⊙ 건너뛰기",color:"#FFFFFF"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]},background:-1207959552}
execute if score #sq_sk hr matches 16..19 unless score #sq_sks hr matches 4 run function rlk:mboss/cam/text
execute if score #sq_sk hr matches 16..19 unless entity @a[tag=player,tag=rlk_mb_camh] run title @a[tag=player] actionbar {text:"",extra:[{text:"⊙ 건너뛰기",color:"#FFFFFF"},{text:" · ",color:"#A8A8B0",extra:[{keybind:"key.jump"},{text:" 길게"}]}]}
execute if score #sq_sk hr matches 16..19 run scoreboard players set #sq_sks hr 4
scoreboard players set @a[tag=player] hudHold 2
