# 한 칼의 틱(@s = 표식): 벨 자리는 플레이어 쪽에서 잰다. 10틱에 라이덴의 앞 1.1칸에서 베고, 화면의 오른쪽으로 지나간다
execute if score @s hrRigT matches -1..8 at @e[type=minecraft:husk,tag=rlk_mb_body,limit=1] facing entity @e[tag=rlk_body,limit=1] feet rotated ~ 0 positioned ^0.9 ^ ^1.1 rotated ~180 0 run function rlk:boss/raiden/ally/aim
execute if score @s hrRigT matches -1..8 run function rlk:boss/raiden/ally/spin
execute if score @s hrRigT matches 3 run function rlk:boss/raiden/ally/run {n:6}
execute if score @s hrRigT matches 4 run function rlk:boss/raiden/ally/run {n:5}
execute if score @s hrRigT matches 5 run function rlk:boss/raiden/ally/run {n:4}
execute if score @s hrRigT matches 6 run function rlk:boss/raiden/ally/run {n:3}
execute if score @s hrRigT matches 7 run function rlk:boss/raiden/ally/run {n:2}
execute if score @s hrRigT matches 8 run function rlk:boss/raiden/ally/run {n:1}
execute if score @s hrRigT matches 9 run function rlk:boss/raiden/ally/slash
execute if score @s hrRigT matches 10 run function rlk:boss/raiden/ally/hurt
execute if score @s hrRigT matches 11 run function rlk:boss/raiden/ally/hurt
execute if score @s hrRigT matches 10..13 at @s rotated as @a[tag=player,limit=1] rotated ~ 0 run tp @s ^-0.45 ^ ^0.2
execute if score @s hrRigT matches -1..13 run function rlk:boss/raiden/ally/sync
# 그리고 곁으로 달려 돌아온다
execute if score @s hrRigT matches 23 run function rlk:boss/raiden/ally/to/step
