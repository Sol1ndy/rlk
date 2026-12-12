# 구역 건설 (levelup11_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 4 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 5 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 24 200 31 28 200 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 200 32 14 200 33 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 30 24 200 32 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 200 11 37 200 14 minecraft:deepslate
execute if score #zs room matches 5 run fill 25 200 36 26 200 37 minecraft:gravel
execute if score #zs room matches 5 run fill 33 200 31 37 200 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 200 52 11 200 53 minecraft:gravel
execute if score #zs room matches 5 run fill 35 200 16 38 200 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 200 39 2 200 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 200 27 15 200 29 minecraft:cobblestone
execute if score #zs room matches 5 run fill 28 200 3 31 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill 0 202 36 0 204 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 203 32 0 203 37 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 201 24 0 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 0 210 29 0 210 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 6 210 20 6 210 20 minecraft:andesite
execute if score #zs room matches 5 run fill 11 205 20 13 206 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 10 202 20 11 202 20 minecraft:tuff
execute if score #zs room matches 5 run fill 13 203 20 17 205 20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 210 53 0 210 54 minecraft:andesite
execute if score #zs room matches 5 run fill 0 203 50 0 206 53 minecraft:tuff
execute if score #zs room matches 5 run fill 0 208 48 0 210 49 minecraft:andesite
execute if score #zs room matches 5 run fill 19 205 52 19 208 57 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 205 44 19 206 47 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 201 52 19 202 54 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 206 46 19 208 51 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 205 59 5 206 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill 15 208 59 19 209 59 minecraft:andesite
execute if score #zs room matches 5 run fill 12 201 59 17 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 209 59 19 210 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 7 20 202 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 9 20 210 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 209 3 20 209 7 minecraft:tuff
execute if score #zs room matches 5 run fill 20 206 12 20 206 14 minecraft:iron_ore
execute if score #zs room matches 5 run fill 20 206 5 20 209 5 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 204 11 20 204 11 minecraft:tuff
execute if score #zs room matches 5 run fill 39 210 7 39 210 10 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 18 39 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill 39 208 5 39 210 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 201 0 34 201 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 23 202 0 26 203 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 202 0 32 203 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 205 21 39 205 21 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 208 25 39 210 27 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 201 36 39 203 36 minecraft:tuff
execute if score #zs room matches 5 run fill 28 206 39 30 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill 27 205 39 29 208 39 minecraft:cobblestone
execute if score #zs room matches 6 run fill 34 201 39 39 203 39 minecraft:tuff
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 6 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 6 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 6 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 6 run fill 25 201 1 26 201 2 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 2 27 201 4 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 3 26 201 3 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 6 26 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 7 25 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 8 24 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 9 22 201 9 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 20 32 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 21 27 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 22 26 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 22 36 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 25 29 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 25 32 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 26 28 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 27 31 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 28 5 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 28 30 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 29 4 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 29 35 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 30 2 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 30 34 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 31 1 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 34 23 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 35 9 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 35 14 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 35 20 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 35 24 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 36 9 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 36 13 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 36 24 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 37 4 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 37 8 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 37 12 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 38 5 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 38 9 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 39 8 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 40 18 201 40 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 41 14 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 41 18 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 42 11 201 43 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 1 24 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 1 24 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 3 25 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 202 3 25 202 3 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 6 23 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 6 23 202 6 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 7 21 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 7 21 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 31 2 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 31 2 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 32 4 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 32 4 202 34 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 33 1 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 33 1 202 33 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 35 3 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 35 3 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 35 5 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 35 5 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 35 18 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 35 18 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 35 21 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 35 21 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 36 4 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 36 4 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 36 7 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 202 36 7 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 36 14 201 39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 14 202 36 14 202 39 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 36 20 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 36 20 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 36 23 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 36 23 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 39 19 201 39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 39 19 202 39 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 32 3 202 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 203 32 3 203 34 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 35 4 202 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 203 35 4 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 36 17 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 203 36 17 203 38 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 4 26 206 5 minecraft:deepslate
execute if score #zs room matches 6 run fill 25 207 4 26 207 5 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 1 38 206 3 minecraft:stone
execute if score #zs room matches 6 run fill 33 207 1 38 207 3 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 25 31 207 26 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 208 25 31 208 26 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 27 30 207 27 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 208 27 30 208 27 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 26 29 207 27 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 26 29 208 27 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 30 4 207 31 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 30 4 208 31 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 34 1 207 37 minecraft:stone
execute if score #zs room matches 7 run fill 1 208 34 1 208 37 minecraft:tuff
execute if score #zs room matches 7 run fill 10 201 54 11 207 55 minecraft:stone
execute if score #zs room matches 7 run fill 10 208 54 11 208 55 minecraft:tuff
execute if score #zs room matches 7 run fill 9 201 55 9 207 56 minecraft:stone
execute if score #zs room matches 7 run fill 9 208 55 9 208 56 minecraft:tuff
execute if score #zs room matches 7 run fill 10 201 56 10 207 56 minecraft:stone
execute if score #zs room matches 7 run fill 10 208 56 10 208 56 minecraft:tuff
execute if score #zs room matches 7 run fill 20 186 11 27 199 16 minecraft:deepslate
execute if score #zs room matches 7 run fill 29 186 11 39 199 16 minecraft:deepslate
execute if score #zs room matches 8 run fill 34 186 15 39 199 20 minecraft:deepslate
execute if score #zs room matches 8 run fill 21 186 12 26 186 15 minecraft:deepslate
execute if score #zs room matches 8 run fill 21 187 12 26 188 15 minecraft:lava
execute if score #zs room matches 8 run fill 21 189 12 26 201 15 minecraft:air
execute if score #zs room matches 9 run fill 30 186 12 38 186 15 minecraft:deepslate
execute if score #zs room matches 9 run fill 30 187 12 38 188 15 minecraft:lava
execute if score #zs room matches 9 run fill 30 189 12 38 201 15 minecraft:air
execute if score #zs room matches 9 run fill 35 186 16 38 186 19 minecraft:deepslate
execute if score #zs room matches 9 run fill 35 187 16 38 188 19 minecraft:lava
execute if score #zs room matches 9 run fill 35 189 16 38 201 19 minecraft:air
execute if score #zs room matches 9 positioned 9 202 38 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 29 201 4 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 24 201 24 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 30 201 33 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 1 201 42 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 6 201 56 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 16 201 32 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 21 201 33 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 28 201 16 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned 23 201 28 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 11 201 58 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 34 201 12 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 13 202 41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 29 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 34 202 24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 2 201 58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 33 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 1 202 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 12 201 28 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 20 203 37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 23 201 26 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 27 201 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock 24 204 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 18 204 40 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 38 204 36 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 34 205 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 14 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 38 203 9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 205 6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 21 205 2 minecraft:wall_torch[facing=east]
return 10
