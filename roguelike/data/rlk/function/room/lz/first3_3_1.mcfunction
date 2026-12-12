# 구역 건설 (first3_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -59 -2 208 -41 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -59 -2 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 -40 -1 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -40 -1 208 -21 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -40 -1 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 3 run fill -19 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 5 run fill 0 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 -41 -9 200 -40 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -11 200 -8 -9 200 -5 minecraft:gravel
execute if score #zs room matches 5 run fill -8 200 -41 -6 200 -40 minecraft:gravel
execute if score #zs room matches 5 run fill 7 200 -35 11 200 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 200 -38 9 200 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill -9 200 -33 -5 200 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 200 -43 -13 200 -41 minecraft:gravel
execute if score #zs room matches 5 run fill -8 200 -3 -5 200 -2 minecraft:deepslate
execute if score #zs room matches 5 run fill -12 200 -29 -11 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 7 200 -37 11 200 -35 minecraft:gravel
execute if score #zs room matches 5 run fill -20 209 -59 -20 210 -56 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 204 -43 -20 204 -43 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 205 -55 -20 206 -50 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 208 -43 -20 210 -43 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 201 -47 -20 201 -45 minecraft:andesite
execute if score #zs room matches 5 run fill -1 203 -53 -1 204 -48 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 202 -53 -1 204 -53 minecraft:tuff
execute if score #zs room matches 5 run fill -1 206 -58 -1 208 -55 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 210 -60 -14 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -12 210 -60 -11 210 -60 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -7 201 -60 -3 202 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -14 205 -60 -14 207 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -20 207 -23 -20 209 -22 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 205 -33 -20 207 -32 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 204 -30 -20 204 -27 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 208 -24 -20 210 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 202 -32 -20 205 -28 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 204 -13 -20 205 -8 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 205 -15 -20 207 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 209 -9 -20 210 -6 minecraft:andesite
execute if score #zs room matches 5 run fill -1 201 -12 -1 201 -8 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 201 -13 -1 201 -12 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 202 -13 -1 202 -12 minecraft:deepslate
execute if score #zs room matches 5 run fill -4 203 -1 -1 203 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill -10 206 -1 -9 206 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -6 201 -1 -4 204 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -19 204 -1 -17 207 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 202 -1 -5 205 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 19 206 -29 19 209 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 19 205 -38 19 206 -37 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 -38 19 208 -35 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 204 -26 19 204 -23 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 206 -34 19 208 -29 minecraft:iron_ore
execute if score #zs room matches 5 run fill 11 210 -40 14 210 -40 minecraft:copper_ore
execute if score #zs room matches 5 run fill 9 205 -40 12 208 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 3 207 -40 8 209 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 207 -40 5 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 1 205 -40 1 206 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 9 204 -21 11 206 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 209 -21 15 210 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 206 -21 9 207 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 207 -21 15 210 -21 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -59 -2 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -40 -1 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -19 201 -59 -13 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 -58 -12 201 -57 minecraft:tuff
execute if score #zs room matches 5 run fill -19 201 -56 -14 201 -56 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 -56 -11 201 -54 minecraft:tuff
execute if score #zs room matches 5 run fill -17 201 -55 -14 201 -55 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -54 -12 201 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -52 -12 201 -52 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -51 -13 201 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -49 -15 201 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -48 -14 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -47 -16 201 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -46 -18 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -45 -17 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -39 -14 201 -39 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -38 -17 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -38 -12 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -37 -19 201 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -37 -11 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -37 0 201 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -36 -1 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -35 -12 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -35 -10 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -35 -3 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -34 -15 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -34 -2 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -33 -4 201 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -32 -19 201 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -32 6 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 -31 6 201 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -30 -17 201 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -30 -2 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -30 5 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -29 -16 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 -29 -1 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -29 3 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -28 2 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 -28 4 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -27 -15 201 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -26 -18 201 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -25 -12 201 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -24 -19 201 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -24 -12 201 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -23 -8 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -22 -6 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -21 -12 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -21 -5 201 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -20 -19 201 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -20 -13 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -20 -4 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -19 -16 201 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -19 -14 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -18 -15 201 -18 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -14 -13 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -13 -12 201 -12 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -13 -5 201 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -12 -9 201 -12 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -11 -8 201 -11 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -10 -8 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -8 -7 201 -8 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -7 -4 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -7 -2 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -6 -3 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -55 -18 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -55 -18 202 -54 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -54 -16 201 -48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 -54 -16 202 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -53 -18 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -53 -18 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -52 -15 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -15 202 -52 -15 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -49 -19 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -49 -19 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -38 -14 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -16 202 -38 -14 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -37 -17 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -37 -17 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -37 -12 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 -37 -12 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -36 -14 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -14 202 -36 -14 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -35 -18 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -35 -18 202 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -35 -15 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -15 202 -35 -15 202 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -34 -16 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -16 202 -34 -16 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 -34 -1 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -1 202 -34 -1 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 -33 -2 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -2 202 -33 -2 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -32 -17 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -32 -17 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 -32 0 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 0 202 -32 0 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -31 4 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 -31 4 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -30 3 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 -30 3 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 -29 2 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 -29 2 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -25 -15 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 -25 -15 202 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 -24 -18 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -18 202 -24 -18 202 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -24 -14 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -14 202 -24 -14 202 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -23 -19 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 -23 -19 202 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -23 -13 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 -23 -13 202 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -21 -7 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 -21 -7 202 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -20 -11 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -12 202 -20 -11 202 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -20 -6 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 -20 -6 202 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -19 -15 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -15 202 -19 -15 202 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -19 -12 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 -19 -12 202 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -18 -13 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 -18 -13 202 -17 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -14 -11 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -12 202 -14 -11 202 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -14 -5 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 -14 -5 202 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -13 -8 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 -13 -8 202 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -12 -7 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 202 -12 -7 202 -12 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -11 -7 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 -11 -7 202 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -10 -6 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 202 -10 -6 202 -8 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -9 -5 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 -9 -5 202 -8 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -8 -2 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 -8 -2 202 -8 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -7 -3 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -3 202 -7 -3 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -36 -15 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -16 203 -36 -15 203 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -35 -16 202 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 203 -35 -16 203 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -34 -17 202 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 203 -34 -17 203 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -20 -8 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 203 -20 -8 203 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -19 -11 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 203 -19 -11 203 -18 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -18 -12 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -12 203 -18 -12 203 -18 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -15 -11 202 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 203 -15 -11 203 -15 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -14 -2 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 203 -14 -2 203 -14 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 -13 -2 202 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -3 203 -13 -2 203 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -12 -4 202 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 203 -12 -4 203 -9 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -11 -5 202 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 203 -11 -5 203 -11 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 -10 -5 202 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 203 -10 -5 203 -10 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -19 -7 202 -19 minecraft:deepslate
execute if score #zs room matches 6 run fill -7 203 -19 -7 203 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -19 -2 202 -15 minecraft:stone
execute if score #zs room matches 6 run fill -6 203 -19 -2 203 -15 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 -18 -7 202 -15 minecraft:stone
execute if score #zs room matches 6 run fill -7 203 -18 -7 203 -15 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 -13 -4 202 -13 minecraft:stone
execute if score #zs room matches 6 run fill -4 203 -13 -4 203 -13 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 -12 -5 202 -12 minecraft:stone
execute if score #zs room matches 6 run fill -6 203 -12 -5 203 -12 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 -26 4 205 -25 minecraft:deepslate
execute if score #zs room matches 6 run fill 3 206 -26 4 206 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 -46 -13 205 -45 minecraft:stone
execute if score #zs room matches 6 run fill -14 206 -46 -13 206 -45 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 -30 9 205 -29 minecraft:stone
execute if score #zs room matches 6 run fill 8 206 -30 9 206 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 -52 -19 207 -51 minecraft:deepslate
execute if score #zs room matches 7 run fill -19 208 -52 -19 208 -51 minecraft:tuff
execute if score #zs room matches 7 run fill -13 201 -16 -13 207 -15 minecraft:deepslate
execute if score #zs room matches 7 run fill -13 208 -16 -13 208 -15 minecraft:tuff
execute if score #zs room matches 7 run fill -13 201 -56 -12 207 -55 minecraft:stone
execute if score #zs room matches 7 run fill -13 208 -56 -12 208 -55 minecraft:tuff
execute if score #zs room matches 7 run fill -19 201 -53 -19 207 -53 minecraft:stone
execute if score #zs room matches 7 run fill -19 208 -53 -19 208 -53 minecraft:tuff
execute if score #zs room matches 7 run fill -19 201 -50 -19 207 -50 minecraft:stone
execute if score #zs room matches 7 run fill -19 208 -50 -19 208 -50 minecraft:tuff
execute if score #zs room matches 7 run fill -12 201 -17 -11 207 -16 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -17 -11 208 -16 minecraft:tuff
execute if score #zs room matches 7 run fill -12 201 -15 -12 207 -15 minecraft:stone
execute if score #zs room matches 7 run fill -12 208 -15 -12 208 -15 minecraft:tuff
execute if score #zs room matches 7 run fill -7 186 -60 -1 199 -53 minecraft:deepslate
execute if score #zs room matches 7 run fill 12 186 -40 16 199 -30 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 186 -28 16 199 -21 minecraft:deepslate
execute if score #zs room matches 8 run fill -6 186 -59 -2 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill -6 187 -59 -2 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill -6 189 -59 -2 201 -54 minecraft:air
execute if score #zs room matches 9 run fill 13 186 -39 15 186 -31 minecraft:deepslate
execute if score #zs room matches 9 run fill 13 187 -39 15 188 -31 minecraft:lava
execute if score #zs room matches 9 run fill 13 189 -39 15 201 -31 minecraft:air
execute if score #zs room matches 9 run fill 13 186 -27 15 186 -22 minecraft:deepslate
execute if score #zs room matches 9 run fill 13 187 -27 15 188 -22 minecraft:lava
execute if score #zs room matches 9 run fill 13 189 -27 15 201 -22 minecraft:air
execute if score #zs room matches 9 positioned -1 203 -30 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -15 203 -23 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -3 201 -28 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -6 201 -37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 4 201 -36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -4 201 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -11 201 -9 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -13 202 -51 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -7 201 -40 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -9 201 -35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 0 201 -39 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 7 201 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -3 201 -46 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -4 204 -10 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -10 201 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 13 201 -31 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 10 201 -32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 6 201 -38 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -9 201 -41 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -14 201 -28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -8 201 -8 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -16 203 -49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 12 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -17 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 run setblock 17 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 18 203 -27 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 11 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -2 203 -4 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 18 203 -29 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -2 203 -42 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -19 203 -17 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 4 203 -22 minecraft:wall_torch[facing=north]
return 10
