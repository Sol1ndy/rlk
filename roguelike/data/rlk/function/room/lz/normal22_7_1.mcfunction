# 구역 건설 (normal22_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 38 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 15 200 32 17 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 3 200 2 7 200 3 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 16 4 200 18 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 11 200 26 13 200 27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -12 200 21 -9 200 24 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 204 26 -20 204 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 201 28 -20 202 32 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 201 20 -2 201 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -17 201 20 -14 202 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill -13 206 20 -10 208 20 minecraft:tuff
execute if score #zs room matches 4 run fill -6 206 20 -3 207 20 minecraft:andesite
execute if score #zs room matches 4 run fill -8 201 20 -3 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill -18 208 39 -16 210 39 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -12 208 39 -8 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 202 39 -7 205 39 minecraft:tuff
execute if score #zs room matches 4 run fill -7 203 39 -5 203 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 209 6 0 210 7 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 208 3 19 208 8 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 205 7 19 208 7 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 201 9 19 204 13 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 207 13 19 209 18 minecraft:coal_ore
execute if score #zs room matches 4 run fill 5 206 0 5 207 0 minecraft:andesite
execute if score #zs room matches 4 run fill 6 210 0 6 210 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 13 201 0 17 202 0 minecraft:andesite
execute if score #zs room matches 4 run fill 19 202 32 19 204 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 20 19 208 21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 29 19 203 33 minecraft:andesite
execute if score #zs room matches 4 run fill 8 201 39 11 201 39 minecraft:copper_ore
execute if score #zs room matches 4 run fill 6 201 39 7 202 39 minecraft:copper_ore
execute if score #zs room matches 4 run fill 8 206 39 8 206 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 201 39 9 201 39 minecraft:andesite
execute if score #zs room matches 4 run fill 9 204 39 11 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 38 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill 16 201 3 18 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 5 16 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 6 15 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 7 14 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 9 10 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 9 15 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 10 7 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 10 12 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 10 18 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 11 6 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 11 9 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 11 18 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 12 5 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 13 4 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 18 10 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 19 5 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 20 1 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 20 13 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 21 -13 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 21 0 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 21 2 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 21 10 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 22 -14 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 22 -1 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 22 9 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 22 11 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 24 -18 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 24 -15 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 25 -17 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 25 9 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 26 5 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 27 2 201 33 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 28 1 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 31 0 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 32 -6 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 32 -2 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 33 -9 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 33 -3 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 34 -11 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 34 -4 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 34 5 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 35 -12 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 35 -5 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 35 7 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 36 7 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 37 -13 201 38 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 37 8 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 5 18 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 5 18 202 9 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 6 16 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 6 16 202 9 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 7 15 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 15 202 7 15 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 19 12 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 19 12 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 21 -14 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 21 -14 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 21 7 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 21 7 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 22 -15 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 22 -15 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 22 2 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 22 2 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 22 8 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 22 8 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 23 1 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 23 1 202 27 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 23 9 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 23 9 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 24 -17 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 24 -17 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 25 5 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 32 1 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -1 202 32 1 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 33 -2 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -2 202 33 -2 202 34 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 34 -3 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -3 202 34 -3 202 38 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 34 2 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 34 2 202 34 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 35 -4 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -4 202 35 -4 202 38 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 35 5 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 35 5 202 35 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 36 6 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 36 6 202 38 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 19 13 201 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 13 202 19 13 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 18 12 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 203 18 12 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 34 1 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -1 203 34 1 203 38 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 35 -2 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -2 203 35 -2 203 38 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 35 2 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 203 35 2 203 38 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 36 4 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 203 36 4 203 38 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 18 13 202 18 minecraft:deepslate
execute if score #zs room matches 5 run fill 13 203 18 13 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 18 11 202 18 minecraft:stone
execute if score #zs room matches 5 run fill 11 203 18 11 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 11 14 203 11 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 204 11 14 204 11 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 12 16 203 13 minecraft:deepslate
execute if score #zs room matches 5 run fill 15 204 12 16 204 13 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 16 14 203 17 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 204 16 14 204 17 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 11 11 203 17 minecraft:stone
execute if score #zs room matches 5 run fill 10 204 11 11 204 17 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 11 16 203 11 minecraft:stone
execute if score #zs room matches 5 run fill 15 204 11 16 204 11 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 12 14 203 15 minecraft:stone
execute if score #zs room matches 5 run fill 12 204 12 14 204 15 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 14 16 203 17 minecraft:stone
execute if score #zs room matches 5 run fill 15 204 14 16 204 17 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 3 1 206 3 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 207 3 1 207 3 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 30 -16 206 31 minecraft:deepslate
execute if score #zs room matches 5 run fill -16 207 30 -16 207 31 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 34 -13 206 35 minecraft:deepslate
execute if score #zs room matches 5 run fill -14 207 34 -13 207 35 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 35 -15 206 35 minecraft:deepslate
execute if score #zs room matches 5 run fill -15 207 35 -15 207 35 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 37 15 206 37 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 207 37 15 207 37 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 38 14 206 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 207 38 14 207 38 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 4 1 206 7 minecraft:stone
execute if score #zs room matches 5 run fill 1 207 4 1 207 7 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 30 -15 206 31 minecraft:stone
execute if score #zs room matches 5 run fill -15 207 30 -15 207 31 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 36 -14 206 36 minecraft:stone
execute if score #zs room matches 5 run fill -15 207 36 -14 207 36 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 38 15 206 38 minecraft:stone
execute if score #zs room matches 5 run fill 15 207 38 15 207 38 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 9 6 207 10 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 208 9 6 208 10 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 9 5 207 11 minecraft:stone
execute if score #zs room matches 5 run fill 5 208 9 5 208 11 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 10 4 207 11 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 10 4 208 11 minecraft:tuff
execute if score #zs room matches 5 positioned 5 203 22 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned -1 202 27 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 13 205 15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned -13 201 27 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned -1 204 34 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 11 205 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -14 201 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -10 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -18 201 27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -16 201 35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 13 202 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 2 202 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 4 201 18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 2 203 26 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 run setblock -8 204 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -1 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -2 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -14 205 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 6 205 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 18 204 10 minecraft:wall_torch[facing=west]
return 6
