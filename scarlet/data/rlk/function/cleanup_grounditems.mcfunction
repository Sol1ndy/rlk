# 버려진 UI/시스템 아이템 제거 (다음 틱에 핫바/인벤 잠금이 제자리로 복귀시킴)
# 바닥에 아이템이 있을 때만 호출됨(메인 tick에서 게이팅)
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_ui:{}}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_stat:1b}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_eng:1b}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_engi:1b}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_invd:1b}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_lock:1b}}}}]
# 특수 아이템(rlk:{id}): 평소에는 인벤 정리(player/inv/sync → order_drop)가 클릭 · 던지기를 알아채 발밑에 드롭을 만들고 커서의 사본을 지우므로, 바닥에
# 떨어진 실물은 남은 사본이라 지운다. 그 정리가 드롭을 만들지 않는 두 경우 — 크리에이티브(order_keep 이 드롭 없이 목록에서만 뺌: 커서가 클라이언트의
# 것) · 개발자 모드(player/inv/manage 를 부르지 않음) — 에는 커서에서 던진 실물이 그 아이템의 전부다: 지우기 전에 드롭으로 바꾼다(12-13d, 사용자:
# 「버리려고 하거나 인벤토리 닫으면 증발해」; items/ground_stray)
execute as @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk:{}}}}}] at @s run function rlk:items/ground_stray
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_map:1b}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_char:1b}}}}]
