# 위치 = 몸이 설 자리(발밑 가운데). 폭 0.6 · 키 1.8 의 몸이 블록에 닿으면 #lb view 1. player/knockback/check 보다 0.001칸 바깥을 본다: 자리를 × 10000
# 정수로 셈하므로, 벽에 딱 붙은 자리는 반올림으로 벽 속에 0.0001칸 들어갈 수 있고 그러면 몸이 그 벽을 뚫고 지나간다
execute unless block ~-0.301 ~0.001 ~-0.301 #rlk:dash_pass unless block ~-0.301 ~0.001 ~-0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless score #lf view matches 9375.. if block ~-0.301 ~0.001 ~-0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless block ~-0.301 ~0.001 ~0.301 #rlk:dash_pass unless block ~-0.301 ~0.001 ~0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless score #lf view matches 9375.. if block ~-0.301 ~0.001 ~0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless block ~0.301 ~0.001 ~-0.301 #rlk:dash_pass unless block ~0.301 ~0.001 ~-0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless score #lf view matches 9375.. if block ~0.301 ~0.001 ~-0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless block ~0.301 ~0.001 ~0.301 #rlk:dash_pass unless block ~0.301 ~0.001 ~0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless score #lf view matches 9375.. if block ~0.301 ~0.001 ~0.301 #rlk:low_top run scoreboard players set #lb view 1
execute unless block ~-0.301 ~0.9 ~-0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~-0.301 ~0.9 ~0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~0.301 ~0.9 ~-0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~0.301 ~0.9 ~0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~-0.301 ~1.801 ~-0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~-0.301 ~1.801 ~0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~0.301 ~1.801 ~-0.301 #rlk:dash_pass run scoreboard players set #lb view 1
execute unless block ~0.301 ~1.801 ~0.301 #rlk:dash_pass run scoreboard players set #lb view 1
