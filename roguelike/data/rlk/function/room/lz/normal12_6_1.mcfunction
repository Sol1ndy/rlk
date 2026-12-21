# 구역 건설 (normal12_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 19 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 1 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 20 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 24 200 7 26 200 8 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 10 200 2 14 200 3 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 1 200 24 4 200 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 18 200 6 20 200 8 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 200 26 9 200 28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 21 200 2 25 200 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 200 29 27 200 30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 200 34 3 200 35 minecraft:gravel
execute if score #zs room matches 5 run fill 16 200 19 17 200 22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 3 200 16 6 200 18 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 200 2 15 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 14 33 200 15 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 205 7 0 205 10 minecraft:tuff
execute if score #zs room matches 5 run fill 0 203 7 0 203 12 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 208 16 0 208 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 6 201 0 11 201 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 9 207 0 13 208 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 13 208 0 14 208 0 minecraft:andesite
execute if score #zs room matches 5 run fill 5 210 0 7 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 38 0 202 39 minecraft:tuff
execute if score #zs room matches 5 run fill 0 209 31 0 210 36 minecraft:tuff
execute if score #zs room matches 5 run fill 0 207 23 0 207 23 minecraft:iron_ore
execute if score #zs room matches 5 run fill 9 201 39 14 202 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 204 39 2 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 39 8 201 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill 5 201 39 9 202 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 11 201 39 15 202 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 12 39 202 17 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 209 2 39 210 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 11 39 202 15 minecraft:copper_ore
execute if score #zs room matches 5 run fill 37 201 0 37 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 0 27 201 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 202 0 35 203 0 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 0 29 202 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 204 29 39 207 30 minecraft:tuff
execute if score #zs room matches 5 run fill 39 207 28 39 210 30 minecraft:andesite
execute if score #zs room matches 5 run fill 22 205 39 27 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 39 37 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 30 206 39 30 208 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 8 201 6 8 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 7 7 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 8 15 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 9 15 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 11 8 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 11 20 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 12 6 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 12 23 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 13 24 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 14 14 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 14 18 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 14 24 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 15 8 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 15 13 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 15 23 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 16 12 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 17 11 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 25 17 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 29 21 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 29 35 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 30 22 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 30 30 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 30 36 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 31 11 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 31 21 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 31 23 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 31 29 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 31 37 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 32 10 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 32 24 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 32 28 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 33 8 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 33 27 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 34 9 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 34 15 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 34 26 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 34 35 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 35 7 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 35 25 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 36 16 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 36 22 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 37 17 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 37 21 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 38 9 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 38 15 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 38 20 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 38 32 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 8 8 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 8 8 202 10 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 9 14 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 9 14 202 9 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 10 12 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 10 12 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 12 8 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 12 8 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 12 19 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 12 19 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 13 22 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 13 22 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 14 20 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 14 20 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 14 23 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 23 202 14 23 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 15 11 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 15 11 202 15 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 26 16 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 26 16 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 31 20 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 31 20 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 32 21 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 32 21 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 33 11 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 11 202 33 11 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 33 22 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 33 22 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 34 10 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 10 202 34 10 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 34 14 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 12 202 34 14 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 34 19 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 34 19 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 34 31 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 27 202 34 31 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 35 9 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 35 9 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 35 15 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 35 15 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 36 19 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 36 19 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 37 19 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 37 19 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 11 19 201 11 minecraft:deepslate
execute if score #zs room matches 6 run fill 19 202 11 19 202 11 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 26 15 201 26 minecraft:stone
execute if score #zs room matches 6 run fill 15 202 26 15 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 26 17 201 26 minecraft:stone
execute if score #zs room matches 6 run fill 17 202 26 17 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 27 16 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 203 27 16 203 27 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 10 14 202 11 minecraft:deepslate
execute if score #zs room matches 6 run fill 13 203 10 14 203 11 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 10 18 202 13 minecraft:deepslate
execute if score #zs room matches 6 run fill 18 203 10 18 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 12 17 202 13 minecraft:deepslate
execute if score #zs room matches 6 run fill 15 203 12 17 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 10 17 202 11 minecraft:stone
execute if score #zs room matches 6 run fill 15 203 10 17 203 11 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 12 14 202 13 minecraft:stone
execute if score #zs room matches 6 run fill 13 203 12 14 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 27 15 202 27 minecraft:stone
execute if score #zs room matches 6 run fill 15 203 27 15 203 27 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 27 17 202 27 minecraft:stone
execute if score #zs room matches 6 run fill 17 203 27 17 203 27 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 28 17 203 29 minecraft:deepslate
execute if score #zs room matches 6 run fill 15 204 28 17 204 29 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 30 14 203 33 minecraft:deepslate
execute if score #zs room matches 6 run fill 12 204 30 14 204 33 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 32 19 203 33 minecraft:deepslate
execute if score #zs room matches 6 run fill 18 204 32 19 204 33 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 28 14 203 29 minecraft:stone
execute if score #zs room matches 6 run fill 12 204 28 14 204 29 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 28 19 203 31 minecraft:stone
execute if score #zs room matches 6 run fill 18 204 28 19 204 31 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 30 17 203 33 minecraft:stone
execute if score #zs room matches 6 run fill 15 204 30 17 204 33 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 10 30 205 10 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 206 10 30 206 10 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 9 30 205 9 minecraft:stone
execute if score #zs room matches 6 run fill 29 206 9 30 206 9 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 10 29 205 10 minecraft:stone
execute if score #zs room matches 6 run fill 29 206 10 29 206 10 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 4 36 206 4 minecraft:deepslate
execute if score #zs room matches 6 run fill 34 207 4 36 207 4 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 5 35 206 5 minecraft:deepslate
execute if score #zs room matches 6 run fill 35 207 5 35 207 5 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 3 35 206 3 minecraft:stone
execute if score #zs room matches 6 run fill 35 207 3 35 207 3 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 1 29 207 1 minecraft:deepslate
execute if score #zs room matches 6 run fill 29 208 1 29 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 2 31 207 3 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 208 2 31 208 3 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 1 31 207 1 minecraft:stone
execute if score #zs room matches 6 run fill 30 208 1 31 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 2 29 207 3 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 2 29 208 3 minecraft:tuff
execute if score #zs room matches 6 positioned 3 201 3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 34 202 30 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned 19 201 6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned 24 201 6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 30 203 34 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned 25 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 24 201 12 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 21 202 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 6 201 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 15 202 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 22 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 27 201 23 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 7 201 25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 5 201 37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock 1 203 26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 1 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 203 24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 14 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 203 11 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 23 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 1 203 3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 38 203 28 minecraft:wall_torch[facing=west]
return 7
