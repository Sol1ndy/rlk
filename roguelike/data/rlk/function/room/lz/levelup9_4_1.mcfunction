# 구역 건설 (levelup9_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 9 200 -47 12 200 -44 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 200 -47 29 200 -46 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 200 -38 31 200 -35 minecraft:gravel
execute if score #zs room matches 4 run fill 0 210 -49 0 210 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 -58 0 204 -53 minecraft:coal_ore
execute if score #zs room matches 4 run fill 13 202 -60 13 203 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 1 203 -60 5 206 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 12 209 -41 12 209 -41 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 7 205 -41 12 205 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 0 202 -41 1 203 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 209 -41 12 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 5 209 -41 5 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 0 204 -41 0 206 -41 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 204 -44 39 205 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 210 -53 39 210 -53 minecraft:copper_ore
execute if score #zs room matches 4 run fill 34 201 -60 36 201 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 34 204 -60 37 206 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 208 -37 20 209 -32 minecraft:tuff
execute if score #zs room matches 4 run fill 20 204 -36 20 204 -36 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 206 -28 20 208 -25 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 205 -35 20 206 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 20 206 -27 20 207 -22 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 207 -35 39 209 -30 minecraft:andesite
execute if score #zs room matches 4 run fill 30 207 -21 35 208 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 22 202 -21 24 205 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 34 208 -21 35 208 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 24 201 -59 25 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -58 23 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -58 26 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -57 20 201 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 -57 27 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -55 16 201 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -54 13 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -54 18 201 -44 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 -54 25 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -53 11 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -52 10 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -52 16 201 -43 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -52 24 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -50 9 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -50 15 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -50 21 201 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -45 19 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 -33 29 201 -32 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 -31 28 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -31 38 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 -30 38 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -27 35 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 -26 36 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -25 37 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -57 25 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 -57 25 202 -57 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -56 21 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 -56 21 202 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 -56 25 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 24 202 -56 25 202 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -54 24 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 202 -54 24 202 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -31 29 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 29 202 -31 29 202 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -30 30 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 30 202 -30 30 202 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 -30 37 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 33 202 -30 37 202 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 -29 37 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 36 202 -29 37 202 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -28 35 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 30 202 -28 35 202 -28 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -26 37 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 37 202 -26 37 202 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -29 30 202 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 30 203 -29 30 203 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 -29 35 202 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 33 203 -29 35 203 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -59 20 207 -59 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 208 -59 20 208 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -56 23 207 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill 22 208 -56 23 208 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -52 14 207 -51 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 208 -52 14 208 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -59 23 207 -59 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 -59 23 208 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -52 15 207 -51 minecraft:stone
execute if score #zs room matches 4 run fill 15 208 -52 15 208 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 -30 32 207 -29 minecraft:stone
execute if score #zs room matches 4 run fill 31 208 -30 32 208 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 31 186 -40 36 199 -33 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 186 -39 26 199 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 186 -39 32 199 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 186 -39 39 199 -35 minecraft:deepslate
execute if score #zs room matches 6 run fill 32 186 -39 35 186 -34 minecraft:deepslate
execute if score #zs room matches 7 run fill 32 187 -39 35 188 -34 minecraft:lava
execute if score #zs room matches 7 run fill 32 189 -39 35 201 -34 minecraft:air
execute if score #zs room matches 7 run fill 21 186 -38 25 186 -36 minecraft:deepslate
execute if score #zs room matches 7 run fill 21 187 -38 25 188 -36 minecraft:lava
execute if score #zs room matches 7 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 29 186 -38 31 186 -36 minecraft:deepslate
execute if score #zs room matches 7 run fill 29 187 -38 31 188 -36 minecraft:lava
execute if score #zs room matches 7 run fill 29 189 -38 31 201 -36 minecraft:air
execute if score #zs room matches 7 run fill 36 186 -38 38 186 -36 minecraft:deepslate
execute if score #zs room matches 7 run fill 36 187 -38 38 188 -36 minecraft:lava
execute if score #zs room matches 7 run fill 36 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 7 positioned 35 201 -57 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 7 201 -54 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 7 positioned 10 201 -53 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 32 201 -55 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 31 201 -33 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned 9 202 -50 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 18 202 -45 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 25 201 -33 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 20 201 -44 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 7 positioned 20 202 -54 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 7 positioned 33 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 37 201 -46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 29 201 -53 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 21 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 37 201 -34 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned 33 201 -41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 run setblock 24 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 10 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 11 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 21 203 -35 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 38 203 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 14 203 -59 minecraft:wall_torch[facing=south]
return 8
