# 구역 건설 (first10_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 2 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 2 200 40 5 200 43 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 3 200 43 4 200 44 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 17 200 51 20 200 54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 26 17 200 28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 8 200 55 10 200 56 minecraft:gravel
execute if score #zs room matches 5 run fill 29 200 35 31 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 208 23 0 210 27 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 203 39 0 203 39 minecraft:andesite
execute if score #zs room matches 5 run fill 0 202 36 0 203 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill 7 209 20 10 210 20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 1 205 20 2 207 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 14 208 20 18 210 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 207 20 10 209 20 minecraft:tuff
execute if score #zs room matches 5 run fill 13 210 20 13 210 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 206 56 0 208 58 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 204 43 0 205 48 minecraft:andesite
execute if score #zs room matches 5 run fill 0 207 58 0 208 58 minecraft:cobblestone
execute if score #zs room matches 5 run fill 14 206 59 18 209 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 2 210 59 2 210 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 210 59 14 210 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 201 59 8 204 59 minecraft:andesite
execute if score #zs room matches 5 run fill 0 202 59 2 202 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 29 39 210 29 minecraft:andesite
execute if score #zs room matches 5 run fill 39 201 21 39 202 26 minecraft:andesite
execute if score #zs room matches 5 run fill 39 204 20 39 206 25 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 205 32 39 208 32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 35 39 203 39 minecraft:andesite
execute if score #zs room matches 5 run fill 27 207 20 29 210 20 minecraft:tuff
execute if score #zs room matches 5 run fill 20 204 20 20 205 20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 29 203 20 30 203 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 23 203 20 28 206 20 minecraft:tuff
execute if score #zs room matches 5 run fill 35 209 20 35 209 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 33 201 20 35 201 20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 204 48 39 205 48 minecraft:tuff
execute if score #zs room matches 5 run fill 39 205 45 39 205 47 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 203 49 39 204 50 minecraft:iron_ore
execute if score #zs room matches 5 run fill 26 208 59 29 209 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 201 59 28 201 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 28 204 59 32 204 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 201 59 36 203 59 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 59 39 201 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 4 201 21 6 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 21 18 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 25 19 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 26 20 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 27 24 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 30 6 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 31 3 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 31 8 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 32 1 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 32 9 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 33 2 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 33 8 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 33 10 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 35 11 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 37 1 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 37 9 201 40 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 39 8 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 41 31 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 42 28 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 42 33 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 43 10 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 43 27 201 48 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 43 33 201 48 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 44 11 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 44 26 201 46 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 45 12 201 49 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 47 8 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 48 4 201 49 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 48 8 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 48 32 201 48 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 49 31 201 49 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 50 6 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 51 6 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 21 20 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 21 20 202 21 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 21 22 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 21 22 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 22 5 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 22 5 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 22 19 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 22 19 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 25 20 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 25 20 202 25 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 26 21 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 26 21 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 26 23 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 23 202 26 23 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 32 5 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 32 5 202 32 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 33 7 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 202 33 7 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 34 3 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 34 3 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 34 5 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 34 5 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 34 8 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 34 8 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 35 4 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 35 4 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 36 1 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 36 1 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 36 9 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 36 9 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 43 32 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 43 32 202 47 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 22 6 201 22 minecraft:deepslate
execute if score #zs room matches 6 run fill 6 202 22 6 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 22 4 201 22 minecraft:stone
execute if score #zs room matches 6 run fill 4 202 22 4 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 21 21 202 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 203 21 21 203 25 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 22 20 202 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 203 22 20 203 24 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 23 5 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 203 23 5 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 23 6 202 23 minecraft:deepslate
execute if score #zs room matches 6 run fill 6 203 23 6 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 23 4 202 23 minecraft:stone
execute if score #zs room matches 6 run fill 4 203 23 4 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 24 8 203 25 minecraft:deepslate
execute if score #zs room matches 6 run fill 6 204 24 8 204 25 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 28 5 203 28 minecraft:deepslate
execute if score #zs room matches 6 run fill 4 204 28 5 204 28 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 24 5 203 27 minecraft:stone
execute if score #zs room matches 6 run fill 4 204 24 5 204 27 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 24 9 203 28 minecraft:stone
execute if score #zs room matches 6 run fill 9 204 24 9 204 28 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 26 8 203 28 minecraft:stone
execute if score #zs room matches 6 run fill 6 204 26 8 204 28 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 30 35 205 31 minecraft:stone
execute if score #zs room matches 6 run fill 34 206 30 35 206 31 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 49 30 206 49 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 207 49 30 207 49 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 52 3 206 53 minecraft:deepslate
execute if score #zs room matches 6 run fill 3 207 52 3 207 53 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 54 2 206 54 minecraft:deepslate
execute if score #zs room matches 6 run fill 1 207 54 2 207 54 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 49 29 206 50 minecraft:stone
execute if score #zs room matches 6 run fill 29 207 49 29 207 50 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 50 13 206 51 minecraft:stone
execute if score #zs room matches 6 run fill 12 207 50 13 207 51 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 50 30 206 50 minecraft:stone
execute if score #zs room matches 6 run fill 30 207 50 30 207 50 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 52 2 206 53 minecraft:stone
execute if score #zs room matches 6 run fill 1 207 52 2 207 53 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 54 3 206 54 minecraft:stone
execute if score #zs room matches 6 run fill 3 207 54 3 207 54 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 29 26 207 29 minecraft:deepslate
execute if score #zs room matches 6 run fill 26 208 29 26 208 29 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 34 4 207 34 minecraft:deepslate
execute if score #zs room matches 6 run fill 4 208 34 4 208 34 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 58 23 207 58 minecraft:deepslate
execute if score #zs room matches 6 run fill 21 208 58 23 208 58 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 29 27 207 30 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 29 27 208 30 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 30 26 207 31 minecraft:stone
execute if score #zs room matches 6 run fill 25 208 30 26 208 31 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 32 4 207 33 minecraft:stone
execute if score #zs room matches 6 run fill 4 208 32 4 208 33 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 33 3 207 33 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 33 3 208 33 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 33 5 207 33 minecraft:stone
execute if score #zs room matches 6 run fill 5 208 33 5 208 33 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 48 6 207 49 minecraft:stone
execute if score #zs room matches 6 run fill 5 208 48 6 208 49 minecraft:tuff
execute if score #zs room matches 6 positioned 3 201 46 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 6 positioned 38 201 36 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned 33 201 53 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned 33 201 49 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 6 positioned 31 201 27 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 23 201 55 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 3 201 29 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 6 positioned 12 201 54 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 17 201 32 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned 33 201 54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 16 201 47 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 3 201 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 23 201 41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 15 201 31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 5 203 36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 19 201 41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 29 201 36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 1 201 58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 19 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 29 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 18 201 42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 38 205 52 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 38 204 45 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 38 203 22 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 34 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 13 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 1 203 57 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 38 205 53 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 16 203 21 minecraft:wall_torch[facing=south]
return 7
