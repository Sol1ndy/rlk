# 패링을 누름 (@s = 플레이어, 숄더뷰; player/def/guard): 바로 조준선 쪽으로 돌고 #viewAimHold 틱 동안 유지. 평타와 스킬은 이동 키의 쪽으로 나간다(combat/face)
scoreboard players operation @s vAimT = #viewAimHold tmp
tag @e[tag=rlk_lock] remove rlk_lock
function rlk:view/face_aim
