# 구역 건설 (normal14_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 19 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 3 200 -59 4 200 -56 minecraft:gravel
execute if score #zs room matches 5 run fill 16 200 -37 19 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 19 200 -42 21 200 -40 minecraft:gravel
execute if score #zs room matches 5 run fill 6 200 -25 10 200 -24 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 34 200 -29 35 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 -45 17 200 -42 minecraft:gravel
execute if score #zs room matches 5 run fill 16 200 -40 17 200 -39 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 200 -37 9 200 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill 14 200 -41 17 200 -39 minecraft:gravel
execute if score #zs room matches 5 run fill 0 201 -48 0 202 -48 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 202 -54 0 205 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 -42 0 208 -42 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 201 -60 0 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 12 206 -60 14 207 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 202 -60 13 205 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 202 -60 11 203 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 6 209 -60 11 210 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 204 -25 0 204 -24 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 -23 0 209 -23 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 205 -28 0 205 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 204 -31 0 206 -26 minecraft:copper_ore
execute if score #zs room matches 5 run fill 3 209 -21 8 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 15 209 -21 16 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 6 207 -21 8 209 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 39 202 -42 39 203 -42 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -49 39 209 -49 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 206 -51 39 208 -46 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 35 208 -60 38 209 -60 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 209 -60 21 210 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 207 -60 28 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 31 205 -60 34 208 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill 34 206 -60 38 209 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 -29 39 210 -25 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 205 -30 39 205 -25 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 -26 39 210 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 39 207 -38 39 209 -33 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 201 -40 39 202 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 202 -21 21 204 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 31 204 -21 33 204 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 27 205 -21 28 207 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill 35 210 -21 39 210 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 9 201 -59 10 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -59 19 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -59 25 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -59 32 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -58 8 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -58 20 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -57 9 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 -57 19 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -55 29 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -55 31 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -55 35 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -54 10 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -54 18 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -54 28 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -54 34 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -54 38 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -53 33 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -52 17 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -50 16 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 -50 19 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -50 32 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -48 37 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -47 38 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -36 15 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -35 25 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -34 25 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -33 14 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -32 13 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -32 25 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -31 14 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -31 20 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -30 24 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -29 16 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -29 19 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -28 17 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -28 23 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -27 24 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -26 17 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -26 25 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -24 18 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -59 17 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -59 17 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -59 30 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -59 30 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -57 10 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 -57 10 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -57 18 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 18 202 -57 18 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -55 11 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 11 202 -55 11 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 -55 17 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 -55 17 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 -53 13 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 12 202 -53 13 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -53 38 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -53 38 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -52 15 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 -52 15 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -52 36 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -52 36 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -51 35 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 34 202 -51 35 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -50 33 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -50 33 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -49 20 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 -49 20 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -48 38 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 202 -48 38 202 -48 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 -34 19 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 -34 19 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -33 15 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 -33 15 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 -32 14 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 14 202 -32 14 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -32 20 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 -32 20 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -29 17 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 -29 17 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -50 15 201 -50 minecraft:deepslate
execute if score #zs room matches 6 run fill 15 202 -50 15 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -50 20 201 -50 minecraft:stone
execute if score #zs room matches 6 run fill 20 202 -50 20 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 -48 20 201 -48 minecraft:stone
execute if score #zs room matches 6 run fill 20 202 -48 20 202 -48 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 -52 14 202 -51 minecraft:deepslate
execute if score #zs room matches 6 run fill 12 203 -52 14 203 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 -50 26 202 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill 24 203 -50 26 203 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -48 23 202 -48 minecraft:deepslate
execute if score #zs room matches 6 run fill 21 203 -48 23 203 -48 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 -52 11 202 -49 minecraft:stone
execute if score #zs room matches 6 run fill 10 203 -52 11 203 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -51 27 202 -51 minecraft:stone
execute if score #zs room matches 6 run fill 21 203 -51 27 203 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 -50 14 202 -49 minecraft:stone
execute if score #zs room matches 6 run fill 12 203 -50 14 203 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -50 23 202 -49 minecraft:stone
execute if score #zs room matches 6 run fill 21 203 -50 23 203 -49 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -50 27 202 -48 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 -50 27 203 -48 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 -48 26 202 -48 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 -48 26 203 -48 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 -54 29 206 -54 minecraft:deepslate
execute if score #zs room matches 6 run fill 29 207 -54 29 207 -54 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -45 9 206 -45 minecraft:deepslate
execute if score #zs room matches 6 run fill 8 207 -45 9 207 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -24 29 206 -22 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 207 -24 29 207 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -55 30 206 -53 minecraft:stone
execute if score #zs room matches 6 run fill 30 207 -55 30 207 -53 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -54 31 206 -54 minecraft:stone
execute if score #zs room matches 6 run fill 31 207 -54 31 207 -54 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -44 9 206 -44 minecraft:stone
execute if score #zs room matches 6 run fill 8 207 -44 9 207 -44 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -24 26 206 -22 minecraft:stone
execute if score #zs room matches 6 run fill 25 207 -24 26 207 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -57 38 207 -57 minecraft:deepslate
execute if score #zs room matches 6 run fill 36 208 -57 38 208 -57 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 -54 13 207 -54 minecraft:deepslate
execute if score #zs room matches 6 run fill 12 208 -54 13 208 -54 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -24 23 207 -23 minecraft:deepslate
execute if score #zs room matches 6 run fill 21 208 -24 23 208 -23 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -56 38 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill 36 208 -56 38 208 -55 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 -55 13 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill 12 208 -55 13 208 -55 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -54 36 207 -53 minecraft:stone
execute if score #zs room matches 6 run fill 35 208 -54 36 208 -53 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -53 34 207 -52 minecraft:stone
execute if score #zs room matches 6 run fill 34 208 -53 34 208 -52 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -52 35 207 -52 minecraft:stone
execute if score #zs room matches 6 run fill 35 208 -52 35 208 -52 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -36 28 207 -35 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -36 28 208 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 -29 14 207 -28 minecraft:stone
execute if score #zs room matches 6 run fill 13 208 -29 14 208 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 -24 20 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 19 208 -24 20 208 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 -24 24 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 24 208 -24 24 208 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -22 23 207 -22 minecraft:stone
execute if score #zs room matches 6 run fill 21 208 -22 23 208 -22 minecraft:tuff
execute if score #zs room matches 6 positioned 27 201 -41 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned 9 201 -41 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 6 positioned 23 204 -51 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 4 201 -53 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 18 202 -35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 9 201 -32 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 30 201 -46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 35 201 -44 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 9 202 -59 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 15 201 -45 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned 36 201 -30 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned 28 201 -31 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned 34 201 -44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 2 201 -51 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 20 202 -57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 8 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 31 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 33 203 -49 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 11 201 -26 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 23 202 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 38 201 -23 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 29 201 -25 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 3 201 -29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 28 201 -25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 35 201 -33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 27 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 run setblock 32 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 2 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 1 203 -50 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 12 205 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 204 -44 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 27 205 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 1 203 -59 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 1 203 -54 minecraft:wall_torch[facing=east]
return 7
