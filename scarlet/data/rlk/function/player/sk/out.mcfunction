# 스킬이 풀리는 틱 (@s = 플레이어; player/sk/tick): 이제 걷기 · 공격 · 닷지 · 패링 · 다른 스킬이 나간다. 클립의 남은 동작은 그것들이 끊는다. 추가타의
# 유예(#gr · #n0)는 이어진다. 쇼크 웨이브가 고른 먼 적(rlk_sk_tg)도 놓는다: 남으면 다음 평타와 가드가 그 적을 본다(view/face_aim)
scoreboard players set #id sk 0
scoreboard players set #st sk 0
scoreboard players set #t sk 0
scoreboard players set #imp sk 0
execute if score #sa sk matches 1 run function rlk:player/sk/sa_end
tag @e[tag=rlk_skk] remove rlk_skk
tag @e[tag=rlk_sk_tg] remove rlk_sk_tg
execute if score @s pmMoveLock matches 1 run function rlk:char/motion/control/unlock
