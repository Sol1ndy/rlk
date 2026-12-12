# 구역 건설 (levelup3_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -40 -41 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 4 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -53 200 -53 -50 200 -50 minecraft:cobblestone
execute if score #zs room matches 4 run fill -28 200 -29 -24 200 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 206 -56 -60 209 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 203 -49 -60 203 -47 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 208 -59 -60 208 -59 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 208 -57 -60 210 -56 minecraft:copper_ore
execute if score #zs room matches 4 run fill -60 205 -54 -60 205 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 202 -56 -60 202 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 210 -57 -41 210 -57 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 203 -60 -41 205 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 209 -57 -41 210 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 206 -54 -41 209 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -55 207 -60 -50 209 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill -56 201 -60 -55 201 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -60 206 -60 -55 208 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -60 -45 202 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill -45 206 -60 -44 206 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 -35 -60 210 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 201 -33 -60 203 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 -29 -60 210 -27 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 203 -35 -60 204 -35 minecraft:deepslate
execute if score #zs room matches 4 run fill -60 201 -39 -60 204 -35 minecraft:andesite
execute if score #zs room matches 4 run fill -54 210 -21 -51 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -58 201 -21 -58 203 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -53 209 -21 -48 210 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 207 -34 -21 207 -33 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 206 -36 -21 208 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 206 -28 -21 206 -24 minecraft:andesite
execute if score #zs room matches 4 run fill -21 201 -30 -21 202 -27 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 209 -37 -21 210 -35 minecraft:copper_ore
execute if score #zs room matches 4 run fill -26 207 -40 -24 207 -40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -28 204 -40 -25 205 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -35 202 -40 -33 202 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 205 -40 -27 205 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -28 203 -40 -24 206 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -22 206 -21 -21 208 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 204 -21 -35 207 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 202 -21 -37 205 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 210 -21 -36 210 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 203 -21 -39 203 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -59 201 -59 -59 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -59 -52 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -56 -58 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 -56 -53 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -55 -54 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -54 -55 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -49 -57 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -48 -58 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -48 -54 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -47 -53 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -46 -52 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 -44 -50 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -43 -49 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -42 -56 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -42 -50 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -42 -48 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -40 -47 201 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -38 -57 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -38 -49 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -37 -58 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -36 -56 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -36 -50 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -35 -51 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -35 -49 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -35 -38 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -34 -55 201 -34 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -34 -43 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -34 -37 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -33 -42 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -33 -38 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -33 -36 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 -32 -35 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -31 -44 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -28 -43 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -28 -37 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -27 -42 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -27 -38 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -26 -44 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -26 -39 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill -58 201 -59 -54 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -58 202 -59 -54 202 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -56 -55 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 202 -56 -55 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 -43 -53 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -53 202 -43 -53 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 -42 -54 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 -42 -54 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 -42 -51 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -52 202 -42 -51 202 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 -41 -56 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -56 202 -41 -56 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -41 -50 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -50 202 -41 -50 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -57 201 -39 -57 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -57 202 -39 -57 202 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -39 -49 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -49 202 -39 -49 202 -39 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 -33 -39 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -41 202 -33 -39 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -32 -42 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -42 202 -32 -42 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -32 -38 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -38 202 -32 -38 202 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -31 -43 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 -31 -43 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 -31 -37 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -37 202 -31 -37 202 -29 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -56 -59 206 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill -59 207 -56 -59 207 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -57 -59 206 -57 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -57 -59 207 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 -52 -59 206 -52 minecraft:stone
execute if score #zs room matches 5 run fill -59 207 -52 -59 207 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -37 -49 207 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill -49 208 -37 -49 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -38 -47 207 -37 minecraft:stone
execute if score #zs room matches 5 run fill -48 208 -38 -47 208 -37 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -36 -48 207 -36 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 -36 -48 208 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 -35 -35 207 -34 minecraft:stone
execute if score #zs room matches 5 run fill -36 208 -35 -35 208 -34 minecraft:tuff
execute if score #zs room matches 5 positioned -53 201 -51 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned -46 201 -50 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned -59 201 -32 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned -33 201 -28 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned -59 202 -44 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned -40 202 -26 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned -30 201 -34 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -26 201 -33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -52 203 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -46 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -34 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -46 201 -50 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -57 202 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -23 201 -31 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -58 202 -46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -43 201 -50 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -23 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -59 203 -33 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -22 203 -27 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -59 203 -23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -46 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -22 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock -59 203 -26 minecraft:wall_torch[facing=east]
return 6
