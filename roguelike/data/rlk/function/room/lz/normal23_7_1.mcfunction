# 구역 건설 (normal23_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 28 200 -31 30 200 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 200 -52 30 200 -51 minecraft:cobblestone
execute if score #zs room matches 4 run fill 15 200 -56 16 200 -53 minecraft:gravel
execute if score #zs room matches 4 run fill 15 200 -43 17 200 -42 minecraft:gravel
execute if score #zs room matches 4 run fill 0 207 -60 0 209 -56 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 209 -52 0 210 -49 minecraft:andesite
execute if score #zs room matches 4 run fill 0 205 -58 0 205 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -57 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 -60 0 204 -56 minecraft:iron_ore
execute if score #zs room matches 4 run fill 8 207 -60 8 210 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 207 -60 15 208 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 12 202 -60 14 202 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 10 207 -60 14 208 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -41 10 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -41 9 201 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 6 201 -41 10 201 -41 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 14 203 -41 17 206 -41 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 201 -56 39 203 -52 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 204 -60 39 205 -59 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 207 -59 39 210 -55 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 39 201 -43 39 203 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 21 210 -60 26 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 35 209 -60 36 210 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 32 210 -60 32 210 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 32 206 -60 35 207 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 26 209 -60 26 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 26 205 -60 30 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 -40 20 201 -39 minecraft:andesite
execute if score #zs room matches 4 run fill 20 208 -33 20 209 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 20 208 -36 20 209 -33 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 202 -35 20 205 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 39 208 -40 39 210 -38 minecraft:tuff
execute if score #zs room matches 4 run fill 39 208 -32 39 209 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 39 208 -24 39 208 -24 minecraft:copper_ore
execute if score #zs room matches 4 run fill 33 208 -21 38 209 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 205 -21 33 207 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 33 205 -21 34 205 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 6 201 -59 9 201 -59 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -59 25 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -59 35 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -58 6 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -58 9 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -56 6 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -56 26 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -56 34 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -55 33 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -53 8 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -52 16 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -51 9 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -51 16 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -49 11 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -49 15 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -48 7 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -42 38 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -41 31 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -40 30 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -40 32 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -40 38 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -39 27 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -38 24 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -38 28 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -36 22 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -34 26 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -33 31 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -32 28 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -32 32 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -32 38 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -31 37 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -30 36 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -59 27 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -59 27 202 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -59 34 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -59 34 202 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -58 8 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -58 8 202 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -56 33 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -56 33 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -52 9 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 -52 9 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -51 14 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -51 14 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -49 12 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 -49 12 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -47 8 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 -47 8 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -40 37 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -40 37 202 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -39 32 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -39 32 202 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -39 38 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 -39 38 202 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -38 31 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -38 31 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -48 8 201 -48 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 202 -48 8 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -46 8 201 -46 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 202 -46 8 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -59 32 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 203 -59 32 203 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -58 30 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 203 -58 30 203 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -48 11 202 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 203 -48 11 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -46 14 202 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 203 -46 14 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -42 11 202 -42 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 203 -42 11 203 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -48 14 202 -47 minecraft:stone
execute if score #zs room matches 5 run fill 12 203 -48 14 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -44 14 202 -43 minecraft:stone
execute if score #zs room matches 5 run fill 9 203 -44 14 203 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -42 14 202 -42 minecraft:stone
execute if score #zs room matches 5 run fill 12 203 -42 14 203 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -57 24 206 -57 minecraft:deepslate
execute if score #zs room matches 5 run fill 24 207 -57 24 207 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -56 23 206 -56 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 207 -56 23 207 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -57 23 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -57 23 207 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -56 24 206 -56 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -56 24 207 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -59 30 207 -59 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 -59 30 208 -59 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -59 29 207 -59 minecraft:stone
execute if score #zs room matches 5 run fill 28 208 -59 29 208 -59 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -34 28 207 -33 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -34 28 208 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -30 38 207 -28 minecraft:stone
execute if score #zs room matches 5 run fill 37 208 -30 38 208 -28 minecraft:tuff
execute if score #zs room matches 5 positioned 34 202 -31 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 30 203 -56 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 19 201 -54 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned 33 203 -39 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned 14 204 -45 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 33 201 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 4 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 35 203 -33 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 2 201 -54 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 26 201 -41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 18 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 27 201 -42 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 13 201 -54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 10 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 38 204 -42 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 1 203 -42 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 23 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 15 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 3 203 -59 minecraft:wall_torch[facing=south]
return 6
