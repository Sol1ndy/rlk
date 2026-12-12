# 구역 건설 (normal13_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 19 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 19 208 -42 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 19 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 2 run fill 20 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 5 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 5 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 27 200 -35 28 200 -33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 18 200 -55 22 200 -53 minecraft:gravel
execute if score #zs room matches 5 run fill 29 200 -56 30 200 -55 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 -22 27 200 -20 minecraft:gravel
execute if score #zs room matches 5 run fill 20 200 -43 23 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 23 200 -21 24 200 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 210 -51 0 210 -51 minecraft:andesite
execute if score #zs room matches 5 run fill 0 203 -46 0 205 -44 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 207 -45 0 207 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 0 202 -59 0 204 -58 minecraft:tuff
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -60 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 -59 0 208 -55 minecraft:tuff
execute if score #zs room matches 5 run fill 11 203 -60 16 206 -60 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 202 -60 1 205 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 9 207 -60 11 208 -60 minecraft:iron_ore
execute if score #zs room matches 5 run fill 12 201 -41 15 201 -41 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 11 202 -41 13 203 -41 minecraft:andesite
execute if score #zs room matches 5 run fill 12 206 -41 17 208 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 4 208 -41 6 208 -41 minecraft:copper_ore
execute if score #zs room matches 5 run fill 7 204 -41 12 204 -41 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 204 -45 39 205 -42 minecraft:andesite
execute if score #zs room matches 5 run fill 39 207 -58 39 207 -53 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 202 -54 39 203 -49 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 -53 39 210 -48 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 201 -50 39 202 -47 minecraft:cobblestone
execute if score #zs room matches 5 run fill 22 203 -60 25 203 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 28 202 -60 31 203 -60 minecraft:tuff
execute if score #zs room matches 5 run fill 31 202 -60 34 202 -60 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 202 -34 20 205 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -26 20 203 -25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 204 -25 20 205 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 20 206 -27 20 208 -26 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 -23 20 206 -21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 202 -35 20 204 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 39 207 -31 39 207 -26 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 204 -33 39 207 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 -35 39 209 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 39 206 -27 39 208 -25 minecraft:andesite
execute if score #zs room matches 5 run fill 39 204 -29 39 205 -28 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 209 -33 39 210 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -10 20 202 -6 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 201 -17 20 201 -13 minecraft:andesite
execute if score #zs room matches 5 run fill 20 207 -11 20 210 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 -9 20 201 -5 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 203 -17 39 205 -14 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 210 -8 39 210 -8 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 202 -13 39 205 -10 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 204 -8 39 206 -8 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 208 -20 39 210 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 22 203 -1 27 203 -1 minecraft:copper_ore
execute if score #zs room matches 5 run fill 23 202 -1 27 204 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 36 207 -1 37 210 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -1 30 201 -1 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -60 19 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -41 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 -59 19 210 -42 minecraft:air
execute if score #zs room matches 5 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 22 201 -52 22 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -50 6 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -50 21 201 -50 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -50 23 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 -49 7 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 -49 16 201 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -47 5 201 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 -47 16 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -47 25 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 -46 3 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -46 21 201 -46 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -46 24 201 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 -45 20 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -45 34 201 -45 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -44 34 201 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -43 26 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -42 2 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -42 27 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -42 33 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -41 28 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -41 32 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -40 31 201 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -30 35 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -28 23 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -28 35 201 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -27 29 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -26 25 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -25 26 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -25 29 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -23 28 201 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -13 31 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -12 28 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -10 26 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -10 31 201 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -9 31 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -5 35 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -4 25 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 -3 23 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -3 34 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -2 24 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -2 33 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -49 3 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 -49 3 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 -49 21 201 -47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 -49 21 202 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 -46 2 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 -46 2 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -44 33 201 -44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -44 33 202 -44 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -43 27 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -43 27 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -43 33 201 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -43 33 202 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -42 28 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 -42 28 202 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -42 32 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -42 32 202 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -41 31 201 -41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 -41 31 202 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -10 29 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -10 29 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -9 27 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -9 27 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -9 30 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 -9 30 202 -9 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -8 30 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 -8 30 202 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -5 31 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -5 31 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -4 26 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -4 26 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -4 30 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 -4 30 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -3 25 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 24 202 -3 25 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -3 29 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 -3 29 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -2 28 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 25 202 -2 28 202 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -43 32 202 -43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 203 -43 32 203 -43 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -42 31 202 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 203 -42 31 203 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -9 28 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 203 -9 28 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -8 29 202 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 203 -8 29 203 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -5 30 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 203 -5 30 203 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -4 29 202 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 203 -4 29 203 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -3 28 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 203 -3 28 203 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -26 23 206 -26 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 207 -26 23 207 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -28 25 206 -27 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -28 25 207 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -27 23 206 -27 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -27 23 207 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -26 24 206 -26 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -26 24 207 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -48 5 207 -48 minecraft:deepslate
execute if score #zs room matches 5 run fill 4 208 -48 5 208 -48 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -25 28 207 -24 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 208 -25 28 208 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -16 29 207 -15 minecraft:deepslate
execute if score #zs room matches 5 run fill 28 208 -16 29 208 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -15 27 207 -15 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 208 -15 27 208 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -7 29 207 -7 minecraft:deepslate
execute if score #zs room matches 5 run fill 28 208 -7 29 208 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 -49 5 207 -49 minecraft:stone
execute if score #zs room matches 5 run fill 4 208 -49 5 208 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -14 28 207 -14 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -14 28 208 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -6 29 207 -6 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -6 29 208 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -5 28 207 -5 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -5 28 208 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 0 186 -57 5 199 -52 minecraft:deepslate
execute if score #zs room matches 5 run fill 7 186 -57 14 199 -52 minecraft:deepslate
execute if score #zs room matches 5 run fill 16 186 -57 20 199 -52 minecraft:deepslate
execute if score #zs room matches 6 run fill 20 186 -36 24 199 -32 minecraft:deepslate
execute if score #zs room matches 7 run fill 26 186 -36 32 199 -32 minecraft:deepslate
execute if score #zs room matches 8 run fill 34 186 -36 39 199 -32 minecraft:deepslate
execute if score #zs room matches 9 run fill 31 186 -26 39 199 -21 minecraft:deepslate
execute if score #zs room matches 10 run fill 1 186 -56 4 186 -53 minecraft:deepslate
execute if score #zs room matches 10 run fill 1 187 -56 4 188 -53 minecraft:lava
execute if score #zs room matches 10 run fill 1 189 -56 4 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 8 186 -56 13 186 -53 minecraft:deepslate
execute if score #zs room matches 10 run fill 8 187 -56 13 188 -53 minecraft:lava
execute if score #zs room matches 10 run fill 8 189 -56 13 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 17 186 -56 19 186 -53 minecraft:deepslate
execute if score #zs room matches 10 run fill 17 187 -56 19 188 -53 minecraft:lava
execute if score #zs room matches 10 run fill 17 189 -56 19 201 -53 minecraft:air
execute if score #zs room matches 10 run fill 21 186 -35 23 186 -33 minecraft:deepslate
execute if score #zs room matches 10 run fill 21 187 -35 23 188 -33 minecraft:lava
execute if score #zs room matches 10 run fill 21 189 -35 23 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 27 186 -35 31 186 -33 minecraft:deepslate
execute if score #zs room matches 11 run fill 27 187 -35 31 188 -33 minecraft:lava
execute if score #zs room matches 11 run fill 27 189 -35 31 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 35 186 -35 38 186 -33 minecraft:deepslate
execute if score #zs room matches 11 run fill 35 187 -35 38 188 -33 minecraft:lava
execute if score #zs room matches 11 run fill 35 189 -35 38 201 -33 minecraft:air
execute if score #zs room matches 11 run fill 32 186 -25 38 186 -22 minecraft:deepslate
execute if score #zs room matches 11 run fill 32 187 -25 38 188 -22 minecraft:lava
execute if score #zs room matches 11 run fill 32 189 -25 38 201 -22 minecraft:air
execute if score #zs room matches 11 positioned 34 201 -11 run function rlk:room/prop/m_work
execute if score #zs room matches 11 positioned 27 201 -37 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 11 positioned 9 201 -50 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 34 201 -32 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 11 positioned 31 201 -19 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 11 positioned 21 201 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 11 positioned 25 201 -19 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 11 positioned 14 201 -53 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 11 positioned 19 201 -44 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 11 positioned 35 201 -50 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 26 201 -40 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 11 positioned 1 201 -52 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 32 201 -48 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 31 201 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 22 202 -4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 4 201 -53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 6 201 -53 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 32 201 -27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 8 201 -50 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 34 201 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 16 201 -56 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 18 201 -53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 14 201 -42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 25 201 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 run setblock 38 203 -41 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 38 203 -42 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 38 203 -29 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 30 204 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 11 run setblock 20 203 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 11 run setblock 21 203 -39 minecraft:wall_torch[facing=east]
execute if score #zs room matches 11 run setblock 38 203 -4 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 36 203 -2 minecraft:wall_torch[facing=north]
return 12
