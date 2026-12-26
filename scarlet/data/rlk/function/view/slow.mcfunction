# 2초마다 (@s = 플레이어)
scoreboard players set #t view 0
effect give @s minecraft:invisibility infinite 0 true
attribute @s minecraft:camera_distance base set 0
# 불러와진 청크에 남아 있던 예전 아바타는 view/tick 맨 앞이 매 틱 지운다
# 아바타는 경직용 팀에
team join rlk_stun @e[tag=rlk_av,team=!rlk_stun]
# 조준점 표식과 눈앞 클릭 받이는 하나씩만: 먼 이동 · 세계를 다시 연 뒤에 늦게 읽힌 여분은 지운다(쓰는 줄들은 먼저 있던 하나만 고르거나 모두를 함께 옮긴다)
tag @e[type=minecraft:marker,tag=rlk_aim,limit=1] add rlk_one
tag @e[type=minecraft:interaction,tag=atkBlock,limit=1] add rlk_one
tag @e[type=minecraft:interaction,tag=atkStrike,limit=1] add rlk_one
kill @e[type=minecraft:marker,tag=rlk_aim,tag=!rlk_one]
kill @e[type=minecraft:interaction,tag=atkBlock,tag=!rlk_one]
kill @e[type=minecraft:interaction,tag=atkStrike,tag=!rlk_one]
tag @e[tag=rlk_one] remove rlk_one
# 12-22d 전의 판이 월드에 남긴 대역 리그(그때의 박자 중에 저장하고 나간 월드: 새 아바타에 멈춘 몸이 겹쳐 탐)
kill @e[type=minecraft:item_display,tag=rlk_pl]
kill @e[tag=rlk_pl_basis]
