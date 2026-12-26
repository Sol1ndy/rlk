# 닷지 키(무기를 떨어뜨린다)가 온 틱 (@s = 플레이어; player/key/tick): F 가 한 서버 틱에 함께 왔으면 왼손의 채움 아이템(player/hotbar/fill)이 그 흔적이다
# 닷지 키가 먼저 와서 빈손이었으면 채움 아이템만 핫바로 넘어온다
execute if items entity @s hotbar.* *[minecraft:custom_data~{rlk_off:1b}] run scoreboard players set #kW view 1
# 닷지 키 · F · 닷지 키가 왔으면(닷지 키를 누르고 있을 때의 되풀이) 그 채움 아이템까지 떨어져 바닥에 있다. 바닥의 것은 player/def/key_ev 가 지운다
execute if score #kW view matches 0 if entity @e[type=minecraft:item,nbt={Item:{components:{"minecraft:custom_data":{rlk_off:1b}}}}] run scoreboard players set #kW view 1
