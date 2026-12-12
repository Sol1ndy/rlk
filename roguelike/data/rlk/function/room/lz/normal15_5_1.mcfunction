# 구역 건설 (normal15_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 25 200 -48 29 200 -46 minecraft:cobblestone
execute if score #zs room matches 3 run fill 33 200 -57 37 200 -54 minecraft:deepslate
execute if score #zs room matches 3 run fill 33 200 -51 36 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 16 200 -50 20 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 21 200 -45 23 200 -43 minecraft:gravel
execute if score #zs room matches 3 run fill 0 208 -51 0 209 -49 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 207 -55 0 207 -51 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 0 201 -55 0 204 -51 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 208 -52 0 208 -49 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 208 -55 0 210 -50 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 206 -41 0 208 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 16 206 -60 16 207 -60 minecraft:deepslate
execute if score #zs room matches 3 run fill 2 206 -60 5 209 -60 minecraft:andesite
execute if score #zs room matches 3 run fill 7 204 -60 12 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 205 -60 3 208 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 5 204 -60 9 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 8 210 -41 10 210 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill 2 201 -41 7 201 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 39 205 -51 39 205 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 -47 39 210 -44 minecraft:deepslate
execute if score #zs room matches 4 run fill 34 205 -60 35 208 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 22 201 -60 23 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 25 207 -60 30 210 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 21 201 -60 22 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 201 -41 33 203 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 32 205 -41 34 208 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 21 203 -41 21 205 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 8 201 -59 9 201 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -59 17 201 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -58 8 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 -58 24 201 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -57 7 201 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -57 25 201 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -56 8 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -55 24 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -54 15 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -51 9 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -49 14 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -59 16 201 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 202 -59 16 202 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -58 11 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 -58 11 202 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -58 17 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 -58 17 202 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -57 10 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 -57 10 202 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -57 23 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 -57 23 202 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -56 9 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 -56 9 202 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 -56 24 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 24 202 -56 24 202 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -55 15 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 -55 15 202 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -54 14 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 -54 14 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -53 10 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 202 -53 10 202 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -52 11 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 11 202 -52 11 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -51 13 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 -51 13 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -58 14 202 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 203 -58 14 203 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -57 11 202 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 11 203 -57 11 203 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -57 15 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 203 -57 15 203 -56 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -56 10 202 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 203 -56 10 203 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -54 13 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 203 -54 13 203 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -46 13 205 -46 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 206 -46 13 206 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -45 12 205 -45 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 206 -45 12 206 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -47 13 205 -47 minecraft:stone
execute if score #zs room matches 4 run fill 12 206 -47 13 206 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -59 30 206 -59 minecraft:deepslate
execute if score #zs room matches 4 run fill 30 207 -59 30 207 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 -59 29 206 -59 minecraft:stone
execute if score #zs room matches 4 run fill 28 207 -59 29 207 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -58 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 -54 27 207 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill 27 208 -54 27 208 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -58 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -55 27 207 -55 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -55 27 208 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -54 26 207 -54 minecraft:stone
execute if score #zs room matches 4 run fill 26 208 -54 26 208 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 -50 29 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill 28 208 -50 29 208 -49 minecraft:tuff
execute if score #zs room matches 4 positioned 26 201 -47 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned 6 201 -53 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 4 positioned 34 201 -50 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned 32 201 -57 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 4 positioned 6 201 -48 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 4 positioned 1 201 -44 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned 35 201 -42 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 15 201 -45 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 1 201 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 run setblock 38 203 -47 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock 13 205 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 21 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 15 203 -42 minecraft:wall_torch[facing=north]
return 5
