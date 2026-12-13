# 구역 건설 (normal28_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -41 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -59 -21 208 -42 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -59 -21 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -60 -1 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -59 -1 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -20 209 -59 -1 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -40 -2 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -40 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 5 run fill 0 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -7 200 -30 -6 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -39 200 -48 -36 200 -45 minecraft:deepslate
execute if score #zs room matches 5 run fill -40 201 -54 -40 202 -52 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 206 -59 -40 208 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -40 202 -47 -40 202 -47 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 203 -49 -40 203 -44 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -29 207 -60 -27 210 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -25 203 -60 -21 203 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -34 206 -60 -34 206 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -30 206 -60 -30 209 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -27 201 -60 -25 204 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 208 -60 -39 208 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -27 205 -41 -24 205 -41 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 209 -41 -28 209 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -32 203 -41 -31 206 -41 minecraft:iron_ore
execute if score #zs room matches 5 run fill -37 206 -41 -37 206 -41 minecraft:copper_ore
execute if score #zs room matches 5 run fill -29 202 -41 -25 203 -41 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 208 -41 -27 210 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -17 207 -60 -12 208 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -13 201 -60 -8 202 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill -18 208 -60 -13 210 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -20 202 -36 -20 204 -32 minecraft:andesite
execute if score #zs room matches 5 run fill -20 204 -38 -20 206 -38 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 208 -37 -20 210 -32 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 208 -35 -1 209 -30 minecraft:andesite
execute if score #zs room matches 5 run fill -1 203 -30 -1 203 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 206 -37 -1 209 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -13 203 -21 -10 204 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -8 201 -21 -8 201 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -18 210 -21 -18 210 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 204 -47 19 207 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 19 208 -56 19 210 -56 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 19 204 -50 19 204 -45 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 19 205 -56 19 207 -53 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 -60 19 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 1 202 -60 4 203 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill 16 204 -60 19 204 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 210 -60 2 210 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 5 202 -60 8 204 -60 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 205 -60 10 205 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 12 208 -41 17 210 -41 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 16 204 -41 18 205 -41 minecraft:coal_ore
execute if score #zs room matches 5 run fill 2 210 -41 2 210 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 1 206 -41 1 209 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 11 202 -41 11 202 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -41 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -60 -1 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -59 -1 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -2 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 3 201 -59 3 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 -59 11 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -58 2 201 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 -57 -3 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 -56 -4 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 -56 0 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -56 4 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 -56 10 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 -55 -5 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -1 201 -55 1 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 -55 9 201 -55 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 -54 -5 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 -54 1 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -53 1 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 -52 -32 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 -52 2 201 -52 minecraft:tuff
execute if score #zs room matches 5 run fill -2 201 -50 0 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 -49 -20 201 -49 minecraft:tuff
execute if score #zs room matches 5 run fill -3 201 -49 -3 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 -48 -24 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -48 -19 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -48 -4 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -47 -26 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -47 -18 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -46 -27 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -45 -29 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -45 -3 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -44 -28 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -44 -17 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -44 -5 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -43 -27 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -43 -18 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -42 -19 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -42 -7 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -41 -20 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -41 -1 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -40 -2 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -29 -14 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -28 -13 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -27 -16 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -26 -17 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -59 10 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 -59 10 202 -57 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -56 9 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 -56 9 202 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -55 -2 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -55 -2 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 -54 -1 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -1 202 -54 -1 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -53 0 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 0 202 -53 0 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -51 -33 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -33 202 -51 -33 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -50 -3 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -50 -3 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -49 -4 201 -49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -49 -4 202 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -48 -20 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 202 -48 -20 202 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -47 -22 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -25 202 -47 -22 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -47 -19 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -20 202 -47 -19 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -46 -23 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 -46 -23 202 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -46 -18 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -46 -18 202 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -45 -24 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 -45 -24 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -45 -18 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -45 -18 202 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -44 -27 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -27 202 -44 -27 202 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -44 -23 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 202 -44 -23 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -44 -19 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -44 -19 202 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -43 -22 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 202 -43 -22 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -43 -20 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -20 202 -43 -20 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -42 -21 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -21 202 -42 -21 202 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -28 -16 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -28 -16 202 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -27 -17 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -27 -17 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -26 -18 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -26 -18 202 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -24 -18 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -24 -18 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -32 201 -51 -32 201 -51 minecraft:deepslate
execute if score #zs room matches 6 run fill -32 202 -51 -32 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -34 201 -51 -34 201 -51 minecraft:stone
execute if score #zs room matches 6 run fill -34 202 -51 -34 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -47 -21 202 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -21 203 -47 -21 203 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -46 -22 202 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 203 -46 -22 203 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -46 -20 202 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -20 203 -46 -20 203 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -45 -23 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 203 -45 -23 203 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -45 -19 202 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 203 -45 -19 203 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -24 -19 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 203 -24 -19 203 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -50 -34 202 -47 minecraft:deepslate
execute if score #zs room matches 6 run fill -35 203 -50 -34 203 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -50 -30 202 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill -30 203 -50 -30 203 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -46 -31 202 -45 minecraft:deepslate
execute if score #zs room matches 6 run fill -33 203 -46 -31 203 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -50 -31 202 -47 minecraft:stone
execute if score #zs room matches 6 run fill -33 203 -50 -31 203 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -48 -30 202 -45 minecraft:stone
execute if score #zs room matches 6 run fill -30 203 -48 -30 203 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 -46 -34 202 -45 minecraft:stone
execute if score #zs room matches 6 run fill -35 203 -46 -34 203 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -59 -1 205 -59 minecraft:stone
execute if score #zs room matches 6 run fill -3 206 -59 -1 206 -59 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -29 -10 205 -28 minecraft:stone
execute if score #zs room matches 6 run fill -11 206 -29 -10 206 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 -49 17 206 -47 minecraft:deepslate
execute if score #zs room matches 6 run fill 17 207 -49 17 207 -47 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 -49 18 206 -47 minecraft:stone
execute if score #zs room matches 6 run fill 18 207 -49 18 207 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -56 -32 207 -55 minecraft:stone
execute if score #zs room matches 6 run fill -33 208 -56 -32 208 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -46 -16 207 -45 minecraft:stone
execute if score #zs room matches 6 run fill -17 208 -46 -16 208 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 4 186 -53 9 199 -41 minecraft:deepslate
execute if score #zs room matches 7 run fill -1 186 -48 5 199 -43 minecraft:deepslate
execute if score #zs room matches 8 run fill 5 186 -52 8 186 -42 minecraft:deepslate
execute if score #zs room matches 8 run fill 5 187 -52 8 188 -42 minecraft:lava
execute if score #zs room matches 8 run fill 5 189 -52 8 201 -42 minecraft:air
execute if score #zs room matches 8 run fill 0 186 -47 4 186 -44 minecraft:deepslate
execute if score #zs room matches 8 run fill 0 187 -47 4 188 -44 minecraft:lava
execute if score #zs room matches 8 run fill 0 189 -47 4 201 -44 minecraft:air
execute if score #zs room matches 8 positioned 15 201 -52 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 8 positioned -17 201 -54 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned -17 201 -34 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -8 201 -34 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 8 positioned -21 202 -49 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -22 201 -52 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned -26 201 -51 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned -6 201 -37 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned -35 204 -48 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned -13 201 -36 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned -13 201 -45 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned -9 201 -27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -18 203 -24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 9 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 7 203 -59 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -30 201 -55 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -5 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -5 202 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -31 201 -58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -12 201 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -30 201 -59 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -18 201 -50 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -10 201 -32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -34 201 -57 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 18 203 -58 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -19 206 -23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 18 203 -55 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -39 203 -50 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -2 203 -30 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -5 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -19 206 -24 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 15 203 -59 minecraft:wall_torch[facing=south]
return 9
