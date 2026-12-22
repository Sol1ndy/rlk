# 공터 #flSt 의 자리 표시 몹(맵 zones[n].mobs 의 바닥 칸; 모두 태그 rlk_fl_placeholder · rlk_fl_z<n>). 바닐라 몹이고, 다음 틱에 몹 공통층
# (rlk:tick 의 몹 상자 → mob/setup)이 팩의 몹으로 만든다(체력 mhp0 · 머리 위 체력바 · 균형치 · 아바타를 노림)
scoreboard players set #flSdN fl 0
scoreboard players set #flChT fl 0
execute if score #flSt fl matches 1 run function rlk:flow/zone/z1
execute if score #flSt fl matches 2 run function rlk:flow/zone/z2
execute if score #flSt fl matches 3 run function rlk:flow/zone/z3
execute if score #flSt fl matches 4 run function rlk:flow/zone/z4
