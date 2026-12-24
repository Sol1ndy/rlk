# 평타와 스킬이 나갈 쪽 (@s = 플레이어, 숄더뷰; combat/request · combat/face_late · player/sk/begin · player/sk/s3/go2): 몸을 바로 그쪽으로 돌린다(보이는 몸은 2 ~ 3틱에 돈다: char/motion/turn/cut).
# 사용자 12-24: 「방향을 입력하면 다음 공격이 그 방향으로 나가도록 해. 예를 들어 1타 끝나고 S를 누른 상태로 2타를 시전하면 뒤를 보면서 2타가 나가는거야」 · 「스킬도 이동방향으로」
#   이동 키를 누르고 있으면 그쪽(화면 기준 여덟 방향). 지금은 안 누르고 있어도 공격을 누른 순간에 누르고 있었으면 그쪽(combat/key_mem). 클릭과 같은 순간에 누른 키도 센다(combat/face_late)
#   키가 없으면 조준선이 가리킨 가까운 적, 없으면 몸이 보던 쪽 앞의 적, 없으면 화면이 보는 쪽 앞의 적(view/lock), 그것도 없으면 몸이 보던 쪽 그대로
# 고른 쪽 가까이의 적(rlk_lock)은 칠 때까지 따라 돈다(view/aim). #fk view 1 = 키로 정했다
scoreboard players set @s vAimT 0
tag @e[tag=rlk_lock] remove rlk_lock
function rlk:view/keys
scoreboard players set #fk view 0
execute unless score #f view matches 0 run scoreboard players set #fk view 1
execute unless score #s view matches 0 run scoreboard players set #fk view 1
execute if score #fk view matches 0 run scoreboard players operation #f view = @s atkBF
execute if score #fk view matches 0 run scoreboard players operation #s view = @s atkBS
execute unless score #f view matches 0 run scoreboard players set #fk view 1
execute unless score #s view matches 0 run scoreboard players set #fk view 1
execute if score #fk view matches 0 run return run function rlk:view/lock
function rlk:view/dir
execute store result storage rlk:view tr.y double 0.01 run scoreboard players get #tg view
function rlk:view/turn_go with storage rlk:view tr
execute at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 run function rlk:view/lock_dir
execute if entity @e[tag=rlk_lock,limit=1] run function rlk:view/face_tg
