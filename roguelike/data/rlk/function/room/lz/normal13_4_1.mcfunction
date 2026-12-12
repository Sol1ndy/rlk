# 구역 건설 (normal13_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -21 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -21 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -21 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -29 -39 200 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -57 200 -38 -56 200 -37 minecraft:gravel
execute if score #zs room matches 4 run fill -44 200 -37 -41 200 -35 minecraft:cobblestone
execute if score #zs room matches 4 run fill -14 200 -33 -11 200 -31 minecraft:gravel
execute if score #zs room matches 4 run fill -59 200 -26 -57 200 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill -51 200 -35 -48 200 -34 minecraft:deepslate
execute if score #zs room matches 4 run fill -50 200 -39 -46 200 -38 minecraft:gravel
execute if score #zs room matches 4 run fill -14 200 -31 -13 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill -60 201 -25 -60 202 -23 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 209 -35 -60 210 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 209 -27 -60 210 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill -46 210 -40 -41 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -52 203 -40 -48 205 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -47 205 -40 -44 206 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -55 207 -40 -51 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -54 210 -40 -54 210 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -46 207 -40 -46 207 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -52 207 -21 -49 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 206 -21 -53 207 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -55 210 -21 -52 210 -21 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -48 206 -21 -43 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -50 202 -21 -50 204 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -26 203 -40 -25 204 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -39 210 -40 -34 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -29 201 -40 -24 202 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -38 210 -40 -34 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -25 203 -40 -25 205 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 210 -40 -39 210 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -34 205 -21 -32 205 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -30 201 -21 -29 204 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -25 202 -21 -24 202 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -25 203 -21 -21 203 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -36 206 -21 -32 208 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -37 205 -21 -33 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -1 208 -40 -1 210 -39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 206 -39 -1 209 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 205 -23 -1 208 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -1 210 -28 -1 210 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill -18 209 -40 -15 209 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -6 203 -40 -6 206 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -18 203 -40 -16 203 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -18 210 -21 -18 210 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -8 210 -21 -3 210 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill -13 201 -21 -9 201 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -19 202 -21 -15 204 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -4 205 -21 -2 207 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 210 -21 -14 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -21 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -39 -21 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -52 201 -39 -52 201 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -39 -25 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -39 -18 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -38 -53 201 -38 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 -38 -27 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -37 -54 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 -37 -26 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -36 -55 201 -33 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -35 -56 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 -35 -19 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -35 -17 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 -34 -25 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -34 -21 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -33 -54 201 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -32 -53 201 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 -32 -50 201 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -30 -24 201 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -29 -48 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 -29 -23 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -28 -47 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -22 201 -28 -22 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -46 201 -27 -46 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -26 -49 201 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 -26 -45 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 -26 -22 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -20 201 -26 -17 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -24 -24 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 -23 -50 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 -22 -52 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -39 -19 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 -39 -19 202 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -37 -53 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -53 202 -37 -53 202 -33 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 -37 -25 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -25 202 -37 -25 202 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -36 -54 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 202 -36 -54 202 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -35 -21 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 -35 -21 202 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -34 -22 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 -34 -22 202 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 -33 -24 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 -33 -24 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -22 201 -33 -22 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -22 202 -33 -22 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -30 -23 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 202 -30 -23 202 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -26 -48 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 -26 -48 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -25 -47 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 202 -25 -47 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -23 -49 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -49 202 -23 -49 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -22 -50 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -51 202 -22 -50 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -33 -23 202 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 203 -33 -23 203 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -36 -37 205 -34 minecraft:deepslate
execute if score #zs room matches 5 run fill -37 206 -36 -37 206 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -35 -38 205 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill -38 206 -35 -38 206 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -35 -36 205 -35 minecraft:stone
execute if score #zs room matches 5 run fill -36 206 -35 -36 206 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -29 -37 206 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill -37 207 -29 -37 207 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -28 -38 206 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill -38 207 -28 -38 207 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -22 -25 206 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -26 207 -22 -25 207 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -29 -36 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill -36 207 -29 -36 207 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -22 -24 206 -22 minecraft:stone
execute if score #zs room matches 5 run fill -24 207 -22 -24 207 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -31 -44 207 -31 minecraft:deepslate
execute if score #zs room matches 5 run fill -45 208 -31 -44 208 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -30 -44 207 -30 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -30 -44 208 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -29 -45 207 -29 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -29 -45 208 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -60 186 -30 -51 199 -25 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 186 -26 -54 199 -21 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 186 -29 -52 186 -26 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 187 -29 -52 188 -26 minecraft:lava
execute if score #zs room matches 6 run fill -59 189 -29 -52 201 -26 minecraft:air
execute if score #zs room matches 6 run fill -59 186 -25 -55 186 -22 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 187 -25 -55 188 -22 minecraft:lava
execute if score #zs room matches 6 run fill -59 189 -25 -55 201 -22 minecraft:air
execute if score #zs room matches 6 positioned -52 202 -34 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 6 positioned -46 201 -37 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 6 positioned -43 201 -34 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned -12 201 -34 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -43 201 -39 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -22 203 -37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -43 201 -23 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 6 positioned -16 201 -31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -24 201 -27 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -20 201 -31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -55 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -49 202 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -4 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -13 201 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -56 201 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -18 202 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -51 201 -38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -52 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned -51 201 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 run setblock -37 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -7 205 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -2 203 -26 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -48 205 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -44 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -16 203 -39 minecraft:wall_torch[facing=south]
return 7
