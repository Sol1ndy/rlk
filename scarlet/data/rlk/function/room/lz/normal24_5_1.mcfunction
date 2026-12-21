# 구역 건설 (normal24_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 1 19 208 19 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 1 38 208 18 minecraft:air
execute if score #zs room matches 5 run fill 20 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -7 200 11 -3 200 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 200 11 2 200 14 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 14 14 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -12 200 3 -8 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill 15 200 29 16 200 30 minecraft:deepslate
execute if score #zs room matches 5 run fill 15 200 6 19 200 7 minecraft:gravel
execute if score #zs room matches 5 run fill 11 200 12 13 200 13 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 206 14 -20 208 18 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 203 6 -20 203 7 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 207 15 -20 210 18 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 201 4 -20 203 4 minecraft:andesite
execute if score #zs room matches 5 run fill -16 202 0 -16 202 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill -11 209 0 -9 209 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill -16 204 0 -15 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill -17 206 19 -14 208 19 minecraft:andesite
execute if score #zs room matches 6 run fill -4 201 19 -4 201 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill -18 204 19 -15 204 19 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -5 204 19 -5 205 19 minecraft:andesite
execute if score #zs room matches 6 run fill -18 201 19 -13 203 19 minecraft:spruce_planks
execute if score #zs room matches 6 run fill -6 206 19 -5 208 19 minecraft:cobblestone
execute if score #zs room matches 6 run fill 12 208 0 14 209 0 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 0 9 201 0 minecraft:andesite
execute if score #zs room matches 6 run fill 13 203 0 14 205 0 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 13 201 0 17 204 0 minecraft:iron_ore
execute if score #zs room matches 6 run fill 12 204 0 13 205 0 minecraft:iron_ore
execute if score #zs room matches 6 run fill 3 210 0 6 210 0 minecraft:cobblestone
execute if score #zs room matches 6 run fill 0 207 27 0 209 29 minecraft:deepslate
execute if score #zs room matches 6 run fill 0 209 33 0 210 34 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 22 0 201 25 minecraft:cobblestone
execute if score #zs room matches 6 run fill 19 207 36 19 207 38 minecraft:tuff
execute if score #zs room matches 6 run fill 19 203 24 19 206 27 minecraft:coal_ore
execute if score #zs room matches 6 run fill 19 205 35 19 207 37 minecraft:andesite
execute if score #zs room matches 6 run fill 19 206 25 19 208 26 minecraft:cobblestone
execute if score #zs room matches 6 run fill 19 201 36 19 202 38 minecraft:spruce_planks
execute if score #zs room matches 6 run fill 11 201 39 16 202 39 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 39 14 203 39 minecraft:tuff
execute if score #zs room matches 6 run fill 10 210 39 10 210 39 minecraft:copper_ore
execute if score #zs room matches 6 run fill 15 205 39 19 206 39 minecraft:iron_ore
execute if score #zs room matches 6 run fill 4 202 39 9 202 39 minecraft:tuff
execute if score #zs room matches 6 run fill 39 203 15 39 203 17 minecraft:cobblestone
execute if score #zs room matches 6 run fill 39 206 13 39 209 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 39 203 8 39 203 9 minecraft:tuff
execute if score #zs room matches 6 run fill 39 202 10 39 203 10 minecraft:cobblestone
execute if score #zs room matches 6 run fill 29 203 0 31 203 0 minecraft:deepslate
execute if score #zs room matches 6 run fill 20 202 0 25 204 0 minecraft:cobblestone
execute if score #zs room matches 6 run fill 32 201 19 34 201 19 minecraft:iron_ore
execute if score #zs room matches 6 run fill 34 207 19 34 208 19 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 19 34 201 19 minecraft:andesite
execute if score #zs room matches 6 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 6 run fill 0 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 0 210 1 19 210 19 minecraft:air
execute if score #zs room matches 6 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 6 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 20 210 1 38 210 18 minecraft:air
execute if score #zs room matches 6 run fill -17 201 1 -17 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 4 34 201 4 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 6 -11 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 7 -11 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 8 -13 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 9 -12 201 9 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 10 34 201 13 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 11 29 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 11 35 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 14 5 201 14 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 14 19 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 14 32 201 14 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 15 3 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 15 8 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 15 18 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 15 22 201 15 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 15 31 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill -2 201 16 2 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 16 9 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 16 17 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 16 23 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 16 34 201 16 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 17 1 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 17 9 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 17 16 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 17 23 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 18 0 201 18 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 18 10 201 20 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 18 15 201 21 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 18 23 201 18 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 19 0 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 14 201 19 14 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 21 1 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 21 9 201 22 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 21 18 201 21 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 22 2 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 22 8 201 22 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 23 3 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 24 5 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 29 8 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 30 4 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 30 9 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 31 2 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 31 10 201 31 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 32 1 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 34 18 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 36 2 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 37 10 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 38 4 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 38 9 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 1 -18 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -19 202 1 -18 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 5 33 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 33 202 5 33 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 6 -17 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 6 -17 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 7 -13 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -16 202 7 -13 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 15 5 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 15 5 202 16 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 16 3 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 16 3 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 16 7 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 6 202 16 7 202 16 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 16 20 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 16 20 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 17 2 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 2 202 17 2 202 21 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 17 8 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 7 202 17 8 202 17 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 17 17 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 17 202 17 17 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 17 21 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 17 21 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 18 1 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 18 1 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 18 9 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 18 9 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 16 201 18 16 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 16 202 18 16 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 18 22 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 18 22 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 19 19 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 19 19 202 19 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 20 18 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 20 18 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 21 3 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 21 3 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 21 8 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 7 202 21 8 202 21 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 22 7 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 22 7 202 22 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 23 6 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 23 6 202 23 minecraft:tuff
execute if score #zs room matches 7 run fill 5 201 30 7 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 5 202 30 7 202 31 minecraft:tuff
execute if score #zs room matches 7 run fill 3 201 31 4 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 3 202 31 4 202 31 minecraft:tuff
execute if score #zs room matches 7 run fill 8 201 31 9 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 8 202 31 9 202 31 minecraft:tuff
execute if score #zs room matches 7 run fill 3 201 32 3 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 3 202 32 3 202 37 minecraft:tuff
execute if score #zs room matches 7 run fill 2 201 33 2 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 2 202 33 2 202 35 minecraft:tuff
execute if score #zs room matches 7 run fill 17 201 35 17 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 17 202 35 17 202 35 minecraft:tuff
execute if score #zs room matches 7 run fill 4 201 37 9 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 4 202 37 9 202 37 minecraft:tuff
execute if score #zs room matches 7 run fill 5 201 38 7 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 5 202 38 7 202 38 minecraft:tuff
execute if score #zs room matches 7 run fill 32 201 5 32 201 5 minecraft:deepslate
execute if score #zs room matches 7 run fill 32 202 5 32 202 5 minecraft:tuff
execute if score #zs room matches 7 run fill 34 201 5 34 201 5 minecraft:deepslate
execute if score #zs room matches 7 run fill 34 202 5 34 202 5 minecraft:tuff
execute if score #zs room matches 7 run fill 17 201 36 17 201 36 minecraft:deepslate
execute if score #zs room matches 7 run fill 17 202 36 17 202 36 minecraft:tuff
execute if score #zs room matches 7 run fill 17 201 34 17 201 34 minecraft:stone
execute if score #zs room matches 7 run fill 17 202 34 17 202 34 minecraft:tuff
execute if score #zs room matches 7 run fill 4 201 17 6 202 21 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 4 203 17 6 203 21 minecraft:tuff
execute if score #zs room matches 7 run fill 3 201 18 3 202 20 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 3 203 18 3 203 20 minecraft:tuff
execute if score #zs room matches 7 run fill 7 201 18 7 202 20 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 7 203 18 7 203 20 minecraft:tuff
execute if score #zs room matches 7 run fill 4 201 32 8 202 36 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 4 203 32 8 203 36 minecraft:tuff
execute if score #zs room matches 7 run fill 33 201 6 35 202 7 minecraft:deepslate
execute if score #zs room matches 7 run fill 33 203 6 35 203 7 minecraft:tuff
execute if score #zs room matches 7 run fill 12 201 32 14 202 33 minecraft:deepslate
execute if score #zs room matches 7 run fill 12 203 32 14 203 33 minecraft:tuff
execute if score #zs room matches 7 run fill 12 201 36 16 202 36 minecraft:deepslate
execute if score #zs room matches 7 run fill 12 203 36 16 203 36 minecraft:tuff
execute if score #zs room matches 7 run fill 31 201 6 32 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 31 203 6 32 203 9 minecraft:tuff
execute if score #zs room matches 7 run fill 33 201 8 35 202 9 minecraft:stone
execute if score #zs room matches 7 run fill 33 203 8 35 203 9 minecraft:tuff
execute if score #zs room matches 7 run fill 9 201 32 11 202 36 minecraft:stone
execute if score #zs room matches 7 run fill 9 203 32 11 203 36 minecraft:tuff
execute if score #zs room matches 7 run fill 15 201 32 16 202 35 minecraft:stone
execute if score #zs room matches 7 run fill 15 203 32 16 203 35 minecraft:tuff
execute if score #zs room matches 7 run fill 12 201 34 14 202 35 minecraft:stone
execute if score #zs room matches 7 run fill 12 203 34 14 203 35 minecraft:tuff
execute if score #zs room matches 7 run fill 9 201 3 10 205 4 minecraft:stone
execute if score #zs room matches 7 run fill 9 206 3 10 206 4 minecraft:tuff
execute if score #zs room matches 7 run fill -5 201 7 -5 206 9 minecraft:deepslate
execute if score #zs room matches 7 run fill -5 207 7 -5 207 9 minecraft:tuff
execute if score #zs room matches 7 run fill -6 201 8 -6 206 8 minecraft:deepslate
execute if score #zs room matches 7 run fill -6 207 8 -6 207 8 minecraft:tuff
execute if score #zs room matches 7 run fill -4 201 8 -4 206 8 minecraft:deepslate
execute if score #zs room matches 7 run fill -4 207 8 -4 207 8 minecraft:tuff
execute if score #zs room matches 7 run fill 7 201 23 8 206 24 minecraft:deepslate
execute if score #zs room matches 7 run fill 7 207 23 8 207 24 minecraft:tuff
execute if score #zs room matches 7 run fill 6 201 24 6 206 25 minecraft:deepslate
execute if score #zs room matches 7 run fill 6 207 24 6 207 25 minecraft:tuff
execute if score #zs room matches 7 run fill 7 201 25 7 206 25 minecraft:deepslate
execute if score #zs room matches 7 run fill 7 207 25 7 207 25 minecraft:tuff
execute if score #zs room matches 7 run fill 32 201 16 32 207 16 minecraft:deepslate
execute if score #zs room matches 7 run fill 32 208 16 32 208 16 minecraft:tuff
execute if score #zs room matches 7 run fill -6 201 17 -2 207 17 minecraft:deepslate
execute if score #zs room matches 7 run fill -6 208 17 -2 208 17 minecraft:tuff
execute if score #zs room matches 7 run fill 33 201 14 34 207 15 minecraft:stone
execute if score #zs room matches 7 run fill 33 208 14 34 208 15 minecraft:tuff
execute if score #zs room matches 7 run fill 32 201 15 32 207 15 minecraft:stone
execute if score #zs room matches 7 run fill 32 208 15 32 208 15 minecraft:tuff
execute if score #zs room matches 7 run fill 33 201 16 33 207 16 minecraft:stone
execute if score #zs room matches 7 run fill 33 208 16 33 208 16 minecraft:tuff
execute if score #zs room matches 7 run fill -7 201 17 -7 207 18 minecraft:stone
execute if score #zs room matches 7 run fill -7 208 17 -7 208 18 minecraft:tuff
execute if score #zs room matches 7 run fill -6 201 18 -2 207 18 minecraft:stone
execute if score #zs room matches 7 run fill -6 208 18 -2 208 18 minecraft:tuff
execute if score #zs room matches 7 positioned -4 201 3 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 17 201 8 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 7 positioned 12 201 20 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 7 positioned 5 201 1 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 7 positioned 18 201 5 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned 8 204 33 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 7 positioned 1 202 15 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned -17 202 1 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 18 201 10 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 7 positioned -2 201 11 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 7 positioned 17 201 27 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 7 positioned 38 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned -9 201 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 25 201 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 25 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 26 201 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned -13 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 25 201 5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 11 201 24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 18 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 0 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 6 204 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 run setblock 2 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -1 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 18 203 31 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock -4 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock -16 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 25 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 1 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 1 203 28 minecraft:wall_torch[facing=east]
return 8
