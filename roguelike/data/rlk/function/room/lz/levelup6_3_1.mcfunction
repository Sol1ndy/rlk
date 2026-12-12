# 구역 건설 (levelup6_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 1 200 -58 5 200 -55 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -15 200 -57 -14 200 -55 minecraft:gravel
execute if score #zs room matches 4 run fill -16 200 -24 -12 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -19 200 -28 -17 200 -27 minecraft:gravel
execute if score #zs room matches 4 run fill -10 200 -46 -6 200 -43 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 -50 6 200 -48 minecraft:deepslate
execute if score #zs room matches 4 run fill -7 200 -30 -6 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 5 200 -56 6 200 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 200 -54 -9 200 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 205 -54 -20 208 -52 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 201 -47 -20 204 -42 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 207 -47 -20 210 -42 minecraft:tuff
execute if score #zs room matches 4 run fill -20 204 -54 -20 204 -54 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 202 -41 -20 202 -41 minecraft:coal_ore
execute if score #zs room matches 4 run fill -7 206 -60 -6 207 -60 minecraft:andesite
execute if score #zs room matches 4 run fill -20 206 -60 -18 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -11 207 -60 -7 208 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -9 203 -60 -6 206 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill -13 205 -60 -8 207 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -10 207 -60 -7 210 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 206 -33 -20 207 -30 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 203 -31 -20 203 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 -23 -20 208 -22 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 202 -40 -20 204 -36 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 -33 -20 210 -28 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 208 -35 -1 208 -32 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 207 -39 -1 210 -38 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 207 -39 -1 208 -35 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 206 -27 -1 208 -22 minecraft:andesite
execute if score #zs room matches 4 run fill -1 205 -38 -1 206 -38 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 205 -29 -1 207 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill -15 207 -21 -11 209 -21 minecraft:coal_ore
execute if score #zs room matches 4 run fill -18 206 -21 -18 207 -21 minecraft:andesite
execute if score #zs room matches 4 run fill -12 202 -21 -8 204 -21 minecraft:iron_ore
execute if score #zs room matches 4 run fill -15 207 -21 -12 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 -51 19 210 -46 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 209 -56 19 209 -56 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 206 -58 19 206 -54 minecraft:andesite
execute if score #zs room matches 4 run fill 19 204 -60 19 205 -57 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 -49 19 207 -45 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 209 -60 3 210 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 5 203 -60 8 205 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 8 204 -60 8 206 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 11 204 -60 16 207 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 16 204 -41 17 204 -41 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 17 207 -41 19 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill 7 203 -41 7 203 -41 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 4 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -9 201 -59 -3 201 -59 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -59 8 201 -57 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -58 -8 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -58 -3 201 -58 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -57 -9 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 -57 -2 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -55 -6 201 -55 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -54 -3 201 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -53 -15 201 -53 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -52 -17 201 -52 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -52 -15 201 -46 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -52 -5 201 -52 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -45 -11 201 -45 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -44 -11 201 -44 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -43 -12 201 -43 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -42 -18 201 -42 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -37 -6 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -36 -10 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 -36 -7 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 -31 -8 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -27 -8 201 -27 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 -26 -10 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -26 -7 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 -25 -7 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 -24 -6 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 -58 -5 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -7 202 -58 -5 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -57 -8 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 202 -57 -8 202 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 -57 -4 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -4 202 -57 -4 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -55 -5 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -5 202 -55 -5 202 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -52 -16 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 202 -52 -16 202 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -51 -17 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -51 -17 202 -51 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -50 -18 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -50 -18 202 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -49 -19 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -49 -19 202 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -45 -19 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 202 -45 -19 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 -45 -15 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -15 202 -45 -15 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -44 -16 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 -44 -16 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -14 201 -44 -12 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -14 202 -44 -12 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -43 -18 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 202 -43 -18 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -36 -8 201 -32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 -36 -8 202 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 -26 -9 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -9 202 -26 -9 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 -25 -8 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -8 202 -25 -8 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -24 -7 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -7 202 -24 -7 202 -22 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -50 -17 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -17 203 -50 -17 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 -49 -18 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -18 203 -49 -18 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -48 -19 202 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -19 203 -48 -19 203 -46 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 -45 -16 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -16 203 -45 -16 203 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 1 186 -60 6 199 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 186 -51 6 199 -41 minecraft:deepslate
execute if score #zs room matches 6 run fill -16 186 -41 -12 199 -35 minecraft:deepslate
execute if score #zs room matches 6 run fill -16 186 -33 -12 199 -21 minecraft:deepslate
execute if score #zs room matches 7 run fill -20 186 -30 -15 199 -21 minecraft:deepslate
execute if score #zs room matches 8 run fill 2 186 -59 5 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill 2 187 -59 5 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 2 189 -59 5 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 2 186 -50 5 186 -42 minecraft:deepslate
execute if score #zs room matches 8 run fill 2 187 -50 5 188 -42 minecraft:lava
execute if score #zs room matches 8 run fill 2 189 -50 5 201 -42 minecraft:air
execute if score #zs room matches 8 run fill -15 186 -40 -13 186 -36 minecraft:deepslate
execute if score #zs room matches 8 run fill -15 187 -40 -13 188 -36 minecraft:lava
execute if score #zs room matches 8 run fill -15 189 -40 -13 201 -36 minecraft:air
execute if score #zs room matches 9 run fill -15 186 -32 -13 186 -22 minecraft:deepslate
execute if score #zs room matches 9 run fill -15 187 -32 -13 188 -22 minecraft:lava
execute if score #zs room matches 9 run fill -15 189 -32 -13 201 -22 minecraft:air
execute if score #zs room matches 9 run fill -19 186 -29 -16 186 -22 minecraft:deepslate
execute if score #zs room matches 9 run fill -19 187 -29 -16 188 -22 minecraft:lava
execute if score #zs room matches 9 run fill -19 189 -29 -16 201 -22 minecraft:air
execute if score #zs room matches 9 positioned -16 203 -49 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -10 202 -37 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned -11 201 -59 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 8 201 -56 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -11 201 -43 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -7 201 -42 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned -1 201 -48 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -16 201 -41 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -19 203 -43 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -14 201 -35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -3 202 -55 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 7 201 -44 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -11 201 -36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -14 201 -38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 13 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -8 203 -57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -19 201 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -11 201 -38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -14 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock 1 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -8 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -2 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -2 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 18 206 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -19 203 -41 minecraft:wall_torch[facing=east]
return 10
