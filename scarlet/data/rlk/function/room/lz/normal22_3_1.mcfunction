# 구역 건설 (normal22_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -41 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 1 -41 208 18 minecraft:air
execute if score #zs room matches 1 run fill -59 209 1 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 19 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 20 -22 208 38 minecraft:air
execute if score #zs room matches 4 run fill -39 209 20 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -24 200 31 -23 200 33 minecraft:deepslate
execute if score #zs room matches 4 run fill -31 200 32 -30 200 34 minecraft:gravel
execute if score #zs room matches 4 run fill -31 200 34 -29 200 37 minecraft:gravel
execute if score #zs room matches 4 run fill -25 200 22 -23 200 24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -29 200 21 -27 200 22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 204 16 -60 205 17 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 9 -60 210 14 minecraft:tuff
execute if score #zs room matches 4 run fill -60 201 13 -60 201 15 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 201 7 -60 201 11 minecraft:deepslate
execute if score #zs room matches 4 run fill -43 206 0 -41 207 0 minecraft:iron_ore
execute if score #zs room matches 4 run fill -57 209 0 -56 209 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 210 0 -52 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 0 -59 204 0 minecraft:andesite
execute if score #zs room matches 4 run fill -57 209 0 -55 210 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -57 210 0 -52 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill -55 205 19 -52 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill -43 201 19 -41 203 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -56 208 19 -54 208 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -46 203 19 -45 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill -60 204 19 -57 205 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -21 208 4 -21 209 4 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 201 10 -21 202 13 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 204 1 -21 206 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 205 12 -21 207 13 minecraft:andesite
execute if score #zs room matches 4 run fill -25 210 0 -24 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill -38 203 0 -34 206 0 minecraft:tuff
execute if score #zs room matches 4 run fill -25 203 0 -21 204 0 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 203 0 -36 205 0 minecraft:tuff
execute if score #zs room matches 4 run fill -40 208 33 -40 208 33 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 208 22 -40 210 27 minecraft:tuff
execute if score #zs room matches 4 run fill -40 204 39 -40 206 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 207 27 -40 208 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 202 30 -40 203 35 minecraft:andesite
execute if score #zs room matches 4 run fill -21 203 22 -21 204 26 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 203 24 -21 206 24 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 34 -21 202 38 minecraft:andesite
execute if score #zs room matches 4 run fill -21 209 21 -21 209 23 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 203 30 -21 203 35 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 206 24 -21 209 29 minecraft:cobblestone
execute if score #zs room matches 4 run fill -32 205 39 -28 205 39 minecraft:deepslate
execute if score #zs room matches 4 run fill -36 208 39 -34 209 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -24 202 39 -23 203 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill -25 208 39 -23 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 19 minecraft:air
execute if score #zs room matches 4 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 20 -22 210 38 minecraft:air
execute if score #zs room matches 4 run fill -24 201 1 -24 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 3 -50 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 6 -25 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 8 -45 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 9 -48 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 15 -26 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 15 -22 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 16 -33 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 16 -26 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 16 -24 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 17 -43 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 17 -35 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 17 -26 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 17 -23 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 18 -36 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -26 201 18 -26 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 19 -37 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 19 -27 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -25 201 19 -25 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 20 -31 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 23 -36 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 25 -35 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 26 -33 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 27 -32 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 27 -29 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill -23 201 1 -22 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -23 202 1 -22 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill -24 201 6 -24 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -24 202 6 -24 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 16 -30 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -32 202 16 -30 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 17 -33 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 17 -33 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 17 -28 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -29 202 17 -28 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 18 -35 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -35 202 18 -35 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 18 -30 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -30 202 18 -30 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 18 -27 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -27 202 18 -27 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 19 -34 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 19 -34 202 19 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 19 -31 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -31 202 19 -31 202 19 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 20 -36 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -36 202 20 -36 202 22 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 20 -32 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -32 202 20 -32 202 26 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 23 -34 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 23 -34 202 25 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 24 -33 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -33 202 24 -33 202 25 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 18 -31 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -32 203 18 -31 203 18 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 19 -32 202 19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -33 203 19 -32 203 19 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 20 -33 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 203 20 -33 203 22 minecraft:tuff
execute if score #zs room matches 4 run fill -33 201 23 -33 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -33 203 23 -33 203 23 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 26 -38 206 27 minecraft:deepslate
execute if score #zs room matches 4 run fill -39 207 26 -38 207 27 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 28 -38 206 29 minecraft:stone
execute if score #zs room matches 4 run fill -39 207 28 -38 207 29 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 10 -36 207 11 minecraft:stone
execute if score #zs room matches 4 run fill -37 208 10 -36 208 11 minecraft:tuff
execute if score #zs room matches 4 run fill -58 186 0 -52 199 10 minecraft:deepslate
execute if score #zs room matches 4 run fill -48 186 0 -40 199 6 minecraft:deepslate
execute if score #zs room matches 4 run fill -58 186 12 -52 199 19 minecraft:deepslate
execute if score #zs room matches 4 run fill -30 186 29 -21 199 33 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 186 1 -53 186 9 minecraft:deepslate
execute if score #zs room matches 6 run fill -57 187 1 -53 188 9 minecraft:lava
execute if score #zs room matches 7 run fill -57 189 1 -53 201 9 minecraft:air
execute if score #zs room matches 8 run fill -47 186 1 -41 186 5 minecraft:deepslate
execute if score #zs room matches 8 run fill -47 187 1 -41 188 5 minecraft:lava
execute if score #zs room matches 8 run fill -47 189 1 -41 201 5 minecraft:air
execute if score #zs room matches 9 run fill -57 186 13 -53 186 18 minecraft:deepslate
execute if score #zs room matches 9 run fill -57 187 13 -53 188 18 minecraft:lava
execute if score #zs room matches 9 run fill -57 189 13 -53 201 18 minecraft:air
execute if score #zs room matches 9 run fill -29 186 30 -22 186 32 minecraft:deepslate
execute if score #zs room matches 9 run fill -29 187 30 -22 188 32 minecraft:lava
execute if score #zs room matches 9 run fill -29 189 30 -22 201 32 minecraft:air
execute if score #zs room matches 9 positioned -31 202 27 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -43 202 18 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -49 202 10 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -26 201 26 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -28 202 19 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -59 201 12 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -59 201 18 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -45 202 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -47 201 12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -38 201 19 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -37 201 25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -25 201 28 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -33 201 4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -34 201 38 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -26 202 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -41 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -39 201 36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 run setblock -22 205 1 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -47 204 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -25 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -22 203 35 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -52 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -46 204 18 minecraft:wall_torch[facing=north]
return 10
