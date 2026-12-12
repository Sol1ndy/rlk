# 구역 건설 (normal21_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 -60 40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 4 run fill 41 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 29 200 -25 30 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill 33 200 -25 34 200 -23 minecraft:gravel
execute if score #zs room matches 5 run fill 55 200 -39 57 200 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 200 -30 24 200 -28 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 209 -31 20 210 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 -40 20 207 -38 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 208 -40 30 210 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 205 -40 32 208 -40 minecraft:iron_ore
execute if score #zs room matches 5 run fill 22 208 -40 24 208 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 23 210 -40 24 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 201 -18 20 201 -18 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -14 20 210 -12 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 -15 39 208 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 210 -14 39 210 -12 minecraft:andesite
execute if score #zs room matches 5 run fill 21 201 -1 23 202 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 26 209 -1 26 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 40 208 -44 40 210 -42 minecraft:deepslate
execute if score #zs room matches 5 run fill 40 207 -43 40 208 -43 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 206 -57 59 207 -52 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 -49 59 210 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 52 209 -60 55 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 58 206 -60 58 207 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 50 201 -60 51 201 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 -21 59 204 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 59 201 -31 59 203 -30 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 43 201 -21 48 203 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 204 -21 56 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 44 201 -53 46 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -51 52 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -50 49 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -50 53 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -49 47 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -49 54 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -47 54 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -46 47 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -46 53 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -44 49 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -44 52 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -43 50 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -41 42 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -39 37 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -39 39 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -36 34 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -34 35 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -33 45 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -32 45 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -31 37 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -31 44 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -30 40 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -30 45 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -29 39 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -29 45 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -28 44 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -28 46 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -21 31 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -20 32 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -19 28 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -19 33 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -18 34 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -17 34 201 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -12 27 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -11 33 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -52 45 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 45 202 -52 45 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -50 50 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 202 -50 50 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -49 49 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 48 202 -49 49 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -49 52 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 202 -49 52 202 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 -47 47 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 47 202 -47 47 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 -47 53 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 53 202 -47 53 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -39 38 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 202 -39 38 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -38 37 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -38 37 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -36 35 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 -36 35 202 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 39 201 -33 39 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 39 202 -33 39 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -32 42 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 40 202 -32 42 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -31 40 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 40 202 -31 40 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -30 43 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 41 202 -30 43 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -29 40 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 40 202 -29 40 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -29 44 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 44 202 -29 44 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -19 30 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 29 202 -19 30 202 -16 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -18 31 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 -18 31 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -17 32 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 202 -17 32 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -13 29 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 29 202 -13 29 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 -12 28 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -12 30 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 -12 30 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -52 44 201 -52 minecraft:deepslate
execute if score #zs room matches 6 run fill 44 202 -52 44 202 -52 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -52 46 201 -52 minecraft:deepslate
execute if score #zs room matches 6 run fill 46 202 -52 46 202 -52 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -51 45 202 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 203 -51 45 203 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -13 30 202 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 203 -13 30 203 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -51 44 202 -51 minecraft:deepslate
execute if score #zs room matches 6 run fill 44 203 -51 44 203 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -51 46 202 -51 minecraft:deepslate
execute if score #zs room matches 6 run fill 46 203 -51 46 203 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -50 41 203 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill 41 204 -50 41 204 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -46 46 203 -45 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 204 -46 46 204 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -50 46 203 -47 minecraft:stone
execute if score #zs room matches 6 run fill 42 204 -50 46 204 -47 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -48 41 203 -45 minecraft:stone
execute if score #zs room matches 6 run fill 41 204 -48 41 204 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -46 44 203 -45 minecraft:stone
execute if score #zs room matches 6 run fill 42 204 -46 44 204 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -32 46 205 -30 minecraft:deepslate
execute if score #zs room matches 6 run fill 46 206 -32 46 206 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -31 45 205 -31 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 206 -31 45 206 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 -31 47 205 -31 minecraft:deepslate
execute if score #zs room matches 6 run fill 47 206 -31 47 206 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -39 35 206 -39 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 207 -39 35 207 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -39 32 206 -37 minecraft:stone
execute if score #zs room matches 6 run fill 30 207 -39 32 207 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -38 35 206 -37 minecraft:stone
execute if score #zs room matches 6 run fill 33 207 -38 35 207 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -15 29 207 -15 minecraft:deepslate
execute if score #zs room matches 6 run fill 29 208 -15 29 208 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -15 30 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill 30 208 -15 30 208 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -14 29 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill 29 208 -14 29 208 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 51 186 -41 57 199 -32 minecraft:deepslate
execute if score #zs room matches 7 run fill 51 186 -30 57 199 -21 minecraft:deepslate
execute if score #zs room matches 8 run fill 39 186 -26 46 199 -21 minecraft:deepslate
execute if score #zs room matches 8 run fill 20 186 -9 25 199 -5 minecraft:deepslate
execute if score #zs room matches 9 run fill 27 186 -9 39 199 -5 minecraft:deepslate
execute if score #zs room matches 9 run fill 52 186 -40 56 186 -33 minecraft:deepslate
execute if score #zs room matches 9 run fill 52 187 -40 56 188 -33 minecraft:lava
execute if score #zs room matches 10 run fill 52 189 -40 56 201 -33 minecraft:air
execute if score #zs room matches 10 run fill 52 186 -29 56 186 -22 minecraft:deepslate
execute if score #zs room matches 10 run fill 52 187 -29 56 188 -22 minecraft:lava
execute if score #zs room matches 10 run fill 52 189 -29 56 201 -22 minecraft:air
execute if score #zs room matches 10 run fill 40 186 -25 45 186 -22 minecraft:deepslate
execute if score #zs room matches 10 run fill 40 187 -25 45 188 -22 minecraft:lava
execute if score #zs room matches 10 run fill 40 189 -25 45 201 -22 minecraft:air
execute if score #zs room matches 11 run fill 21 186 -8 24 186 -6 minecraft:deepslate
execute if score #zs room matches 11 run fill 21 187 -8 24 188 -6 minecraft:lava
execute if score #zs room matches 11 run fill 21 189 -8 24 201 -6 minecraft:air
execute if score #zs room matches 11 run fill 28 186 -8 38 186 -6 minecraft:deepslate
execute if score #zs room matches 11 run fill 28 187 -8 38 188 -6 minecraft:lava
execute if score #zs room matches 11 run fill 28 189 -8 38 201 -6 minecraft:air
execute if score #zs room matches 11 positioned 37 201 -5 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 11 positioned 23 201 -16 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 11 positioned 34 201 -21 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 11 positioned 37 203 -35 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 11 positioned 47 202 -45 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 43 201 -56 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 52 203 -49 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 48 201 -28 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 11 positioned 47 201 -36 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 11 positioned 38 202 -29 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 11 positioned 23 201 -22 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 11 positioned 33 202 -15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 11 positioned 48 201 -41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 49 201 -24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned 44 201 -59 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 25 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 50 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 29 201 -23 run function rlk:room/prop/m_torch
execute if score #zs room matches 11 positioned 58 201 -41 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned 55 201 -59 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 36 201 -24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned 25 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 25 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 50 203 -49 run function rlk:room/prop/m_torch
execute if score #zs room matches 11 positioned 49 203 -48 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 run setblock 58 203 -51 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 41 203 -54 minecraft:wall_torch[facing=east]
execute if score #zs room matches 11 run setblock 41 203 -59 minecraft:wall_torch[facing=east]
execute if score #zs room matches 11 run setblock 58 203 -48 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 58 203 -40 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 27 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 11 run setblock 21 203 -3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 11 run setblock 21 203 -24 minecraft:wall_torch[facing=east]
return 12
