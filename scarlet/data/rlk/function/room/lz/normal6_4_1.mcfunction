# 구역 건설 (normal6_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 19 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -20 19 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 20 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 21 200 -29 23 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 -23 38 200 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 200 -11 36 200 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 200 -27 23 200 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 -30 0 202 -27 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 208 -38 0 210 -36 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 201 -39 0 204 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 4 203 -40 4 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 207 -40 14 209 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 205 -40 8 205 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 2 201 -40 2 202 -40 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 204 -5 0 204 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 209 -13 0 209 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 208 -7 0 210 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 1 207 -1 4 209 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 -1 5 202 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 3 210 -1 3 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 206 -1 16 208 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 201 -26 39 204 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -35 39 208 -33 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 203 -35 39 203 -30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 202 -40 39 202 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 29 203 -40 33 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 204 -12 39 206 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 206 -10 39 209 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 203 -12 39 204 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 203 -13 39 203 -9 minecraft:andesite
execute if score #zs room matches 5 run fill 39 203 -19 39 203 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 205 -1 38 205 -1 minecraft:iron_ore
execute if score #zs room matches 5 run fill 21 210 -1 25 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -1 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -20 19 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 27 201 -39 29 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -39 37 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -38 28 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -38 37 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -32 34 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -32 36 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -30 8 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -29 3 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -29 9 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -28 2 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -28 10 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -27 7 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -26 29 201 -26 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -24 1 201 -16 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -21 6 201 -18 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -17 5 201 -17 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -16 4 201 -16 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -8 24 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -7 26 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -6 20 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -6 23 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -5 19 201 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -4 7 201 -4 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -4 18 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -39 34 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 -39 34 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -38 29 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 29 202 -38 29 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -38 35 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 -38 35 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -36 30 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 -36 30 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -36 34 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -36 34 202 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -34 32 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 -34 32 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -33 32 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 202 -33 32 202 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -27 28 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 -27 28 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -6 22 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 -6 22 202 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -5 6 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 202 -5 6 202 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -5 20 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 -5 20 202 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 -4 19 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 -4 19 202 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -27 27 201 -27 minecraft:stone
execute if score #zs room matches 6 run fill 27 202 -27 27 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -27 29 201 -27 minecraft:stone
execute if score #zs room matches 6 run fill 29 202 -27 29 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -5 5 201 -5 minecraft:stone
execute if score #zs room matches 6 run fill 5 202 -5 5 202 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 -5 7 201 -5 minecraft:stone
execute if score #zs room matches 6 run fill 7 202 -5 7 202 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -32 29 202 -29 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 203 -32 29 203 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -9 10 202 -9 minecraft:deepslate
execute if score #zs room matches 6 run fill 9 203 -9 10 203 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -8 8 202 -7 minecraft:deepslate
execute if score #zs room matches 6 run fill 6 203 -8 8 203 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -33 31 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 25 203 -33 31 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -32 26 202 -28 minecraft:stone
execute if score #zs room matches 6 run fill 25 203 -32 26 203 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -32 31 202 -28 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 -32 31 203 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -28 29 202 -28 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 -28 29 203 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -9 8 202 -9 minecraft:stone
execute if score #zs room matches 6 run fill 4 203 -9 8 203 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -8 5 202 -6 minecraft:stone
execute if score #zs room matches 6 run fill 4 203 -8 5 203 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 -8 10 202 -6 minecraft:stone
execute if score #zs room matches 6 run fill 9 203 -8 10 203 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -6 8 202 -6 minecraft:stone
execute if score #zs room matches 6 run fill 6 203 -6 8 203 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -33 5 205 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill 5 206 -33 5 206 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -10 28 205 -9 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 206 -10 28 206 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 -33 6 205 -32 minecraft:stone
execute if score #zs room matches 6 run fill 6 206 -33 6 206 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -32 5 205 -32 minecraft:stone
execute if score #zs room matches 6 run fill 5 206 -32 5 206 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -37 23 206 -37 minecraft:deepslate
execute if score #zs room matches 6 run fill 23 207 -37 23 207 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 -37 24 206 -36 minecraft:stone
execute if score #zs room matches 6 run fill 24 207 -37 24 207 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -36 23 206 -36 minecraft:stone
execute if score #zs room matches 6 run fill 23 207 -36 23 207 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -32 17 206 -31 minecraft:stone
execute if score #zs room matches 6 run fill 16 207 -32 17 207 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -31 15 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill 15 207 -31 15 207 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -30 16 206 -30 minecraft:stone
execute if score #zs room matches 6 run fill 16 207 -30 16 207 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -34 38 207 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill 38 208 -34 38 208 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 -17 11 207 -16 minecraft:deepslate
execute if score #zs room matches 6 run fill 10 208 -17 11 208 -16 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 -12 23 207 -11 minecraft:deepslate
execute if score #zs room matches 6 run fill 22 208 -12 23 208 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -36 32 207 -35 minecraft:stone
execute if score #zs room matches 6 run fill 31 208 -36 32 208 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -32 38 207 -30 minecraft:stone
execute if score #zs room matches 6 run fill 38 208 -32 38 208 -30 minecraft:tuff
execute if score #zs room matches 6 positioned 11 201 -24 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned 3 202 -22 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned 28 201 -24 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 11 201 -5 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 6 positioned 32 201 -26 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 16 201 -25 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 6 positioned 37 201 -24 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 10 201 -33 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned 25 201 -17 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned 29 201 -22 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 16 201 -37 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 15 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 1 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 31 201 -15 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 36 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 25 201 -20 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 19 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 6 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 29 204 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 38 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 11 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 9 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 3 201 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock 32 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 3 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 21 205 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 1 203 -28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 38 203 -25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 38 203 -7 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 1 204 -21 minecraft:wall_torch[facing=east]
return 7
