# 반격 장면이 아직 넣지 않은 피해를 한 번에 (@s = 보스의 몸; 건너뛰기 · /reload · 일시정지): #sqh = 이미 들어간 번수. 맞는 모습을 보지 못했으므로 숫자는 띄우지 않는다.
execute if score #sqh hr matches ..0 run function rlk:boss/scarlet/core/hp/pm15
execute if score #sqh hr matches ..1 run function rlk:boss/scarlet/core/hp/pm15
execute if score #sqh hr matches ..2 run function rlk:boss/scarlet/core/hp/pm15
kill @e[type=minecraft:text_display,tag=dmgText]
scoreboard players set #sqh hr 3
