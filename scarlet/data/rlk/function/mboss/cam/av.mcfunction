# FN-cam (12-24e): @s = 연출 카메라에 잡힌, 또는 이번 틱에 잡힐 플레이어. 잡혀 있는 동안에는 view/tick 이 쉬므로, 아바타가 지워졌거나 시점을 새로 만들면서
# (view/fresh: 재접속) 몸 표식 rlk_body 가 플레이어에게 넘어와 있으면 여기서 아바타를 다시 만들고 표식을 돌려준다. 자리는 잡힐 때 적어 둔 아바타의
# 자리(rlk:mboss camret), 적어 둔 것이 없으면 평소처럼 플레이어의 자리(view/new). 개발자 모드에서는 플레이어가 몸이므로 만들지 않는다.
# 잡혀 있는 동안 없어진 카메라도 여기서 먼저 만든다: 전투 틱의 맨 앞(mboss/world)이라 이번 틱의 카메라 줄이 새 카메라에 그대로 듣는다
# (#mbCamS mb 0: 장면이 스스로 지운 것은 만들지 않는다)
execute if score #mbCamS mb matches 1 if entity @s[tag=rlk_mb_camh] unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam1,limit=1] at @s positioned ^ ^ ^-4 run function rlk:mboss/cam/anew {id:1}
execute if score #mbCamS mb matches 1 if entity @s[tag=rlk_mb_camh] unless entity @e[type=minecraft:item_display,tag=rlk_mb_cam2,limit=1] at @s positioned ^ ^ ^-4 run function rlk:mboss/cam/anew {id:2}
execute if entity @e[tag=rlk_av,limit=1] unless entity @s[tag=rlk_body] run return 0
execute if score @s devMode matches 1 run return 0
execute unless entity @e[tag=rlk_av,limit=1] if data storage rlk:mboss camret.x run function rlk:mboss/cam/av_at with storage rlk:mboss camret
execute unless entity @e[tag=rlk_av,limit=1] run function rlk:view/new
# 새 아바타도 남은 장면 동안 화면에 보이지 않게 줄인다(mboss/cam/veil_in 은 잡히는 틱에 한 번 돈다: 잡히기 전이면 그때 돈다)
execute if entity @s[tag=rlk_mb_camh] run function rlk:mboss/cam/veil_in
execute if entity @e[tag=rlk_av,limit=1] run tag @s remove rlk_body
