# 구역 건설 (levelup2_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 19 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -39 19 208 -22 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -39 19 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -39 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -39 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 25 200 -11 29 200 -10 minecraft:cobblestone
execute if score #zs room matches 5 run fill 17 200 -28 19 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 22 200 -33 24 200 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 200 -39 17 200 -36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 15 200 -32 16 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 26 200 -29 29 200 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 204 -35 0 207 -32 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 -38 0 210 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 201 -39 0 203 -34 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 210 -27 0 210 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 -40 17 201 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 10 202 -40 15 202 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 8 203 -40 10 206 -40 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 203 -40 5 205 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 15 209 -40 15 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 16 207 -40 18 207 -40 minecraft:iron_ore
execute if score #zs room matches 5 run fill 12 205 -21 17 205 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 13 209 -21 13 210 -21 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 204 -21 3 206 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 9 205 -21 14 208 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 206 -21 19 209 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 209 -26 39 210 -21 minecraft:andesite
execute if score #zs room matches 5 run fill 39 208 -27 39 210 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 205 -39 39 208 -36 minecraft:andesite
execute if score #zs room matches 5 run fill 39 208 -24 39 209 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 22 205 -40 27 206 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 35 204 -40 35 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 24 203 -40 27 206 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 210 -8 20 210 -6 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -2 20 210 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 206 -9 20 206 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 206 -13 20 207 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 207 -13 20 208 -11 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 202 -18 20 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 28 206 -1 31 208 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 23 204 -1 28 207 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 33 206 -1 36 209 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 59 207 -8 59 208 -6 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 203 -10 59 204 -7 minecraft:andesite
execute if score #zs room matches 5 run fill 59 201 -7 59 201 -2 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 -10 59 209 -6 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 208 -10 59 209 -6 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 201 -16 59 202 -12 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 42 209 -20 45 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 49 202 -20 51 203 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 48 209 -20 48 210 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 206 -1 49 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 43 202 -1 47 203 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 51 208 -1 54 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -40 19 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -21 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -39 19 210 -22 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -39 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 32 201 -39 32 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -37 31 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -36 32 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -35 34 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -34 35 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -33 38 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -32 36 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -27 6 201 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -26 36 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -25 34 201 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -24 3 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -24 27 201 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -24 37 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -23 3 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -22 26 201 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -21 23 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 -20 22 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -19 21 201 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 57 201 -19 57 201 -18 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 -18 58 201 -17 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -17 54 201 -17 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -16 31 201 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -16 53 201 -16 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 -15 52 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -14 30 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -13 29 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -12 28 201 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -12 53 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 -11 54 201 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 -11 58 201 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 -10 53 201 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 -10 57 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -9 40 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -9 46 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -8 37 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -8 42 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -7 35 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -7 43 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -5 34 201 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -4 43 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -3 44 201 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -39 34 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -39 34 202 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -39 38 201 -39 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 202 -39 38 202 -39 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -38 33 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -38 33 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -37 32 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 202 -37 32 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -36 34 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 34 202 -36 34 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -35 35 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 -35 35 202 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -35 38 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 202 -35 38 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -34 37 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -34 37 202 -34 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -33 36 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -33 36 202 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -23 2 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 -23 2 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 -17 57 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 55 202 -17 57 202 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 -16 54 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 54 202 -16 54 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 -16 58 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 58 202 -16 58 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 -15 53 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 53 202 -15 53 202 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -13 41 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 41 202 -13 41 202 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -10 45 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 202 -10 45 202 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -14 41 201 -14 minecraft:deepslate
execute if score #zs room matches 6 run fill 41 202 -14 41 202 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -12 41 201 -12 minecraft:stone
execute if score #zs room matches 6 run fill 41 202 -12 41 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -10 44 201 -10 minecraft:stone
execute if score #zs room matches 6 run fill 44 202 -10 44 202 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -10 46 201 -10 minecraft:stone
execute if score #zs room matches 6 run fill 46 202 -10 46 202 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -39 37 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 203 -39 37 203 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -38 34 202 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 34 203 -38 34 203 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -38 38 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 203 -38 38 203 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -35 37 202 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 203 -35 37 203 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -13 40 202 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 40 203 -13 40 203 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -15 47 202 -13 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 203 -15 47 203 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -14 40 202 -14 minecraft:deepslate
execute if score #zs room matches 6 run fill 40 203 -14 40 203 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -12 44 202 -11 minecraft:deepslate
execute if score #zs room matches 6 run fill 42 203 -12 44 203 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -15 44 202 -13 minecraft:stone
execute if score #zs room matches 6 run fill 42 203 -15 44 203 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 -15 48 202 -11 minecraft:stone
execute if score #zs room matches 6 run fill 48 203 -15 48 203 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -12 40 202 -12 minecraft:stone
execute if score #zs room matches 6 run fill 40 203 -12 40 203 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -12 47 202 -11 minecraft:stone
execute if score #zs room matches 6 run fill 45 203 -12 47 203 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 39 201 -14 39 203 -13 minecraft:deepslate
execute if score #zs room matches 6 run fill 39 204 -14 39 204 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -12 38 203 -12 minecraft:deepslate
execute if score #zs room matches 6 run fill 34 204 -12 38 204 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -15 39 203 -15 minecraft:stone
execute if score #zs room matches 6 run fill 34 204 -15 39 204 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -14 38 203 -13 minecraft:stone
execute if score #zs room matches 6 run fill 34 204 -14 38 204 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 39 201 -12 39 203 -12 minecraft:stone
execute if score #zs room matches 6 run fill 39 204 -12 39 204 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -28 16 206 -28 minecraft:deepslate
execute if score #zs room matches 6 run fill 15 207 -28 16 207 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -6 52 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill 52 207 -6 52 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 -5 51 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill 51 207 -5 51 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 -5 53 206 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill 53 207 -5 53 207 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 -29 16 206 -29 minecraft:stone
execute if score #zs room matches 6 run fill 15 207 -29 16 207 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -4 52 206 -4 minecraft:stone
execute if score #zs room matches 6 run fill 52 207 -4 52 207 -4 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -19 53 207 -19 minecraft:deepslate
execute if score #zs room matches 6 run fill 52 208 -19 53 208 -19 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 -11 24 207 -10 minecraft:deepslate
execute if score #zs room matches 6 run fill 23 208 -11 24 208 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -5 45 207 -5 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 208 -5 45 208 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -4 44 207 -4 minecraft:deepslate
execute if score #zs room matches 6 run fill 44 208 -4 44 208 -4 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 -19 56 207 -18 minecraft:stone
execute if score #zs room matches 6 run fill 54 208 -19 56 208 -18 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 -18 53 207 -18 minecraft:stone
execute if score #zs room matches 6 run fill 52 208 -18 53 208 -18 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -6 44 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 44 208 -6 44 208 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -5 43 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 43 208 -5 43 208 -5 minecraft:tuff
execute if score #zs room matches 6 positioned 37 204 -37 run function rlk:room/prop/m_work
execute if score #zs room matches 6 positioned 22 201 -33 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 53 201 -9 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 6 positioned 28 202 -17 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 6 positioned 30 202 -23 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 6 positioned 15 201 -39 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 32 201 -11 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 49 201 -12 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 6 positioned 22 201 -39 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 6 positioned 31 202 -20 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 32 201 -7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 33 202 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 30 201 -11 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 10 201 -38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 39 205 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 36 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 9 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 30 202 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 29 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 25 202 -18 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 run setblock 38 203 -24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 49 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 38 203 -32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 1 205 -23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 58 203 -4 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 2 205 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 15 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 9 203 -39 minecraft:wall_torch[facing=south]
return 7
