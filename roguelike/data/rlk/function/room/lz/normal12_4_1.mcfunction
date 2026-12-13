# 구역 건설 (normal12_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -41 200 6 -39 200 9 minecraft:gravel
execute if score #zs room matches 4 run fill -51 200 -18 -47 200 -17 minecraft:gravel
execute if score #zs room matches 4 run fill -41 200 7 -38 200 8 minecraft:gravel
execute if score #zs room matches 4 run fill -48 200 -6 -46 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -56 200 -19 -53 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -52 200 6 -50 200 9 minecraft:deepslate
execute if score #zs room matches 4 run fill -50 200 -18 -46 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 204 -6 -60 204 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 208 -17 -60 209 -12 minecraft:andesite
execute if score #zs room matches 4 run fill -60 203 -8 -60 205 -6 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 208 -13 -60 208 -13 minecraft:coal_ore
execute if score #zs room matches 4 run fill -41 210 -7 -41 210 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 209 -19 -41 209 -17 minecraft:tuff
execute if score #zs room matches 4 run fill -41 201 -15 -41 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -41 205 -11 -41 205 -6 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 203 -18 -41 203 -15 minecraft:deepslate
execute if score #zs room matches 4 run fill -48 205 -20 -43 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -55 209 -20 -51 209 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -60 208 -20 -55 210 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill -54 206 -20 -50 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -52 201 -20 -49 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -60 209 8 -60 210 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 203 1 -60 204 4 minecraft:copper_ore
execute if score #zs room matches 4 run fill -60 208 10 -60 210 14 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 203 4 -60 206 8 minecraft:tuff
execute if score #zs room matches 4 run fill -60 205 8 -60 205 8 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 207 5 -60 210 7 minecraft:tuff
execute if score #zs room matches 4 run fill -54 208 19 -53 208 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -56 207 19 -55 207 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -53 208 19 -50 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill -46 208 19 -45 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -55 206 19 -53 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill -21 203 7 -21 204 9 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 210 5 -21 210 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill -21 208 14 -21 208 18 minecraft:copper_ore
execute if score #zs room matches 4 run fill -21 201 13 -21 202 18 minecraft:coal_ore
execute if score #zs room matches 4 run fill -21 209 12 -21 209 16 minecraft:tuff
execute if score #zs room matches 4 run fill -35 208 0 -35 210 0 minecraft:andesite
execute if score #zs room matches 4 run fill -37 205 0 -36 206 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -30 205 0 -26 207 0 minecraft:tuff
execute if score #zs room matches 4 run fill -26 202 0 -25 205 0 minecraft:tuff
execute if score #zs room matches 4 run fill -40 209 19 -36 209 19 minecraft:andesite
execute if score #zs room matches 4 run fill -37 201 19 -35 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -38 205 19 -34 206 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -34 210 19 -31 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 4 run fill -59 201 -11 -49 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 -1 -52 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -52 201 0 -52 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -51 201 1 -51 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 5 -53 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 6 -55 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 7 -22 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 8 -56 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 8 -22 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 9 -57 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 10 -55 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 10 -28 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 11 -57 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 11 -23 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 12 -55 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill -56 201 13 -56 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 14 -57 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 0 -53 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 202 0 -53 202 0 minecraft:tuff
execute if score #zs room matches 4 run fill -54 201 1 -53 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -54 202 1 -53 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 5 -55 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -55 202 5 -55 202 5 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 6 -56 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 202 6 -56 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 12 -56 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -58 202 12 -56 202 12 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 13 -57 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -58 202 13 -57 202 13 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 14 -58 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -58 202 14 -58 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 16 -59 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 202 16 -59 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 1 -55 202 1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 203 1 -55 203 1 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 2 -58 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -59 203 2 -58 203 5 minecraft:tuff
execute if score #zs room matches 4 run fill -55 201 2 -55 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -55 203 2 -55 203 4 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 4 -56 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -57 203 4 -56 203 5 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 11 -59 207 11 minecraft:deepslate
execute if score #zs room matches 4 run fill -59 208 11 -59 208 11 minecraft:tuff
execute if score #zs room matches 4 run fill -57 201 2 -56 207 3 minecraft:stone
execute if score #zs room matches 4 run fill -57 208 2 -56 208 3 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 8 -28 207 9 minecraft:stone
execute if score #zs room matches 4 run fill -29 208 8 -28 208 9 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 9 -30 207 10 minecraft:stone
execute if score #zs room matches 4 run fill -30 208 9 -30 208 10 minecraft:tuff
execute if score #zs room matches 4 run fill -29 201 10 -29 207 10 minecraft:stone
execute if score #zs room matches 4 run fill -29 208 10 -29 208 10 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 12 -59 207 15 minecraft:stone
execute if score #zs room matches 4 run fill -59 208 12 -59 208 15 minecraft:tuff
execute if score #zs room matches 4 run fill -60 186 -18 -55 199 -13 minecraft:deepslate
execute if score #zs room matches 4 run fill -53 186 -18 -41 199 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill -60 186 -8 -55 199 -3 minecraft:deepslate
execute if score #zs room matches 6 run fill -53 186 -8 -41 199 -3 minecraft:deepslate
execute if score #zs room matches 7 run fill -59 186 -17 -56 186 -14 minecraft:deepslate
execute if score #zs room matches 8 run fill -59 187 -17 -56 188 -14 minecraft:lava
execute if score #zs room matches 8 run fill -59 189 -17 -56 201 -14 minecraft:air
execute if score #zs room matches 8 run fill -52 186 -17 -42 186 -14 minecraft:deepslate
execute if score #zs room matches 8 run fill -52 187 -17 -42 188 -14 minecraft:lava
execute if score #zs room matches 8 run fill -52 189 -17 -42 201 -14 minecraft:air
execute if score #zs room matches 9 run fill -59 186 -7 -56 186 -4 minecraft:deepslate
execute if score #zs room matches 9 run fill -59 187 -7 -56 188 -4 minecraft:lava
execute if score #zs room matches 9 run fill -59 189 -7 -56 201 -4 minecraft:air
execute if score #zs room matches 9 run fill -52 186 -7 -42 186 -4 minecraft:deepslate
execute if score #zs room matches 9 run fill -52 187 -7 -42 188 -4 minecraft:lava
execute if score #zs room matches 9 run fill -52 189 -7 -42 201 -4 minecraft:air
execute if score #zs room matches 9 positioned -42 201 9 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -35 201 14 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -52 202 0 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned -42 201 5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -54 201 -13 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 9 positioned -47 201 -13 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 9 positioned -40 201 14 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -37 201 6 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -34 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -42 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -41 201 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -26 202 8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -31 201 15 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -43 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -39 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -43 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -45 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -56 203 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -37 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -59 203 -12 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -58 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -49 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -22 205 2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -22 203 6 minecraft:wall_torch[facing=west]
return 10
