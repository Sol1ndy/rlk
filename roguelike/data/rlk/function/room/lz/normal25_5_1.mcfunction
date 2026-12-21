# 구역 건설 (normal25_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -42 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -40 -42 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -59 200 -46 -58 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -54 200 -52 -53 200 -49 minecraft:cobblestone
execute if score #zs room matches 4 run fill -49 200 -16 -45 200 -15 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 202 -51 -60 202 -51 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 206 -47 -60 209 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 204 -59 -60 205 -57 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 203 -44 -60 205 -41 minecraft:iron_ore
execute if score #zs room matches 4 run fill -41 202 -48 -41 203 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 206 -55 -41 207 -53 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -46 204 -60 -42 205 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -48 204 -60 -46 206 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill -46 205 -60 -41 207 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill -48 204 -60 -45 207 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -45 203 -60 -43 206 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 205 -35 -60 207 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -60 201 -28 -60 203 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -60 201 -37 -60 204 -35 minecraft:copper_ore
execute if score #zs room matches 4 run fill -60 206 -22 -60 208 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -41 209 -29 -41 210 -28 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 210 -23 -41 210 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -18 -60 201 -14 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 -16 -60 201 -14 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 202 -18 -60 202 -13 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -60 201 -2 -60 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 -5 -60 206 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 202 -9 -41 204 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 206 -3 -41 209 -2 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 201 -19 -41 201 -15 minecraft:iron_ore
execute if score #zs room matches 4 run fill -41 203 -11 -41 206 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 204 -13 -41 207 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 -1 -48 202 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 201 -1 -60 202 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -42 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -51 201 -53 -49 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -51 -51 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -51 -49 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -47 -45 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -46 -50 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -46 -45 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -45 -44 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -43 -46 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -42 -49 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -40 -50 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -27 -55 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -25 -56 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -25 -46 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -24 -58 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -24 -45 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -22 -59 201 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -20 -53 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -19 -58 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -19 -46 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -18 -47 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -17 -57 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -17 -49 201 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -16 -50 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -14 -57 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -12 -55 201 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -11 -54 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -11 -47 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -10 -50 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -9 -51 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -9 -47 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -6 -55 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -6 -50 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -4 -48 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -4 -44 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -3 -45 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -51 -50 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -51 -50 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -47 -49 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -49 202 -47 -49 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -46 -48 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 -46 -48 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -45 -50 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -45 -50 202 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -45 -46 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -46 202 -45 -46 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -25 -55 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 -25 -55 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -24 -56 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 202 -24 -56 202 -18 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -24 -46 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 -24 -46 202 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -23 -52 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 -23 -52 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -23 -46 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -46 202 -23 -46 202 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -22 -58 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 202 -22 -58 202 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -20 -51 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -52 202 -20 -51 202 -18 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -20 -47 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 202 -20 -47 202 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -19 -53 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 -19 -53 202 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -19 -48 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -19 -48 202 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -12 -57 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -12 -57 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -11 -56 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -56 202 -11 -56 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -9 -48 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -49 202 -9 -48 202 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -7 -50 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -7 -50 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -4 -47 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 202 -4 -47 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -23 -47 202 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -51 203 -23 -47 203 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -20 -48 202 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 203 -20 -48 203 -20 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -18 -53 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 203 -18 -53 203 -18 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -17 -51 203 -17 minecraft:deepslate
execute if score #zs room matches 5 run fill -56 204 -17 -51 204 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -16 -51 203 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -51 204 -16 -51 204 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -16 -52 203 -13 minecraft:stone
execute if score #zs room matches 5 run fill -56 204 -16 -52 204 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -29 -57 207 -29 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 208 -29 -57 208 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -26 -57 207 -26 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 208 -26 -57 208 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -9 -57 207 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 208 -9 -57 208 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -8 -58 207 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill -59 208 -8 -58 208 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -45 -47 207 -44 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 -45 -47 208 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -29 -58 207 -26 minecraft:stone
execute if score #zs room matches 5 run fill -59 208 -29 -58 208 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -28 -57 207 -27 minecraft:stone
execute if score #zs room matches 5 run fill -57 208 -28 -57 208 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -9 -58 207 -9 minecraft:stone
execute if score #zs room matches 5 run fill -59 208 -9 -58 208 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -8 -57 207 -4 minecraft:stone
execute if score #zs room matches 5 run fill -57 208 -8 -57 208 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -6 -58 207 -4 minecraft:stone
execute if score #zs room matches 5 run fill -59 208 -6 -58 208 -4 minecraft:tuff
execute if score #zs room matches 5 run fill -57 186 -60 -53 199 -50 minecraft:deepslate
execute if score #zs room matches 6 run fill -57 186 -48 -53 199 -40 minecraft:deepslate
execute if score #zs room matches 7 run fill -47 186 -41 -41 199 -35 minecraft:deepslate
execute if score #zs room matches 7 run fill -56 186 -59 -54 186 -51 minecraft:deepslate
execute if score #zs room matches 7 run fill -56 187 -59 -54 188 -51 minecraft:lava
execute if score #zs room matches 7 run fill -56 189 -59 -54 201 -51 minecraft:air
execute if score #zs room matches 8 run fill -56 186 -47 -54 186 -41 minecraft:deepslate
execute if score #zs room matches 8 run fill -56 187 -47 -54 188 -41 minecraft:lava
execute if score #zs room matches 8 run fill -56 189 -47 -54 201 -41 minecraft:air
execute if score #zs room matches 8 run fill -46 186 -40 -42 186 -36 minecraft:deepslate
execute if score #zs room matches 8 run fill -46 187 -40 -42 188 -36 minecraft:lava
execute if score #zs room matches 8 run fill -46 189 -40 -42 201 -36 minecraft:air
execute if score #zs room matches 8 positioned -45 202 -4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -57 201 -48 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -53 201 -36 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned -48 204 -23 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -50 202 -10 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned -47 201 -56 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned -48 201 -36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -57 202 -13 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -52 201 -9 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -54 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -58 201 -35 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -59 201 -58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -50 201 -58 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -50 201 -57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -58 203 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -54 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -42 201 -49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock -42 203 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -42 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -59 203 -46 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -59 203 -30 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -42 203 -16 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -59 203 -59 minecraft:wall_torch[facing=east]
return 9
