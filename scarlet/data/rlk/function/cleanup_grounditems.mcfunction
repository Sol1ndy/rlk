# 버려진 UI/시스템 아이템 제거 (다음 틱에 핫바 잠금이 제자리로 복귀시킴)
# 바닥에 아이템이 있을 때만 호출됨(메인 tick에서 게이팅). scarlet/ 팩: 특수 아이템 · 인벤 정리가 없어 팩의 아이템은 무기(rlk_ui)와 왼손의 채움 아이템(rlk_off; F 와 닷지 키가 한 틱에 오면 떨어진다)뿐이다
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_ui:{}}}}}]
kill @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_off:1b}}}}]
