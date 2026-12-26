# 쉰다 (settings/room/sk/hand): 서 있다가 27틱째에 다음 스킬을 시작한다. 앞으로 나아가 있으면 그 사이에 장막 뒤에서 가운데로 돌아온다: 9틱부터 무대가 벽빛에 잠기고, 다 잠긴 13틱에 옮기고, 아바타와
# 렌즈가 제자리에 선 19틱부터 다시 드러난다. 쪽을 넘기면 10틱에서 시작하고 늘 가린다(settings/room/sk/turn)
execute if score #wkT tmp matches 9 if score #wkWy tmp matches 60.. run scoreboard players set #wkV tmp 1
execute if score #wkT tmp matches 13 if score #wkV tmp matches 1 run function rlk:settings/room/sk/home
execute if score #wkT tmp matches 19 run scoreboard players set #wkV tmp 0
execute if score #wkT tmp matches 27.. run function rlk:settings/room/sk/fire
