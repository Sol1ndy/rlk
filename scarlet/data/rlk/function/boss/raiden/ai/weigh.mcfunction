# 무게로 고른다: 방금 쓴 것은 빼고, 박자 패턴이 이어졌으면 박자 패턴도 뺀다
execute if score #d rdm matches ..450 run function rlk:boss/raiden/ai/w/near
execute if score #d rdm matches 451.. run function rlk:boss/raiden/ai/w/mid
execute if score #last rdm matches 1 run scoreboard players set #w_step rdm 0
execute if score #last rdm matches 2 run scoreboard players set #w_back rdm 0
execute if score #last rdm matches 3 run scoreboard players set #w_long rdm 0
execute if score #last rdm matches 4 run scoreboard players set #w_wheel rdm 0
execute if score #last rdm matches 42 run scoreboard players set #w_wheel rdm 0
execute if score #last rdm matches 43 run scoreboard players set #w_wheel rdm 0
execute if score #last rdm matches 5 run scoreboard players set #w_fall rdm 0
execute if score #last rdm matches 6 run scoreboard players set #w_ankle rdm 0
execute if score #last rdm matches 62 run scoreboard players set #w_ankle rdm 0
execute if score #last rdm matches 7 run scoreboard players set #w_drag rdm 0
execute if score #rh rdm matches 2.. run function rlk:boss/raiden/ai/w/calm
scoreboard players set #sum rdm 0
scoreboard players operation #sum rdm += #w_step rdm
scoreboard players operation #sum rdm += #w_back rdm
scoreboard players operation #sum rdm += #w_long rdm
scoreboard players operation #sum rdm += #w_wheel rdm
scoreboard players operation #sum rdm += #w_fall rdm
scoreboard players operation #sum rdm += #w_ankle rdm
scoreboard players operation #sum rdm += #w_drag rdm
# 지금의 무게로는 남는 것이 없는 때가 없다. 그래도 비면 발목 베기
execute if score #sum rdm matches ..0 run return run scoreboard players set #nx rdm 106
execute store result score #r rdm run random value 0..9999
scoreboard players operation #r rdm %= #sum rdm
scoreboard players operation #r rdm -= #w_step rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 1
scoreboard players operation #r rdm -= #w_back rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 2
scoreboard players operation #r rdm -= #w_long rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 3
scoreboard players operation #r rdm -= #w_wheel rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 104
scoreboard players operation #r rdm -= #w_fall rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 5
scoreboard players operation #r rdm -= #w_ankle rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 106
scoreboard players operation #r rdm -= #w_drag rdm
execute if score #r rdm matches ..-1 run return run scoreboard players set #nx rdm 7
