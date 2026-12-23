# 스킬이 지금 나갈 수 있는가 (@s = 플레이어): 1 = 된다. 닷지로 움직이는 중 · 공중이면 안 된다
execute if score @s dashMoveT matches 1.. run return fail
execute if score @s pmAirN matches 3.. if entity @e[tag=rlk_av,limit=1] run return fail
return 1
