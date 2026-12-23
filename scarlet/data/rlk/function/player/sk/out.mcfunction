# 스킬이 풀리는 틱 (@s = 플레이어; player/sk/tick): 이제 걷기 · 공격 · 닷지 · 패링 · 다른 스킬이 나간다. 클립의 남은 동작은 그것들이 끊는다. 추가타의
# 유예(#gr · #n0)는 이어진다
scoreboard players set #id sk 0
scoreboard players set #st sk 0
scoreboard players set #t sk 0
scoreboard players set #imp sk 0
execute if score #sa sk matches 1 run function rlk:player/sk/sa_end
tag @e[tag=rlk_skk] remove rlk_skk
execute if score @s pmMoveLock matches 1 run function rlk:char/motion/control/unlock
