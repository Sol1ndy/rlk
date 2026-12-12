# 구역 건설 (normal7_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -48 200 8 -47 200 10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -43 200 19 -41 200 21 minecraft:gravel
execute if score #zs room matches 5 run fill -29 200 33 -25 200 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -50 200 18 -48 200 19 minecraft:gravel
execute if score #zs room matches 5 run fill -28 200 33 -26 200 35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -43 200 34 -39 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -27 200 33 -24 200 35 minecraft:deepslate
execute if score #zs room matches 5 run fill -26 200 8 -25 200 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 200 10 -38 200 13 minecraft:deepslate
execute if score #zs room matches 5 run fill -42 200 32 -40 200 35 minecraft:gravel
execute if score #zs room matches 5 run fill -60 207 2 -60 210 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 209 7 -60 210 10 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 204 12 -60 205 15 minecraft:coal_ore
execute if score #zs room matches 5 run fill -57 201 0 -52 203 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill -41 204 0 -41 206 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -53 210 0 -51 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -52 209 0 -49 210 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill -58 203 0 -56 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill -43 205 0 -43 207 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill -60 204 27 -60 206 30 minecraft:andesite
execute if score #zs room matches 5 run fill -60 206 30 -60 207 31 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 209 25 -60 210 29 minecraft:tuff
execute if score #zs room matches 5 run fill -60 205 36 -60 206 36 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -54 205 39 -52 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill -43 208 39 -42 210 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -54 208 39 -50 210 39 minecraft:deepslate
execute if score #zs room matches 5 run fill -58 201 39 -56 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -44 210 39 -42 210 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -21 210 13 -21 210 18 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 9 -21 204 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 201 6 -21 202 8 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 209 0 -21 210 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 209 0 -35 209 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill -32 208 0 -29 208 0 minecraft:andesite
execute if score #zs room matches 5 run fill -28 201 0 -23 201 0 minecraft:andesite
execute if score #zs room matches 5 run fill -21 208 27 -21 208 30 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -21 203 30 -21 205 31 minecraft:andesite
execute if score #zs room matches 5 run fill -38 205 39 -33 206 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill -28 201 39 -26 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -36 202 39 -33 204 39 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -41 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -52 201 1 -51 201 1 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 1 -23 201 1 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 2 -51 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 2 -29 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 2 -22 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 3 -30 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 3 -26 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 4 -50 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 4 -27 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 5 -53 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 6 -52 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 8 -31 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 11 -32 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 12 -33 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 15 -32 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 16 -35 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 16 -31 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 16 -23 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 17 -30 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 18 -24 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 19 -26 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 20 -45 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 21 -47 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 23 -48 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 24 -45 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 25 -36 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 25 -34 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 25 -32 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 26 -36 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 26 -33 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 27 -46 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 27 -38 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 28 -37 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 29 -44 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 29 -39 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 30 -41 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 31 -43 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 32 -49 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 1 -53 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 1 -53 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 2 -52 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -53 202 2 -52 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 2 -26 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -28 202 2 -26 202 2 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 3 -27 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -29 202 3 -27 202 3 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 4 -54 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 4 -54 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 4 -28 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -29 202 4 -28 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 5 -52 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -52 202 5 -52 202 5 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 8 -30 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -30 202 8 -30 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 11 -31 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -31 202 11 -31 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 12 -32 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 12 -32 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 16 -27 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -27 202 16 -27 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 18 -33 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 18 -33 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 19 -32 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 19 -32 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 23 -34 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 23 -34 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 24 -46 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -46 202 24 -46 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 25 -45 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -45 202 25 -45 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 26 -38 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 26 -38 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 27 -39 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 27 -39 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 29 -41 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 29 -41 202 29 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 31 -50 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 31 -50 202 31 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 31 -51 201 31 minecraft:stone
execute if score #zs room matches 5 run fill -51 202 31 -51 202 31 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 31 -49 201 31 minecraft:stone
execute if score #zs room matches 5 run fill -49 202 31 -49 202 31 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 1 -55 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 203 1 -55 203 3 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 2 -54 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 203 2 -54 203 3 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 26 -52 202 29 minecraft:deepslate
execute if score #zs room matches 5 run fill -52 203 26 -52 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 26 -48 202 27 minecraft:deepslate
execute if score #zs room matches 5 run fill -48 203 26 -48 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 26 -49 202 30 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 26 -49 203 30 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 28 -48 202 30 minecraft:stone
execute if score #zs room matches 5 run fill -48 203 28 -48 203 30 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 30 -52 202 30 minecraft:stone
execute if score #zs room matches 5 run fill -52 203 30 -52 203 30 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 14 -50 205 15 minecraft:deepslate
execute if score #zs room matches 5 run fill -50 206 14 -50 206 15 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 15 -51 205 15 minecraft:deepslate
execute if score #zs room matches 5 run fill -51 206 15 -51 206 15 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 15 -49 205 15 minecraft:deepslate
execute if score #zs room matches 5 run fill -49 206 15 -49 206 15 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 17 -58 205 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -59 206 17 -58 206 19 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 22 -58 205 22 minecraft:deepslate
execute if score #zs room matches 5 run fill -59 206 22 -58 206 22 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 16 -50 205 16 minecraft:stone
execute if score #zs room matches 5 run fill -50 206 16 -50 206 16 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 20 -58 205 21 minecraft:stone
execute if score #zs room matches 5 run fill -59 206 20 -58 206 21 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 24 -26 205 25 minecraft:stone
execute if score #zs room matches 5 run fill -27 206 24 -26 206 25 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 20 -22 206 23 minecraft:deepslate
execute if score #zs room matches 5 run fill -22 207 20 -22 207 23 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 26 -56 206 27 minecraft:stone
execute if score #zs room matches 5 run fill -57 207 26 -56 207 27 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 24 -32 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 208 24 -32 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 25 -33 207 25 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 208 25 -33 208 25 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 22 -50 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -51 208 22 -50 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 23 -33 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -33 208 23 -33 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 24 -34 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -34 208 24 -34 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill -47 186 0 -40 199 7 minecraft:deepslate
execute if score #zs room matches 5 run fill -41 186 32 -36 199 37 minecraft:deepslate
execute if score #zs room matches 6 run fill -34 186 32 -30 199 37 minecraft:deepslate
execute if score #zs room matches 7 run fill -28 186 32 -21 199 37 minecraft:deepslate
execute if score #zs room matches 8 run fill -46 186 1 -41 186 6 minecraft:deepslate
execute if score #zs room matches 8 run fill -46 187 1 -41 188 6 minecraft:lava
execute if score #zs room matches 8 run fill -46 189 1 -41 201 6 minecraft:air
execute if score #zs room matches 9 run fill -40 186 33 -37 186 36 minecraft:deepslate
execute if score #zs room matches 9 run fill -40 187 33 -37 188 36 minecraft:lava
execute if score #zs room matches 9 run fill -40 189 33 -37 201 36 minecraft:air
execute if score #zs room matches 9 run fill -33 186 33 -31 186 36 minecraft:deepslate
execute if score #zs room matches 9 run fill -33 187 33 -31 188 36 minecraft:lava
execute if score #zs room matches 9 run fill -33 189 33 -31 201 36 minecraft:air
execute if score #zs room matches 9 run fill -27 186 33 -22 186 36 minecraft:deepslate
execute if score #zs room matches 9 run fill -27 187 33 -22 188 36 minecraft:lava
execute if score #zs room matches 9 run fill -27 189 33 -22 201 36 minecraft:air
execute if score #zs room matches 9 positioned -55 201 33 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -37 201 7 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned -51 201 34 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -52 201 18 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -35 201 15 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -59 201 33 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -40 201 13 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned -29 203 6 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned -24 201 28 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -56 201 15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -45 201 32 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -52 204 30 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -28 201 30 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -53 201 24 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -32 201 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -54 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -34 201 3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -43 201 8 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -51 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -46 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -36 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -43 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -45 201 31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -58 201 34 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -59 201 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -41 201 34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -59 203 35 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -51 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -22 203 32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -59 203 11 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -59 203 27 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -39 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -53 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -59 203 28 minecraft:wall_torch[facing=east]
return 10
