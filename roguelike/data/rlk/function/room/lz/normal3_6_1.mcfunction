# 구역 건설 (normal3_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 36 200 49 38 200 51 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 205 43 20 205 44 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 202 53 39 205 58 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 205 54 39 207 58 minecraft:andesite
execute if score #zs room matches 2 run fill 39 208 53 39 210 58 minecraft:coal_ore
execute if score #zs room matches 2 run fill 32 201 40 32 202 40 minecraft:iron_ore
execute if score #zs room matches 2 run fill 26 202 40 27 205 40 minecraft:andesite
execute if score #zs room matches 2 run fill 25 201 40 28 201 40 minecraft:deepslate
execute if score #zs room matches 2 run fill 24 207 40 29 208 40 minecraft:andesite
execute if score #zs room matches 2 run fill 39 201 40 39 203 40 minecraft:andesite
execute if score #zs room matches 2 run fill 26 202 40 30 202 40 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 32 207 59 36 209 59 minecraft:tuff
execute if score #zs room matches 2 run fill 25 208 59 27 208 59 minecraft:coal_ore
execute if score #zs room matches 2 run fill 26 204 59 30 204 59 minecraft:copper_ore
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:tuff
execute if score #zs room matches 2 positioned 38 203 55 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 24 201 54 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 30 201 56 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 36 201 41 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 27 201 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 28 201 53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 28 201 44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 38 203 51 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 38 204 53 minecraft:wall_torch[facing=west]
return 3
