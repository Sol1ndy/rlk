# 구역 건설 (levelup4_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 5 run fill 20 201 0 38 208 18 minecraft:air
execute if score #zs room matches 5 run fill 20 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 4 200 20 8 200 22 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 37 200 3 38 200 4 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 12 31 200 15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 22 200 -14 25 200 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 200 8 14 200 11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 37 200 15 38 200 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 27 200 11 30 200 12 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 15 13 200 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 200 12 18 200 14 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 19 200 3 23 200 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 30 200 15 34 200 16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 200 20 7 200 21 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 210 12 0 210 14 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 201 16 0 202 17 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 201 11 0 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill 0 203 10 0 204 15 minecraft:tuff
execute if score #zs room matches 5 run fill 0 203 15 0 203 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 207 9 0 207 11 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 206 0 14 207 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 203 0 4 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill 12 205 0 15 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill 5 201 0 10 201 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 208 0 6 209 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 9 209 0 9 210 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 201 33 0 203 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 209 28 0 209 33 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 205 24 0 207 29 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 203 33 0 204 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 207 27 19 208 31 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 205 23 19 205 26 minecraft:andesite
execute if score #zs room matches 5 run fill 19 205 22 19 207 26 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 202 32 19 202 37 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 203 36 19 205 36 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 39 17 203 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 5 209 39 6 210 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 205 39 2 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 16 209 39 17 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 201 39 11 202 39 minecraft:tuff
execute if score #zs room matches 5 run fill 20 208 -7 20 210 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 -7 20 201 -2 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 201 -5 20 203 -4 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 -10 20 202 -5 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 206 -10 20 206 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 -19 20 210 -16 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 205 -4 39 205 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 -9 39 210 -5 minecraft:andesite
execute if score #zs room matches 5 run fill 39 206 -20 39 208 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 205 -14 39 206 -12 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 -12 39 210 -8 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 31 206 -20 35 209 -20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 38 201 -20 38 203 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 202 -20 35 205 -20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 22 201 -20 23 201 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 39 210 3 39 210 8 minecraft:andesite
execute if score #zs room matches 5 run fill 39 202 9 39 205 14 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 201 1 39 201 3 minecraft:cobblestone
execute if score #zs room matches 5 run fill 36 208 19 36 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 29 210 19 29 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 33 202 19 34 203 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 28 206 19 30 206 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 201 19 33 203 19 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 19 minecraft:air
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 18 minecraft:air
execute if score #zs room matches 5 run fill 34 201 -17 34 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -16 33 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -16 37 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 -15 32 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -15 38 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -14 31 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -14 38 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -13 26 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -13 38 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -10 37 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -9 36 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -8 35 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -5 34 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -4 25 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -4 33 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -3 26 201 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -3 32 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -2 31 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 2 6 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 3 1 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 3 8 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 4 8 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 5 7 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 5 9 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 6 5 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 9 31 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 11 1 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 12 4 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 13 4 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 29 8 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 30 2 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 30 9 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 32 1 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 32 9 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 33 2 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 33 8 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 34 3 201 36 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -15 35 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -15 35 202 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -14 32 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -14 32 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -14 36 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 -14 36 202 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -13 31 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -13 31 202 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -13 37 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -13 37 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -12 31 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 -12 31 202 -12 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -11 31 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -11 31 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -11 34 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -11 34 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -10 27 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -10 27 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -10 33 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -10 33 202 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -8 34 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 34 202 -8 34 202 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -6 32 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -6 32 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -5 31 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -5 31 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -4 26 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -4 26 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -4 30 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 -4 30 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 3 6 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 3 6 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 4 1 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 4 1 202 10 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 4 7 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 7 202 4 7 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 5 5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 5 5 202 5 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 8 4 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 8 4 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 10 3 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 10 3 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 30 7 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 30 7 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 32 2 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 202 32 2 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 32 8 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 8 202 32 8 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 33 3 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 33 3 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -11 30 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 203 -11 30 203 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -10 28 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 203 -10 28 203 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -10 31 202 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 203 -10 31 203 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -9 32 202 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 203 -9 32 203 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 5 4 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 203 5 4 203 5 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 6 2 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 2 203 6 2 203 9 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 8 3 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 203 8 3 203 9 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 2 12 205 3 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 206 2 12 206 3 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 1 12 205 1 minecraft:stone
execute if score #zs room matches 5 run fill 9 206 1 12 206 1 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 2 11 205 3 minecraft:stone
execute if score #zs room matches 5 run fill 9 206 2 11 206 3 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -11 36 207 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 208 -11 36 208 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -10 35 207 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill 34 208 -10 35 208 -9 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 30 12 207 30 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 208 30 12 208 30 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -12 28 207 -11 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 -12 28 208 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -10 36 207 -10 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 -10 36 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 6 4 207 7 minecraft:stone
execute if score #zs room matches 5 run fill 3 208 6 4 208 7 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 29 11 207 31 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 29 11 208 31 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 30 10 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 30 10 208 30 minecraft:tuff
execute if score #zs room matches 5 run fill 19 186 2 24 199 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 26 186 2 31 199 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 33 186 2 39 199 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 186 11 24 199 15 minecraft:deepslate
execute if score #zs room matches 5 run fill 26 186 11 39 199 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 20 186 3 23 186 6 minecraft:deepslate
execute if score #zs room matches 7 run fill 20 187 3 23 188 6 minecraft:lava
execute if score #zs room matches 8 run fill 20 189 3 23 201 6 minecraft:air
execute if score #zs room matches 9 run fill 27 186 3 30 186 6 minecraft:deepslate
execute if score #zs room matches 9 run fill 27 187 3 30 188 6 minecraft:lava
execute if score #zs room matches 9 run fill 27 189 3 30 201 6 minecraft:air
execute if score #zs room matches 10 run fill 34 186 3 38 186 6 minecraft:deepslate
execute if score #zs room matches 10 run fill 34 187 3 38 188 6 minecraft:lava
execute if score #zs room matches 10 run fill 34 189 3 38 201 6 minecraft:air
execute if score #zs room matches 10 run fill 20 186 12 23 186 14 minecraft:deepslate
execute if score #zs room matches 10 run fill 20 187 12 23 188 14 minecraft:lava
execute if score #zs room matches 10 run fill 20 189 12 23 201 14 minecraft:air
execute if score #zs room matches 10 run fill 27 186 12 38 186 14 minecraft:deepslate
execute if score #zs room matches 10 run fill 27 187 12 38 188 14 minecraft:lava
execute if score #zs room matches 10 run fill 27 189 12 38 201 14 minecraft:air
execute if score #zs room matches 10 positioned 31 203 -5 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 10 positioned 4 202 12 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned 6 201 21 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 11 201 21 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned 24 201 -1 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 10 positioned 33 201 1 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 10 positioned 8 201 24 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 10 positioned 15 201 10 run function rlk:room/prop/m_work
execute if score #zs room matches 10 positioned 12 201 25 run function rlk:room/prop/m_work
execute if score #zs room matches 10 positioned 31 201 -17 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 10 positioned 6 203 32 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 25 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 1 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 29 204 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 10 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 4 202 29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 27 202 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 26 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 22 201 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 run setblock 1 205 4 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 1 203 15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 18 203 38 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 23 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 1 204 34 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 38 203 -8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 25 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 1 203 38 minecraft:wall_torch[facing=east]
return 11
