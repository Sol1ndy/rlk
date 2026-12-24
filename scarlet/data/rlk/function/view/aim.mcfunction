# 조준점 (@s = 플레이어): 화면 가운데(조준선)가 가리키는 곳을 찾아 표식(rlk_aim)을 옮긴다
# 아바타는 걷는 방향을 보고(view/move), 가드 자세(vAimT)로만 이 조준점을 본다. 평타와 스킬은 이동 키의 쪽으로 나가고(combat/face), 조준점은 키 없이 칠 때 가까운 적을 고르는 데 쓴다(view/lock)
scoreboard players set #ai view 0
execute at @s anchored eyes positioned ^ ^ ^4 anchored feet run function rlk:view/aim_step
execute if score @s vAimT matches 1.. run scoreboard players remove @s vAimT 1
execute if score #lk view matches 1 if score #id sk matches 0 run return run function rlk:view/face_aim
# 스킬(vAimT 동안) · 평타(판정까지)는 고른 적만 따라 돈다: 고른 적이 없으면 나간 쪽 그대로
execute if score #lk view matches 1 run return run function rlk:view/face_tg
execute if score @s atkHit matches 1.. if entity @e[tag=rlk_lock,limit=1] run function rlk:view/face_tg
