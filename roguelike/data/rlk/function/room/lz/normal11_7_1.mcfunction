# 구역 건설 (normal11_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -9 200 48 -8 200 49 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 200 23 -14 200 26 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 55 -10 200 57 minecraft:deepslate
execute if score #zs room matches 4 run fill -16 200 29 -13 200 30 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 200 33 1 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill -13 200 34 -12 200 35 minecraft:gravel
execute if score #zs room matches 4 run fill -20 207 24 -20 210 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 31 -20 205 35 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 206 37 -20 209 39 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 201 26 -20 203 28 minecraft:deepslate
execute if score #zs room matches 4 run fill -3 207 20 -1 209 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -13 201 20 -11 202 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 201 20 -20 201 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 40 -20 202 42 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 205 46 -20 208 46 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 202 57 -20 203 58 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 201 51 -20 201 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 56 -20 207 56 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 46 -20 210 48 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 206 40 -1 209 41 minecraft:andesite
execute if score #zs room matches 4 run fill -1 201 50 -1 201 50 minecraft:andesite
execute if score #zs room matches 4 run fill -1 203 45 -1 206 49 minecraft:iron_ore
execute if score #zs room matches 4 run fill -11 206 59 -9 208 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill -13 202 59 -8 205 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 24 19 204 29 minecraft:andesite
execute if score #zs room matches 4 run fill 19 202 20 19 204 20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 201 29 19 203 32 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 201 25 19 202 26 minecraft:andesite
execute if score #zs room matches 4 run fill 8 204 20 12 206 20 minecraft:andesite
execute if score #zs room matches 4 run fill 14 210 20 19 210 20 minecraft:tuff
execute if score #zs room matches 4 run fill 14 202 20 19 204 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 15 201 20 16 202 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 14 205 39 17 208 39 minecraft:andesite
execute if score #zs room matches 4 run fill 17 205 39 19 207 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill 3 204 39 8 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 14 209 39 16 210 39 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 4 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -10 201 21 -10 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 21 -2 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 21 13 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 22 13 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 23 -9 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 23 -3 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 23 2 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 23 14 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 24 -8 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 24 -4 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 25 -5 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 25 1 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 25 15 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 27 7 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 29 3 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 29 13 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 31 4 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 31 12 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 32 5 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 32 7 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 33 6 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 36 -16 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 37 -15 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 38 -15 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 39 -14 201 40 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 40 -13 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 42 -14 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 44 -19 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 45 -13 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 46 -14 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 21 -9 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 21 -9 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 21 -3 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -3 202 21 -3 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 21 10 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 21 10 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 22 12 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 22 12 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 23 -8 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 202 23 -8 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 23 -4 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -4 202 23 -4 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 23 11 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 23 11 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 24 -5 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 202 24 -5 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 25 13 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 25 13 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 26 7 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 26 7 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 27 4 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 27 4 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 29 5 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 29 5 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 29 12 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 29 12 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 30 10 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 30 10 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 31 7 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 31 7 202 31 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 32 6 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 32 6 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 37 -18 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 37 -18 202 43 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 38 -17 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 38 -17 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 39 -16 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 39 -16 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 41 -14 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 41 -14 202 41 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 42 -15 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 42 -15 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 42 -13 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -13 202 42 -13 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 44 -18 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 44 -18 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 45 -14 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 45 -14 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 21 -4 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 203 21 -4 203 22 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 23 -5 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 203 23 -5 203 23 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 23 10 202 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 203 23 10 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 24 11 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 203 24 11 203 28 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 26 9 202 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 203 26 9 203 26 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 27 9 202 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 203 27 9 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 28 8 202 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 203 28 8 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 29 7 202 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 203 29 7 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 21 5 202 21 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 203 21 5 203 21 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 22 8 202 25 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 203 22 8 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 28 5 202 28 minecraft:deepslate
execute if score #zs room matches 5 run fill 5 203 28 5 203 28 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 41 -8 202 41 minecraft:deepslate
execute if score #zs room matches 5 run fill -9 203 41 -8 203 41 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 46 -10 202 47 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 203 46 -10 203 47 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 21 9 202 21 minecraft:stone
execute if score #zs room matches 5 run fill 6 203 21 9 203 21 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 22 5 202 25 minecraft:stone
execute if score #zs room matches 5 run fill 3 203 22 5 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 22 9 202 25 minecraft:stone
execute if score #zs room matches 5 run fill 9 203 22 9 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 27 8 202 27 minecraft:stone
execute if score #zs room matches 5 run fill 8 203 27 8 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 28 7 202 28 minecraft:stone
execute if score #zs room matches 5 run fill 6 203 28 7 203 28 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 41 -10 202 45 minecraft:stone
execute if score #zs room matches 5 run fill -12 203 41 -10 203 45 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 42 -8 202 47 minecraft:stone
execute if score #zs room matches 5 run fill -9 203 42 -8 203 47 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 49 -13 205 50 minecraft:deepslate
execute if score #zs room matches 5 run fill -14 206 49 -13 206 50 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 32 18 206 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 18 207 32 18 207 33 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 30 18 206 31 minecraft:stone
execute if score #zs room matches 5 run fill 18 207 30 18 207 31 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 34 18 206 35 minecraft:stone
execute if score #zs room matches 5 run fill 18 207 34 18 207 35 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 41 -2 206 45 minecraft:stone
execute if score #zs room matches 5 run fill -4 207 41 -2 207 45 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 23 13 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 208 23 13 208 24 minecraft:tuff
execute if score #zs room matches 5 positioned -10 201 51 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned -1 201 29 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned -1 201 25 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 4 203 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -14 201 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -16 203 40 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 1 202 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 8 204 24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 0 201 27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -1 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -10 201 48 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -11 201 36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -9 201 26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 12 204 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 18 203 22 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 18 203 23 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 18 203 21 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 4 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -2 203 54 minecraft:wall_torch[facing=west]
return 6
