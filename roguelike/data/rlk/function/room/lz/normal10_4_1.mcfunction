# 구역 건설 (normal10_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 29 200 -35 32 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill 32 200 -25 33 200 -22 minecraft:deepslate
execute if score #zs room matches 4 run fill 5 200 -6 6 200 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 200 -31 15 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill 30 200 -31 32 200 -30 minecraft:gravel
execute if score #zs room matches 4 run fill 0 206 -32 0 206 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 -39 0 203 -36 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 205 -26 0 205 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 -34 0 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 8 202 -40 13 203 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 6 202 -40 10 202 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 -13 0 204 -9 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 207 -17 0 210 -12 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 -3 0 201 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 203 -18 0 204 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 19 204 -15 19 204 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 -14 19 210 -13 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 205 -18 19 207 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 204 -7 19 205 -7 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 209 -1 15 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 1 203 -1 6 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 39 206 -28 39 206 -25 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 39 207 -39 39 210 -38 minecraft:andesite
execute if score #zs room matches 4 run fill 39 210 -38 39 210 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 207 -35 39 210 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 35 205 -40 36 205 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 208 -40 25 208 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 34 206 -40 39 207 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 23 201 -40 28 203 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 24 207 -21 27 209 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 32 201 -21 36 201 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -39 19 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 15 201 -39 16 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -39 23 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -38 15 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -38 23 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -38 38 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -37 36 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -37 38 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -35 16 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -35 22 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -34 17 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -34 21 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -34 33 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -33 16 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -33 20 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -33 34 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -31 35 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -25 13 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -24 6 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -24 14 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -23 5 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -23 14 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -22 4 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -22 15 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -21 3 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -21 15 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -16 4 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -16 14 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -15 5 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -15 13 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -14 6 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -14 12 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -13 11 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -39 21 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 -39 21 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -38 16 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 -38 16 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -38 22 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 22 202 -38 22 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -37 37 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -37 37 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -36 36 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 -36 36 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -36 38 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 -36 38 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -34 20 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 18 202 -34 20 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -34 35 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 34 202 -34 35 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -33 35 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 -33 35 202 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -24 11 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -24 11 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -23 6 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 -23 6 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -23 12 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 -23 12 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -22 5 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 -22 5 202 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -22 7 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -22 7 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -22 11 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -22 11 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -22 13 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 13 202 -22 13 202 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -21 4 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 -21 4 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -21 14 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 -21 14 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -17 6 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 -17 6 202 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -17 12 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 -17 12 202 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -16 7 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 -16 7 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -16 11 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -16 11 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -15 10 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 -15 10 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -22 10 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 203 -22 10 203 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -21 7 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 203 -21 7 203 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -21 11 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 203 -21 11 203 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -20 6 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 203 -20 6 203 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -20 12 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 203 -20 12 203 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -11 3 205 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 206 -11 3 206 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -11 2 205 -8 minecraft:stone
execute if score #zs room matches 5 run fill 1 206 -11 2 206 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -10 3 205 -8 minecraft:stone
execute if score #zs room matches 5 run fill 3 206 -10 3 206 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -34 38 207 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 208 -34 38 208 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -22 1 207 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 208 -22 1 208 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -32 38 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 -32 38 208 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -20 1 207 -18 minecraft:stone
execute if score #zs room matches 5 run fill 1 208 -20 1 208 -18 minecraft:tuff
execute if score #zs room matches 5 positioned 10 201 -3 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 4 202 -24 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 18 201 -27 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 23 201 -27 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 27 201 -34 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned 10 201 -7 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 8 201 -37 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 29 201 -31 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned 15 201 -10 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 8 202 -13 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 10 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 17 203 -39 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 4 201 -13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 11 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 17 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 2 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 8 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 run setblock 38 203 -28 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 9 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 1 203 -2 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 16 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 1 203 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 1 203 -38 minecraft:wall_torch[facing=east]
return 6
