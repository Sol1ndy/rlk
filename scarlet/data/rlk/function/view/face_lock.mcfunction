# 공격 · 스킬을 누름 (@s = 플레이어, 숄더뷰): 바로 조준선 쪽으로 돌고 #viewAimHold 틱 동안 유지
scoreboard players operation @s vAimT = #viewAimHold tmp
tag @e[tag=rlk_lock] remove rlk_lock
function rlk:view/face_aim
