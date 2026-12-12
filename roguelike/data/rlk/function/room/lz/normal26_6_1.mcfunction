# 구역 건설 (normal26_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -8 200 -48 -5 200 -46 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 200 -57 -3 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 8 200 -37 9 200 -35 minecraft:gravel
execute if score #zs room matches 4 run fill -18 200 -37 -17 200 -35 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 -31 -5 200 -29 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 206 -42 -20 208 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 207 -46 -20 207 -43 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 206 -56 -20 208 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 -54 -20 201 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 209 -57 -20 210 -52 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 201 -55 -1 203 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 206 -56 -1 206 -54 minecraft:coal_ore
execute if score #zs room matches 4 run fill -1 207 -48 -1 208 -46 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 209 -48 -1 210 -46 minecraft:andesite
execute if score #zs room matches 4 run fill -1 205 -57 -1 208 -55 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 208 -51 -1 209 -50 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 204 -60 -8 205 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 205 -60 -10 208 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 204 -60 -6 207 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill -2 207 -60 -2 207 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -14 206 -60 -12 209 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -16 201 -60 -16 204 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 205 -35 -20 205 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 -24 -20 207 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -20 202 -39 -20 203 -37 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 207 -29 -20 209 -25 minecraft:deepslate
execute if score #zs room matches 4 run fill -5 206 -21 -2 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 203 -21 -13 204 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -21 -15 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -2 207 -21 -1 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -18 203 -21 -13 204 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 204 -34 19 207 -29 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 202 -34 19 205 -33 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -26 19 202 -26 minecraft:copper_ore
execute if score #zs room matches 4 run fill 7 208 -40 11 208 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 0 204 -40 2 205 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 10 208 -40 12 210 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 5 208 -40 9 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 17 201 -21 18 202 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 4 201 -21 4 204 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 13 206 -21 14 208 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill 10 201 -21 15 204 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -59 -11 201 -59 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -58 -16 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -58 -10 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -57 -18 201 -57 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -57 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -56 -19 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -56 -8 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -54 -8 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -51 -19 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -51 -9 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -49 -18 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -49 -10 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -48 -16 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -48 -11 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -47 -13 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -45 -18 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -45 -12 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -44 -19 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -44 -11 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -43 -9 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -42 -8 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -41 -14 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -41 -7 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 -41 -2 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -40 -15 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -40 -7 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -40 -4 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -40 -1 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -38 -6 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -38 5 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -37 -14 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -37 -8 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -37 7 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -36 -9 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -36 6 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -35 -10 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -35 -4 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -31 2 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -31 5 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -30 1 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -30 5 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -29 2 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -29 4 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -28 3 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -58 -13 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -58 -13 202 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -57 -16 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -57 -16 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -57 -11 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -57 -11 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -56 -18 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 -56 -18 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -56 -10 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 -56 -10 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -55 -17 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -55 -17 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -55 -11 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 -55 -11 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -54 -19 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -54 -19 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -54 -9 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 -54 -9 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -51 -17 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -51 -17 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -50 -16 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 -50 -16 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -50 -10 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -10 202 -50 -10 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -49 -11 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -49 -11 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -48 -13 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -48 -13 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -42 -10 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 202 -42 -10 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -41 -13 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -13 202 -41 -13 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -41 -9 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 -41 -9 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -40 -14 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 -40 -14 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -40 -8 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 202 -40 -8 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -37 -10 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 202 -37 -10 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -56 -13 202 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 203 -56 -13 203 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -55 -16 202 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 203 -55 -16 203 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -55 -12 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -12 203 -55 -12 203 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -54 -17 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 203 -54 -17 203 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -54 -11 202 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -11 203 -54 -11 203 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -31 3 206 -29 minecraft:stone
execute if score #zs room matches 5 run fill 3 207 -31 3 207 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -30 2 206 -30 minecraft:stone
execute if score #zs room matches 5 run fill 2 207 -30 2 207 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -30 4 206 -30 minecraft:stone
execute if score #zs room matches 5 run fill 4 207 -30 4 207 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -39 3 207 -39 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 208 -39 3 208 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -37 -12 207 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 208 -37 -12 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -36 -13 207 -36 minecraft:deepslate
execute if score #zs room matches 5 run fill -13 208 -36 -13 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -22 1 207 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 208 -22 1 208 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -52 -10 207 -51 minecraft:stone
execute if score #zs room matches 5 run fill -11 208 -52 -10 208 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -51 -12 207 -50 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -51 -12 208 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -50 -11 207 -50 minecraft:stone
execute if score #zs room matches 5 run fill -11 208 -50 -11 208 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -39 2 207 -39 minecraft:stone
execute if score #zs room matches 5 run fill 0 208 -39 2 208 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -37 -13 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -13 208 -37 -13 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -37 -4 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -5 208 -37 -4 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -36 -12 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -12 208 -36 -12 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 -24 1 207 -23 minecraft:stone
execute if score #zs room matches 5 run fill -2 208 -24 1 208 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 -22 -1 207 -22 minecraft:stone
execute if score #zs room matches 5 run fill -2 208 -22 -1 208 -22 minecraft:tuff
execute if score #zs room matches 5 positioned -14 204 -55 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -3 202 -31 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned -12 203 -42 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -16 202 -59 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned -15 203 -48 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -7 201 -52 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 5 positioned 7 201 -26 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned -10 201 -45 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 12 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -2 201 -47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -9 202 -56 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -15 202 -39 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -6 201 -29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -4 202 -40 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -3 202 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 15 201 -36 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 run setblock -13 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -19 203 -48 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -2 203 -49 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -10 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 18 208 -33 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -19 204 -57 minecraft:wall_torch[facing=east]
return 6
