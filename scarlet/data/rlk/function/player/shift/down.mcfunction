# 위치 = 도우미 표식, 온전한 블록의 높이 (player/shift/off; 시작할 때 player/shift/up 이 올려 둔 것): 발밑이 모두 낮은 블록이거나 비었으면 흙길의
# 높이로 되돌린다. 한 모서리라도 온전한 블록 위(0.001칸 바깥까지)면 그 위에 선 채로 둔다: 내리면 몸이 그 블록에 끼어 뚫고 지나간다
scoreboard players set #shLow tmp 0
execute unless block ~-0.301 ~-0.5 ~-0.301 #rlk:low_top unless block ~-0.301 ~-0.5 ~-0.301 #rlk:dash_pass run return 0
execute unless block ~-0.301 ~-0.5 ~0.301 #rlk:low_top unless block ~-0.301 ~-0.5 ~0.301 #rlk:dash_pass run return 0
execute unless block ~0.301 ~-0.5 ~-0.301 #rlk:low_top unless block ~0.301 ~-0.5 ~-0.301 #rlk:dash_pass run return 0
execute unless block ~0.301 ~-0.5 ~0.301 #rlk:low_top unless block ~0.301 ~-0.5 ~0.301 #rlk:dash_pass run return 0
tp 524c4b50-4d52-4947-8000-000000000030 ~ ~-0.0625 ~
