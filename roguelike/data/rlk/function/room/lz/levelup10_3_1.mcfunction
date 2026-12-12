# 구역 건설 (levelup10_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 39 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 39 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 39 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -21 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 39 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 39 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -60 59 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -59 58 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -59 58 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -40 58 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -40 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 27 200 -40 28 200 -39 minecraft:deepslate
execute if score #zs room matches 5 run fill 52 200 -53 56 200 -51 minecraft:gravel
execute if score #zs room matches 5 run fill 53 200 -54 55 200 -51 minecraft:cobblestone
execute if score #zs room matches 5 run fill 30 200 -53 32 200 -51 minecraft:gravel
execute if score #zs room matches 5 run fill 42 200 -44 45 200 -43 minecraft:cobblestone
execute if score #zs room matches 5 run fill 43 200 -56 47 200 -54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 40 200 -26 41 200 -25 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 200 -48 41 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 23 200 -38 25 200 -35 minecraft:cobblestone
execute if score #zs room matches 5 run fill 51 200 -29 52 200 -26 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -48 29 200 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 206 -47 20 208 -44 minecraft:andesite
execute if score #zs room matches 5 run fill 20 205 -47 20 205 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -48 20 202 -45 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 -54 20 207 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 20 207 -51 20 209 -47 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 209 -60 22 210 -60 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 30 201 -60 34 201 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 38 201 -60 38 201 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 28 205 -60 31 208 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 201 -33 20 203 -33 minecraft:andesite
execute if score #zs room matches 5 run fill 20 201 -33 20 202 -30 minecraft:coal_ore
execute if score #zs room matches 5 run fill 21 208 -21 22 210 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill 23 206 -21 26 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 30 208 -21 33 208 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 202 -21 35 202 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 -57 59 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 59 209 -57 59 210 -54 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 204 -57 59 204 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 47 202 -60 52 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 45 206 -60 47 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 47 203 -60 48 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 203 -31 59 204 -30 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 59 208 -29 59 210 -24 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 208 -30 59 210 -30 minecraft:coal_ore
execute if score #zs room matches 5 run fill 41 209 -21 42 209 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 45 202 -21 47 202 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 41 206 -21 42 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 47 210 -21 48 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 39 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 39 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -21 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -59 58 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 21 201 -59 29 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -56 29 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -46 55 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -45 54 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -44 52 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -43 50 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -43 58 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -42 49 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -42 51 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -41 48 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -41 58 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -37 45 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -36 58 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -35 41 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -34 34 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -34 42 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -34 57 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -33 55 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -31 33 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -31 43 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -27 31 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -26 32 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -25 27 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -25 31 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -25 33 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -24 26 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -24 34 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -23 25 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -45 55 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 55 202 -45 55 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -44 54 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 53 202 -44 54 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -43 57 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 56 202 -43 57 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -42 52 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 -42 52 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -42 58 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 58 202 -42 58 202 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -41 51 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 202 -41 51 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -39 50 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 202 -39 50 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -39 58 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 58 202 -39 58 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -36 46 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 -36 46 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -26 37 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -26 37 202 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -25 30 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 -25 30 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -24 27 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -24 27 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -24 31 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -24 31 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -23 26 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -23 26 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -23 32 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -23 32 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -35 46 201 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 202 -35 46 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -26 36 201 -26 minecraft:stone
execute if score #zs room matches 5 run fill 36 202 -26 36 202 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -26 38 201 -26 minecraft:stone
execute if score #zs room matches 5 run fill 38 202 -26 38 202 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -37 47 202 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill 47 203 -37 47 203 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -36 52 202 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 203 -36 52 203 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -34 50 202 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 203 -34 50 203 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -32 47 202 -32 minecraft:deepslate
execute if score #zs room matches 5 run fill 47 203 -32 47 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -25 35 202 -23 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 203 -25 35 203 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -22 39 202 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 203 -22 39 203 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -37 52 202 -37 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -37 52 203 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -36 50 202 -35 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -36 50 203 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -34 47 202 -33 minecraft:stone
execute if score #zs room matches 5 run fill 47 203 -34 47 203 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -32 52 202 -32 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -32 52 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -25 39 202 -23 minecraft:stone
execute if score #zs room matches 5 run fill 36 203 -25 39 203 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -22 38 202 -22 minecraft:stone
execute if score #zs room matches 5 run fill 35 203 -22 38 203 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -28 55 206 -28 minecraft:deepslate
execute if score #zs room matches 5 run fill 54 207 -28 55 207 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -38 34 206 -37 minecraft:stone
execute if score #zs room matches 5 run fill 33 207 -38 34 207 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -37 32 206 -36 minecraft:stone
execute if score #zs room matches 5 run fill 32 207 -37 32 207 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -36 33 206 -36 minecraft:stone
execute if score #zs room matches 5 run fill 33 207 -36 33 207 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -32 31 206 -31 minecraft:stone
execute if score #zs room matches 5 run fill 30 207 -32 31 207 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -30 56 206 -29 minecraft:stone
execute if score #zs room matches 5 run fill 55 207 -30 56 207 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -29 54 206 -29 minecraft:stone
execute if score #zs room matches 5 run fill 54 207 -29 54 207 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 -46 58 207 -44 minecraft:deepslate
execute if score #zs room matches 5 run fill 57 208 -46 58 208 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -44 56 207 -44 minecraft:deepslate
execute if score #zs room matches 5 run fill 56 208 -44 56 208 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -40 22 207 -38 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 208 -40 22 208 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -48 58 207 -47 minecraft:stone
execute if score #zs room matches 5 run fill 56 208 -48 58 208 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -46 56 207 -45 minecraft:stone
execute if score #zs room matches 5 run fill 56 208 -46 56 208 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 31 186 -60 40 199 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill 26 186 -52 33 199 -44 minecraft:deepslate
execute if score #zs room matches 6 run fill 32 186 -59 39 186 -54 minecraft:deepslate
execute if score #zs room matches 7 run fill 32 187 -59 39 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 32 189 -59 39 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 27 186 -51 32 186 -45 minecraft:deepslate
execute if score #zs room matches 9 run fill 27 187 -51 32 188 -45 minecraft:lava
execute if score #zs room matches 9 run fill 27 189 -51 32 201 -45 minecraft:air
execute if score #zs room matches 9 positioned 42 201 -46 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 55 203 -42 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 47 201 -48 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 46 201 -29 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 41 202 -31 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 38 202 -29 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 49 201 -44 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 21 201 -28 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 46 201 -38 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 55 201 -55 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 57 203 -38 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 32 201 -44 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 36 201 -53 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 48 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 43 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 32 201 -39 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 39 202 -30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 54 201 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 42 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 23 201 -41 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 55 201 -48 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 27 201 -35 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 run setblock 21 203 -56 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 33 204 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 27 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 58 203 -23 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -48 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 29 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 21 203 -44 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 21 203 -30 minecraft:wall_torch[facing=east]
return 10
