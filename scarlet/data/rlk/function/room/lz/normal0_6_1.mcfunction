# 구역 건설 (normal0_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -9 200 -47 -8 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -9 200 -45 -5 200 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 200 -50 -7 200 -48 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 200 -58 -3 200 -55 minecraft:gravel
execute if score #zs room matches 4 run fill -44 200 -49 -43 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -40 200 -59 -38 200 -58 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -29 200 -50 -25 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 204 -45 -60 206 -45 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 208 -52 -60 210 -48 minecraft:andesite
execute if score #zs room matches 4 run fill -60 202 -49 -60 204 -44 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 -54 -60 206 -51 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 201 -44 -60 201 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -60 206 -59 -60 207 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill -59 202 -60 -55 204 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -48 209 -60 -47 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -50 204 -60 -49 206 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -51 208 -60 -49 210 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -59 207 -41 -54 210 -41 minecraft:copper_ore
execute if score #zs room matches 4 run fill -58 210 -41 -56 210 -41 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -25 209 -60 -21 209 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -29 207 -60 -24 210 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -31 205 -60 -29 206 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -33 210 -60 -32 210 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill -30 210 -60 -30 210 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill -31 203 -41 -29 203 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill -28 207 -41 -23 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -37 204 -41 -37 207 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 205 -53 -1 206 -48 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 201 -57 -1 201 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -15 205 -60 -13 205 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -13 202 -60 -11 205 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -15 201 -60 -14 203 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill -7 205 -60 -6 205 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -19 206 -60 -16 206 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -7 210 -41 -3 210 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 202 -41 -6 202 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -41 -3 202 -41 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -54 201 -59 -53 201 -59 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -58 -52 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -57 -52 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -54 -51 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -54 -16 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -53 -21 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -53 -16 201 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -52 -53 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -52 -22 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -52 -13 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -51 -48 201 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 -51 -13 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -50 -56 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -50 -48 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -50 -38 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -49 -56 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -49 -49 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -49 -45 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -49 -39 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -48 -45 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -48 -40 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -47 -44 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -46 -35 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -46 -23 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -46 -14 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -45 -53 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -45 -32 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -45 -21 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -45 -15 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -44 -52 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -44 -45 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -44 -32 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -44 -16 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -43 -51 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -43 -47 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -43 -39 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -43 -33 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -42 -52 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -42 -48 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -42 -46 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -42 -34 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -59 -55 201 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -59 -55 202 -59 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -58 -59 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -58 -59 202 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -58 -54 201 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 -58 -54 202 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -57 -53 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 -57 -53 202 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -56 -53 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -53 202 -56 -53 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -53 -54 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 -53 -54 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -53 -17 201 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -20 202 -53 -17 202 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -52 -59 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -52 -59 202 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -52 -55 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 -52 -55 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -52 -19 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -21 202 -52 -19 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -52 -16 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -52 -16 202 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -51 -56 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 202 -51 -56 202 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -51 -21 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -21 202 -51 -21 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -51 -14 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -51 -14 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -50 -50 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -50 -50 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -49 -48 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 -49 -48 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -49 -14 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 -49 -14 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -48 -47 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 202 -48 -47 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -48 -39 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 -48 -39 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -48 -15 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -48 -15 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -47 -49 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -49 202 -47 -49 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -47 -46 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -46 202 -47 -46 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -46 -38 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -46 -38 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -46 -22 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -46 -22 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -46 -19 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -20 202 -46 -19 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -46 -16 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 202 -46 -16 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -45 -51 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -52 202 -45 -51 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -45 -35 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -45 -35 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -45 -18 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 -45 -18 202 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -44 -51 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -51 202 -44 -51 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -44 -38 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -44 -38 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -44 -33 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 -44 -33 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -43 -34 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -43 -34 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -58 -56 202 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 203 -58 -56 203 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -57 -59 202 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 203 -57 -59 203 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -57 -55 202 -53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 203 -57 -55 203 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -56 -54 202 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 203 -56 -54 203 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -52 -18 202 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 203 -52 -18 203 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -20 201 -51 -19 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -20 203 -51 -19 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -51 -16 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 203 -51 -16 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -49 -15 202 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 203 -49 -15 203 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -45 -38 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 203 -45 -38 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -44 -35 202 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 203 -44 -35 203 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -50 -52 202 -49 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 203 -50 -52 203 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -48 -55 202 -46 minecraft:deepslate
execute if score #zs room matches 5 run fill -55 203 -48 -55 203 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -46 -51 202 -46 minecraft:deepslate
execute if score #zs room matches 5 run fill -51 203 -46 -51 203 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -51 -51 202 -51 minecraft:stone
execute if score #zs room matches 5 run fill -55 203 -51 -51 203 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -50 -55 202 -49 minecraft:stone
execute if score #zs room matches 5 run fill -55 203 -50 -55 203 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -50 -51 202 -47 minecraft:stone
execute if score #zs room matches 5 run fill -51 203 -50 -51 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -48 -52 202 -46 minecraft:stone
execute if score #zs room matches 5 run fill -54 203 -48 -52 203 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -57 -29 206 -56 minecraft:deepslate
execute if score #zs room matches 5 run fill -30 207 -57 -29 207 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -56 -50 206 -55 minecraft:stone
execute if score #zs room matches 5 run fill -51 207 -56 -50 207 -55 minecraft:tuff
execute if score #zs room matches 5 positioned -51 203 -45 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned -11 201 -47 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -9 201 -50 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 5 positioned -44 202 -46 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -11 201 -57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -48 203 -48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -4 201 -57 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -8 201 -58 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -4 201 -58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -55 204 -47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -55 201 -45 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -24 202 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -48 201 -58 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -46 202 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 run setblock -38 204 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -2 203 -54 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -37 204 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -3 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -15 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -2 203 -42 minecraft:wall_torch[facing=north]
return 6
