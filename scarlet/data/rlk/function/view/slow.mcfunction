# 2초마다 (@s = 플레이어)
scoreboard players set #t view 0
effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:camera_distance base set 0
# 불러와진 청크에 남아 있던 예전 아바타는 view/tick 맨 앞이 매 틱 지운다
# 아바타는 경직용 팀에
team join rlk_stun @e[tag=rlk_av,team=!rlk_stun]
# 12-22d 전의 판이 월드에 남긴 대역 리그(그때의 박자 중에 저장하고 나간 월드: 새 아바타에 멈춘 몸이 겹쳐 탐)
kill @e[type=minecraft:item_display,tag=rlk_pl]
kill @e[tag=rlk_pl_basis]
