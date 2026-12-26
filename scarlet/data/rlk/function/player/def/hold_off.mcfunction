# 막기가 끝났는데 아직 칼을 들고 있다 (@s = 플레이어; player/def/hold): 떼었으면 다섯 틱에 내린다(클립 32: 그동안 무엇이든 바로 할 수 있다). 장면의 잠금은 건드리지 않고(클립을 바꾸면 풀린다) 풀린 뒤에 내린다
execute if score @s pmMoveLock matches 1 run return 0
execute if score #kH view matches 0 unless entity @s[tag=rlk_mb_camh] run return run function rlk:char/motion/go/guard_down
function rlk:char/motion/finish
