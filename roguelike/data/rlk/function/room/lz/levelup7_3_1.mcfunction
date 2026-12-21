# 구역 건설 (levelup7_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 38 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 21 200 26 22 200 27 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 200 34 32 200 36 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 207 23 20 207 23 minecraft:tuff
execute if score #zs room matches 2 run fill 20 203 35 20 205 37 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 206 29 20 208 31 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 207 35 20 207 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 201 29 20 201 33 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 204 27 39 206 32 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 39 205 30 39 205 30 minecraft:cobblestone
execute if score #zs room matches 2 run fill 28 207 20 29 208 20 minecraft:deepslate
execute if score #zs room matches 2 run fill 36 207 20 39 209 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 201 20 24 201 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 29 202 39 33 205 39 minecraft:andesite
execute if score #zs room matches 2 run fill 20 201 39 20 201 39 minecraft:tuff
execute if score #zs room matches 2 run fill 29 210 39 30 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 205 39 36 208 39 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 21 38 210 38 minecraft:air
execute if score #zs room matches 2 run fill 34 201 21 34 201 22 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 22 35 201 24 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 24 37 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 25 38 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 21 38 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 21 38 202 21 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 22 38 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 36 202 22 38 202 23 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 24 38 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 38 202 24 38 202 24 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 21 30 206 23 minecraft:stone
execute if score #zs room matches 2 run fill 28 207 21 30 207 23 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 23 34 207 24 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 23 34 208 24 minecraft:tuff
execute if score #zs room matches 2 positioned 35 201 30 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 21 201 21 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 32 201 22 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned 22 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 30 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 22 201 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 27 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 38 203 38 minecraft:wall_torch[facing=north]
return 3
