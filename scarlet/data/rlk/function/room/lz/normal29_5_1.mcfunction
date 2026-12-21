# 구역 건설 (normal29_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -3 200 -26 -2 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 12 200 -59 16 200 -57 minecraft:gravel
execute if score #zs room matches 4 run fill -5 200 -35 -3 200 -34 minecraft:gravel
execute if score #zs room matches 4 run fill 14 200 -53 16 200 -50 minecraft:cobblestone
execute if score #zs room matches 4 run fill -17 200 -58 -13 200 -56 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 200 -49 -13 200 -46 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 -48 12 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -15 200 -44 -12 200 -42 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 -54 -20 205 -50 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 -46 -20 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -51 -20 210 -49 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 206 -47 -20 209 -43 minecraft:andesite
execute if score #zs room matches 4 run fill -20 205 -54 -20 205 -52 minecraft:coal_ore
execute if score #zs room matches 4 run fill -5 203 -60 -1 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -16 205 -60 -16 207 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -17 208 -60 -17 209 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -18 201 -60 -13 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 207 -60 -2 209 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -20 209 -27 -20 209 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 202 -32 -20 203 -30 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 203 -22 -20 203 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 204 -26 -20 207 -24 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 208 -26 -1 210 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 206 -40 -1 206 -38 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 204 -32 -1 207 -29 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 201 -25 -1 203 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -1 203 -32 -1 203 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -19 204 -21 -17 207 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -3 209 -21 -3 210 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -13 208 -21 -8 209 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 19 204 -43 19 205 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 -45 19 205 -45 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 204 -54 19 204 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 -57 19 206 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 3 210 -60 7 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 207 -60 8 208 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 14 201 -60 15 203 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 19 208 -60 19 210 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 203 -41 7 206 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 204 -41 2 205 -41 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 3 209 -41 4 210 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 3 201 -59 9 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -57 6 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 -57 9 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -55 2 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -55 8 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -54 8 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 -53 -2 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -53 1 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -52 -5 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -52 -1 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -52 8 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -51 7 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -49 1 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -48 2 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -47 6 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -46 0 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -45 -6 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -45 -1 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -44 -6 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 -44 -2 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -26 -12 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -25 -17 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -25 -11 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -24 -18 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 -24 -10 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -54 7 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 -54 7 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -53 2 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 -53 2 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 -53 8 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 -53 8 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 -51 -2 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -4 202 -51 -2 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -51 6 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 -51 6 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -50 -1 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -1 202 -50 -1 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -49 0 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 0 202 -49 0 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -24 -12 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 -24 -12 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -43 2 205 -43 minecraft:deepslate
execute if score #zs room matches 5 run fill 2 206 -43 2 206 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -42 5 205 -42 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 206 -42 5 206 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -43 5 205 -43 minecraft:stone
execute if score #zs room matches 5 run fill 3 206 -43 5 206 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -42 2 205 -42 minecraft:stone
execute if score #zs room matches 5 run fill 2 206 -42 2 206 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -59 -3 206 -58 minecraft:stone
execute if score #zs room matches 5 run fill -6 207 -59 -3 207 -58 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -56 8 207 -56 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 208 -56 8 208 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -24 -19 207 -24 minecraft:deepslate
execute if score #zs room matches 5 run fill -19 208 -24 -19 208 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 -57 8 207 -57 minecraft:stone
execute if score #zs room matches 5 run fill 7 208 -57 8 208 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -26 -19 207 -25 minecraft:stone
execute if score #zs room matches 5 run fill -19 208 -26 -19 208 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 11 186 -60 19 199 -53 minecraft:deepslate
execute if score #zs room matches 6 run fill 9 186 -50 17 199 -43 minecraft:deepslate
execute if score #zs room matches 7 run fill -9 186 -32 -1 199 -26 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 186 -59 18 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 -59 18 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 -59 18 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 10 186 -49 16 186 -44 minecraft:deepslate
execute if score #zs room matches 8 run fill 10 187 -49 16 188 -44 minecraft:lava
execute if score #zs room matches 8 run fill 10 189 -49 16 201 -44 minecraft:air
execute if score #zs room matches 9 run fill -8 186 -31 -2 186 -27 minecraft:deepslate
execute if score #zs room matches 9 run fill -8 187 -31 -2 188 -27 minecraft:lava
execute if score #zs room matches 9 run fill -8 189 -31 -2 201 -27 minecraft:air
execute if score #zs room matches 9 positioned -11 201 -36 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -13 203 -23 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -8 201 -36 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -12 201 -31 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 9 positioned -9 201 -42 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -19 201 -41 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -12 201 -39 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -17 201 -28 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned -13 202 -26 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 4 202 -55 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -8 201 -26 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -19 201 -39 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 18 201 -46 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -4 201 -56 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 0 202 -44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -16 203 -22 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -15 203 -23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 16 201 -55 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -1 203 -46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 run setblock -19 203 -53 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -19 203 -43 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -19 203 -29 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 18 203 -48 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -19 203 -34 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 3 204 -59 minecraft:wall_torch[facing=south]
return 10
