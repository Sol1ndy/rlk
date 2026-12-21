# 구역 건설 (normal5_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 -40 38 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 20 209 -40 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 4 200 -34 7 200 -33 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 -56 29 200 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill 34 200 -32 37 200 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill 33 200 -44 34 200 -43 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 22 200 -51 24 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 18 200 -32 22 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 23 200 -51 25 200 -49 minecraft:gravel
execute if score #zs room matches 4 run fill 0 201 -25 0 202 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 202 -40 0 205 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 208 -33 0 208 -33 minecraft:andesite
execute if score #zs room matches 4 run fill 0 201 -23 0 202 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 205 -36 0 206 -34 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 203 -22 0 204 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill 10 208 -40 15 210 -40 minecraft:copper_ore
execute if score #zs room matches 4 run fill 13 206 -40 16 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 16 207 -40 16 209 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 11 204 -40 13 204 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 13 210 -21 17 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 209 -21 6 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 16 201 -21 18 203 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 206 -21 11 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -51 20 203 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 -46 20 208 -44 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 202 -45 20 203 -42 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -59 minecraft:andesite
execute if score #zs room matches 5 run fill 39 208 -55 39 209 -50 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -57 39 209 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 34 208 -60 37 210 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill 22 209 -60 27 210 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 34 207 -60 37 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 30 201 -60 32 204 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 32 210 -60 36 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 28 201 -60 29 203 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 210 -34 39 210 -31 minecraft:andesite
execute if score #zs room matches 5 run fill 39 205 -33 39 206 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 -31 39 209 -28 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 207 -37 39 207 -37 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 206 -39 39 206 -38 minecraft:cobblestone
execute if score #zs room matches 5 run fill 30 205 -21 33 207 -21 minecraft:copper_ore
execute if score #zs room matches 5 run fill 25 210 -21 25 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 38 204 -21 38 204 -21 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 34 207 -21 38 207 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 33 208 -21 36 208 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 28 210 -21 33 210 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -54 36 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -53 32 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -53 37 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -52 31 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -52 38 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -51 30 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -51 38 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -48 31 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -48 37 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -47 32 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -47 36 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -46 35 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -27 18 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 -26 19 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -26 35 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -25 16 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -25 20 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -25 34 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -24 21 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -23 34 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -22 33 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -53 35 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -53 35 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -52 32 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -52 32 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -52 36 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 -52 36 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -51 31 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -51 31 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -51 37 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -51 37 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -25 18 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 -25 18 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 -24 19 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 19 202 -24 19 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -54 27 205 -54 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 206 -54 27 206 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -55 27 205 -55 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -55 27 206 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -54 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 26 206 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -31 38 205 -28 minecraft:stone
execute if score #zs room matches 5 run fill 38 206 -31 38 206 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -28 24 205 -27 minecraft:stone
execute if score #zs room matches 5 run fill 23 206 -28 24 206 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -55 31 207 -54 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 -55 31 208 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -48 38 207 -44 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 -48 38 208 -44 minecraft:tuff
execute if score #zs room matches 5 positioned 20 201 -31 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 17 201 -39 run function rlk:room/prop/m_work
execute if score #zs room matches 5 positioned 24 201 -48 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 5 positioned 9 201 -28 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned 32 201 -37 run function rlk:room/prop/m_work
execute if score #zs room matches 5 positioned 27 201 -40 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned 36 201 -35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 1 201 -24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 31 201 -43 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 30 202 -22 run function rlk:room/prop/m_work
execute if score #zs room matches 5 positioned 20 201 -36 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 17 201 -35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 29 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 27 201 -58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 10 201 -26 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 33 201 -55 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 37 201 -30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 6 201 -37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 5 201 -23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 33 201 -36 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 7 201 -36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 1 203 -36 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 12 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 27 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 21 203 -43 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 13 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 1 203 -22 minecraft:wall_torch[facing=north]
return 6
