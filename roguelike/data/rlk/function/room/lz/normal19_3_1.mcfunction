# 구역 건설 (normal19_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -54 200 -11 -52 200 -9 minecraft:cobblestone
execute if score #zs room matches 5 run fill -57 200 -35 -55 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -53 200 -6 -51 200 -3 minecraft:gravel
execute if score #zs room matches 5 run fill -32 200 -59 -29 200 -57 minecraft:deepslate
execute if score #zs room matches 5 run fill -58 200 -6 -56 200 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill -50 200 -21 -47 200 -20 minecraft:gravel
execute if score #zs room matches 5 run fill -32 200 -31 -28 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -37 200 -46 -33 200 -44 minecraft:gravel
execute if score #zs room matches 5 run fill -60 208 -27 -60 208 -25 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 206 -22 -60 209 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 207 -33 -60 207 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -60 207 -28 -60 208 -26 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 210 -39 -60 210 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -40 -56 203 -40 minecraft:coal_ore
execute if score #zs room matches 5 run fill -57 201 -40 -52 203 -40 minecraft:iron_ore
execute if score #zs room matches 5 run fill -59 206 -40 -59 208 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 203 -18 -60 205 -14 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 202 -8 -60 202 -6 minecraft:tuff
execute if score #zs room matches 5 run fill -60 207 -15 -60 210 -12 minecraft:coal_ore
execute if score #zs room matches 5 run fill -60 207 -13 -60 208 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 202 -7 -60 204 -5 minecraft:andesite
execute if score #zs room matches 5 run fill -60 203 -13 -60 206 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -41 208 -4 -41 209 -3 minecraft:coal_ore
execute if score #zs room matches 5 run fill -41 206 -18 -41 207 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill -41 202 -18 -41 202 -16 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 205 -4 -41 206 -4 minecraft:cobblestone
execute if score #zs room matches 5 run fill -41 206 -11 -41 209 -7 minecraft:copper_ore
execute if score #zs room matches 5 run fill -41 203 -13 -41 206 -10 minecraft:cobblestone
execute if score #zs room matches 5 run fill -57 204 -1 -55 205 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -59 202 -1 -54 202 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -59 209 -1 -56 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill -59 206 -1 -56 208 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -57 minecraft:deepslate
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 201 -47 -40 201 -45 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 201 -59 -40 201 -54 minecraft:andesite
execute if score #zs room matches 5 run fill -21 208 -55 -21 208 -55 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 204 -47 -21 206 -45 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 208 -48 -21 210 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 202 -54 -21 203 -49 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 203 -56 -21 203 -52 minecraft:andesite
execute if score #zs room matches 5 run fill -23 201 -60 -22 201 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -28 209 -60 -28 210 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill -31 203 -60 -26 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -21 202 -28 -21 203 -24 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -21 203 -32 -21 205 -27 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 207 -30 -21 210 -29 minecraft:andesite
execute if score #zs room matches 5 run fill -21 210 -23 -21 210 -22 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 205 -26 -21 205 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 202 -38 -21 204 -38 minecraft:cobblestone
execute if score #zs room matches 5 run fill -37 201 -21 -32 204 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -28 206 -21 -28 209 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 201 -21 -27 202 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -38 202 -21 -38 202 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -26 207 -21 -21 207 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -20 -42 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -39 201 -59 -36 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -57 -36 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -54 -38 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -43 -28 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -42 -31 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -42 -27 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -41 -33 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -41 -26 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -39 -34 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -39 -26 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -38 -33 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -38 -27 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -36 -31 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -36 -28 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -35 -44 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -35 -29 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -34 -45 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -34 -42 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -33 -41 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -32 -41 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -27 -44 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -27 -39 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -27 -24 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -26 -40 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -25 -41 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -20 -42 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -19 -45 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -18 -47 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -17 -48 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -42 -30 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -30 202 -42 -30 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -41 -31 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 -41 -31 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -41 -28 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -29 202 -41 -28 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -39 -33 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -33 202 -39 -33 202 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -39 -27 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -27 202 -39 -27 202 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -37 -28 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -28 202 -37 -28 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -33 -43 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 -33 -43 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -28 -25 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -28 -25 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -27 -43 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 -27 -43 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -27 -41 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -41 202 -27 -41 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -28 -26 201 -28 minecraft:deepslate
execute if score #zs room matches 5 run fill -26 202 -28 -26 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -28 -24 201 -28 minecraft:stone
execute if score #zs room matches 5 run fill -24 202 -28 -24 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -33 -22 202 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill -27 203 -33 -22 203 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -32 -22 202 -29 minecraft:stone
execute if score #zs room matches 5 run fill -27 203 -32 -22 203 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -2 -46 205 -2 minecraft:deepslate
execute if score #zs room matches 5 run fill -48 206 -2 -46 206 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -28 -58 206 -23 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -28 -58 207 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -57 -38 207 -57 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 208 -57 -38 208 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -56 -38 207 -55 minecraft:stone
execute if score #zs room matches 5 run fill -39 208 -56 -38 208 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -37 -29 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -30 208 -37 -29 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -40 186 -51 -30 199 -46 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 186 -21 -50 199 -11 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 186 -50 -31 186 -47 minecraft:deepslate
execute if score #zs room matches 7 run fill -39 187 -50 -31 188 -47 minecraft:lava
execute if score #zs room matches 8 run fill -39 189 -50 -31 201 -47 minecraft:air
execute if score #zs room matches 8 run fill -53 186 -20 -51 186 -12 minecraft:deepslate
execute if score #zs room matches 8 run fill -53 187 -20 -51 188 -12 minecraft:lava
execute if score #zs room matches 8 run fill -53 189 -20 -51 201 -12 minecraft:air
execute if score #zs room matches 8 positioned -47 201 -20 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -52 201 -8 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -35 201 -43 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -35 201 -46 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 8 positioned -26 201 -53 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 8 positioned -24 201 -43 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -55 201 -6 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -34 201 -56 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -46 201 -24 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -59 201 -5 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -47 201 -6 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned -44 202 -12 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned -33 201 -31 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -37 201 -41 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -39 201 -50 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -48 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -50 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -32 201 -23 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -39 201 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -25 204 -31 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -28 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -55 201 -29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -38 201 -52 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -58 201 -14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -35 201 -40 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 run setblock -42 204 -9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -25 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -43 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -59 203 -10 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -32 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -22 203 -39 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -59 203 -30 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -42 203 -6 minecraft:wall_torch[facing=west]
return 9
