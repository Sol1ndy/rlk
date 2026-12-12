# 구역 건설 (normal27_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill 40 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 52 200 16 53 200 17 minecraft:deepslate
execute if score #zs room matches 5 run fill 24 200 25 26 200 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 200 31 33 200 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 200 16 49 200 19 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 40 200 10 44 200 13 minecraft:gravel
execute if score #zs room matches 5 run fill 22 200 32 26 200 34 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 24 200 25 26 200 27 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 33 200 32 36 200 33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 1 30 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 45 200 17 49 200 19 minecraft:gravel
execute if score #zs room matches 5 run fill 20 202 17 20 204 19 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 9 20 209 9 minecraft:tuff
execute if score #zs room matches 5 run fill 20 202 5 20 202 10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 202 0 20 203 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 27 205 0 30 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill 32 209 0 37 210 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 37 202 0 38 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill 20 204 25 20 206 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 207 27 20 208 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 203 37 20 205 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 210 32 20 210 32 minecraft:tuff
execute if score #zs room matches 5 run fill 23 203 39 24 203 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 36 205 39 37 208 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 32 206 39 37 208 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 23 202 39 28 202 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 14 59 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 59 210 14 59 210 15 minecraft:tuff
execute if score #zs room matches 5 run fill 59 210 10 59 210 15 minecraft:coal_ore
execute if score #zs room matches 5 run fill 56 204 0 56 206 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 52 207 0 57 207 0 minecraft:andesite
execute if score #zs room matches 5 run fill 41 209 0 46 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 207 0 51 208 0 minecraft:andesite
execute if score #zs room matches 5 run fill 44 203 0 46 206 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 204 0 59 207 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 203 28 59 205 32 minecraft:iron_ore
execute if score #zs room matches 5 run fill 59 210 33 59 210 36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 207 20 59 208 22 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 201 39 52 201 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 55 204 39 56 205 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 40 205 39 42 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 55 203 39 56 205 39 minecraft:tuff
execute if score #zs room matches 5 run fill 49 205 39 54 207 39 minecraft:deepslate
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
execute if score #zs room matches 5 run fill 33 201 1 42 201 4 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 5 42 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 7 40 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 10 28 201 10 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 11 21 201 11 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 11 28 201 11 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 14 25 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 17 32 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 18 32 201 23 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 18 58 201 18 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 19 27 201 22 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 19 57 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 20 26 201 20 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 20 58 201 23 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 22 28 201 23 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 22 49 201 23 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 23 31 201 23 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 24 30 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 24 47 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 24 49 201 26 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 25 44 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 26 43 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 27 52 201 27 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 28 52 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 30 44 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 30 51 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 31 48 201 31 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 32 48 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 37 51 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 11 25 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 11 25 202 11 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 12 27 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 12 27 202 12 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 13 25 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 13 25 202 13 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 18 31 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 18 31 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 19 30 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 19 30 202 21 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 19 58 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 58 202 19 58 202 19 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 22 30 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 29 202 22 30 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 24 48 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 48 202 24 48 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 25 47 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 202 25 47 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 26 44 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 44 202 26 44 202 29 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 27 49 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 49 202 27 49 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 28 50 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 202 28 50 202 29 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 36 50 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 202 36 50 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 12 28 201 12 minecraft:stone
execute if score #zs room matches 6 run fill 28 202 12 28 202 12 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 36 49 201 36 minecraft:stone
execute if score #zs room matches 6 run fill 49 202 36 49 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 36 51 201 36 minecraft:stone
execute if score #zs room matches 6 run fill 51 202 36 51 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 35 50 202 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 203 35 50 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 13 26 202 13 minecraft:deepslate
execute if score #zs room matches 6 run fill 26 203 13 26 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 13 30 202 13 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 203 13 30 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 14 29 202 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 203 14 29 203 15 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 16 30 202 18 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 203 16 30 203 18 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 18 26 202 18 minecraft:deepslate
execute if score #zs room matches 6 run fill 26 203 18 26 203 18 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 35 49 202 35 minecraft:deepslate
execute if score #zs room matches 6 run fill 49 203 35 49 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 35 51 202 35 minecraft:deepslate
execute if score #zs room matches 6 run fill 51 203 35 51 203 35 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 13 29 202 13 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 13 29 203 13 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 14 26 202 17 minecraft:stone
execute if score #zs room matches 6 run fill 26 203 14 26 203 17 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 14 30 202 15 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 14 30 203 15 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 16 29 202 18 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 16 29 203 18 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 32 56 203 34 minecraft:deepslate
execute if score #zs room matches 6 run fill 54 204 32 56 204 34 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 34 53 203 34 minecraft:deepslate
execute if score #zs room matches 6 run fill 49 204 34 53 204 34 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 31 56 203 31 minecraft:stone
execute if score #zs room matches 6 run fill 49 204 31 56 204 31 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 32 53 203 33 minecraft:stone
execute if score #zs room matches 6 run fill 49 204 32 53 204 33 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 3 32 207 4 minecraft:deepslate
execute if score #zs room matches 6 run fill 31 208 3 32 208 4 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 9 50 207 10 minecraft:stone
execute if score #zs room matches 6 run fill 49 208 9 50 208 10 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 12 23 207 17 minecraft:stone
execute if score #zs room matches 6 run fill 21 208 12 23 208 17 minecraft:tuff
execute if score #zs room matches 6 positioned 48 203 28 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 6 positioned 23 201 26 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 50 201 23 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned 26 201 29 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 55 201 24 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 38 202 6 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned 47 201 37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 28 204 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 42 202 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 43 201 20 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 27 202 22 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 34 201 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 26 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 49 202 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 26 201 33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 37 201 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 40 202 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 45 203 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 40 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 43 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 31 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 56 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 27 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 21 204 11 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 21 203 22 minecraft:wall_torch[facing=east]
return 7
