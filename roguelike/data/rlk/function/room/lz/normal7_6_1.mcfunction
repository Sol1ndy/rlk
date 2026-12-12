# 구역 건설 (normal7_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 42 200 29 43 200 32 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 23 200 31 26 200 33 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 20 207 31 20 209 36 minecraft:iron_ore
execute if score #zs room matches 3 run fill 20 204 24 20 207 28 minecraft:deepslate
execute if score #zs room matches 3 run fill 20 208 21 20 210 23 minecraft:copper_ore
execute if score #zs room matches 3 run fill 39 207 20 39 207 20 minecraft:copper_ore
execute if score #zs room matches 3 run fill 25 207 20 26 208 20 minecraft:andesite
execute if score #zs room matches 3 run fill 24 206 20 24 207 20 minecraft:deepslate
execute if score #zs room matches 3 run fill 29 204 20 32 207 20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 23 202 39 23 204 39 minecraft:deepslate
execute if score #zs room matches 3 run fill 26 201 39 28 202 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 208 39 26 208 39 minecraft:tuff
execute if score #zs room matches 4 run fill 30 203 39 30 205 39 minecraft:tuff
execute if score #zs room matches 4 run fill 59 204 25 59 205 30 minecraft:andesite
execute if score #zs room matches 4 run fill 59 210 27 59 210 28 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 203 22 59 206 27 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 205 30 59 208 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 25 59 209 27 minecraft:tuff
execute if score #zs room matches 4 run fill 59 205 27 59 208 30 minecraft:iron_ore
execute if score #zs room matches 4 run fill 43 207 20 46 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 53 202 20 56 202 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 51 206 20 51 208 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 40 210 20 45 210 20 minecraft:andesite
execute if score #zs room matches 4 run fill 55 201 20 56 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill 41 206 20 45 207 20 minecraft:andesite
execute if score #zs room matches 4 run fill 54 210 39 59 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 56 205 39 56 207 39 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 39 43 202 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 4 run fill 26 201 21 32 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 22 26 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 32 201 22 32 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 23 25 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 23 33 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 23 58 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 24 55 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 53 201 26 54 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 27 31 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 27 52 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 28 30 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 28 49 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 29 48 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 29 51 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 29 55 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 30 58 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill 58 201 32 58 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 34 47 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 35 49 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 35 57 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 37 51 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 37 56 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 52 201 38 54 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 22 31 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 27 202 22 31 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 24 28 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 27 202 24 28 202 26 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 24 31 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 31 202 24 31 202 26 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 25 58 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 56 202 25 58 202 29 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 26 30 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 29 202 26 30 202 26 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 26 55 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 202 26 55 202 28 minecraft:tuff
execute if score #zs room matches 4 run fill 52 201 29 54 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 52 202 29 54 202 37 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 30 51 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 50 202 30 51 202 31 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 30 56 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 202 30 56 202 36 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 32 49 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 49 202 32 49 202 34 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 32 57 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 57 202 32 57 202 34 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 34 51 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 50 202 34 51 202 36 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 24 30 207 25 minecraft:deepslate
execute if score #zs room matches 4 run fill 30 208 24 30 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 54 201 24 54 207 25 minecraft:deepslate
execute if score #zs room matches 4 run fill 54 208 24 54 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 24 29 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 29 208 24 29 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 53 201 24 53 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 53 208 24 53 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 32 51 207 33 minecraft:stone
execute if score #zs room matches 4 run fill 50 208 32 51 208 33 minecraft:tuff
execute if score #zs room matches 4 positioned 40 201 35 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 4 positioned 30 201 30 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 4 positioned 31 202 27 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned 36 201 31 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned 51 202 28 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned 49 202 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 38 201 23 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 58 203 26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 30 201 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock 49 204 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 21 203 32 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 21 203 21 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 58 205 28 minecraft:wall_torch[facing=west]
return 5
