# 공격을 피한 닷지가 갈 쪽 (@s = 플레이어; player/def/pd · player/def/loose 가 닷지 한 번에 한 번, 효과와 동작보다 먼저 부른다: 동작의 종류와 몸이 볼 쪽이 이것으로 정해진다).
# 사용자 12-24: 「퍼펙트 닷지 시 이동하는 게 뒤로만 움직이는 것이 아닌 누르고 있는 방향대로 움직이도록 변경, 이동 거리 -40%」
#   지금 누르고 있는 이동 키 쪽(화면 기준 여덟 방향: view/dir). 닷지를 누른 뒤에 뗐으면 누를 때의 쪽. 키 없이 누른 닷지는 공격한 적(rlk_hc_atk; 없으면 몸이 보는 쪽)에게서 똑바로 뒤로
# 결과: dashDX · dashDZ(× 1000) · dashUX · dashUZ(× 100) = 가는 쪽, #dgVr cb = 동작(0 뒤로 · 1 앞으로 · 2 왼쪽 · 3 오른쪽: 적을 볼 때의 쪽), 저장소 rlk:pm face = 그 동작의 몸이 볼 쪽
execute unless entity @e[tag=rlk_av,limit=1] run return run function rlk:player/dodge/way_dev
# 닷지 뒤에 낸 다른 행동(평타 · 스킬)이 이미 돌고 있으면 그 걸음의 방향(dashDX · dashDZ)을 건드리지 않는다: 피한 걸음도 없다(player/dodge/away)
execute if score @s pmClip matches 1.. unless score @s pmClip matches 8..10 run return 0
scoreboard players operation #dgIA cb = #inAct view
scoreboard players operation #dgTX cb = #inx view
scoreboard players operation #dgTZ cb = #inz view
# 적 쪽(#dgFX · #dgFZ cb, × 1000)
execute if entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_av,limit=1] facing entity @e[tag=rlk_hc_atk,limit=1] feet rotated ~ 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
execute unless entity @e[tag=rlk_hc_atk,limit=1] at @e[tag=rlk_av,limit=1] rotated as @e[tag=rlk_av,limit=1] rotated ~ 0 positioned ^ ^ ^1 summon minecraft:marker run function rlk:view/dir_at
function rlk:view/unit
scoreboard players operation #dgFX cb = #mx view
scoreboard players operation #dgFZ cb = #mz view
# 가는 쪽(#dgTX · #dgTZ cb, × 1000): 누른 키 → 누를 때의 쪽(위에서 옮겨 둔 #inx · #inz) → 뒤로
function rlk:view/keys
scoreboard players set #dgK cb 0
execute if score #dgMv cb matches 3 run scoreboard players set #dgK cb 1
execute unless score #f view matches 0 run scoreboard players set #dgK cb 2
execute unless score #s view matches 0 run scoreboard players set #dgK cb 2
execute if score #dgK cb matches 2 run function rlk:view/dir
execute if score #dgK cb matches 2 run function rlk:view/unit
execute if score #dgK cb matches 2 run scoreboard players operation #dgTX cb = #mx view
execute if score #dgK cb matches 2 run scoreboard players operation #dgTZ cb = #mz view
scoreboard players operation #inAct view = #dgIA cb
execute if score #dgK cb matches 0 run scoreboard players operation #dgTX cb = #dgFX cb
execute if score #dgK cb matches 0 run scoreboard players operation #dgTX cb *= #neg1 tmp
execute if score #dgK cb matches 0 run scoreboard players operation #dgTZ cb = #dgFZ cb
execute if score #dgK cb matches 0 run scoreboard players operation #dgTZ cb *= #neg1 tmp
scoreboard players operation @s dashDX = #dgTX cb
scoreboard players operation @s dashDZ = #dgTZ cb
scoreboard players operation @s dashUX = #dgTX cb
scoreboard players operation @s dashUX /= #st10 tmp
scoreboard players operation @s dashUZ = #dgTZ cb
scoreboard players operation @s dashUZ /= #st10 tmp
# 동작: 적 쪽과의 각도. 앞으로 = 22.5도 안, 뒤로 = 112.5도 밖, 나머지는 옆(#dgC = 1000000 × cos, #dgS = 왼쪽이면 양수)
scoreboard players operation #dgC cb = #dgTX cb
scoreboard players operation #dgC cb *= #dgFX cb
scoreboard players operation #dgS cb = #dgTZ cb
scoreboard players operation #dgS cb *= #dgFZ cb
scoreboard players operation #dgC cb += #dgS cb
scoreboard players operation #dgS cb = #dgTX cb
scoreboard players operation #dgS cb *= #dgFZ cb
scoreboard players operation #dgA cb = #dgTZ cb
scoreboard players operation #dgA cb *= #dgFX cb
scoreboard players operation #dgS cb -= #dgA cb
scoreboard players set #dgVr cb 3
execute if score #dgS cb matches 1.. run scoreboard players set #dgVr cb 2
execute if score #dgC cb matches 922000.. run scoreboard players set #dgVr cb 1
execute if score #dgC cb matches ..-383500 run scoreboard players set #dgVr cb 0
# 몸이 볼 쪽: 뒤로 = 가는 쪽의 반대, 앞으로 = 가는 쪽, 왼쪽 · 오른쪽 = 가는 쪽이 몸의 왼쪽 · 오른쪽이 되게
execute if score #dgVr cb matches 0 store result storage rlk:pm face.dx double -0.01 run scoreboard players get #dgTX cb
execute if score #dgVr cb matches 0 store result storage rlk:pm face.dz double -0.01 run scoreboard players get #dgTZ cb
execute if score #dgVr cb matches 1 store result storage rlk:pm face.dx double 0.01 run scoreboard players get #dgTX cb
execute if score #dgVr cb matches 1 store result storage rlk:pm face.dz double 0.01 run scoreboard players get #dgTZ cb
execute if score #dgVr cb matches 2 store result storage rlk:pm face.dx double -0.01 run scoreboard players get #dgTZ cb
execute if score #dgVr cb matches 2 store result storage rlk:pm face.dz double 0.01 run scoreboard players get #dgTX cb
execute if score #dgVr cb matches 3 store result storage rlk:pm face.dx double 0.01 run scoreboard players get #dgTZ cb
execute if score #dgVr cb matches 3 store result storage rlk:pm face.dz double -0.01 run scoreboard players get #dgTX cb
