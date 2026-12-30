# 패턴의 제 몫을 하는 동안 다음 창이 나오기 바로 앞(@s = 라이덴의 몸): 플레이어가 움직였거나 화면을 돌렸으면 그녀도 그만큼 돌아 선다. 많이 달라졌으면 꽃잎으로 옮겨 선다. 클립은 그대로 간다
execute if score #alG rdm matches 0 run return 0
execute unless score #alSt rdm matches 8 run return 0
execute unless function rlk:boss/raiden/ally/seen run return run execute as @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] at @s run function rlk:boss/raiden/ally/mark
scoreboard players set #alC rdm 0
execute at @e[type=minecraft:marker,tag=rlk_rd_al,limit=1] unless entity @e[type=minecraft:marker,tag=rlk_rd_ah,limit=1,distance=..1.5] run function rlk:boss/raiden/ally/flash
