# 쿼드러플렛의 착지 (14틱, 히트 스톱이 풀린 틱; @s = 플레이어, at 몸 rotated ~ 0): 앞발이 조금 미끄러진다. 이 틱의 걸음은 여기서 바로 옮긴다: 13틱에 걸어 두면 히트 스톱으로 선 자세가 미끄러진다
function rlk:player/sk/fx/s1b_l
execute positioned ^ ^ ^1 if entity @e[tag=rlk_mob,distance=..1] run return 0
function rlk:player/sk/go_step {v:120,n:1}
function rlk:player/step_move_tick
function rlk:player/sk/go_step {v:80,n:1}
