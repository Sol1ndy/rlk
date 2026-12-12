# 구역 건설 (normal9_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -39 -22 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -40 209 -39 -22 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -20 -21 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -39 201 -20 -22 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -39 209 -20 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -58 200 -30 -56 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill -31 200 -34 -27 200 -32 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 200 -19 -29 200 -16 minecraft:gravel
execute if score #zs room matches 4 run fill -27 200 -16 -24 200 -14 minecraft:deepslate
execute if score #zs room matches 4 run fill -52 200 -28 -51 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 201 -30 -60 201 -25 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 202 -29 -60 203 -24 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -60 208 -34 -60 210 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -49 205 -40 -46 205 -40 minecraft:iron_ore
execute if score #zs room matches 4 run fill -53 204 -40 -53 204 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -47 209 -40 -47 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -55 210 -40 -54 210 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 209 -21 -57 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -56 203 -21 -51 206 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -47 210 -21 -45 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -47 210 -21 -43 210 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -51 210 -21 -50 210 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 207 -30 -21 209 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 209 -31 -21 209 -26 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 205 -25 -21 206 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -21 202 -31 -21 205 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -34 206 -40 -32 208 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 205 -40 -36 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -33 210 -40 -30 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -26 205 -40 -21 208 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -40 207 -18 -40 207 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 201 -5 -40 203 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -40 210 -5 -40 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 208 -17 -21 208 -17 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 202 -3 -21 202 -3 minecraft:iron_ore
execute if score #zs room matches 4 run fill -21 209 -4 -21 210 -4 minecraft:deepslate
execute if score #zs room matches 4 run fill -39 205 -1 -34 208 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -31 202 -1 -28 205 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill -26 208 -1 -22 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -39 -22 210 -21 minecraft:air
execute if score #zs room matches 4 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -22 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -52 201 -39 -52 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -39 -40 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -39 -31 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -38 -41 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -38 -30 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -36 -59 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -36 -53 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -36 -42 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -36 -30 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -35 -58 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -35 -54 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -35 -31 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -34 -55 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -34 -35 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -33 -41 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -31 -40 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -30 -39 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -26 -22 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -25 -26 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -25 -22 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -24 -29 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 -23 -29 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -23 -23 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -22 -24 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -21 -25 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -13 -34 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -10 -22 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -9 -26 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -8 -27 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -7 -25 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -6 -24 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -2 -22 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -39 -59 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 -39 -59 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -39 -53 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -53 202 -39 -53 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -39 -37 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 -39 -37 202 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -39 -33 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -33 202 -39 -33 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -38 -38 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -40 202 -38 -38 202 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -38 -32 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 -38 -32 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -37 -39 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -40 202 -37 -39 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -36 -58 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 202 -36 -58 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -36 -54 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -54 202 -36 -54 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -36 -40 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -41 202 -36 -40 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -36 -34 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -34 202 -36 -34 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -36 -31 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -31 202 -36 -31 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -35 -55 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 202 -35 -55 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -35 -35 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -35 -35 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -34 -38 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -34 -38 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -33 -39 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -40 202 -33 -39 202 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -31 -39 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 -31 -39 202 -31 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -25 -24 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -25 -24 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 -24 -26 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -28 202 -24 -26 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -14 -35 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 202 -14 -35 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 -9 -22 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -25 202 -9 -22 202 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -8 -25 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -26 202 -8 -25 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -7 -24 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 202 -7 -24 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -6 -23 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 202 -6 -23 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -4 -22 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 202 -4 -22 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -14 -36 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -36 202 -14 -36 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -14 -34 201 -14 minecraft:stone
execute if score #zs room matches 5 run fill -34 202 -14 -34 202 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -39 -54 202 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 203 -39 -54 203 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -38 -37 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 203 -38 -37 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -37 -38 202 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 203 -37 -38 203 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -36 -55 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 203 -36 -55 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -36 -39 202 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 203 -36 -39 203 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -36 -35 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -36 203 -36 -35 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -15 -35 202 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -35 203 -15 -35 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -24 201 -8 -22 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -24 203 -8 -22 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 -7 -22 202 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -23 203 -7 -22 203 -7 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 -6 -22 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -22 203 -6 -22 203 -5 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -15 -36 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -36 203 -15 -36 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -15 -34 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill -34 203 -15 -34 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -20 -37 203 -19 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 204 -20 -37 204 -19 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 -16 -33 203 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 204 -16 -33 204 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -20 -33 203 -17 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -20 -33 204 -17 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 -18 -37 203 -16 minecraft:stone
execute if score #zs room matches 5 run fill -39 204 -18 -37 204 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -16 -34 203 -16 minecraft:stone
execute if score #zs room matches 5 run fill -36 204 -16 -34 204 -16 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -32 -51 205 -32 minecraft:deepslate
execute if score #zs room matches 5 run fill -51 206 -32 -51 206 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -34 -51 205 -33 minecraft:stone
execute if score #zs room matches 5 run fill -51 206 -34 -51 206 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -33 -52 205 -33 minecraft:stone
execute if score #zs room matches 5 run fill -52 206 -33 -52 206 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -33 -50 205 -33 minecraft:stone
execute if score #zs room matches 5 run fill -50 206 -33 -50 206 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 -14 -31 206 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -31 207 -14 -31 207 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -13 -32 206 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -32 207 -13 -32 207 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 -14 -30 206 -13 minecraft:stone
execute if score #zs room matches 5 run fill -30 207 -14 -30 207 -13 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 -12 -31 206 -12 minecraft:stone
execute if score #zs room matches 5 run fill -32 207 -12 -31 207 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -39 -34 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 -39 -34 208 -37 minecraft:tuff
execute if score #zs room matches 5 positioned -46 201 -30 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned -36 205 -20 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -25 201 -16 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -22 202 -24 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned -53 201 -28 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -28 201 -10 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -22 202 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -39 203 -33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -53 201 -31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -43 201 -24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -43 201 -25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -39 201 -27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -31 202 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -39 203 -3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 203 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -41 204 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -53 205 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -39 207 -19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 207 -17 minecraft:wall_torch[facing=east]
return 6
