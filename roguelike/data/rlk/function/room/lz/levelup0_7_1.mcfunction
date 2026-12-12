# 구역 건설 (levelup0_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 14 200 35 18 200 38 minecraft:deepslate
execute if score #zs room matches 4 run fill 4 200 33 5 200 36 minecraft:deepslate
execute if score #zs room matches 4 run fill 16 200 52 18 200 55 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 28 3 200 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill 17 200 51 18 200 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 29 200 51 31 200 53 minecraft:gravel
execute if score #zs room matches 4 run fill 13 200 31 16 200 32 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 201 24 0 203 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 26 0 203 31 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 202 24 19 205 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 34 19 205 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 6 201 20 9 203 20 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 20 13 201 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 202 20 9 202 20 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 54 0 209 57 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 208 56 0 209 56 minecraft:copper_ore
execute if score #zs room matches 4 run fill 12 207 59 13 210 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 204 59 17 207 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 206 42 39 207 45 minecraft:tuff
execute if score #zs room matches 4 run fill 39 202 48 39 204 53 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 201 53 39 204 54 minecraft:andesite
execute if score #zs room matches 4 run fill 34 203 40 37 206 40 minecraft:andesite
execute if score #zs room matches 4 run fill 24 201 40 26 203 40 minecraft:andesite
execute if score #zs room matches 4 run fill 28 210 59 30 210 59 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 13 201 21 14 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 23 18 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 36 12 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 37 8 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 37 13 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 38 13 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 39 7 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 40 18 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 41 8 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 41 12 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 41 19 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 41 34 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 42 11 201 42 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 42 20 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 42 34 201 42 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 43 26 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 43 34 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 44 13 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 44 25 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 44 35 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 46 18 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 46 27 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 46 33 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 47 18 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 47 28 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 47 32 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 48 29 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 49 30 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 50 2 201 51 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 52 2 201 53 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 54 5 201 54 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 55 6 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 58 4 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 21 18 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 15 202 21 18 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 37 11 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 37 11 202 41 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 38 12 201 40 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 38 12 202 40 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 39 8 201 40 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 39 8 202 40 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 41 31 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 41 31 202 46 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 42 32 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 42 32 202 46 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 43 28 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 43 28 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 43 33 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 43 33 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 46 28 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 46 28 202 46 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 47 30 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 47 30 202 47 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 52 1 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 52 1 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 54 2 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 54 2 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 55 4 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 55 4 202 57 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 58 3 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 58 3 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 24 6 205 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 206 24 6 206 24 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 23 5 205 25 minecraft:stone
execute if score #zs room matches 5 run fill 5 206 23 5 206 25 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 24 4 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 4 206 24 4 206 24 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 22 1 206 25 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 207 22 1 207 25 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 21 1 206 21 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 21 1 207 21 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 26 1 206 26 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 26 1 207 26 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 42 8 206 43 minecraft:stone
execute if score #zs room matches 5 run fill 7 207 42 8 207 43 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 42 26 207 42 minecraft:deepslate
execute if score #zs room matches 5 run fill 25 208 42 26 208 42 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 48 32 207 48 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 48 32 208 48 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 49 31 207 49 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 208 49 31 208 49 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 41 28 207 41 minecraft:stone
execute if score #zs room matches 5 run fill 25 208 41 28 208 41 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 42 13 207 43 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 42 13 208 43 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 42 28 207 42 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 42 28 208 42 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 47 31 207 47 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 47 31 208 47 minecraft:tuff
execute if score #zs room matches 5 positioned 8 201 55 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 34 201 56 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 22 201 52 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned 3 201 44 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 14 201 37 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned 5 201 49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 14 201 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 16 202 40 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 7 201 49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 7 201 57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 9 202 36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 11 203 41 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 10 203 39 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 34 201 57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 16 201 33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 10 201 54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 38 203 55 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 29 205 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 38 203 48 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 26 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 1 203 28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 34 204 41 minecraft:wall_torch[facing=south]
return 6
