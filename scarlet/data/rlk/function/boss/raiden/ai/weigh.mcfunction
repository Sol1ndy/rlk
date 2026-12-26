# 무게로 고른다: 방금 쓴 것은 빼고, 방금 것이 멀리서 쏘는 것(cast · wave)이면 그 둘을 다 뺀다
execute if score #d rdm matches ..450 run function rlk:boss/raiden/ai/w/near
execute if score #d rdm matches 451..900 run function rlk:boss/raiden/ai/w/mid
execute if score #d rdm matches 901.. run function rlk:boss/raiden/ai/w/far
execute if score #last rdm matches 1 run scoreboard players set #w_tri rdm 0
execute if score #last rdm matches 2 run scoreboard players set #w_duo rdm 0
execute if score #last rdm matches 3 run scoreboard players set #w_stab rdm 0
execute if score #last rdm matches 4 run scoreboard players set #w_flash rdm 0
execute if score #last rdm matches 5 run scoreboard players set #w_pass rdm 0
execute if score #last rdm matches 6 run scoreboard players set #w_drop rdm 0
execute if score #last rdm matches 7 run scoreboard players set #w_cast rdm 0
execute if score #last rdm matches 8 run scoreboard players set #w_cast rdm 0
execute if score #last rdm matches 7 run scoreboard players set #w_wave rdm 0
execute if score #last rdm matches 8 run scoreboard players set #w_wave rdm 0
execute if score #last rdm matches 9 run scoreboard players set #w_ankle rdm 0
execute if score #last rdm matches 62 run scoreboard players set #w_ankle rdm 0
scoreboard players set #sum rdm 0
scoreboard players operation #sum rdm += #w_tri rdm
scoreboard players operation #sum rdm += #w_duo rdm
scoreboard players operation #sum rdm += #w_stab rdm
scoreboard players operation #sum rdm += #w_flash rdm
scoreboard players operation #sum rdm += #w_pass rdm
scoreboard players operation #sum rdm += #w_drop rdm
scoreboard players operation #sum rdm += #w_cast rdm
scoreboard players operation #sum rdm += #w_wave rdm
scoreboard players operation #sum rdm += #w_ankle rdm
execute store result score #r rdm run random value 0..9999
scoreboard players operation #r rdm %= #sum rdm
scoreboard players operation #r rdm -= #w_tri rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 1
scoreboard players operation #r rdm -= #w_duo rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 2
scoreboard players operation #r rdm -= #w_stab rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 3
scoreboard players operation #r rdm -= #w_flash rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 4
scoreboard players operation #r rdm -= #w_pass rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 5
scoreboard players operation #r rdm -= #w_drop rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 6
scoreboard players operation #r rdm -= #w_cast rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 7
scoreboard players operation #r rdm -= #w_wave rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 8
scoreboard players operation #r rdm -= #w_ankle rdm
execute if score #r rdm matches ..-1 run return run function rlk:boss/raiden/ai/ankle
