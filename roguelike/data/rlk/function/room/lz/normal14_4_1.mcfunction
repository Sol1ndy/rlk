# 구역 건설 (normal14_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 7 200 35 8 200 38 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 3 200 38 7 200 41 minecraft:gravel
execute if score #zs room matches 5 run fill 14 200 39 17 200 41 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 200 45 3 200 48 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 200 42 10 200 43 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 6 200 36 7 200 39 minecraft:gravel
execute if score #zs room matches 5 run fill 7 200 47 9 200 48 minecraft:deepslate
execute if score #zs room matches 5 run fill 3 200 5 7 200 7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 201 11 0 203 15 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 201 12 0 203 14 minecraft:andesite
execute if score #zs room matches 5 run fill 0 205 2 0 205 5 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 205 15 0 206 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 202 14 19 204 15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 5 19 210 10 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 202 6 19 205 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 0 19 210 3 minecraft:andesite
execute if score #zs room matches 5 run fill 19 207 7 19 210 10 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 203 11 19 204 15 minecraft:tuff
execute if score #zs room matches 5 run fill 19 205 0 19 205 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 4 204 0 4 205 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 2 208 0 2 208 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 16 205 0 16 208 0 minecraft:tuff
execute if score #zs room matches 5 run fill 18 202 0 18 205 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill 9 209 0 9 210 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 209 37 0 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill 0 210 26 0 210 30 minecraft:tuff
execute if score #zs room matches 5 run fill 0 209 31 0 210 35 minecraft:andesite
execute if score #zs room matches 5 run fill 19 210 25 19 210 28 minecraft:andesite
execute if score #zs room matches 5 run fill 19 204 22 19 205 27 minecraft:andesite
execute if score #zs room matches 5 run fill 19 202 34 19 203 38 minecraft:iron_ore
execute if score #zs room matches 5 run fill 19 209 32 19 210 34 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 19 205 21 19 207 23 minecraft:iron_ore
execute if score #zs room matches 5 run fill 19 210 24 19 210 28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 205 42 0 205 43 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 204 53 0 205 55 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 204 44 0 204 47 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 16 207 59 16 209 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 5 204 59 7 204 59 minecraft:copper_ore
execute if score #zs room matches 5 run fill 9 207 59 12 207 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 202 50 39 203 54 minecraft:andesite
execute if score #zs room matches 5 run fill 39 204 46 39 205 47 minecraft:andesite
execute if score #zs room matches 5 run fill 39 203 43 39 205 45 minecraft:tuff
execute if score #zs room matches 5 run fill 37 208 40 38 208 40 minecraft:tuff
execute if score #zs room matches 5 run fill 36 207 40 39 210 40 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 210 40 34 210 40 minecraft:iron_ore
execute if score #zs room matches 5 run fill 22 208 40 24 210 40 minecraft:coal_ore
execute if score #zs room matches 5 run fill 23 201 59 25 204 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 28 203 59 32 203 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 29 202 59 31 202 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 206 59 30 207 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 7 201 8 9 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 9 9 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 9 11 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 10 8 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 10 12 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 11 11 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 12 13 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 15 11 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 17 7 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 17 13 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 18 1 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 19 14 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 23 2 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 23 12 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 25 4 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 25 11 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 26 5 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 27 18 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 28 17 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 29 15 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 35 14 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 36 18 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 37 18 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 50 17 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 50 23 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 51 10 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 51 18 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 51 20 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 52 19 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 52 25 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 52 36 201 54 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 53 19 201 53 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 53 26 201 55 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 56 20 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 56 25 201 56 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 57 24 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 58 23 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 11 9 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 11 9 202 16 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 12 11 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 10 202 12 11 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 15 10 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 10 202 15 10 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 16 11 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 11 202 16 11 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 17 8 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 17 8 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 18 7 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 18 7 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 18 12 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 12 202 18 12 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 19 3 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 19 3 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 23 4 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 23 4 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 23 10 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 10 202 23 10 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 24 6 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 24 6 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 24 9 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 24 9 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 25 5 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 25 5 202 25 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 29 18 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 29 18 202 29 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 30 16 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 30 16 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 35 18 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 35 18 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 51 16 201 52 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 13 202 51 16 202 52 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 52 17 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 52 17 202 53 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 52 23 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 52 23 202 56 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 53 12 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 11 202 53 12 202 53 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 53 16 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 53 16 202 53 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 53 18 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 53 18 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 53 20 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 53 20 202 55 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 53 24 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 53 24 202 55 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 53 35 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 53 35 202 53 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 54 11 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 11 202 54 11 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 54 19 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 54 19 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 58 17 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 58 17 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 52 35 201 52 minecraft:deepslate
execute if score #zs room matches 6 run fill 35 202 52 35 202 52 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 54 35 201 54 minecraft:stone
execute if score #zs room matches 6 run fill 35 202 54 35 202 54 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 17 9 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 203 17 9 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 18 8 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 203 18 8 203 22 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 18 10 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 10 203 18 10 203 22 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 19 7 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 203 19 7 203 22 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 23 6 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 203 23 6 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 30 18 202 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 203 30 18 203 34 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 53 15 202 54 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 13 203 53 15 203 54 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 54 12 202 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 12 203 54 12 203 58 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 55 14 202 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 13 203 55 14 203 58 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 56 17 202 57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 203 56 17 203 57 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 57 16 202 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 203 57 16 203 58 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 52 34 202 53 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 203 52 34 203 53 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 54 29 202 55 minecraft:deepslate
execute if score #zs room matches 6 run fill 29 203 54 29 203 55 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 51 34 202 51 minecraft:stone
execute if score #zs room matches 6 run fill 29 203 51 34 203 51 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 52 32 202 53 minecraft:stone
execute if score #zs room matches 6 run fill 29 203 52 32 203 53 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 54 34 202 55 minecraft:stone
execute if score #zs room matches 6 run fill 30 203 54 34 203 55 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 49 26 206 50 minecraft:stone
execute if score #zs room matches 6 run fill 25 207 49 26 207 50 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 50 24 206 51 minecraft:stone
execute if score #zs room matches 6 run fill 24 207 50 24 207 51 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 51 25 206 51 minecraft:stone
execute if score #zs room matches 6 run fill 25 207 51 25 207 51 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 58 31 206 58 minecraft:stone
execute if score #zs room matches 6 run fill 29 207 58 31 207 58 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 23 8 207 24 minecraft:deepslate
execute if score #zs room matches 6 run fill 7 208 23 8 208 24 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 52 11 207 52 minecraft:deepslate
execute if score #zs room matches 6 run fill 11 208 52 11 208 52 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 9 10 207 11 minecraft:stone
execute if score #zs room matches 6 run fill 10 208 9 10 208 11 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 10 9 207 10 minecraft:stone
execute if score #zs room matches 6 run fill 9 208 10 9 208 10 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 10 11 207 10 minecraft:stone
execute if score #zs room matches 6 run fill 11 208 10 11 208 10 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 51 12 207 51 minecraft:stone
execute if score #zs room matches 6 run fill 11 208 51 12 208 51 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 52 12 207 52 minecraft:stone
execute if score #zs room matches 6 run fill 12 208 52 12 208 52 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 54 17 207 55 minecraft:stone
execute if score #zs room matches 6 run fill 16 208 54 17 208 55 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 55 15 207 56 minecraft:stone
execute if score #zs room matches 6 run fill 15 208 55 15 208 56 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 56 16 207 56 minecraft:stone
execute if score #zs room matches 6 run fill 16 208 56 16 208 56 minecraft:tuff
execute if score #zs room matches 6 run fill 8 186 41 16 199 48 minecraft:deepslate
execute if score #zs room matches 7 run fill 0 186 42 5 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill 7 186 42 9 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill 15 186 42 20 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill 9 186 42 15 186 47 minecraft:deepslate
execute if score #zs room matches 8 run fill 9 187 42 15 188 47 minecraft:lava
execute if score #zs room matches 8 run fill 9 189 42 15 201 47 minecraft:air
execute if score #zs room matches 8 run fill 1 186 43 4 186 47 minecraft:deepslate
execute if score #zs room matches 8 run fill 1 187 43 4 188 47 minecraft:lava
execute if score #zs room matches 8 run fill 1 189 43 4 201 47 minecraft:air
execute if score #zs room matches 8 run fill 8 186 43 8 186 47 minecraft:deepslate
execute if score #zs room matches 8 run fill 8 187 43 8 188 47 minecraft:lava
execute if score #zs room matches 8 run fill 8 189 43 8 201 47 minecraft:air
execute if score #zs room matches 8 run fill 16 186 43 19 186 47 minecraft:deepslate
execute if score #zs room matches 8 run fill 16 187 43 19 188 47 minecraft:lava
execute if score #zs room matches 9 run fill 16 189 43 19 201 47 minecraft:air
execute if score #zs room matches 9 positioned 17 203 35 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 38 201 45 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned 6 201 39 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 6 201 35 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 11 201 36 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 3 201 51 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned 20 201 44 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 21 201 49 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 30 201 41 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 30 201 47 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 3 201 31 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 3 201 38 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 20 202 57 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 6 201 9 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 22 203 53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 8 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 26 201 58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 16 201 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 12 201 45 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 5 201 16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 18 201 24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 2 201 44 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 9 204 23 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 12 202 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 12 201 34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 16 201 48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 run setblock 18 203 14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 1 204 19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 17 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 1 203 33 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 1 203 28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 38 203 57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 18 203 15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 1 203 29 minecraft:wall_torch[facing=east]
return 10
