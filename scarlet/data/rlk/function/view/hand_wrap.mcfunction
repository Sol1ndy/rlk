# (@s = 플레이어) 손(핫바 1번 · 왼손)의 무기를 3인칭에서 안 보이는 모델(rlk:h/iron_sword)로. 모델이 다른 무기를 넣으면 그 줄과 리소스팩의 items/h/ 파일을 더한다
execute if items entity @s hotbar.0 *[minecraft:item_model="minecraft:iron_sword"] run item modify entity @s hotbar.0 {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:h/iron_sword"}}
execute if items entity @s weapon.offhand *[minecraft:item_model="minecraft:iron_sword"] run item modify entity @s weapon.offhand {type:"minecraft:set_components",components:{"minecraft:item_model":"rlk:h/iron_sword"}}
