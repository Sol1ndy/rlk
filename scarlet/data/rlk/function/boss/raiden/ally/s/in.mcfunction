# 내려서는 틱(@s = 표식, at 그 자리)
execute if score @s hrRigT matches 5 run function rlk:boss/raiden/fx/snd/p3/ally_in
execute if score #alP rdm matches 1.. if score @s hrRigT matches 10 run return run function rlk:boss/raiden/ally/join
execute if score @s hrRigT matches 19 run return run function rlk:boss/raiden/ally/to/stand
# 내려서는 동안에도 플레이어의 걸음을 따라간다: 그 자리에 내려서면 지나가는 그의 앞을 가린다
execute if score #alP rdm matches 0 if score @s hrRigT matches 0..9 if function rlk:boss/raiden/ally/home run function rlk:boss/raiden/ally/near
execute if score #alP rdm matches 1.. if score @s hrRigT matches 0..9 if function rlk:boss/raiden/ally/seen run function rlk:boss/raiden/ally/near
# 내려선 뒤에는 움직이는 플레이어를 바로 따라 달린다
execute if score #alP rdm matches 0 if score @s hrRigT matches 10..18 if function rlk:boss/raiden/ally/home at @s unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..1.2] run function rlk:boss/raiden/ally/to/step
