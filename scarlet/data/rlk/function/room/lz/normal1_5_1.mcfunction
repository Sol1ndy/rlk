# 구역 건설 (normal1_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -20 -42 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -20 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -59 201 0 -42 208 18 minecraft:air
execute if score #zs room matches 4 run fill -59 209 0 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 5 run fill -40 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -44 200 -6 -42 200 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill -46 200 -12 -43 200 -11 minecraft:cobblestone
execute if score #zs room matches 5 run fill -53 200 -15 -50 200 -14 minecraft:gravel
execute if score #zs room matches 5 run fill -48 200 -23 -47 200 -21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -31 200 -24 -28 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -49 200 12 -47 200 13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -26 200 -25 -23 200 -24 minecraft:gravel
execute if score #zs room matches 5 run fill -58 200 -10 -57 200 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill -56 200 -33 -52 200 -31 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 -31 -37 200 -29 minecraft:cobblestone
execute if score #zs room matches 5 run fill -48 200 -34 -47 200 -31 minecraft:gravel
execute if score #zs room matches 5 run fill -60 208 -30 -60 210 -26 minecraft:iron_ore
execute if score #zs room matches 6 run fill -60 210 -24 -60 210 -21 minecraft:andesite
execute if score #zs room matches 6 run fill -60 201 -27 -60 204 -24 minecraft:copper_ore
execute if score #zs room matches 6 run fill -60 203 -27 -60 205 -23 minecraft:cobblestone
execute if score #zs room matches 6 run fill -55 201 -40 -52 201 -40 minecraft:andesite
execute if score #zs room matches 6 run fill -59 207 -40 -56 208 -40 minecraft:copper_ore
execute if score #zs room matches 6 run fill -45 201 -40 -44 201 -40 minecraft:cobblestone
execute if score #zs room matches 6 run fill -47 209 -40 -45 210 -40 minecraft:cobblestone
execute if score #zs room matches 6 run fill -58 207 -40 -53 210 -40 minecraft:andesite
execute if score #zs room matches 6 run fill -60 205 -17 -60 207 -14 minecraft:cobblestone
execute if score #zs room matches 6 run fill -60 205 -11 -60 205 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -60 205 -7 -60 208 -2 minecraft:copper_ore
execute if score #zs room matches 6 run fill -60 201 -15 -60 202 -12 minecraft:deepslate
execute if score #zs room matches 6 run fill -60 203 -7 -60 204 -6 minecraft:andesite
execute if score #zs room matches 6 run fill -41 207 -15 -41 207 -15 minecraft:deepslate
execute if score #zs room matches 6 run fill -41 210 -16 -41 210 -11 minecraft:deepslate
execute if score #zs room matches 6 run fill -41 202 -14 -41 204 -11 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -41 205 -15 -41 206 -13 minecraft:deepslate
execute if score #zs room matches 6 run fill -60 202 15 -60 203 17 minecraft:deepslate
execute if score #zs room matches 6 run fill -60 204 8 -60 206 12 minecraft:iron_ore
execute if score #zs room matches 6 run fill -60 201 6 -60 202 11 minecraft:cobblestone
execute if score #zs room matches 6 run fill -60 208 12 -60 210 16 minecraft:deepslate
execute if score #zs room matches 6 run fill -60 204 4 -60 206 8 minecraft:cobblestone
execute if score #zs room matches 6 run fill -60 203 13 -60 205 13 minecraft:cobblestone
execute if score #zs room matches 6 run fill -41 201 3 -41 201 5 minecraft:andesite
execute if score #zs room matches 6 run fill -41 201 11 -41 201 13 minecraft:cobblestone
execute if score #zs room matches 6 run fill -41 207 8 -41 207 13 minecraft:tuff
execute if score #zs room matches 6 run fill -41 201 5 -41 201 7 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -46 208 19 -43 210 19 minecraft:copper_ore
execute if score #zs room matches 6 run fill -55 207 19 -50 210 19 minecraft:copper_ore
execute if score #zs room matches 6 run fill -53 201 19 -51 201 19 minecraft:andesite
execute if score #zs room matches 6 run fill -42 208 19 -41 210 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill -46 203 19 -45 205 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill -21 201 -25 -21 201 -25 minecraft:coal_ore
execute if score #zs room matches 6 run fill -21 202 -30 -21 202 -30 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -21 201 -38 -21 202 -37 minecraft:deepslate
execute if score #zs room matches 6 run fill -21 205 -28 -21 206 -28 minecraft:coal_ore
execute if score #zs room matches 6 run fill -40 208 -40 -39 208 -40 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 207 -40 -34 207 -40 minecraft:coal_ore
execute if score #zs room matches 6 run fill -25 210 -40 -25 210 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -40 -22 201 -40 minecraft:iron_ore
execute if score #zs room matches 6 run fill -39 210 -40 -36 210 -40 minecraft:deepslate
execute if score #zs room matches 6 run fill -34 201 -21 -34 201 -21 minecraft:andesite
execute if score #zs room matches 6 run fill -40 202 -21 -39 202 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -32 205 -21 -28 207 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -30 206 -21 -30 208 -21 minecraft:cobblestone
execute if score #zs room matches 6 run fill -32 202 -21 -31 203 -21 minecraft:tuff
execute if score #zs room matches 6 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -39 -41 210 -21 minecraft:air
execute if score #zs room matches 6 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 -20 -42 210 -1 minecraft:air
execute if score #zs room matches 6 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 0 -42 210 18 minecraft:air
execute if score #zs room matches 6 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -42 201 -39 -41 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -38 -49 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -38 -43 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -38 -31 201 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -37 -53 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 -37 -48 201 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -37 -42 201 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -37 -32 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -36 -54 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -36 -48 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -36 -44 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -35 -49 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -40 201 -35 -34 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -34 -41 201 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -33 201 -33 -33 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -41 201 -30 -41 201 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -28 -58 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -57 201 -26 -55 201 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -25 -52 201 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -24 -51 201 -23 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -22 -51 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -21 -52 201 -19 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -20 -53 201 -20 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -9 -50 201 -4 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -8 -53 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 -8 -49 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -8 -47 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -57 201 -7 -54 201 -7 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 -7 -48 201 -3 minecraft:tuff
execute if score #zs room matches 6 run fill -46 201 -7 -46 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -6 -56 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -6 -54 201 -6 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -5 -58 201 -4 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -3 -59 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -3 -50 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -3 -45 201 -1 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -2 -58 201 -2 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -2 -52 201 1 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -2 -44 201 1 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -1 -51 201 -1 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -1 -43 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill -56 201 0 -56 201 1 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 0 -53 201 3 minecraft:tuff
execute if score #zs room matches 6 run fill -55 201 1 -55 201 1 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 1 -42 201 3 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 3 -52 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 3 -44 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 4 -53 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 5 -51 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 5 -45 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 6 -49 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 6 -46 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 7 -48 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill -49 201 8 -49 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 8 -47 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill -40 201 -39 -35 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -40 202 -39 -35 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -34 201 -38 -34 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -34 202 -38 -34 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -52 201 -37 -50 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -52 202 -37 -50 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -41 201 -37 -41 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -41 202 -37 -41 202 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -53 201 -36 -53 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -53 202 -36 -53 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -49 201 -36 -49 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -49 202 -36 -49 202 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -42 201 -35 -42 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -42 202 -35 -42 202 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -26 -58 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -59 202 -26 -58 202 -26 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -25 -59 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -59 202 -25 -59 202 -25 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 -25 -55 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -57 202 -25 -55 202 -25 minecraft:tuff
execute if score #zs room matches 7 run fill -54 201 -24 -53 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -54 202 -24 -53 202 -24 minecraft:tuff
execute if score #zs room matches 7 run fill -53 201 -23 -53 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -53 202 -23 -53 202 -21 minecraft:tuff
execute if score #zs room matches 7 run fill -52 201 -22 -52 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -52 202 -22 -52 202 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -21 -54 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -59 202 -21 -54 202 -21 minecraft:tuff
execute if score #zs room matches 7 run fill -55 201 -6 -55 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -55 202 -6 -55 202 0 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 -5 -56 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -57 202 -5 -56 202 -2 minecraft:tuff
execute if score #zs room matches 7 run fill -54 201 -5 -53 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -54 202 -5 -53 202 -1 minecraft:tuff
execute if score #zs room matches 7 run fill -58 201 -3 -58 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -58 202 -3 -58 202 -3 minecraft:tuff
execute if score #zs room matches 7 run fill -52 201 -3 -52 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -52 202 -3 -52 202 -3 minecraft:tuff
execute if score #zs room matches 7 run fill -48 201 -2 -48 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -48 202 -2 -48 202 6 minecraft:tuff
execute if score #zs room matches 7 run fill -56 201 -1 -56 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -56 202 -1 -56 202 -1 minecraft:tuff
execute if score #zs room matches 7 run fill -50 201 -1 -49 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -50 202 -1 -49 202 5 minecraft:tuff
execute if score #zs room matches 7 run fill -47 201 -1 -46 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -47 202 -1 -46 202 5 minecraft:tuff
execute if score #zs room matches 7 run fill -51 201 0 -51 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -51 202 0 -51 202 4 minecraft:tuff
execute if score #zs room matches 7 run fill -45 201 0 -45 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -45 202 0 -45 202 4 minecraft:tuff
execute if score #zs room matches 7 run fill -52 201 2 -52 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -52 202 2 -52 202 2 minecraft:tuff
execute if score #zs room matches 7 run fill -44 201 2 -44 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -44 202 2 -44 202 2 minecraft:tuff
execute if score #zs room matches 7 run fill -58 201 -25 -58 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -58 203 -25 -58 203 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -24 -59 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -59 203 -24 -59 203 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 -24 -55 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -57 203 -24 -55 203 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -54 201 -23 -54 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill -54 203 -23 -54 203 -22 minecraft:tuff
execute if score #zs room matches 7 run fill -45 201 -37 -45 206 -37 minecraft:deepslate
execute if score #zs room matches 7 run fill -45 207 -37 -45 207 -37 minecraft:tuff
execute if score #zs room matches 7 run fill -32 201 -30 -31 206 -29 minecraft:deepslate
execute if score #zs room matches 7 run fill -32 207 -30 -31 207 -29 minecraft:tuff
execute if score #zs room matches 7 run fill -46 201 -37 -46 206 -36 minecraft:stone
execute if score #zs room matches 7 run fill -46 207 -37 -46 207 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -45 201 -36 -45 206 -36 minecraft:stone
execute if score #zs room matches 7 run fill -45 207 -36 -45 207 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -56 201 -37 -55 207 -37 minecraft:deepslate
execute if score #zs room matches 7 run fill -56 208 -37 -55 208 -37 minecraft:tuff
execute if score #zs room matches 7 run fill -49 201 -9 -49 207 -9 minecraft:deepslate
execute if score #zs room matches 7 run fill -49 208 -9 -49 208 -9 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 0 -58 207 1 minecraft:deepslate
execute if score #zs room matches 7 run fill -59 208 0 -58 208 1 minecraft:tuff
execute if score #zs room matches 7 run fill -54 201 6 -54 207 7 minecraft:deepslate
execute if score #zs room matches 7 run fill -54 208 6 -54 208 7 minecraft:tuff
execute if score #zs room matches 7 run fill -34 201 -39 -29 207 -39 minecraft:stone
execute if score #zs room matches 7 run fill -34 208 -39 -29 208 -39 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 -36 -55 207 -36 minecraft:stone
execute if score #zs room matches 7 run fill -57 208 -36 -55 208 -36 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 -35 -56 207 -35 minecraft:stone
execute if score #zs room matches 7 run fill -57 208 -35 -56 208 -35 minecraft:tuff
execute if score #zs room matches 7 run fill -29 201 -32 -28 207 -31 minecraft:stone
execute if score #zs room matches 7 run fill -29 208 -32 -28 208 -31 minecraft:tuff
execute if score #zs room matches 7 run fill -48 201 -10 -48 207 -8 minecraft:stone
execute if score #zs room matches 7 run fill -48 208 -10 -48 208 -8 minecraft:tuff
execute if score #zs room matches 7 run fill -47 201 -9 -47 207 -9 minecraft:stone
execute if score #zs room matches 7 run fill -47 208 -9 -47 208 -9 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 -1 -57 207 -1 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 -1 -57 208 -1 minecraft:tuff
execute if score #zs room matches 7 run fill -57 201 0 -57 207 3 minecraft:stone
execute if score #zs room matches 7 run fill -57 208 0 -57 208 3 minecraft:tuff
execute if score #zs room matches 7 run fill -59 201 2 -58 207 3 minecraft:stone
execute if score #zs room matches 7 run fill -59 208 2 -58 208 3 minecraft:tuff
execute if score #zs room matches 7 run fill -55 201 6 -55 207 7 minecraft:stone
execute if score #zs room matches 7 run fill -55 208 6 -55 208 7 minecraft:tuff
execute if score #zs room matches 7 positioned -50 201 18 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 7 positioned -41 201 -27 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 7 positioned -47 203 1 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -39 201 -32 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned -50 201 15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned -53 202 -7 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 7 positioned -51 203 0 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -42 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -53 203 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -53 201 -31 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned -54 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -27 201 -30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -47 202 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -50 201 -10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned -54 202 2 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned -53 201 -33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -23 201 -26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 run setblock -42 203 5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -42 203 15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -59 203 -32 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -59 204 -2 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock -22 203 -24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -42 203 -12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -42 203 -20 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -42 203 0 minecraft:wall_torch[facing=west]
return 8
