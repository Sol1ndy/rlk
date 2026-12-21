# 구역 건설 (levelup2_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -31 200 -34 -27 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -31 200 -59 -28 200 -58 minecraft:cobblestone
execute if score #zs room matches 5 run fill -19 200 -45 -16 200 -42 minecraft:cobblestone
execute if score #zs room matches 5 run fill -26 200 -39 -24 200 -36 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 200 -7 -34 200 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 200 -4 -31 200 -3 minecraft:deepslate
execute if score #zs room matches 5 run fill -40 202 -58 -40 202 -55 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 209 -46 -40 210 -42 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 202 -53 -40 205 -49 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 210 -56 -40 210 -54 minecraft:iron_ore
execute if score #zs room matches 5 run fill -25 201 -60 -23 201 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -26 202 -60 -22 203 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill -35 204 -60 -33 207 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -34 209 -60 -33 210 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill -26 201 -60 -23 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -40 208 -23 -40 210 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -25 -40 204 -22 minecraft:andesite
execute if score #zs room matches 5 run fill -40 205 -28 -40 205 -26 minecraft:andesite
execute if score #zs room matches 5 run fill -40 201 -34 -40 204 -33 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 202 -39 -40 205 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -40 203 -24 -40 206 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 201 -31 -21 201 -27 minecraft:andesite
execute if score #zs room matches 5 run fill -21 202 -31 -21 203 -28 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 204 -22 -21 205 -22 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 207 -40 -21 209 -37 minecraft:andesite
execute if score #zs room matches 5 run fill -21 209 -34 -21 209 -31 minecraft:coal_ore
execute if score #zs room matches 5 run fill -21 205 -28 -21 208 -25 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 205 -10 -40 207 -7 minecraft:andesite
execute if score #zs room matches 5 run fill -40 208 -18 -40 209 -16 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 201 -20 -21 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -21 202 -16 -21 204 -15 minecraft:copper_ore
execute if score #zs room matches 5 run fill -21 205 -6 -21 205 -2 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 209 -9 -21 210 -6 minecraft:copper_ore
execute if score #zs room matches 5 run fill -31 210 -1 -26 210 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -26 207 -1 -22 210 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 209 -49 -1 210 -46 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 201 -60 -1 202 -59 minecraft:tuff
execute if score #zs room matches 5 run fill -1 207 -54 -1 209 -54 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 201 -55 -1 201 -52 minecraft:cobblestone
execute if score #zs room matches 5 run fill -13 205 -60 -12 206 -60 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -12 210 -60 -8 210 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill -13 205 -60 -9 206 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -19 205 -41 -17 206 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -18 204 -41 -17 206 -41 minecraft:coal_ore
execute if score #zs room matches 5 run fill -10 208 -41 -5 210 -41 minecraft:deepslate
execute if score #zs room matches 5 run fill -14 209 -41 -11 210 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -22 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -18 201 -59 -18 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -59 -12 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -57 -13 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -54 -35 201 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -52 -35 201 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -52 -10 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -51 -11 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -51 -8 201 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -50 -9 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -46 -12 201 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -45 -33 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -45 -10 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -44 -33 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -44 -10 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -43 -34 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -42 -39 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -42 -35 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 -41 -36 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -30 -33 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -29 -31 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -28 -34 201 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -28 -30 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 -27 -31 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -26 -29 201 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 -23 -35 201 -23 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 -23 -31 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 -22 -36 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -22 -32 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -21 -33 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -20 -33 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -8 -37 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -59 -13 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 -59 -13 202 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -52 -36 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -39 202 -52 -36 202 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -50 -10 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 -50 -10 202 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -46 -11 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 -46 -11 202 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -45 -35 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -35 202 -45 -35 202 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -44 -34 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -34 202 -44 -34 202 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 -42 -36 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -38 202 -42 -36 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -28 -33 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -33 202 -28 -33 202 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -27 -32 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -32 202 -27 -32 202 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 -26 -31 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -31 202 -26 -31 202 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -23 -33 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -34 202 -23 -33 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -22 -35 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -35 202 -22 -35 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -21 -38 205 -19 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 206 -21 -38 206 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -6 -25 205 -6 minecraft:deepslate
execute if score #zs room matches 6 run fill -27 206 -6 -25 206 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -5 -26 205 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill -26 206 -5 -26 206 -5 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -57 -7 205 -56 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -57 -7 206 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 -56 -9 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -9 206 -56 -9 206 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -55 -8 205 -55 minecraft:stone
execute if score #zs room matches 6 run fill -8 206 -55 -8 206 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -7 -26 205 -7 minecraft:stone
execute if score #zs room matches 6 run fill -26 206 -7 -26 206 -7 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -24 -31 207 -24 minecraft:deepslate
execute if score #zs room matches 6 run fill -33 208 -24 -31 208 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -23 -32 207 -23 minecraft:deepslate
execute if score #zs room matches 6 run fill -32 208 -23 -32 208 -23 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -25 -32 207 -25 minecraft:stone
execute if score #zs room matches 6 run fill -32 208 -25 -32 208 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -16 -35 207 -14 minecraft:stone
execute if score #zs room matches 6 run fill -35 208 -16 -35 208 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 -15 -36 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 -15 -36 208 -15 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -15 -34 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill -34 208 -15 -34 208 -15 minecraft:tuff
execute if score #zs room matches 6 run fill -21 186 -55 -13 199 -48 minecraft:deepslate
execute if score #zs room matches 7 run fill -35 186 -10 -31 199 -1 minecraft:deepslate
execute if score #zs room matches 8 run fill -20 186 -54 -14 186 -49 minecraft:deepslate
execute if score #zs room matches 8 run fill -20 187 -54 -14 188 -49 minecraft:lava
execute if score #zs room matches 8 run fill -20 189 -54 -14 201 -49 minecraft:air
execute if score #zs room matches 8 run fill -34 186 -9 -32 186 -2 minecraft:deepslate
execute if score #zs room matches 8 run fill -34 187 -9 -32 188 -2 minecraft:lava
execute if score #zs room matches 8 run fill -34 189 -9 -32 201 -2 minecraft:air
execute if score #zs room matches 8 positioned -25 201 -17 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned -22 201 -56 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned -30 201 -45 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -36 201 -28 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned -3 201 -44 run function rlk:room/prop/m_work
execute if score #zs room matches 8 positioned -39 202 -6 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -37 202 -54 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -19 201 -42 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -26 201 -59 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned -32 201 -14 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned -13 201 -54 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -23 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -25 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -4 201 -55 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -34 201 -53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -22 201 -54 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -36 203 -49 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -5 201 -59 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -13 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -23 201 -2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -32 201 -41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 run setblock -13 205 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -24 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -39 204 -37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -19 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -15 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -39 205 -44 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -2 203 -55 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -39 203 -25 minecraft:wall_torch[facing=east]
return 9
