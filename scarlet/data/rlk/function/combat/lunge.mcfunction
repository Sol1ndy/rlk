# 평타가 앞으로 나가는 거리를 고른다 (@s = 플레이어; combat/request · combat/face_late, 몸은 이미 그쪽을 봄: combat/face). 사용자 12-24: 「그걸 좀 더 움직이게 하고」 · 「전진거리 0.6칸정도」
#   pmLg 0 제자리(적이 1.9칸 안) · 1 0.3칸(2.2칸 안) · 2 0.6칸(3.2칸 안, 적이 없을 때) · 3 1.2칸(그보다 먼 적에게 다가가며). 칸과 틱: moves.mjs 의 STEP(발의 자세와 함께)
#   걸음은 동작의 틱마다 combat/lunge_tick 이 옮긴다. 벽과 홍련의 몸 앞에서는 멈춘다
scoreboard players set @s pmLg 2
execute unless entity @e[tag=rlk_lock,limit=1] run return 0
scoreboard players set @s pmLg 3
execute at @e[tag=rlk_av,limit=1] if entity @e[tag=rlk_lock,distance=..3.2] run scoreboard players set @s pmLg 2
execute at @e[tag=rlk_av,limit=1] if entity @e[tag=rlk_lock,distance=..2.2] run scoreboard players set @s pmLg 1
execute at @e[tag=rlk_av,limit=1] if entity @e[tag=rlk_lock,distance=..1.9] run scoreboard players set @s pmLg 0
