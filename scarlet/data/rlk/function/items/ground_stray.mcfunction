# 바닥에 떨어진 특수 아이템 실물 (@s = 그 아이템 엔티티, 제자리에서; cleanup_grounditems 가 부른다)
# 평소(서바이벌 · 모험, 인벤 정리가 도는 중): 인벤 정리가 이미 발밑에 드롭을 만들었다 → 남은 사본이라 지운다(예전 그대로).
# 크리에이티브(#gsKeep 1) · 개발자 모드(2): 인벤 정리가 드롭을 만들지 않는다 → 이 실물을 드롭(items/drop: 조준하면 [회수] / [판매])으로 바꾼다.
scoreboard players set #gsKeep tmp 0
execute if entity @a[tag=player,gamemode=creative,limit=1] run scoreboard players set #gsKeep tmp 1
execute if score @a[tag=player,limit=1] devMode matches 1 run scoreboard players set #gsKeep tmp 2
# /give 의 줍는 연출용 가짜 아이템(GiveCommand → ItemEntity.makeFakeItem: 줍기 지연 32767 · 나이 5999, 다음 틱에 스스로 사라짐)은 실물이 아니다:
# 준 아이템은 이미 인벤토리에 있다 → 어느 모드에서도 지우기만 한다(드롭으로 바꾸면 줄 때마다 하나씩 복제된다; real_inv.py 가 본 것)
execute if entity @s[nbt={PickupDelay:32767s}] run scoreboard players set #gsKeep tmp 0
execute if score #gsKeep tmp matches 1.. run data remove storage rlk:gv id
execute if score #gsKeep tmp matches 1.. run data modify storage rlk:gv id set from entity @s Item.components."minecraft:custom_data".rlk.id
execute if score #gsKeep tmp matches 1.. if data storage rlk:gv id run function rlk:items/ground_stray_drop with storage rlk:gv
kill @s
