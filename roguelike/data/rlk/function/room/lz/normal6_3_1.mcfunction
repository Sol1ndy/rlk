# 구역 건설 (normal6_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 20 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 21 209 20 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 1 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 1 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 23 200 6 27 200 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 200 12 40 200 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 36 200 30 40 200 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 54 200 21 57 200 24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 31 200 4 35 200 5 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 200 6 31 200 9 minecraft:gravel
execute if score #zs room matches 5 run fill 47 200 9 50 200 11 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 202 14 20 202 16 minecraft:iron_ore
execute if score #zs room matches 5 run fill 20 203 16 20 206 16 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 208 7 20 209 12 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 205 7 20 207 10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 202 14 20 204 15 minecraft:coal_ore
execute if score #zs room matches 5 run fill 31 209 0 32 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 201 0 32 204 0 minecraft:andesite
execute if score #zs room matches 5 run fill 23 205 0 25 208 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 28 207 0 32 207 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 205 31 20 206 36 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 27 20 204 30 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 207 27 20 207 31 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 202 24 20 205 27 minecraft:andesite
execute if score #zs room matches 5 run fill 25 207 39 27 209 39 minecraft:tuff
execute if score #zs room matches 5 run fill 27 203 39 30 203 39 minecraft:tuff
execute if score #zs room matches 5 run fill 25 209 39 26 210 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 24 210 39 28 210 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 204 16 59 207 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 206 16 59 208 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 41 209 0 43 210 0 minecraft:tuff
execute if score #zs room matches 5 run fill 42 207 0 44 208 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 209 27 59 210 32 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 201 27 59 201 30 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 35 59 202 38 minecraft:andesite
execute if score #zs room matches 5 run fill 49 204 39 53 205 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill 44 201 39 49 202 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 52 206 39 56 207 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 36 201 1 41 201 1 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 2 36 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 2 42 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 3 43 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 3 57 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 4 44 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 4 54 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 5 44 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 6 35 201 6 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 6 52 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 6 58 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 7 33 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 8 34 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 8 42 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 8 53 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 8 57 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 9 33 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 9 41 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 9 43 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 10 51 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 12 53 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 12 57 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 13 56 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 14 55 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 15 49 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 16 50 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 17 45 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 17 51 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 18 51 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 24 50 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 25 44 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 26 41 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 26 49 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 26 55 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 27 42 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 27 48 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 28 47 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 29 32 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 30 29 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 31 28 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 32 27 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 37 36 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 38 35 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 2 39 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 2 39 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 3 40 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 3 40 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 4 41 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 41 202 4 41 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 5 42 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 5 42 202 7 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 6 36 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 6 36 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 7 35 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 34 202 7 35 202 7 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 8 35 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 8 35 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 8 56 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 202 8 56 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 9 53 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 53 202 9 53 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 9 57 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 57 202 9 57 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 17 48 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 17 48 202 20 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 18 49 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 49 202 18 49 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 21 46 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 21 46 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 21 48 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 48 202 21 48 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 25 45 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 202 25 45 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 26 44 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 202 26 44 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 26 47 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 46 202 26 47 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 27 44 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 27 44 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 27 54 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 54 202 27 54 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 27 55 201 27 minecraft:deepslate
execute if score #zs room matches 6 run fill 55 202 27 55 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 27 53 201 27 minecraft:stone
execute if score #zs room matches 6 run fill 53 202 27 53 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 21 47 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 47 203 21 47 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 28 50 202 29 minecraft:deepslate
execute if score #zs room matches 6 run fill 50 203 28 50 203 29 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 28 56 202 29 minecraft:deepslate
execute if score #zs room matches 6 run fill 54 203 28 56 203 29 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 32 56 202 32 minecraft:deepslate
execute if score #zs room matches 6 run fill 54 203 32 56 203 32 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 28 53 202 32 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 28 53 203 32 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 30 50 202 32 minecraft:stone
execute if score #zs room matches 6 run fill 50 203 30 50 203 32 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 30 56 202 31 minecraft:stone
execute if score #zs room matches 6 run fill 54 203 30 56 203 31 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 36 54 205 38 minecraft:stone
execute if score #zs room matches 6 run fill 50 206 36 54 206 38 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 1 58 206 1 minecraft:deepslate
execute if score #zs room matches 6 run fill 58 207 1 58 207 1 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 2 58 206 5 minecraft:stone
execute if score #zs room matches 6 run fill 58 207 2 58 207 5 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 24 47 207 25 minecraft:deepslate
execute if score #zs room matches 6 run fill 46 208 24 47 208 25 minecraft:tuff
execute if score #zs room matches 6 run fill 20 186 11 26 199 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 28 186 11 31 199 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 186 11 40 199 15 minecraft:deepslate
execute if score #zs room matches 7 run fill 41 186 32 46 199 39 minecraft:deepslate
execute if score #zs room matches 8 run fill 21 186 12 25 186 14 minecraft:deepslate
execute if score #zs room matches 8 run fill 21 187 12 25 188 14 minecraft:lava
execute if score #zs room matches 8 run fill 21 189 12 25 201 14 minecraft:air
execute if score #zs room matches 8 run fill 29 186 12 30 186 14 minecraft:deepslate
execute if score #zs room matches 8 run fill 29 187 12 30 188 14 minecraft:lava
execute if score #zs room matches 8 run fill 29 189 12 30 201 14 minecraft:air
execute if score #zs room matches 8 run fill 34 186 12 39 186 14 minecraft:deepslate
execute if score #zs room matches 8 run fill 34 187 12 39 188 14 minecraft:lava
execute if score #zs room matches 8 run fill 34 189 12 39 201 14 minecraft:air
execute if score #zs room matches 8 run fill 42 186 33 45 186 38 minecraft:deepslate
execute if score #zs room matches 8 run fill 42 187 33 45 188 38 minecraft:lava
execute if score #zs room matches 8 run fill 42 189 33 45 201 38 minecraft:air
execute if score #zs room matches 8 positioned 24 201 15 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 8 positioned 46 201 4 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned 54 202 6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 36 201 34 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 31 201 20 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 27 201 29 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 43 201 10 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned 27 202 35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 53 201 16 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned 26 201 24 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 8 positioned 27 201 10 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned 48 202 27 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 29 201 18 run function rlk:room/prop/m_work
execute if score #zs room matches 8 positioned 36 202 1 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 8 positioned 48 203 19 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned 42 201 29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 51 204 28 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 38 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 38 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 35 201 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 55 201 23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 44 201 1 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 56 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 33 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 33 201 1 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 36 202 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 30 202 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 58 204 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 58 203 24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 26 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 21 203 20 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 58 203 14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 58 204 9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 36 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 58 203 30 minecraft:wall_torch[facing=west]
return 9
