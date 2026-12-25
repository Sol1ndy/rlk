# (매크로 n; @s = 플레이어) 손의 아이템: 모험 모드에서 방벽을 누를 수 있게(can_break) 하고, 누를 때마다 settings/room/hit 를 부르게(rlk:hold) 한다. n 은 틱마다
# 바뀌는 수(0 ~ 7): 구성 요소가 바뀐 틱마다 클라이언트가 누르기를 새로 시작한다(settings/room/hold)
$return run item modify entity @s weapon.mainhand {type:"minecraft:set_components",components:{"minecraft:can_break":{blocks:"minecraft:barrier"},"minecraft:enchantments":{"rlk:hold":1},"minecraft:enchantment_glint_override":false,"minecraft:repair_cost":$(n)}}
