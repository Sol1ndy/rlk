# 구역 건설 (normal18_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 39 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -39 39 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -39 39 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 39 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -20 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 -26 32 200 -23 minecraft:cobblestone
execute if score #zs room matches 5 run fill 45 200 -18 46 200 -16 minecraft:gravel
execute if score #zs room matches 5 run fill 55 200 -6 56 200 -4 minecraft:gravel
execute if score #zs room matches 5 run fill 31 200 -29 35 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 -17 34 200 -16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 44 200 -39 48 200 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 -31 20 204 -28 minecraft:iron_ore
execute if score #zs room matches 5 run fill 20 205 -39 20 205 -39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 205 -30 20 207 -27 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 -39 20 210 -34 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 -25 20 210 -25 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 24 207 -40 26 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 39 202 -40 39 203 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 -40 35 210 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 29 209 -40 33 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 20 203 -8 20 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 20 204 -17 20 205 -12 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 -15 20 209 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 203 -2 20 204 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 -14 20 208 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 206 -16 20 209 -13 minecraft:iron_ore
execute if score #zs room matches 5 run fill 31 207 -1 36 210 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 23 202 -1 26 203 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 34 210 -1 39 210 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 23 209 -1 27 209 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -34 59 210 -32 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 201 -37 59 203 -34 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 -27 59 208 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 59 201 -39 59 204 -38 minecraft:andesite
execute if score #zs room matches 5 run fill 59 206 -30 59 209 -30 minecraft:deepslate
execute if score #zs room matches 5 run fill 43 207 -40 46 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 56 207 -40 58 207 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 43 203 -40 46 204 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 46 209 -40 48 209 -40 minecraft:andesite
execute if score #zs room matches 5 run fill 53 209 -40 58 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 -16 59 210 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 59 202 -10 59 204 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 209 -6 59 209 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 59 207 -15 59 210 -11 minecraft:copper_ore
execute if score #zs room matches 5 run fill 59 208 -4 59 209 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill 52 201 -1 52 204 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 209 -1 59 210 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 41 204 -1 42 207 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 41 206 -1 41 209 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 51 206 -1 55 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 209 -1 54 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 39 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -39 39 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 21 201 -39 27 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -39 29 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -39 37 201 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -37 30 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -37 36 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -36 31 201 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -36 35 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -32 30 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -31 48 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -30 49 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -29 42 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -29 48 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -28 41 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -25 44 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -25 48 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -24 45 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -24 47 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -23 46 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -21 35 201 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -20 35 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -15 43 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -14 43 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -13 34 201 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -12 33 201 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -12 41 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 -12 46 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -11 32 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -11 40 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 -11 48 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -10 31 201 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 37 201 -10 39 201 -10 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -10 42 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 -10 48 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -9 30 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -9 39 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 -9 49 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 -8 38 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -6 37 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -6 47 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 -39 30 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 -39 30 202 -38 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -39 36 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -39 36 202 -38 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -37 31 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 -37 31 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -37 35 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 -37 35 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -36 34 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 202 -36 34 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -31 31 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 -31 31 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -29 47 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 -29 47 202 -26 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -28 42 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 202 -28 42 202 -26 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 -28 48 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 48 202 -28 48 202 -26 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -25 47 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 202 -25 47 202 -25 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -24 46 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 46 202 -24 46 202 -24 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -14 41 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -14 41 202 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 -13 35 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 -13 35 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 -12 34 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 34 202 -12 34 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -12 40 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -12 40 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -11 33 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 -11 33 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -11 39 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -11 39 202 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -10 32 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 202 -10 32 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -10 36 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 -10 36 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -10 47 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 -10 47 202 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -9 31 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 -9 31 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 37 201 -9 37 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 37 202 -9 37 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 -8 45 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 -8 45 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -32 31 201 -32 minecraft:stone
execute if score #zs room matches 6 run fill 31 202 -32 31 202 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -30 31 201 -30 minecraft:stone
execute if score #zs room matches 6 run fill 31 202 -30 31 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 -39 35 202 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 203 -39 35 203 -38 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -37 34 202 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 32 203 -37 34 203 -37 minecraft:tuff
execute if score #zs room matches 6 run fill 39 201 -35 39 202 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill 39 203 -35 39 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -34 38 202 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill 36 203 -34 38 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 -34 41 202 -33 minecraft:deepslate
execute if score #zs room matches 6 run fill 40 203 -34 41 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 -32 35 202 -30 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 203 -32 35 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 -32 46 202 -30 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 203 -32 46 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 39 201 -30 41 202 -30 minecraft:deepslate
execute if score #zs room matches 6 run fill 39 203 -30 41 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -35 38 202 -35 minecraft:stone
execute if score #zs room matches 6 run fill 32 203 -35 38 203 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -34 35 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 32 203 -34 35 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -34 46 202 -33 minecraft:stone
execute if score #zs room matches 6 run fill 42 203 -34 46 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 -32 32 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 32 203 -32 32 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -32 44 202 -31 minecraft:stone
execute if score #zs room matches 6 run fill 36 203 -32 44 203 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 -30 38 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 36 203 -30 38 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 -30 44 202 -30 minecraft:stone
execute if score #zs room matches 6 run fill 42 203 -30 44 203 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 -16 50 206 -15 minecraft:stone
execute if score #zs room matches 6 run fill 49 207 -16 50 207 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 -15 48 206 -14 minecraft:stone
execute if score #zs room matches 6 run fill 48 207 -15 48 207 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 -14 49 206 -14 minecraft:stone
execute if score #zs room matches 6 run fill 49 207 -14 49 207 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 -25 29 207 -24 minecraft:deepslate
execute if score #zs room matches 6 run fill 28 208 -25 29 208 -24 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -8 47 207 -7 minecraft:deepslate
execute if score #zs room matches 6 run fill 46 208 -8 47 208 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 51 186 -40 59 199 -36 minecraft:deepslate
execute if score #zs room matches 7 run fill 52 186 -37 59 199 -31 minecraft:deepslate
execute if score #zs room matches 7 run fill 51 186 -34 53 199 -27 minecraft:deepslate
execute if score #zs room matches 8 run fill 52 186 -32 56 199 -27 minecraft:deepslate
execute if score #zs room matches 8 run fill 51 186 -25 56 199 -20 minecraft:deepslate
execute if score #zs room matches 8 run fill 52 186 -39 58 186 -37 minecraft:deepslate
execute if score #zs room matches 8 run fill 52 187 -39 58 188 -37 minecraft:lava
execute if score #zs room matches 8 run fill 52 189 -39 58 201 -37 minecraft:air
execute if score #zs room matches 8 run fill 53 186 -36 58 186 -32 minecraft:deepslate
execute if score #zs room matches 8 run fill 53 187 -36 58 188 -32 minecraft:lava
execute if score #zs room matches 8 run fill 53 189 -36 58 201 -32 minecraft:air
execute if score #zs room matches 8 run fill 52 186 -33 52 186 -28 minecraft:deepslate
execute if score #zs room matches 8 run fill 52 187 -33 52 188 -28 minecraft:lava
execute if score #zs room matches 8 run fill 52 189 -33 52 201 -28 minecraft:air
execute if score #zs room matches 8 run fill 53 186 -31 55 186 -28 minecraft:deepslate
execute if score #zs room matches 8 run fill 53 187 -31 55 188 -28 minecraft:lava
execute if score #zs room matches 9 run fill 53 189 -31 55 201 -28 minecraft:air
execute if score #zs room matches 9 run fill 52 186 -24 55 186 -21 minecraft:deepslate
execute if score #zs room matches 9 run fill 52 187 -24 55 188 -21 minecraft:lava
execute if score #zs room matches 9 run fill 52 189 -24 55 201 -21 minecraft:air
execute if score #zs room matches 9 positioned 30 202 -6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 37 203 -14 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 35 204 -33 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 55 201 -6 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 39 201 -5 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 33 201 -5 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 58 201 -28 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 55 201 -13 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 58 201 -19 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 52 201 -4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 23 201 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 45 202 -22 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 29 201 -19 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned 47 201 -13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 56 201 -39 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 23 201 -34 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 34 203 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 53 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 39 202 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 21 201 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 33 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 45 202 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 36 201 -26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 36 204 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 46 204 -33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 57 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 run setblock 50 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 35 206 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 58 203 -31 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 58 203 -20 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 58 203 -26 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -20 minecraft:wall_torch[facing=east]
return 10
