# FN-cam: mboss/cam/ready 의 안쪽 (@s = 잡혀 있는 플레이어). 플레이어의 크기도 이 틱에 되돌린다: 크기가 앉는 높이에 쓰이려면 한 틱이 지나야 한다.
# 아바타의 크기는 still 에서 이미 돌아왔다: 그 뒤에 다시 만들어진 아바타(mboss/cam/av)를 위해 한 번 더 한다.
# (디스플레이는 NBT 를 다시 받으면 마지막 움직임을 처음부터 되풀이한다: 길이 0 을 함께 주어 선 자세 그대로 보이게)
attribute @s minecraft:scale modifier remove rlk:mb_cam
execute as @e[type=minecraft:mannequin,tag=rlk_av,limit=1] run attribute @s minecraft:scale modifier remove rlk:mb_cam
execute as @e[type=minecraft:item_display,tag=rlk_pm] run data merge entity @s {interpolation_duration:0,view_range:1.5f}
