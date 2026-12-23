# 준비 자세를 잡는다 (@s = 플레이어; player/sk/in/try): 조준선 쪽을 보며 숫자를 기다린다. 걸을 수 있고, 공격 · 닷지 · 패링이 끊는다
scoreboard players set #rdy sk 1
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/face_lock
function rlk:char/motion/go/sk_ready
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/ready
