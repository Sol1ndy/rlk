# 구역 건설 (levelup8_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 3 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -32 200 1 -28 200 4 minecraft:deepslate
execute if score #zs room matches 3 run fill -28 200 14 -25 200 17 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -32 200 1 -28 200 3 minecraft:gravel
execute if score #zs room matches 3 run fill -51 200 14 -49 200 17 minecraft:deepslate
execute if score #zs room matches 3 run fill -51 200 5 -47 200 6 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 206 16 -60 208 18 minecraft:iron_ore
execute if score #zs room matches 3 run fill -60 203 11 -60 205 12 minecraft:coal_ore
execute if score #zs room matches 3 run fill -60 205 14 -60 206 15 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 209 17 -60 210 17 minecraft:tuff
execute if score #zs room matches 3 run fill -51 202 0 -46 204 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -57 203 0 -53 206 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -59 202 0 -54 205 0 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -52 201 0 -48 203 0 minecraft:tuff
execute if score #zs room matches 3 run fill -60 201 19 -56 202 19 minecraft:andesite
execute if score #zs room matches 3 run fill -45 208 19 -41 208 19 minecraft:tuff
execute if score #zs room matches 3 run fill -53 206 19 -49 207 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -55 209 19 -50 210 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -56 201 19 -52 201 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -54 206 19 -54 207 19 minecraft:andesite
execute if score #zs room matches 3 run fill -21 204 8 -21 204 11 minecraft:iron_ore
execute if score #zs room matches 3 run fill -21 209 2 -21 210 4 minecraft:coal_ore
execute if score #zs room matches 3 run fill -21 204 17 -21 207 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -21 210 0 -21 210 2 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -21 208 7 -21 210 7 minecraft:tuff
execute if score #zs room matches 3 run fill -21 209 8 -21 209 8 minecraft:andesite
execute if score #zs room matches 3 run fill -37 209 0 -32 210 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -39 201 0 -35 202 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill -38 209 0 -36 210 0 minecraft:tuff
execute if score #zs room matches 3 run fill -22 208 0 -21 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -39 207 0 -39 210 0 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -37 202 0 -36 202 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill -27 201 19 -26 203 19 minecraft:andesite
execute if score #zs room matches 3 run fill -30 210 19 -25 210 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -36 202 19 -36 202 19 minecraft:tuff
execute if score #zs room matches 3 run fill -30 210 19 -30 210 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -37 201 19 -33 204 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill -38 207 19 -35 209 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -44 201 1 -43 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 1 -37 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill -44 201 2 -44 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 2 -37 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 3 -37 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -43 201 5 -38 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 6 -45 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 6 -30 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 7 -35 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 7 -30 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 9 -31 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 10 -32 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 12 -45 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 14 -47 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 14 -45 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -44 201 15 -42 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 15 -36 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill -42 201 16 -41 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 16 -36 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -42 201 17 -42 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 18 -48 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -42 201 1 -40 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -42 202 1 -40 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -43 201 2 -43 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -43 202 2 -43 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 2 -39 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -39 202 2 -39 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 3 -38 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -38 202 3 -38 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 7 -32 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 7 -32 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 8 -32 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -32 202 8 -32 202 8 minecraft:tuff
execute if score #zs room matches 4 run fill -46 201 14 -46 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -46 202 14 -46 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 15 -45 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -45 202 15 -45 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -44 201 16 -43 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -44 202 16 -43 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 16 -37 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -40 202 16 -37 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill -41 201 17 -40 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -41 202 17 -40 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 17 -37 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -37 202 17 -37 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 18 -47 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -47 202 18 -47 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -41 201 18 -41 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -41 202 18 -41 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 17 -38 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -39 203 17 -38 203 18 minecraft:tuff
execute if score #zs room matches 4 run fill -40 201 18 -40 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -40 203 18 -40 203 18 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 8 -59 207 8 minecraft:deepslate
execute if score #zs room matches 4 run fill -59 208 8 -59 208 8 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 3 -59 207 7 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 3 -59 208 7 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 8 -33 207 9 minecraft:stone
execute if score #zs room matches 4 run fill -34 208 8 -33 208 9 minecraft:tuff
execute if score #zs room matches 4 run fill -55 186 8 -49 199 16 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 186 13 -54 199 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -55 186 15 -53 199 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 186 9 -50 186 15 minecraft:deepslate
execute if score #zs room matches 6 run fill -54 187 9 -50 188 15 minecraft:lava
execute if score #zs room matches 6 run fill -54 189 9 -50 201 15 minecraft:air
execute if score #zs room matches 6 run fill -59 186 14 -55 186 18 minecraft:deepslate
execute if score #zs room matches 6 run fill -59 187 14 -55 188 18 minecraft:lava
execute if score #zs room matches 6 run fill -59 189 14 -55 201 18 minecraft:air
execute if score #zs room matches 6 run fill -54 186 16 -54 186 18 minecraft:deepslate
execute if score #zs room matches 6 run fill -54 187 16 -54 188 18 minecraft:lava
execute if score #zs room matches 6 run fill -54 189 16 -54 201 18 minecraft:air
execute if score #zs room matches 6 positioned -29 201 7 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 6 positioned -33 201 13 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned -30 201 11 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned -50 201 16 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -27 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 6 positioned -47 201 8 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned -36 202 15 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned -30 201 18 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 6 positioned -42 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -31 202 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -32 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -44 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned -25 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned -42 202 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 run setblock -37 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock -46 205 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock -22 203 16 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock -40 205 1 minecraft:wall_torch[facing=south]
return 7
