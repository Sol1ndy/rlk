# 구역 건설 (normal22_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -22 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -22 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -40 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -40 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -29 200 -55 -25 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -29 200 -46 -27 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -38 200 -56 -37 200 -53 minecraft:cobblestone
execute if score #zs room matches 4 run fill -32 200 -58 -28 200 -57 minecraft:deepslate
execute if score #zs room matches 4 run fill -38 200 -38 -35 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -38 200 -57 -36 200 -56 minecraft:gravel
execute if score #zs room matches 4 run fill -14 200 -36 -10 200 -33 minecraft:deepslate
execute if score #zs room matches 4 run fill -28 200 -33 -26 200 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 204 -49 -40 206 -46 minecraft:coal_ore
execute if score #zs room matches 4 run fill -40 201 -50 -40 202 -48 minecraft:copper_ore
execute if score #zs room matches 4 run fill -40 204 -57 -40 206 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -40 205 -49 -40 208 -48 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 201 -50 -21 201 -45 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 209 -49 -21 210 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -21 210 -55 -21 210 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 201 -58 -21 204 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -21 206 -53 -21 206 -52 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 210 -55 -21 210 -53 minecraft:coal_ore
execute if score #zs room matches 4 run fill -26 206 -60 -26 206 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -39 203 -60 -34 206 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -29 208 -60 -28 209 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 210 -33 -40 210 -31 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 202 -24 -40 204 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill -40 206 -33 -40 207 -33 minecraft:andesite
execute if score #zs room matches 4 run fill -40 201 -38 -40 203 -36 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 204 -37 -40 206 -35 minecraft:coal_ore
execute if score #zs room matches 4 run fill -33 209 -21 -28 210 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill -23 205 -21 -21 208 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -34 206 -21 -30 206 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -25 201 -21 -21 203 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -28 207 -21 -25 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 204 -25 -1 206 -23 minecraft:andesite
execute if score #zs room matches 4 run fill -1 206 -40 -1 207 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -1 205 -36 -1 208 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -1 207 -39 -1 210 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -11 208 -40 -6 210 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -19 209 -40 -17 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -9 210 -40 -5 210 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -8 206 -40 -5 206 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -3 207 -40 -3 207 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -5 207 -21 -5 208 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -9 205 -21 -8 208 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -8 205 -21 -3 206 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -6 205 -21 -4 206 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 -59 -22 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -37 201 -52 -31 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -51 -37 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -51 -31 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -50 -38 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -50 -30 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -48 -36 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -48 -32 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -47 -33 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -46 -34 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -29 -35 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -29 -24 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -29 -16 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -28 -36 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -28 -16 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -27 -37 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -27 -25 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -27 -15 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -26 -17 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -25 -27 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -24 -27 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -24 -23 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -23 -29 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -23 -22 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -23 -18 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -22 -28 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -22 -19 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -51 -32 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -36 202 -51 -32 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -48 -33 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -48 -33 202 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -28 -18 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -28 -18 202 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -27 -23 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 202 -27 -23 202 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -27 -17 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -27 -17 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -25 -35 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -25 -35 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -24 -29 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 -24 -29 202 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -23 -30 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 -23 -30 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -23 -19 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -21 202 -23 -19 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -22 -36 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -36 202 -22 -36 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -50 -39 205 -49 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 206 -50 -39 206 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -30 -37 205 -30 minecraft:deepslate
execute if score #zs room matches 5 run fill -37 206 -30 -37 206 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -48 -39 205 -45 minecraft:stone
execute if score #zs room matches 5 run fill -39 206 -48 -39 206 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -31 -36 205 -31 minecraft:stone
execute if score #zs room matches 5 run fill -37 206 -31 -36 206 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -30 -36 205 -30 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 -30 -36 206 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -37 -8 206 -36 minecraft:deepslate
execute if score #zs room matches 5 run fill -9 207 -37 -8 207 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -46 -33 207 -44 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 208 -46 -33 208 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -45 -32 207 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill -32 208 -45 -32 208 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -45 -34 207 -45 minecraft:stone
execute if score #zs room matches 5 run fill -34 208 -45 -34 208 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -28 186 -60 -23 199 -55 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 186 -53 -23 199 -46 minecraft:deepslate
execute if score #zs room matches 6 run fill -28 186 -44 -23 199 -40 minecraft:deepslate
execute if score #zs room matches 7 run fill -40 186 -41 -32 199 -35 minecraft:deepslate
execute if score #zs room matches 7 run fill -21 186 -40 -13 199 -31 minecraft:deepslate
execute if score #zs room matches 8 run fill -27 186 -59 -24 186 -56 minecraft:deepslate
execute if score #zs room matches 8 run fill -27 187 -59 -24 188 -56 minecraft:lava
execute if score #zs room matches 9 run fill -27 189 -59 -24 201 -56 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -52 -24 186 -47 minecraft:deepslate
execute if score #zs room matches 9 run fill -27 187 -52 -24 188 -47 minecraft:lava
execute if score #zs room matches 9 run fill -27 189 -52 -24 201 -47 minecraft:air
execute if score #zs room matches 9 run fill -27 186 -43 -24 186 -41 minecraft:deepslate
execute if score #zs room matches 9 run fill -27 187 -43 -24 188 -41 minecraft:lava
execute if score #zs room matches 9 run fill -27 189 -43 -24 201 -41 minecraft:air
execute if score #zs room matches 9 run fill -39 186 -40 -33 186 -36 minecraft:deepslate
execute if score #zs room matches 9 run fill -39 187 -40 -33 188 -36 minecraft:lava
execute if score #zs room matches 9 run fill -39 189 -40 -33 201 -36 minecraft:air
execute if score #zs room matches 10 run fill -20 186 -39 -14 186 -32 minecraft:deepslate
execute if score #zs room matches 10 run fill -20 187 -39 -14 188 -32 minecraft:lava
execute if score #zs room matches 10 run fill -20 189 -39 -14 201 -32 minecraft:air
execute if score #zs room matches 10 positioned -33 201 -59 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned -28 201 -38 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned -13 201 -29 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -32 201 -40 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 10 positioned -32 202 -52 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -22 201 -32 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 10 positioned -34 201 -54 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -21 201 -40 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -8 201 -28 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned -24 201 -30 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -21 203 -27 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 10 positioned -22 201 -32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -37 202 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -7 201 -28 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -4 201 -24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -20 201 -35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -20 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned -35 202 -29 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned -26 201 -37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock -22 203 -44 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -39 203 -28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock -2 203 -24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -2 203 -37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -2 203 -36 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -6 203 -22 minecraft:wall_torch[facing=north]
return 11
