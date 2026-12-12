# 구역 건설 (normal16_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -39 18 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -39 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -4 200 -38 -1 200 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill -5 200 -30 -4 200 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 15 200 -37 18 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 14 200 -38 17 200 -37 minecraft:gravel
execute if score #zs room matches 5 run fill 8 200 -33 11 200 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 200 -32 13 200 -30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 16 200 -7 17 200 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 200 -15 5 200 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 200 -22 12 200 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 200 -54 -18 200 -53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -20 206 -58 -20 208 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 207 -59 -20 210 -56 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 210 -50 -20 210 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -1 202 -46 -1 205 -45 minecraft:copper_ore
execute if score #zs room matches 5 run fill -1 203 -44 -1 205 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -1 204 -51 -1 207 -48 minecraft:andesite
execute if score #zs room matches 5 run fill -1 204 -56 -1 206 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -17 210 -60 -14 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -19 205 -60 -16 205 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -20 206 -40 -20 209 -38 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 207 -39 -20 209 -36 minecraft:coal_ore
execute if score #zs room matches 5 run fill -7 206 -21 -4 209 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 208 -21 -15 209 -21 minecraft:iron_ore
execute if score #zs room matches 5 run fill -17 201 -21 -13 203 -21 minecraft:copper_ore
execute if score #zs room matches 5 run fill -5 208 -21 -5 208 -21 minecraft:copper_ore
execute if score #zs room matches 5 run fill -8 203 -21 -6 205 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 203 -37 19 203 -32 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 203 -39 19 203 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 -28 19 210 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 208 -29 19 210 -26 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 204 -35 19 206 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 -29 19 202 -25 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 8 206 -40 11 207 -40 minecraft:coal_ore
execute if score #zs room matches 5 run fill 6 209 -40 10 209 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 11 206 -40 15 209 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 6 210 -40 7 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -15 0 204 -10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 201 -11 0 203 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 0 203 -2 0 203 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 -18 0 209 -14 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 203 -12 0 203 -8 minecraft:andesite
execute if score #zs room matches 5 run fill 19 205 -20 19 206 -17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 201 -11 19 201 -9 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 204 -2 19 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 209 -17 19 210 -17 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 207 -14 19 209 -14 minecraft:andesite
execute if score #zs room matches 5 run fill 16 210 -1 16 210 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 11 202 -1 12 204 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 10 201 -1 15 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 8 206 -1 10 209 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 18 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 6 run fill -9 201 -46 -9 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -45 -10 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -45 -7 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -44 -11 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -44 -6 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -43 -12 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -43 -6 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -42 -16 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -42 -12 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -42 -5 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -41 -18 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -41 -12 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -40 -11 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -40 -7 201 -39 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -39 -19 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -39 -8 201 -39 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -38 -18 201 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -38 -12 201 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -38 -9 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -36 -16 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -36 -13 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -33 4 201 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -32 3 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -32 6 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 -31 2 201 -23 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -31 7 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -24 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -30 3 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -30 5 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -30 8 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -29 4 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -28 9 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -26 -3 201 -26 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -22 2 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -21 2 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -17 10 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 -16 12 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 -15 13 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -13 8 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -10 8 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -8 8 201 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -7 8 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 -4 16 201 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 -2 15 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -44 -8 201 -40 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 -44 -8 202 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -43 -11 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 -43 -11 202 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -43 -7 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 -43 -7 202 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -42 -15 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -15 202 -42 -15 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -41 -16 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 -41 -16 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -41 -13 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -14 202 -41 -13 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -39 -18 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -39 -18 202 -39 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -39 -12 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -12 202 -39 -12 202 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -39 4 205 -39 minecraft:deepslate
execute if score #zs room matches 6 run fill 3 206 -39 4 206 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -38 2 205 -37 minecraft:deepslate
execute if score #zs room matches 6 run fill 2 206 -38 2 206 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -51 -2 205 -46 minecraft:stone
execute if score #zs room matches 6 run fill -4 206 -51 -2 206 -46 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 -39 2 205 -39 minecraft:stone
execute if score #zs room matches 6 run fill 2 206 -39 2 206 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -38 4 205 -37 minecraft:stone
execute if score #zs room matches 6 run fill 3 206 -38 4 206 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -4 5 206 -2 minecraft:deepslate
execute if score #zs room matches 6 run fill 5 207 -4 5 207 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -32 4 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill 4 207 -32 4 207 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -31 3 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill 3 207 -31 3 207 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -31 5 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill 5 207 -31 5 207 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -4 8 206 -2 minecraft:stone
execute if score #zs room matches 6 run fill 6 207 -4 8 207 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -50 -13 207 -50 minecraft:deepslate
execute if score #zs room matches 6 run fill -14 208 -50 -13 208 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -49 -13 207 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill -13 208 -49 -13 208 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -51 -13 207 -51 minecraft:stone
execute if score #zs room matches 6 run fill -13 208 -51 -13 208 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -50 -12 207 -50 minecraft:stone
execute if score #zs room matches 6 run fill -12 208 -50 -12 208 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -45 -14 207 -44 minecraft:stone
execute if score #zs room matches 6 run fill -15 208 -45 -14 208 -44 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -6 6 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 5 208 -6 6 208 -5 minecraft:tuff
execute if score #zs room matches 6 positioned -3 201 -36 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned 12 201 -36 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 6 positioned -9 201 -54 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 1 202 -24 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -4 201 -22 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 14 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -2 202 -28 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned -17 201 -44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 3 201 -13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 8 201 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -12 201 -59 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 6 202 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 18 201 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 0 202 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -9 201 -48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -12 203 -39 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned -5 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -12 201 -48 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 run setblock -19 203 -22 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock -13 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -9 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 1 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 18 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 0 203 -21 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 18 203 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -19 203 -49 minecraft:wall_torch[facing=east]
return 7
