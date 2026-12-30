# 그 한 칼의 피해(@s = 표식). 플레이어의 타와 같은 틱이면 다음 틱에
execute if score #alD rdm matches 1 run return 0
execute if score #alH rdm matches 1 run return 0
execute if score #gone rdm matches 1 run return 0
scoreboard players set #alD rdm 1
execute as @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] at @s unless entity @s[tag=rlk_mb_inv] run function rlk:boss/raiden/ally/bite
