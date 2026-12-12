# 구역 건설 (normal10_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 0 38 208 19 minecraft:air
execute if score #zs room matches 3 run fill 20 209 0 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 4 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 34 200 22 36 200 25 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 200 6 32 200 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 200 23 23 200 25 minecraft:deepslate
execute if score #zs room matches 5 run fill 29 200 13 31 200 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 13 200 15 17 200 18 minecraft:deepslate
execute if score #zs room matches 5 run fill 22 200 34 24 200 35 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 0 205 8 0 208 9 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 4 0 207 7 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 204 15 0 205 15 minecraft:tuff
execute if score #zs room matches 5 run fill 0 205 7 0 207 10 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 207 3 0 207 7 minecraft:tuff
execute if score #zs room matches 5 run fill 12 206 0 15 208 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 16 207 0 18 207 0 minecraft:andesite
execute if score #zs room matches 5 run fill 1 201 0 4 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill 9 206 0 11 207 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 4 202 19 8 202 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 4 206 19 7 209 19 minecraft:iron_ore
execute if score #zs room matches 5 run fill 16 205 19 17 205 19 minecraft:copper_ore
execute if score #zs room matches 5 run fill 9 201 19 14 201 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 -15 20 202 -11 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 206 -10 20 208 -6 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 -10 20 210 -10 minecraft:iron_ore
execute if score #zs room matches 5 run fill 20 205 -18 20 206 -15 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 204 -14 20 207 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 202 -8 39 203 -4 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 209 -6 39 210 -3 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 206 -4 39 207 -4 minecraft:deepslate
execute if score #zs room matches 5 run fill 35 207 -20 37 208 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 25 203 -20 27 205 -20 minecraft:iron_ore
execute if score #zs room matches 5 run fill 27 209 -20 29 209 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 31 207 -20 33 209 -20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 34 203 -20 39 203 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 24 206 -20 27 209 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 208 0 39 210 5 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 207 14 39 208 17 minecraft:tuff
execute if score #zs room matches 5 run fill 39 205 15 39 208 15 minecraft:copper_ore
execute if score #zs room matches 5 run fill 39 204 3 39 206 5 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 208 11 39 209 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 24 20 210 29 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 209 37 20 210 38 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 202 37 20 202 39 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 32 20 209 37 minecraft:andesite
execute if score #zs room matches 5 run fill 20 210 38 20 210 38 minecraft:andesite
execute if score #zs room matches 5 run fill 20 202 24 20 204 27 minecraft:andesite
execute if score #zs room matches 5 run fill 39 209 28 39 210 33 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 204 22 39 205 23 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 210 29 39 210 31 minecraft:deepslate
execute if score #zs room matches 5 run fill 29 206 39 31 209 39 minecraft:tuff
execute if score #zs room matches 5 run fill 22 206 39 26 208 39 minecraft:andesite
execute if score #zs room matches 5 run fill 24 210 39 26 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 20 209 39 25 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 38 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 0 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 22 201 -9 23 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -8 21 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -8 31 201 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -7 31 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -6 31 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -4 28 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -2 27 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -1 30 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 0 29 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 4 14 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 4 28 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 5 17 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 5 27 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 6 18 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 6 25 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 10 24 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 12 23 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 13 22 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 13 35 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 14 21 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 14 37 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 15 34 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 15 38 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 16 29 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 16 37 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 17 27 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 18 29 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 19 37 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 20 30 201 24 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 26 30 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 27 38 201 27 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 28 35 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 29 34 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 30 35 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 31 35 201 31 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 32 37 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 33 38 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 -8 23 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 -8 23 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -7 21 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 -7 21 202 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 -7 25 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 -7 25 202 -7 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -6 26 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 202 -6 26 202 -6 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 -5 26 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 26 202 -5 26 202 0 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -4 27 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 27 202 -4 27 202 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -2 21 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 -2 21 202 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -2 25 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 202 -2 25 202 -1 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -1 27 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 27 202 -1 27 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 0 20 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 0 20 202 0 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 1 19 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 1 19 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 1 28 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 1 28 202 3 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 4 17 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 15 202 4 17 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 4 20 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 4 20 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 4 26 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 26 202 4 26 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 5 18 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 18 202 5 18 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 5 21 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 5 21 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 5 25 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 202 5 25 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 6 19 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 6 19 202 13 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 6 24 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 6 24 202 6 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 7 24 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 23 202 7 24 202 9 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 10 23 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 10 23 202 11 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 11 21 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 11 21 202 12 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 12 20 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 12 20 202 13 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 12 22 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 202 12 22 202 12 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 16 36 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 16 36 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 37 201 18 37 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 37 202 18 37 202 18 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 19 30 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 19 30 202 19 minecraft:tuff
execute if score #zs room matches 6 run fill 36 201 28 38 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 36 202 28 38 202 31 minecraft:tuff
execute if score #zs room matches 6 run fill 35 201 29 35 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 35 202 29 35 202 29 minecraft:tuff
execute if score #zs room matches 6 run fill 38 201 32 38 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 38 202 32 38 202 32 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 -6 24 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 203 -6 24 203 5 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 -5 21 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 203 -5 21 203 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 -5 25 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 203 -5 25 203 -3 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 0 21 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 203 0 21 203 4 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 0 25 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 25 203 0 25 203 4 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 1 20 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 203 1 20 203 3 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 1 26 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 26 203 1 26 203 3 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 5 20 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 203 5 20 203 5 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 6 21 202 10 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 203 6 21 203 10 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 7 22 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 22 203 7 22 203 9 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 11 20 202 11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 203 11 20 203 11 minecraft:tuff
execute if score #zs room matches 6 run fill 7 201 10 8 205 11 minecraft:deepslate
execute if score #zs room matches 6 run fill 7 206 10 8 206 11 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 2 32 206 4 minecraft:deepslate
execute if score #zs room matches 6 run fill 32 207 2 32 207 4 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 3 31 206 4 minecraft:deepslate
execute if score #zs room matches 6 run fill 31 207 3 31 207 4 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 2 33 206 3 minecraft:stone
execute if score #zs room matches 6 run fill 33 207 2 33 207 3 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 2 14 207 3 minecraft:deepslate
execute if score #zs room matches 6 run fill 13 208 2 14 208 3 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 -6 28 207 -5 minecraft:stone
execute if score #zs room matches 6 run fill 27 208 -6 28 208 -5 minecraft:tuff
execute if score #zs room matches 6 run fill 13 201 1 17 207 1 minecraft:stone
execute if score #zs room matches 6 run fill 13 208 1 17 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 15 201 2 17 207 3 minecraft:stone
execute if score #zs room matches 6 run fill 15 208 2 17 208 3 minecraft:tuff
execute if score #zs room matches 6 run fill 11 186 7 16 199 19 minecraft:deepslate
execute if score #zs room matches 7 run fill 23 186 19 27 199 23 minecraft:deepslate
execute if score #zs room matches 8 run fill 23 186 25 27 199 31 minecraft:deepslate
execute if score #zs room matches 8 run fill 23 186 33 27 199 39 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 186 8 15 186 18 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 8 15 188 18 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 8 15 201 18 minecraft:air
execute if score #zs room matches 9 run fill 24 186 20 26 186 22 minecraft:deepslate
execute if score #zs room matches 9 run fill 24 187 20 26 188 22 minecraft:lava
execute if score #zs room matches 9 run fill 24 189 20 26 201 22 minecraft:air
execute if score #zs room matches 9 run fill 24 186 26 26 186 30 minecraft:deepslate
execute if score #zs room matches 9 run fill 24 187 26 26 188 30 minecraft:lava
execute if score #zs room matches 9 run fill 24 189 26 26 201 30 minecraft:air
execute if score #zs room matches 9 run fill 24 186 34 26 186 38 minecraft:deepslate
execute if score #zs room matches 9 run fill 24 187 34 26 188 38 minecraft:lava
execute if score #zs room matches 9 run fill 24 189 34 26 201 38 minecraft:air
execute if score #zs room matches 9 positioned 24 201 33 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned 27 201 21 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 35 202 15 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 9 positioned 23 204 -1 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 24 201 15 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 34 201 -1 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned 32 201 -3 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 19 201 16 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 31 201 20 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned 36 201 21 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 33 201 26 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 25 201 17 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 30 201 -10 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 24 204 1 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 23 201 37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 29 201 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 32 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 15 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 20 204 2 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 25 201 34 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 16 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 27 201 32 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 27 201 11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 11 201 5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 34 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 27 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 run setblock 1 203 18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 38 203 24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 38 203 25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 18 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 34 207 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 28 203 38 minecraft:wall_torch[facing=north]
return 10
