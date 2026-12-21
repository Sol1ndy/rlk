# 구역 건설 (normal24_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -27 200 9 -25 200 10 minecraft:deepslate
execute if score #zs room matches 3 run fill -44 200 13 -41 200 14 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -60 207 12 -60 207 13 minecraft:andesite
execute if score #zs room matches 3 run fill -60 201 1 -60 201 3 minecraft:andesite
execute if score #zs room matches 3 run fill -60 206 3 -60 207 5 minecraft:andesite
execute if score #zs room matches 3 run fill -60 210 2 -60 210 7 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 201 7 -60 202 8 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 208 19 -60 210 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -53 203 0 -51 205 0 minecraft:andesite
execute if score #zs room matches 3 run fill -53 210 0 -50 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -49 210 0 -45 210 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -59 207 0 -57 208 0 minecraft:andesite
execute if score #zs room matches 3 run fill -60 208 0 -59 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -54 206 19 -53 206 19 minecraft:andesite
execute if score #zs room matches 3 run fill -58 206 19 -57 209 19 minecraft:tuff
execute if score #zs room matches 3 run fill -51 209 19 -49 210 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -47 201 19 -43 202 19 minecraft:andesite
execute if score #zs room matches 3 run fill -56 201 19 -53 204 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -21 205 13 -21 205 18 minecraft:copper_ore
execute if score #zs room matches 3 run fill -21 206 4 -21 207 6 minecraft:iron_ore
execute if score #zs room matches 3 run fill -21 209 11 -21 209 11 minecraft:deepslate
execute if score #zs room matches 3 run fill -21 206 8 -21 208 9 minecraft:deepslate
execute if score #zs room matches 3 run fill -38 210 0 -36 210 0 minecraft:tuff
execute if score #zs room matches 3 run fill -36 201 0 -36 202 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill -39 205 0 -34 205 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -38 206 0 -37 208 0 minecraft:tuff
execute if score #zs room matches 3 run fill -34 208 0 -29 209 0 minecraft:deepslate
execute if score #zs room matches 3 run fill -34 209 0 -31 210 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -32 204 19 -30 204 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -26 207 19 -22 210 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -34 202 19 -29 202 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -29 206 19 -25 208 19 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 0 -41 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 210 1 -41 210 18 minecraft:air
execute if score #zs room matches 3 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 3 run fill -52 201 3 -48 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill -53 201 4 -53 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 4 -47 201 6 minecraft:tuff
execute if score #zs room matches 3 run fill -54 201 5 -54 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 5 -52 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 5 -48 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 5 -46 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -55 201 6 -55 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -45 201 6 -45 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 6 -30 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -56 201 7 -56 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill -35 201 7 -35 201 11 minecraft:tuff
execute if score #zs room matches 3 run fill -29 201 7 -29 201 11 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 8 -52 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -32 201 8 -30 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 10 -33 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 11 -46 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 12 -47 201 14 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 13 -48 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -51 201 14 -49 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -59 201 16 -53 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -51 201 5 -49 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -51 202 5 -49 202 13 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 6 -52 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -52 202 6 -52 202 7 minecraft:tuff
execute if score #zs room matches 3 run fill -48 201 6 -48 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -48 202 6 -48 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill -47 201 7 -47 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -47 202 7 -47 202 11 minecraft:tuff
execute if score #zs room matches 3 run fill -46 201 8 -46 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -46 202 8 -46 202 10 minecraft:tuff
execute if score #zs room matches 3 run fill -51 201 1 -50 206 1 minecraft:deepslate
execute if score #zs room matches 3 run fill -51 207 1 -50 207 1 minecraft:tuff
execute if score #zs room matches 3 run fill -52 201 1 -52 206 1 minecraft:stone
execute if score #zs room matches 3 run fill -52 207 1 -52 207 1 minecraft:tuff
execute if score #zs room matches 3 run fill -34 201 8 -33 206 9 minecraft:stone
execute if score #zs room matches 3 run fill -34 207 8 -33 207 9 minecraft:tuff
execute if score #zs room matches 3 run fill -27 201 14 -26 206 15 minecraft:stone
execute if score #zs room matches 3 run fill -27 207 14 -26 207 15 minecraft:tuff
execute if score #zs room matches 3 positioned -28 201 7 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned -23 201 7 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 3 positioned -59 201 12 run function rlk:room/prop/m_work
execute if score #zs room matches 3 positioned -44 201 5 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 3 positioned -48 203 8 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned -24 201 10 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned -37 201 17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned -34 201 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -48 202 14 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned -58 201 9 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 run setblock -22 203 14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -57 204 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -55 204 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -25 203 1 minecraft:wall_torch[facing=south]
return 4
