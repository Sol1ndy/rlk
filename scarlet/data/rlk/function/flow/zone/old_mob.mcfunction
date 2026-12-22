# 12-22d 전의 판이 월드에 남긴 자리 표시 몹(허스크: 리소스팩이 그 그림을 투명하게 둔다. 홍련의 몸통이 쓰는 것이라 장비만 떠 보였다). 싸우던 공터는
# 처음 상태로 돌리면 다음 틱에 좀비로 다시 선다(flow/zone/start), 허수아비는 flow/tick 이 새로 세운다
execute if entity @e[type=minecraft:husk,tag=rlk_fl_placeholder,tag=!rlk_fl_dm,limit=1] run scoreboard players set #flZs fl 0
execute if entity @e[type=minecraft:husk,tag=rlk_fl_placeholder,tag=!rlk_fl_dm,limit=1] run scoreboard players add #flGen fl 1
execute as @e[type=minecraft:husk,tag=rlk_fl_placeholder] run function rlk:flow/zone/stale
