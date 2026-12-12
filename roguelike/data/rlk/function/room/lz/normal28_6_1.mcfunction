# 구역 건설 (normal28_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 214 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 214 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 214 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 21 -1 213 38 minecraft:air
execute if score #zs room matches 2 run fill -19 214 21 -1 214 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 20 19 214 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 214 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 213 39 minecraft:air
execute if score #zs room matches 3 run fill 0 214 21 18 214 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 40 0 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 40 19 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 59 18 214 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 40 18 213 58 minecraft:air
execute if score #zs room matches 4 run fill 1 214 40 18 214 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 10 205 29 12 205 32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 205 44 15 205 47 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 205 21 -16 205 23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 205 43 9 205 44 minecraft:deepslate
execute if score #zs room matches 5 run fill 10 205 44 11 205 47 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 205 22 13 205 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 205 43 13 205 46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 215 31 -20 215 36 minecraft:tuff
execute if score #zs room matches 5 run fill -20 215 27 -20 215 29 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 214 32 -20 215 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 214 20 -18 215 20 minecraft:iron_ore
execute if score #zs room matches 5 run fill -15 201 20 -13 203 20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -19 212 20 -17 213 20 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 39 -18 204 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -12 203 39 -8 203 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill -6 215 39 -4 215 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -3 204 39 -3 207 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -8 212 39 -8 215 39 minecraft:andesite
execute if score #zs room matches 5 run fill 19 208 28 19 211 29 minecraft:iron_ore
execute if score #zs room matches 5 run fill 19 207 27 19 210 27 minecraft:tuff
execute if score #zs room matches 5 run fill 19 209 27 19 212 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 9 204 20 12 204 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 205 20 4 206 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 9 203 20 14 206 20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 206 55 0 209 58 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 214 55 0 215 58 minecraft:andesite
execute if score #zs room matches 5 run fill 0 204 47 0 206 52 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 204 50 0 207 53 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 55 0 212 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 212 44 19 215 46 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 208 50 19 208 55 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 212 56 19 213 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 53 19 209 54 minecraft:andesite
execute if score #zs room matches 5 run fill 19 213 52 19 215 54 minecraft:iron_ore
execute if score #zs room matches 5 run fill 9 214 59 12 215 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 4 213 59 4 214 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 201 59 16 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 215 59 15 215 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 17 201 59 18 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 204 59 8 207 59 minecraft:andesite
execute if score #zs room matches 5 run fill -20 215 20 -20 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 20 -1 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 39 -1 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 215 21 -1 215 38 minecraft:air
execute if score #zs room matches 5 run fill 19 215 20 19 215 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 215 20 18 215 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 215 21 18 215 39 minecraft:air
execute if score #zs room matches 5 run fill 0 215 40 0 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 215 40 19 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 215 59 18 215 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 215 40 18 215 58 minecraft:air
execute if score #zs room matches 5 run fill -19 201 21 -12 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 205 21 -12 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 21 18 204 33 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -2 205 21 18 205 33 minecraft:tuff
execute if score #zs room matches 7 run fill -11 201 26 -11 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -11 205 26 -11 205 38 minecraft:tuff
execute if score #zs room matches 7 run fill -7 201 26 -3 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -7 205 26 -3 205 38 minecraft:tuff
execute if score #zs room matches 8 run fill -10 201 27 -10 204 27 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill -10 205 27 -10 205 27 minecraft:tuff
execute if score #zs room matches 8 run fill -8 201 28 -8 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill -8 205 28 -8 205 38 minecraft:tuff
execute if score #zs room matches 8 run fill -10 201 30 -9 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill -10 205 30 -9 205 38 minecraft:tuff
execute if score #zs room matches 8 run fill -2 201 34 4 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill -2 205 34 4 205 38 minecraft:tuff
execute if score #zs room matches 8 run fill 6 201 34 14 204 34 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 6 205 34 14 205 34 minecraft:tuff
execute if score #zs room matches 8 run fill 16 201 34 18 204 35 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 16 205 34 18 205 35 minecraft:tuff
execute if score #zs room matches 8 run fill 17 201 36 18 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 17 205 36 18 205 58 minecraft:tuff
execute if score #zs room matches 8 run fill 5 201 38 5 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 5 205 38 5 205 58 minecraft:tuff
execute if score #zs room matches 8 run fill 0 201 39 4 204 39 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 0 205 39 4 205 39 minecraft:tuff
execute if score #zs room matches 8 run fill 1 201 40 4 204 52 minecraft:cobbled_deepslate
execute if score #zs room matches 8 run fill 1 205 40 4 205 52 minecraft:tuff
execute if score #zs room matches 8 run fill 6 201 40 7 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 6 205 40 7 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 8 201 41 8 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 8 205 41 8 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 16 201 41 16 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 16 205 41 16 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 9 201 42 9 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 9 205 42 9 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 15 201 42 15 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 15 205 42 15 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 10 201 43 14 204 49 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 10 205 43 14 205 49 minecraft:tuff
execute if score #zs room matches 9 run fill 10 201 50 11 204 50 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 10 205 50 11 205 50 minecraft:tuff
execute if score #zs room matches 9 run fill 13 201 50 14 204 50 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 13 205 50 14 205 50 minecraft:tuff
execute if score #zs room matches 9 run fill 10 201 51 10 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 10 205 51 10 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 14 201 51 14 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 14 205 51 14 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 11 201 52 11 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 11 205 52 11 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 13 201 52 13 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 13 205 52 13 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 2 201 53 4 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 2 205 53 4 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill 12 201 53 12 204 58 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill 12 205 53 12 205 58 minecraft:tuff
execute if score #zs room matches 9 run fill -11 201 21 -11 205 25 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -11 206 21 -11 206 25 minecraft:tuff
execute if score #zs room matches 9 run fill -3 201 21 -3 205 25 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -3 206 21 -3 206 25 minecraft:tuff
execute if score #zs room matches 9 run fill -7 201 25 -4 205 25 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -7 206 25 -4 206 25 minecraft:tuff
execute if score #zs room matches 9 run fill -10 201 26 -10 205 26 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -10 206 26 -10 206 26 minecraft:tuff
execute if score #zs room matches 9 run fill -8 201 26 -8 205 27 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -8 206 26 -8 206 27 minecraft:tuff
execute if score #zs room matches 9 run fill -9 201 27 -9 205 27 minecraft:cobbled_deepslate
execute if score #zs room matches 9 run fill -9 206 27 -9 206 27 minecraft:tuff
execute if score #zs room matches 10 run fill 5 201 34 5 205 37 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 5 206 34 5 206 37 minecraft:tuff
execute if score #zs room matches 10 run fill 15 201 34 15 205 36 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 15 206 34 15 206 36 minecraft:tuff
execute if score #zs room matches 10 run fill 6 201 35 14 205 35 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 6 206 35 14 206 35 minecraft:tuff
execute if score #zs room matches 10 run fill 6 201 36 9 205 36 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 6 206 36 9 206 36 minecraft:tuff
execute if score #zs room matches 10 run fill 16 201 36 16 205 40 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 16 206 36 16 206 40 minecraft:tuff
execute if score #zs room matches 10 run fill 6 201 37 8 205 39 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 6 206 37 8 206 39 minecraft:tuff
execute if score #zs room matches 10 run fill 8 201 40 9 205 40 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 8 206 40 9 206 40 minecraft:tuff
execute if score #zs room matches 10 run fill 15 201 40 15 205 41 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 15 206 40 15 206 41 minecraft:tuff
execute if score #zs room matches 10 run fill 9 201 41 10 205 41 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 9 206 41 10 206 41 minecraft:tuff
execute if score #zs room matches 10 run fill 14 201 41 14 205 42 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 14 206 41 14 206 42 minecraft:tuff
execute if score #zs room matches 10 run fill 10 201 42 13 205 42 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 10 206 42 13 206 42 minecraft:tuff
execute if score #zs room matches 10 run fill 1 201 53 1 205 58 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 1 206 53 1 206 58 minecraft:tuff
execute if score #zs room matches 10 run fill -10 201 21 -9 206 21 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -10 207 21 -9 207 21 minecraft:tuff
execute if score #zs room matches 10 run fill -5 201 21 -4 206 21 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -5 207 21 -4 207 21 minecraft:tuff
execute if score #zs room matches 10 run fill -10 201 22 -10 206 25 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -10 207 22 -10 207 25 minecraft:tuff
execute if score #zs room matches 10 run fill -4 201 22 -4 206 24 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -4 207 22 -4 207 24 minecraft:tuff
execute if score #zs room matches 10 run fill -7 201 24 -5 206 24 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -7 207 24 -5 207 24 minecraft:tuff
execute if score #zs room matches 10 run fill -9 201 25 -8 206 25 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -9 207 25 -8 207 25 minecraft:tuff
execute if score #zs room matches 10 run fill -9 201 26 -9 206 26 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -9 207 26 -9 207 26 minecraft:tuff
execute if score #zs room matches 10 run fill 10 201 36 14 206 40 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 10 207 36 14 207 40 minecraft:tuff
execute if score #zs room matches 10 run fill 9 201 37 9 206 39 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 9 207 37 9 207 39 minecraft:tuff
execute if score #zs room matches 10 run fill 15 201 37 15 206 39 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 15 207 37 15 207 39 minecraft:tuff
execute if score #zs room matches 10 run fill 11 201 41 13 206 41 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill 11 207 41 13 207 41 minecraft:tuff
execute if score #zs room matches 10 run fill -8 201 21 -6 207 23 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -8 208 21 -6 208 23 minecraft:tuff
execute if score #zs room matches 10 run fill -9 201 22 -9 207 24 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -9 208 22 -9 208 24 minecraft:tuff
execute if score #zs room matches 10 run fill -5 201 22 -5 207 23 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -5 208 22 -5 208 23 minecraft:tuff
execute if score #zs room matches 10 run fill -8 201 24 -8 207 24 minecraft:cobbled_deepslate
execute if score #zs room matches 10 run fill -8 208 24 -8 208 24 minecraft:tuff
execute if score #zs room matches 10 run fill -10 201 28 -9 210 29 minecraft:stone
execute if score #zs room matches 10 run fill -10 211 28 -9 211 29 minecraft:tuff
execute if score #zs room matches 10 run fill 12 201 50 12 210 52 minecraft:stone
execute if score #zs room matches 10 run fill 12 211 50 12 211 52 minecraft:tuff
execute if score #zs room matches 10 run fill 11 201 51 11 210 51 minecraft:stone
execute if score #zs room matches 10 run fill 11 211 51 11 211 51 minecraft:tuff
execute if score #zs room matches 10 run fill 13 201 51 13 210 51 minecraft:stone
execute if score #zs room matches 10 run fill 13 211 51 13 211 51 minecraft:tuff
execute if score #zs room matches 10 positioned -1 206 29 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned 3 206 43 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 9 206 43 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 7 206 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -9 207 27 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned 7 207 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 3 206 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 12 206 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 11 206 53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned -5 209 23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned -18 206 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 3 206 56 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 run setblock -18 208 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock -2 208 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock 14 208 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 18 208 47 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 18 208 33 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 18 208 24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 positioned 13 208 36 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 11 positioned 10 208 36 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 11 positioned 9 208 37 run function rlk:room/prop/m_rail_x
return 11
