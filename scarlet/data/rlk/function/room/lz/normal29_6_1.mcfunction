# 구역 건설 (normal29_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -42 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -59 201 -40 -42 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -59 209 -40 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -49 200 -56 -48 200 -54 minecraft:cobblestone
execute if score #zs room matches 3 run fill -47 200 -43 -46 200 -42 minecraft:deepslate
execute if score #zs room matches 3 run fill -48 200 -38 -47 200 -36 minecraft:deepslate
execute if score #zs room matches 3 run fill -52 200 -43 -49 200 -40 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -58 200 -26 -56 200 -25 minecraft:cobblestone
execute if score #zs room matches 3 run fill -44 200 -24 -42 200 -22 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 207 -50 -60 208 -48 minecraft:tuff
execute if score #zs room matches 3 run fill -60 203 -56 -60 203 -54 minecraft:tuff
execute if score #zs room matches 3 run fill -60 206 -49 -60 206 -45 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 202 -45 -41 203 -44 minecraft:tuff
execute if score #zs room matches 3 run fill -41 209 -56 -41 210 -52 minecraft:andesite
execute if score #zs room matches 3 run fill -41 208 -51 -41 208 -51 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 201 -57 -41 203 -54 minecraft:andesite
execute if score #zs room matches 3 run fill -56 209 -60 -56 210 -60 minecraft:deepslate
execute if score #zs room matches 3 run fill -56 204 -60 -52 204 -60 minecraft:tuff
execute if score #zs room matches 3 run fill -58 203 -60 -53 204 -60 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -54 203 -60 -51 204 -60 minecraft:tuff
execute if score #zs room matches 3 run fill -50 209 -60 -47 210 -60 minecraft:cobblestone
execute if score #zs room matches 3 run fill -60 205 -26 -60 208 -23 minecraft:deepslate
execute if score #zs room matches 3 run fill -60 210 -29 -60 210 -25 minecraft:iron_ore
execute if score #zs room matches 3 run fill -60 205 -30 -60 207 -25 minecraft:coal_ore
execute if score #zs room matches 3 run fill -41 202 -26 -41 204 -25 minecraft:deepslate
execute if score #zs room matches 3 run fill -41 205 -38 -41 205 -34 minecraft:andesite
execute if score #zs room matches 3 run fill -41 204 -37 -41 204 -36 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 210 -30 -41 210 -30 minecraft:andesite
execute if score #zs room matches 3 run fill -41 201 -25 -41 202 -24 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 201 -31 -41 202 -27 minecraft:tuff
execute if score #zs room matches 3 run fill -59 206 -21 -55 208 -21 minecraft:andesite
execute if score #zs room matches 3 run fill -57 208 -21 -55 209 -21 minecraft:coal_ore
execute if score #zs room matches 3 run fill -49 207 -21 -46 208 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 206 -21 -51 209 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -42 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -40 -42 210 -22 minecraft:air
execute if score #zs room matches 4 run fill -54 201 -52 -50 201 -52 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -51 -54 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -51 -48 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -50 -56 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -48 201 -50 -47 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -49 -57 201 -48 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -49 -47 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 -48 -58 201 -44 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -45 -48 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -44 -55 201 -44 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 -44 -42 201 -44 minecraft:tuff
execute if score #zs room matches 4 run fill -42 201 -43 -42 201 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -38 -58 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -36 -56 201 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 -36 -44 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -35 -46 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill -43 201 -35 -43 201 -33 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -34 -54 201 -33 minecraft:tuff
execute if score #zs room matches 4 run fill -44 201 -34 -44 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -33 -53 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -45 201 -33 -45 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -32 -56 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -32 -54 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -31 -57 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -46 201 -31 -46 201 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -30 -58 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -30 -55 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -30 -47 201 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -51 -52 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -53 202 -51 -52 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -50 -54 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -55 202 -50 -54 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -50 -49 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -49 202 -50 -49 202 -48 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -49 -56 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -56 202 -49 -56 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -49 -54 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 202 -49 -54 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 -49 -50 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -50 202 -49 -50 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -48 201 -49 -48 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -48 202 -49 -48 202 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -47 -56 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -57 202 -47 -56 202 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -46 -49 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 202 -46 -49 202 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -45 -55 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -55 202 -45 -55 202 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -36 -58 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 202 -36 -58 202 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 -35 -57 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -57 202 -35 -57 202 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -34 -45 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -53 202 -34 -45 202 -34 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -33 -46 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -47 202 -33 -46 202 -32 minecraft:tuff
execute if score #zs room matches 4 run fill -47 201 -31 -47 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -47 202 -31 -47 202 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -30 -54 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 202 -30 -54 202 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -28 -54 201 -28 minecraft:stone
execute if score #zs room matches 4 run fill -54 202 -28 -54 202 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -49 -51 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -53 203 -49 -51 203 -47 minecraft:tuff
execute if score #zs room matches 4 run fill -50 201 -48 -50 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -50 203 -48 -50 203 -47 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -47 -54 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 203 -47 -54 203 -47 minecraft:tuff
execute if score #zs room matches 4 run fill -49 201 -47 -49 202 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -49 203 -47 -49 203 -47 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -46 -55 202 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -55 203 -46 -55 203 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -29 -53 202 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -53 203 -29 -53 203 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -30 -53 202 -30 minecraft:stone
execute if score #zs room matches 4 run fill -53 203 -30 -53 203 -30 minecraft:tuff
execute if score #zs room matches 4 run fill -53 201 -28 -53 202 -28 minecraft:stone
execute if score #zs room matches 4 run fill -53 203 -28 -53 203 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 -32 -49 203 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill -51 204 -32 -49 204 -29 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 -33 -48 203 -33 minecraft:stone
execute if score #zs room matches 4 run fill -52 204 -33 -48 204 -33 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 -32 -52 203 -28 minecraft:stone
execute if score #zs room matches 4 run fill -52 204 -32 -52 204 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -48 201 -32 -48 203 -28 minecraft:stone
execute if score #zs room matches 4 run fill -48 204 -32 -48 204 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 -28 -49 203 -28 minecraft:stone
execute if score #zs room matches 4 run fill -51 204 -28 -49 204 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -55 -59 206 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill -59 207 -55 -59 207 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -52 -59 206 -52 minecraft:stone
execute if score #zs room matches 4 run fill -59 207 -52 -59 207 -52 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 -48 -55 207 -48 minecraft:deepslate
execute if score #zs room matches 4 run fill -56 208 -48 -55 208 -48 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -47 -55 207 -47 minecraft:deepslate
execute if score #zs room matches 4 run fill -55 208 -47 -55 208 -47 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 -51 -50 207 -50 minecraft:stone
execute if score #zs room matches 4 run fill -51 208 -51 -50 208 -50 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 -49 -55 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill -55 208 -49 -55 208 -49 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 -48 -54 207 -48 minecraft:stone
execute if score #zs room matches 4 run fill -54 208 -48 -54 208 -48 minecraft:tuff
execute if score #zs room matches 4 positioned -54 201 -27 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 4 positioned -53 201 -59 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned -50 201 -57 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 4 positioned -55 201 -53 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned -52 201 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -53 203 -50 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -45 202 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -45 201 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -52 205 -29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -48 203 -47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -57 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 run setblock -59 203 -45 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -59 203 -51 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -59 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock -42 203 -58 minecraft:wall_torch[facing=west]
return 5
