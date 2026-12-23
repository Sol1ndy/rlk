# 준비 자세를 잡는다 (@s = 플레이어; player/sk/input, 숫자 없이 우클릭을 누른 뒤): 조준선 쪽을 보며 숫자를 기다린다. 걸을 수 있고, 공격 · 닷지 · 패링이 끊는다.
# 에너지가 모자라면 잡지 않고, 하던 동작(평타 · 가드 등)이 있으면 풀리는 틱까지 기다린다. 그 사이 우클릭을 떼면 그만둔다
execute unless score #rcG sk matches 2.. run return run scoreboard players set #rq sk 0
execute if score #be sk < #cost sk run return run scoreboard players set #rq sk 0
execute unless function rlk:player/sk/can run return 0
execute if score @s pmClip matches 1.. if score @s pmTick < @s pmOut run return 0
scoreboard players set #rq sk 0
scoreboard players set #rdy sk 1
execute unless entity @s[tag=rlk_body] if entity @e[tag=rlk_av,limit=1] run function rlk:view/face_lock
function rlk:char/motion/go/sk_ready
execute at @e[tag=rlk_body,limit=1] rotated ~ 0 run function rlk:player/sk/fx/ready
