# 구역 건설 (normal0_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 32 200 -57 35 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 47 200 -28 50 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 -45 35 200 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 205 -48 20 206 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -42 20 203 -42 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 208 -44 20 210 -43 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 207 -50 20 207 -46 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 209 -47 20 210 -43 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 202 -59 20 205 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 204 -57 39 204 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 39 205 -46 39 205 -42 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 202 -53 39 205 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -60 25 210 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 26 203 -60 30 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 -60 31 201 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 20 206 -36 20 206 -33 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 207 -27 20 207 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 203 -36 20 205 -33 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -21 21 202 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill 38 210 -21 39 210 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 33 204 -21 38 207 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 206 -27 59 207 -22 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 -27 59 203 -27 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 202 -37 59 204 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 -23 59 206 -22 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 209 -40 59 209 -38 minecraft:iron_ore
execute if score #zs room matches 4 run fill 51 206 -40 56 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 49 205 -40 54 205 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 55 206 -40 59 207 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 49 203 -40 49 204 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 51 206 -40 51 209 -40 minecraft:tuff
execute if score #zs room matches 4 run fill 43 203 -21 46 203 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill 54 206 -21 59 209 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 -21 45 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 53 206 -21 58 207 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -55 34 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -45 26 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -44 25 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -41 25 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -40 24 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -40 33 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -39 23 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -39 28 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -39 34 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -39 51 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -38 27 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -38 29 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -38 33 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -38 35 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -37 26 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -36 31 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -36 35 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -36 58 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -35 30 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -35 36 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -35 57 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -33 39 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -32 37 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -30 39 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -28 45 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -27 45 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -26 43 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -25 34 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -25 44 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -24 36 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -24 42 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -23 38 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -23 41 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -22 39 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -54 33 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -54 33 202 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -43 25 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 -43 25 202 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -41 24 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 -41 24 202 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -40 23 201 -40 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 -40 23 202 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -39 52 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 -39 52 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -39 58 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 58 202 -39 58 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -37 53 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 53 202 -37 53 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 -37 57 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 57 202 -37 57 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -36 56 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 202 -36 56 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -30 38 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -30 38 202 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -29 36 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 -29 36 202 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -28 39 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 39 202 -28 39 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -27 43 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 -27 43 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -26 42 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 -26 42 202 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -24 41 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 -24 41 202 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -54 32 201 -54 minecraft:stone
execute if score #zs room matches 5 run fill 32 202 -54 32 202 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -54 34 201 -54 minecraft:stone
execute if score #zs room matches 5 run fill 34 202 -54 34 202 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -39 57 202 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 53 203 -39 57 203 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -37 56 202 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 203 -37 56 203 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -52 32 202 -51 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 203 -52 32 203 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -50 38 202 -49 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 203 -50 38 203 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -48 35 202 -48 minecraft:deepslate
execute if score #zs room matches 5 run fill 33 203 -48 35 203 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -53 38 202 -53 minecraft:stone
execute if score #zs room matches 5 run fill 32 203 -53 38 203 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -52 38 202 -51 minecraft:stone
execute if score #zs room matches 5 run fill 33 203 -52 38 203 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -50 35 202 -49 minecraft:stone
execute if score #zs room matches 5 run fill 32 203 -50 35 203 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -48 32 202 -48 minecraft:stone
execute if score #zs room matches 5 run fill 32 203 -48 32 203 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -48 38 202 -48 minecraft:stone
execute if score #zs room matches 5 run fill 36 203 -48 38 203 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -23 29 205 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill 28 206 -23 29 206 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -23 33 205 -23 minecraft:deepslate
execute if score #zs room matches 5 run fill 33 206 -23 33 206 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -23 32 205 -22 minecraft:stone
execute if score #zs room matches 5 run fill 30 206 -23 32 206 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -22 33 205 -22 minecraft:stone
execute if score #zs room matches 5 run fill 33 206 -22 33 206 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -37 29 207 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 29 208 -37 29 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -33 49 207 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 208 -33 49 208 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -38 31 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 -38 31 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -38 36 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 -38 36 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -37 35 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill 35 208 -37 35 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -37 37 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill 37 208 -37 37 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -36 30 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 -36 30 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -32 49 207 -32 minecraft:stone
execute if score #zs room matches 5 run fill 48 208 -32 49 208 -32 minecraft:tuff
execute if score #zs room matches 5 positioned 29 201 -41 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 40 201 -31 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned 33 201 -43 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned 26 201 -47 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 51 201 -29 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 5 positioned 52 201 -31 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned 39 201 -35 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 24 201 -59 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned 22 201 -38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 44 201 -34 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 22 203 -43 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 27 202 -38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 26 202 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 51 201 -29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 37 201 -41 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 40 201 -30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 57 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 40 204 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 21 203 -45 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 38 203 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 45 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 42 204 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 30 203 -59 minecraft:wall_torch[facing=south]
return 6
