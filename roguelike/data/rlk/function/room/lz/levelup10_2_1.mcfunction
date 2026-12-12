# 구역 건설 (levelup10_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -1 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -39 -1 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -39 -1 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 3 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 208 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 209 -40 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 16 200 -42 18 200 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -5 200 -32 -2 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -3 200 -23 -1 200 -22 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 -24 3 200 -22 minecraft:gravel
execute if score #zs room matches 4 run fill -20 205 -30 -20 206 -26 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -33 -20 210 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 206 -27 -20 209 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill -8 206 -40 -4 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -10 210 -40 -7 210 -40 minecraft:andesite
execute if score #zs room matches 4 run fill -8 201 -40 -8 201 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill -6 202 -40 -1 202 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill -18 201 -40 -15 202 -40 minecraft:tuff
execute if score #zs room matches 4 run fill -16 205 -40 -11 205 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill -7 203 -21 -7 206 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -15 205 -21 -10 208 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -17 205 -21 -13 207 -21 minecraft:copper_ore
execute if score #zs room matches 4 run fill -18 202 -21 -18 202 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 205 -45 0 205 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 0 207 -44 0 207 -42 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -47 0 210 -45 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 209 -51 19 210 -50 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 201 -43 19 203 -43 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 205 -60 19 207 -56 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 206 -56 19 208 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 201 -60 13 201 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 16 203 -60 19 205 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 5 202 -60 6 202 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 4 207 -60 6 210 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 5 210 -60 9 210 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 207 -37 19 210 -37 minecraft:andesite
execute if score #zs room matches 4 run fill 19 205 -34 19 206 -31 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 205 -28 19 206 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 7 203 -21 9 205 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill 10 204 -21 12 205 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 6 202 -21 11 205 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 13 204 -21 13 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill 0 209 -21 4 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 10 210 -21 15 210 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -1 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -39 -1 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -40 18 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -56 3 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -54 1 201 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -54 3 201 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -54 13 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -51 8 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -51 12 201 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -50 8 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -50 10 201 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -49 6 201 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -49 9 201 -47 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -48 5 201 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -48 7 201 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -47 12 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -35 18 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -34 15 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -29 -11 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -28 -17 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -28 -13 201 -28 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -27 -14 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -27 -11 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -26 -15 201 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -26 16 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -23 -16 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -23 18 201 -23 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -22 -15 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -54 2 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 -54 2 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -53 1 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -53 1 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -53 3 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 -53 3 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -53 12 201 -52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 -53 12 202 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -51 5 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 4 202 -51 5 202 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -50 6 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 -50 6 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -34 18 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 -34 18 202 -33 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -32 16 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 -32 16 202 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -26 17 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 -26 17 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -25 -12 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 -25 -12 202 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -25 18 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 202 -25 18 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -24 -13 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 -24 -13 202 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -23 -15 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 -23 -15 202 -23 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -54 12 201 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 202 -54 12 202 -54 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -32 18 202 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 203 -32 18 203 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -26 18 202 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 203 -26 18 203 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -55 11 202 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill 4 203 -55 11 203 -55 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -54 11 202 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 203 -54 11 203 -53 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -54 5 202 -52 minecraft:stone
execute if score #zs room matches 4 run fill 4 203 -54 5 203 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -52 11 202 -52 minecraft:stone
execute if score #zs room matches 4 run fill 6 203 -52 11 203 -52 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -37 14 205 -37 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 206 -37 14 206 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -36 14 205 -36 minecraft:stone
execute if score #zs room matches 4 run fill 13 206 -36 14 206 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -48 11 207 -48 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 208 -48 11 208 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -36 5 207 -36 minecraft:deepslate
execute if score #zs room matches 4 run fill 5 208 -36 5 208 -36 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 -27 -13 207 -27 minecraft:deepslate
execute if score #zs room matches 4 run fill -13 208 -27 -13 208 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -59 10 207 -59 minecraft:stone
execute if score #zs room matches 4 run fill 5 208 -59 10 208 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 -49 12 207 -49 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 -49 12 208 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -48 12 207 -48 minecraft:stone
execute if score #zs room matches 4 run fill 12 208 -48 12 208 -48 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -38 5 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 5 208 -38 5 208 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -37 4 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 4 208 -37 4 208 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -37 6 207 -37 minecraft:stone
execute if score #zs room matches 4 run fill 6 208 -37 6 208 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -27 -12 207 -26 minecraft:stone
execute if score #zs room matches 4 run fill -12 208 -27 -12 208 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -26 -13 207 -25 minecraft:stone
execute if score #zs room matches 4 run fill -14 208 -26 -13 208 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -9 186 -40 0 199 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 186 -32 -3 199 -28 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 186 -26 -3 199 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 186 -39 -1 186 -32 minecraft:deepslate
execute if score #zs room matches 6 run fill -8 187 -39 -1 188 -32 minecraft:lava
execute if score #zs room matches 6 run fill -8 189 -39 -1 201 -32 minecraft:air
execute if score #zs room matches 6 run fill -8 186 -31 -4 186 -29 minecraft:deepslate
execute if score #zs room matches 6 run fill -8 187 -31 -4 188 -29 minecraft:lava
execute if score #zs room matches 7 run fill -8 189 -31 -4 201 -29 minecraft:air
execute if score #zs room matches 8 run fill -8 186 -25 -4 186 -22 minecraft:deepslate
execute if score #zs room matches 8 run fill -8 187 -25 -4 188 -22 minecraft:lava
execute if score #zs room matches 8 run fill -8 189 -25 -4 201 -22 minecraft:air
execute if score #zs room matches 8 positioned 3 203 -49 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 10 201 -41 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 8 positioned -17 201 -32 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -16 201 -37 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 8 positioned 4 201 -42 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned 1 201 -26 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 12 201 -42 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -11 201 -39 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned 0 201 -34 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned -1 201 -31 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned -17 201 -36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 13 201 -42 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 11 201 -28 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 11 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 4 201 -39 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -2 201 -22 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 11 201 -43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 7 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 18 203 -58 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -17 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -1 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 0 203 -40 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -19 203 -35 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 12 203 -59 minecraft:wall_torch[facing=south]
return 9
