# 구역 건설 (first9_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 12 200 -17 13 200 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill 10 200 -33 13 200 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 201 -17 -20 201 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 202 -9 -20 205 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -20 207 -14 -20 208 -11 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -16 201 -20 -14 203 -20 minecraft:deepslate
execute if score #zs room matches 5 run fill -6 205 -20 -4 206 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill -16 201 -20 -16 202 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 203 -20 -5 206 -20 minecraft:andesite
execute if score #zs room matches 5 run fill -9 204 -1 -7 204 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill -9 206 -1 -6 206 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 203 -30 0 205 -26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 -36 0 203 -33 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 203 -35 0 203 -30 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 201 -30 19 201 -27 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 208 -33 19 208 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 210 -40 13 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -40 16 203 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 15 201 -1 16 201 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 13 201 -1 16 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 16 202 -1 17 205 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 210 -1 13 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 205 -20 39 208 -18 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 210 -4 39 210 -4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 202 -8 39 202 -7 minecraft:coal_ore
execute if score #zs room matches 5 run fill 25 201 -20 27 203 -20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 31 207 -20 35 209 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 21 206 -20 22 208 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 27 201 -20 32 202 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 201 -20 35 204 -20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 30 201 -1 34 202 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 21 204 -1 25 206 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 29 206 -1 34 208 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -1 24 203 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 26 201 -1 31 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 2 201 -30 4 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -29 1 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -29 6 201 -19 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 -28 7 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -27 8 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -25 9 201 -23 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -20 0 201 -17 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -19 -5 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 -19 -1 201 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -19 38 201 -16 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -16 -2 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -15 -3 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -15 21 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -14 -4 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -14 16 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 -14 22 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 -13 18 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -13 21 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -13 23 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 -12 19 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -6 5 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -6 17 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -6 34 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -5 2 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -5 8 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -5 17 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -4 1 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -4 9 201 -4 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -19 -2 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -19 -2 202 -17 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -16 -3 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -16 -3 202 -16 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -15 -4 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -15 -4 202 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 -13 19 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 -13 19 202 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -7 33 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -7 33 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -5 5 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 -5 5 202 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -4 3 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 -4 3 202 -4 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -4 8 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 202 -4 8 202 -4 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -3 2 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 -3 2 202 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -3 8 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 -3 8 202 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -7 32 201 -7 minecraft:stone
execute if score #zs room matches 6 run fill 32 202 -7 32 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -7 34 201 -7 minecraft:stone
execute if score #zs room matches 6 run fill 34 202 -7 34 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -8 33 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 203 -8 33 203 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -4 5 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 203 -4 5 203 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -3 3 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 203 -3 3 203 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -3 7 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 203 -3 7 203 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -8 32 202 -8 minecraft:stone
execute if score #zs room matches 6 run fill 32 203 -8 32 203 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -8 34 202 -8 minecraft:stone
execute if score #zs room matches 6 run fill 34 203 -8 34 203 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -12 38 203 -11 minecraft:deepslate
execute if score #zs room matches 6 run fill 32 204 -12 38 204 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -10 35 203 -9 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 204 -10 35 204 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -15 38 203 -13 minecraft:stone
execute if score #zs room matches 6 run fill 32 204 -15 38 204 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -10 32 203 -9 minecraft:stone
execute if score #zs room matches 6 run fill 32 204 -10 32 204 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -10 38 203 -9 minecraft:stone
execute if score #zs room matches 6 run fill 36 204 -10 38 204 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -4 -1 205 -2 minecraft:stone
execute if score #zs room matches 6 run fill -5 206 -4 -1 206 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -7 -8 206 -6 minecraft:deepslate
execute if score #zs room matches 6 run fill -9 207 -7 -8 207 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -6 -10 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -10 207 -6 -10 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -5 -9 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -9 207 -5 -9 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -28 18 207 -27 minecraft:deepslate
execute if score #zs room matches 6 run fill 16 208 -28 18 208 -27 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -26 17 207 -25 minecraft:deepslate
execute if score #zs room matches 6 run fill 16 208 -26 17 208 -25 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 -26 18 207 -25 minecraft:stone
execute if score #zs room matches 6 run fill 18 208 -26 18 208 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -10 -10 207 -9 minecraft:stone
execute if score #zs room matches 6 run fill -11 208 -10 -10 208 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -3 13 207 -2 minecraft:stone
execute if score #zs room matches 6 run fill 9 208 -3 13 208 -2 minecraft:tuff
execute if score #zs room matches 6 positioned 11 201 -28 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned 14 201 -21 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 7 201 -15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 7 202 -22 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned 5 201 -32 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 5 201 -14 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 5 201 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 20 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 29 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 4 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 37 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 0 201 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 1 201 -5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 20 202 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 10 201 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 21 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 6 202 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 10 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 13 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 17 201 -35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock -8 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 31 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 0 204 -20 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 0 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 18 203 -34 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -19 203 -8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -10 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 3 206 -2 minecraft:wall_torch[facing=north]
return 7
