# 사라져 있는 틱(@s = 표식): 부를 때까지, 패턴이 끝날 때까지, 자리가 빌 때까지
execute if score #alW rdm matches 2 run return 0
execute if score #alW rdm matches 1 if score #pat rdm matches 1.. run return 0
execute if score #alC rdm matches ..12 run return 0
execute if score #bk rdm matches 1.. run return 0
execute unless function rlk:boss/raiden/ally/home run return run scoreboard players set #alL rdm 0
# 자리가 빨리 움직이고 있으면(플레이어가 라이덴의 둘레를 돈다) 기다린다: 내려서자마자 다시 사라지지 않게
execute at @s if entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..0.3] run scoreboard players add #alL rdm 2
scoreboard players remove #alL rdm 1
execute if score #alL rdm matches ..-1 run scoreboard players set #alL rdm 0
execute at @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1] run tp @s ~ ~ ~
execute if score #alC rdm matches 20.. run scoreboard players set #alL rdm 4
execute if score #alL rdm matches 4.. run function rlk:boss/raiden/ally/to/in
