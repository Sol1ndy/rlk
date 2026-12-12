# 구역 건설 (levelup9_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -41 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -39 -41 208 -22 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -39 -41 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -60 -21 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -21 208 -41 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -21 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 -40 -21 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -40 -22 208 -22 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -40 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 5 run fill -20 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -39 200 -35 -35 200 -33 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -22 200 -57 -21 200 -55 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 200 -46 -7 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 -36 -35 200 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 200 -34 -34 200 -31 minecraft:deepslate
execute if score #zs room matches 5 run fill -10 200 -47 -8 200 -44 minecraft:gravel
execute if score #zs room matches 5 run fill -41 200 -35 -38 200 -34 minecraft:gravel
execute if score #zs room matches 5 run fill -32 200 -57 -28 200 -54 minecraft:deepslate
execute if score #zs room matches 5 run fill -56 200 -34 -54 200 -32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -49 200 -32 -48 200 -29 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -60 202 -38 -60 205 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 209 -34 -60 210 -31 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 210 -35 -60 210 -34 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 206 -35 -60 206 -30 minecraft:tuff
execute if score #zs room matches 5 run fill -60 208 -34 -60 210 -30 minecraft:andesite
execute if score #zs room matches 5 run fill -60 210 -36 -60 210 -33 minecraft:coal_ore
execute if score #zs room matches 5 run fill -41 201 -40 -41 202 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -46 203 -40 -45 205 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -50 207 -40 -45 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -45 204 -21 -44 204 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill -57 203 -21 -52 205 -21 minecraft:coal_ore
execute if score #zs room matches 5 run fill -51 206 -21 -47 206 -21 minecraft:andesite
execute if score #zs room matches 5 run fill -47 208 -21 -43 209 -21 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -44 -40 203 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 201 -60 -40 203 -58 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 -59 -40 202 -57 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 208 -44 -40 208 -42 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 202 -48 -40 203 -47 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 -60 -33 201 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -24 202 -60 -23 202 -60 minecraft:andesite
execute if score #zs room matches 5 run fill -29 205 -60 -24 206 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -35 201 -60 -30 201 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -21 210 -32 -21 210 -28 minecraft:tuff
execute if score #zs room matches 5 run fill -21 201 -37 -21 203 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -21 204 -36 -21 207 -32 minecraft:iron_ore
execute if score #zs room matches 5 run fill -21 201 -22 -21 201 -22 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 202 -32 -21 202 -31 minecraft:andesite
execute if score #zs room matches 5 run fill -21 204 -40 -21 207 -39 minecraft:deepslate
execute if score #zs room matches 5 run fill -22 203 -21 -22 204 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -29 210 -21 -26 210 -21 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 207 -21 -29 210 -21 minecraft:copper_ore
execute if score #zs room matches 5 run fill -1 206 -59 -1 207 -58 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 201 -43 -1 201 -41 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 204 -55 -1 205 -52 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 201 -56 -1 203 -53 minecraft:deepslate
execute if score #zs room matches 5 run fill -8 205 -60 -5 207 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -15 201 -60 -11 201 -60 minecraft:tuff
execute if score #zs room matches 5 run fill -13 202 -60 -11 205 -60 minecraft:copper_ore
execute if score #zs room matches 5 run fill -13 204 -60 -8 206 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill -9 208 -60 -7 210 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill -16 202 -41 -11 204 -41 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -14 207 -41 -9 207 -41 minecraft:andesite
execute if score #zs room matches 5 run fill -11 210 -41 -7 210 -41 minecraft:tuff
execute if score #zs room matches 5 run fill -7 208 -41 -3 209 -41 minecraft:cobblestone
execute if score #zs room matches 5 run fill -11 201 -41 -6 201 -41 minecraft:deepslate
execute if score #zs room matches 5 run fill -4 209 -41 -4 210 -41 minecraft:coal_ore
execute if score #zs room matches 5 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -40 -41 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -21 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -59 210 -39 -41 210 -22 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -60 -21 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -59 -21 210 -41 minecraft:air
execute if score #zs room matches 5 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 -40 -22 210 -22 minecraft:air
execute if score #zs room matches 6 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 6 run fill -11 201 -58 -5 201 -58 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -57 -8 201 -57 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -56 -11 201 -56 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 -56 -8 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 -55 -12 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -54 -22 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -53 -21 201 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -50 -11 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -49 -23 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -49 -14 201 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 -49 -12 201 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -49 -9 201 -48 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 -48 -14 201 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -46 -22 201 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -46 -15 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -45 -26 201 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -45 -21 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 -45 -17 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -44 -26 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -44 -18 201 -43 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 -44 -16 201 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -43 -26 201 -42 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -42 -28 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -41 -30 201 -39 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -41 -23 201 -41 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 -40 -31 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -40 -29 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -40 -23 201 -40 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -36 -23 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -35 -24 201 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 -34 -52 201 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -34 -25 201 -32 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -33 -51 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -40 201 -32 -40 201 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -32 -27 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -31 -53 201 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -31 -39 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -31 -26 201 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -30 -28 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -53 201 -29 -53 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -46 201 -29 -41 201 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -29 -30 201 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -54 201 -28 -54 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -46 201 -28 -46 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -27 -59 201 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -56 201 -27 -55 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -47 201 -27 -47 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -27 -45 201 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -26 -57 201 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -26 -44 201 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 -56 -9 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 -56 -9 202 -50 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 -55 -11 201 -51 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 -55 -11 202 -51 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 -49 -21 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 202 -49 -21 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -48 -16 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -20 202 -48 -16 202 -47 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 -46 -17 201 -46 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -21 202 -46 -17 202 -46 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 -45 -18 201 -45 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -20 202 -45 -18 202 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -41 -25 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -27 202 -41 -25 202 -38 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -40 -28 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -28 202 -40 -28 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -40 -24 201 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -24 202 -40 -24 202 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -39 -29 201 -31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -29 202 -39 -29 202 -31 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 -39 -23 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 202 -39 -23 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 -38 -30 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -30 202 -38 -30 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -37 -27 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -27 202 -37 -27 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -37 -25 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -25 202 -37 -25 202 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -35 -27 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -27 202 -35 -27 202 -33 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 -35 -25 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -25 202 -35 -25 202 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -30 -53 201 -30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -59 202 -30 -53 202 -30 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -29 -54 201 -29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -59 202 -29 -54 202 -29 minecraft:tuff
execute if score #zs room matches 6 run fill -40 201 -29 -40 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -40 202 -29 -40 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -59 201 -28 -55 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -59 202 -28 -55 202 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -45 201 -28 -41 201 -28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -45 202 -28 -41 202 -28 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -28 -29 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -29 202 -28 -29 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -58 201 -27 -57 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -58 202 -27 -57 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -44 201 -27 -44 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -44 202 -27 -44 202 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -26 -43 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -43 202 -26 -43 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -22 -41 201 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -42 202 -22 -41 202 -22 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 -26 -29 201 -26 minecraft:stone
execute if score #zs room matches 6 run fill -29 202 -26 -29 202 -26 minecraft:tuff
execute if score #zs room matches 6 run fill -43 201 -27 -41 202 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -43 203 -27 -41 203 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -42 201 -26 -41 202 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -42 203 -26 -41 203 -23 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -28 -25 202 -27 minecraft:deepslate
execute if score #zs room matches 6 run fill -27 203 -28 -25 203 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -26 -24 202 -25 minecraft:deepslate
execute if score #zs room matches 6 run fill -24 203 -26 -24 203 -25 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 -28 -28 202 -24 minecraft:stone
execute if score #zs room matches 6 run fill -28 203 -28 -28 203 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -28 -24 202 -27 minecraft:stone
execute if score #zs room matches 6 run fill -24 203 -28 -24 203 -27 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -26 -25 202 -24 minecraft:stone
execute if score #zs room matches 6 run fill -27 203 -26 -25 203 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 -24 -24 202 -24 minecraft:stone
execute if score #zs room matches 6 run fill -24 203 -24 -24 203 -24 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -52 -39 205 -49 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 206 -52 -39 206 -49 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 -53 -39 205 -53 minecraft:stone
execute if score #zs room matches 6 run fill -39 206 -53 -39 206 -53 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 -35 -50 205 -34 minecraft:stone
execute if score #zs room matches 6 run fill -51 206 -35 -50 206 -34 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -44 -37 206 -44 minecraft:deepslate
execute if score #zs room matches 6 run fill -37 207 -44 -37 207 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -37 201 -45 -36 206 -45 minecraft:stone
execute if score #zs room matches 6 run fill -37 207 -45 -36 207 -45 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 -44 -36 206 -44 minecraft:stone
execute if score #zs room matches 6 run fill -36 207 -44 -36 207 -44 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 -36 -25 207 -36 minecraft:deepslate
execute if score #zs room matches 6 run fill -27 208 -36 -25 208 -36 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -35 -26 207 -35 minecraft:deepslate
execute if score #zs room matches 6 run fill -26 208 -35 -26 208 -35 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 -37 -26 207 -37 minecraft:stone
execute if score #zs room matches 6 run fill -26 208 -37 -26 208 -37 minecraft:tuff
execute if score #zs room matches 6 run fill -37 186 -41 -33 199 -29 minecraft:deepslate
execute if score #zs room matches 7 run fill -60 186 -40 -54 199 -33 minecraft:deepslate
execute if score #zs room matches 8 run fill -37 186 -27 -33 199 -21 minecraft:deepslate
execute if score #zs room matches 8 run fill -36 186 -40 -34 186 -30 minecraft:deepslate
execute if score #zs room matches 8 run fill -36 187 -40 -34 188 -30 minecraft:lava
execute if score #zs room matches 8 run fill -36 189 -40 -34 201 -30 minecraft:air
execute if score #zs room matches 9 run fill -59 186 -39 -55 186 -34 minecraft:deepslate
execute if score #zs room matches 9 run fill -59 187 -39 -55 188 -34 minecraft:lava
execute if score #zs room matches 9 run fill -59 189 -39 -55 201 -34 minecraft:air
execute if score #zs room matches 9 run fill -36 186 -26 -34 186 -22 minecraft:deepslate
execute if score #zs room matches 9 run fill -36 187 -26 -34 188 -22 minecraft:lava
execute if score #zs room matches 9 run fill -36 189 -26 -34 201 -22 minecraft:air
execute if score #zs room matches 9 positioned -16 201 -55 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned -45 201 -34 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned -25 201 -56 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -6 201 -43 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -24 202 -47 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -55 203 -30 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -31 202 -40 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -18 201 -42 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -13 201 -49 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -20 203 -46 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -56 202 -27 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 9 positioned -7 201 -56 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -39 201 -34 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -35 201 -45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -28 201 -49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -17 201 -52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -10 201 -44 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -25 201 -56 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -6 201 -56 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -24 203 -37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -16 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -29 201 -47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -7 203 -42 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -7 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -50 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -2 205 -47 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -58 203 -22 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -54 203 -39 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -39 203 -44 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -59 204 -26 minecraft:wall_torch[facing=east]
return 10
