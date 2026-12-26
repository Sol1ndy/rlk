# 3째 창을 던진다(@s = 몸): 크게 떠 있던 그림이 날아가며 제 크기로 줄어든다
data merge entity @e[tag=rlk_rd_lc2,limit=1] {transformation:{scale:[1.45f,1.45f,1.45f]},start_interpolation:0,interpolation_duration:5}
execute as @e[type=minecraft:marker,tag=rlk_rd_pl2,tag=!rlk_rd_pf,limit=1] at @s run function rlk:boss/raiden/proj/lance/throw
