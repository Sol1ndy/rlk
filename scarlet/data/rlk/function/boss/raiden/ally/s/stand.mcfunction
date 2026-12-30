# 서 있는 틱(@s = 표식, at 그 자리): 잘못된 자리거나 멀어졌으면 꽃잎으로 옮겨 서고, 가까우면 달려서 곁으로 간다. 패턴 가운데에는 플레이어가 걸어서 멀어진 만큼만 따라간다: 라이덴이 순간이동해 방향이 바뀐 것은 끝난 뒤에 맞춘다
execute if function rlk:boss/raiden/ally/wrong run return run function rlk:boss/raiden/ally/to/over
execute if score #alC rdm matches ..2 run return 0
scoreboard players set #alC rdm 0
execute if score #bk rdm matches 1.. run return 0
execute unless function rlk:boss/raiden/ally/home run return 0
function rlk:boss/raiden/ally/turned
execute if score #pat rdm matches 1.. unless score #t rdm matches -60..60 run return 0
# 반대쪽으로 갈 때는 플레이어의 등 뒤를 가로지르지 않는다
execute unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..3.5] run return run function rlk:boss/raiden/ally/to/over
execute if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..1.2] if score #t rdm matches -35..35 run return 0
scoreboard players set #alSt rdm 2
function rlk:boss/scarlet/rig/play/al_step
