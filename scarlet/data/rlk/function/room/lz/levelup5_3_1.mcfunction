# 구역 건설 (levelup5_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -42 208 19 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 39 -41 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 20 -41 208 38 minecraft:air
execute if score #zs room matches 3 run fill -59 209 20 -41 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -40 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -28 200 36 -25 200 37 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -27 200 36 -23 200 38 minecraft:gravel
execute if score #zs room matches 4 run fill -52 200 27 -48 200 28 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 25 -50 200 26 minecraft:gravel
execute if score #zs room matches 4 run fill -60 209 10 -60 210 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 206 15 -60 208 15 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 7 -60 204 7 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 11 -60 203 16 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 209 9 -60 210 14 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 5 -60 205 8 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 203 12 -41 204 14 minecraft:coal_ore
execute if score #zs room matches 4 run fill -41 208 6 -41 210 8 minecraft:copper_ore
execute if score #zs room matches 4 run fill -41 204 0 -41 204 2 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 205 4 -41 205 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 209 11 -41 210 16 minecraft:andesite
execute if score #zs room matches 4 run fill -55 210 0 -51 210 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -44 206 0 -41 208 0 minecraft:copper_ore
execute if score #zs room matches 4 run fill -59 202 0 -59 205 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -49 205 0 -48 205 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -52 208 0 -50 208 0 minecraft:andesite
execute if score #zs room matches 4 run fill -53 201 0 -52 204 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 24 -60 210 29 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 209 29 -60 210 30 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 203 27 -60 205 29 minecraft:copper_ore
execute if score #zs room matches 4 run fill -48 207 39 -44 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 203 39 -54 206 39 minecraft:deepslate
execute if score #zs room matches 4 run fill -47 207 39 -42 208 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill -55 204 39 -51 207 39 minecraft:copper_ore
execute if score #zs room matches 4 run fill -58 204 39 -54 207 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill -21 207 29 -21 207 31 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 207 21 -21 207 21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 203 29 -21 204 32 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 206 23 -21 206 28 minecraft:iron_ore
execute if score #zs room matches 4 run fill -33 202 20 -28 202 20 minecraft:tuff
execute if score #zs room matches 5 run fill -38 204 20 -36 204 20 minecraft:andesite
execute if score #zs room matches 5 run fill -34 206 20 -31 208 20 minecraft:tuff
execute if score #zs room matches 5 run fill -32 204 20 -27 207 20 minecraft:tuff
execute if score #zs room matches 5 run fill -34 209 39 -31 210 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -30 210 39 -25 210 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill -27 205 39 -23 206 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill -35 206 39 -32 206 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -39 205 39 -39 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 1 -42 210 19 minecraft:air
execute if score #zs room matches 5 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 39 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 20 -41 210 38 minecraft:air
execute if score #zs room matches 5 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 5 run fill -57 201 11 -57 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 13 -52 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 20 -53 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 21 -56 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 21 -47 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 22 -55 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 22 -48 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 22 -39 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 23 -51 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 23 -44 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 23 -38 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 24 -45 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 24 -43 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 24 -41 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 25 -46 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 27 -56 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 28 -57 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 28 -55 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 29 -58 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 29 -44 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 30 -59 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 30 -43 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 31 -42 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 31 -29 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 32 -39 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 32 -34 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 32 -29 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 33 -58 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 33 -38 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 33 -30 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 33 -28 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 34 -56 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 34 -37 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 21 -52 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 21 -52 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 22 -50 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 22 -50 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 24 -42 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -42 202 24 -42 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 25 -43 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 25 -43 202 29 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 26 -44 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 26 -44 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 29 -56 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 202 29 -56 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 30 -58 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 202 30 -58 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 32 -30 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -33 202 32 -30 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 22 -49 207 24 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 22 -49 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 23 -50 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -50 208 23 -50 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 23 -48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 23 -48 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill -50 186 14 -43 199 19 minecraft:deepslate
execute if score #zs room matches 6 run fill -33 186 20 -28 199 29 minecraft:deepslate
execute if score #zs room matches 7 run fill -49 186 15 -44 186 18 minecraft:deepslate
execute if score #zs room matches 7 run fill -49 187 15 -44 188 18 minecraft:lava
execute if score #zs room matches 7 run fill -49 189 15 -44 201 18 minecraft:air
execute if score #zs room matches 7 run fill -32 186 21 -29 186 28 minecraft:deepslate
execute if score #zs room matches 7 run fill -32 187 21 -29 188 28 minecraft:lava
execute if score #zs room matches 7 run fill -32 189 21 -29 201 28 minecraft:air
execute if score #zs room matches 7 positioned -47 201 14 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned -44 201 33 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 7 positioned -44 203 26 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 7 positioned -28 201 24 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 7 positioned -45 201 38 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 7 positioned -40 201 31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned -36 201 25 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 7 positioned -50 201 36 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 7 positioned -55 201 26 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned -23 201 23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -50 201 26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -46 201 24 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned -45 201 3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -32 201 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -54 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -49 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -22 201 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -38 201 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -30 201 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -52 202 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 run setblock -22 203 38 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -38 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock -52 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock -59 203 9 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -42 203 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -26 203 38 minecraft:wall_torch[facing=north]
return 8
