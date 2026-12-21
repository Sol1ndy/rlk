# 구역 건설 (normal0_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 18 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 208 19 minecraft:air
execute if score #zs room matches 3 run fill 40 209 0 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 5 run fill 41 201 20 58 208 38 minecraft:air
execute if score #zs room matches 5 run fill 41 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 41 200 -10 43 200 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill 51 200 11 52 200 13 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 38 200 16 39 200 17 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 34 200 14 35 200 15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 47 200 35 48 200 36 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 28 200 11 32 200 14 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 200 10 32 200 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 200 -7 49 200 -4 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 209 6 20 209 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 209 18 20 210 18 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 201 11 20 201 15 minecraft:iron_ore
execute if score #zs room matches 5 run fill 20 209 16 20 210 18 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 5 20 210 10 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 203 9 20 205 13 minecraft:copper_ore
execute if score #zs room matches 5 run fill 31 201 0 32 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 26 202 0 29 202 0 minecraft:andesite
execute if score #zs room matches 5 run fill 28 202 0 33 203 0 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 201 0 37 203 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill 34 203 19 34 203 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 29 204 19 29 204 19 minecraft:copper_ore
execute if score #zs room matches 5 run fill 25 207 19 29 210 19 minecraft:copper_ore
execute if score #zs room matches 5 run fill 30 201 19 35 202 19 minecraft:andesite
execute if score #zs room matches 5 run fill 40 204 -14 40 204 -14 minecraft:copper_ore
execute if score #zs room matches 5 run fill 40 203 -9 40 206 -7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 205 -5 59 208 -3 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 209 -5 59 210 -3 minecraft:andesite
execute if score #zs room matches 5 run fill 40 208 -20 43 208 -20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 51 201 -20 52 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 48 208 -20 52 209 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 54 210 -20 59 210 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 59 203 9 59 206 9 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 203 12 59 203 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 209 17 59 210 17 minecraft:deepslate
execute if score #zs room matches 5 run fill 40 207 21 40 210 24 minecraft:iron_ore
execute if score #zs room matches 5 run fill 40 209 28 40 210 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 40 202 33 40 203 37 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 210 27 59 210 31 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 202 30 59 205 35 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 208 25 59 210 25 minecraft:andesite
execute if score #zs room matches 5 run fill 57 205 39 58 207 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill 46 206 39 48 206 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill 52 209 39 54 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 49 206 39 54 206 39 minecraft:tuff
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 6 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 40 210 0 58 210 19 minecraft:air
execute if score #zs room matches 6 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill 41 210 20 58 210 38 minecraft:air
execute if score #zs room matches 6 run fill 56 201 -19 56 201 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 -14 55 201 -14 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 -13 50 201 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 -10 58 201 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 -8 57 201 -8 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 1 46 201 1 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 2 42 201 2 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 2 47 201 2 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 3 24 201 4 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 3 41 201 3 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 3 48 201 3 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 4 25 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill 40 201 4 40 201 7 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 4 48 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 5 24 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 5 47 201 5 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 6 24 201 6 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 6 45 201 9 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 7 41 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 8 24 201 8 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 8 42 201 9 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 9 44 201 9 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 10 56 201 20 minecraft:tuff
execute if score #zs room matches 6 run fill 57 201 11 57 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 12 58 201 18 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 15 54 201 17 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 18 54 201 18 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 19 54 201 19 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 20 54 201 20 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 24 50 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 27 51 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 28 54 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 35 49 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 37 54 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 38 54 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 57 201 -19 58 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 57 202 -19 58 202 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 56 201 -14 56 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 56 202 -14 56 202 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 -13 55 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 51 202 -13 55 202 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 57 201 -10 57 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 57 202 -10 57 202 -9 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 2 45 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 2 45 202 2 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 3 42 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 202 3 42 202 3 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 3 46 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 46 202 3 46 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 4 41 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 41 202 4 41 202 6 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 4 47 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 47 202 4 47 202 4 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 5 22 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 5 22 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 45 201 5 45 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 45 202 5 45 202 5 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 6 23 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 23 202 6 23 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 44 201 6 44 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 44 202 6 44 202 8 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 7 22 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 202 7 22 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 7 24 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 7 24 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 7 42 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 202 7 42 202 7 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 8 43 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 202 8 43 202 8 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 27 53 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 52 202 27 53 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 35 50 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 202 35 50 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 37 51 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 51 202 37 51 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 38 52 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 52 202 38 52 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 27 54 201 27 minecraft:deepslate
execute if score #zs room matches 6 run fill 54 202 27 54 202 27 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 3 45 202 4 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 203 3 45 203 4 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 4 42 202 6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 203 4 42 203 6 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 5 44 202 5 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 203 5 44 203 5 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 6 22 202 6 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 21 203 6 22 203 6 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 6 43 202 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 203 6 43 203 7 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 24 56 202 26 minecraft:deepslate
execute if score #zs room matches 6 run fill 54 203 24 56 203 26 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 23 56 202 23 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 23 56 203 23 minecraft:tuff
execute if score #zs room matches 6 run fill 51 201 24 53 202 26 minecraft:stone
execute if score #zs room matches 6 run fill 51 203 24 53 203 26 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 6 28 205 6 minecraft:deepslate
execute if score #zs room matches 6 run fill 28 206 6 28 206 6 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 10 43 205 11 minecraft:deepslate
execute if score #zs room matches 6 run fill 42 206 10 43 206 11 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 4 28 205 5 minecraft:stone
execute if score #zs room matches 6 run fill 28 206 4 28 206 5 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 5 27 205 5 minecraft:stone
execute if score #zs room matches 6 run fill 27 206 5 27 206 5 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 5 29 205 5 minecraft:stone
execute if score #zs room matches 6 run fill 29 206 5 29 206 5 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 2 54 206 3 minecraft:deepslate
execute if score #zs room matches 6 run fill 53 207 2 54 207 3 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 3 52 206 3 minecraft:deepslate
execute if score #zs room matches 6 run fill 52 207 3 52 207 3 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 4 53 206 4 minecraft:stone
execute if score #zs room matches 6 run fill 52 207 4 53 207 4 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -14 41 207 -13 minecraft:deepslate
execute if score #zs room matches 6 run fill 41 208 -14 41 208 -13 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 1 29 207 1 minecraft:deepslate
execute if score #zs room matches 6 run fill 29 208 1 29 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 2 32 207 2 minecraft:deepslate
execute if score #zs room matches 6 run fill 30 208 2 32 208 2 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -16 41 207 -15 minecraft:stone
execute if score #zs room matches 6 run fill 41 208 -16 41 208 -15 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 -12 41 207 -11 minecraft:stone
execute if score #zs room matches 6 run fill 41 208 -12 41 208 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 46 201 -12 47 207 -11 minecraft:stone
execute if score #zs room matches 6 run fill 46 208 -12 47 208 -11 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 1 33 207 1 minecraft:stone
execute if score #zs room matches 7 run fill 30 208 1 33 208 1 minecraft:tuff
execute if score #zs room matches 7 run fill 29 201 2 29 207 2 minecraft:stone
execute if score #zs room matches 7 run fill 29 208 2 29 208 2 minecraft:tuff
execute if score #zs room matches 7 run fill 33 201 2 33 207 2 minecraft:stone
execute if score #zs room matches 7 run fill 33 208 2 33 208 2 minecraft:tuff
execute if score #zs room matches 7 run fill 40 186 -6 51 199 -2 minecraft:deepslate
execute if score #zs room matches 7 run fill 53 186 -6 59 199 -2 minecraft:deepslate
execute if score #zs room matches 8 run fill 20 186 10 27 199 19 minecraft:deepslate
execute if score #zs room matches 9 run fill 42 186 19 47 199 31 minecraft:deepslate
execute if score #zs room matches 10 run fill 42 186 33 47 199 39 minecraft:deepslate
execute if score #zs room matches 10 run fill 41 186 -5 50 186 -3 minecraft:deepslate
execute if score #zs room matches 10 run fill 41 187 -5 50 188 -3 minecraft:lava
execute if score #zs room matches 10 run fill 41 189 -5 50 201 -3 minecraft:air
execute if score #zs room matches 11 run fill 54 186 -5 58 186 -3 minecraft:deepslate
execute if score #zs room matches 11 run fill 54 187 -5 58 188 -3 minecraft:lava
execute if score #zs room matches 11 run fill 54 189 -5 58 201 -3 minecraft:air
execute if score #zs room matches 11 run fill 21 186 11 26 186 18 minecraft:deepslate
execute if score #zs room matches 11 run fill 21 187 11 26 188 18 minecraft:lava
execute if score #zs room matches 11 run fill 21 189 11 26 201 18 minecraft:air
execute if score #zs room matches 11 run fill 43 186 20 46 186 30 minecraft:deepslate
execute if score #zs room matches 11 run fill 43 187 20 46 188 30 minecraft:lava
execute if score #zs room matches 12 run fill 43 189 20 46 201 30 minecraft:air
execute if score #zs room matches 12 run fill 43 186 34 46 186 38 minecraft:deepslate
execute if score #zs room matches 12 run fill 43 187 34 46 188 38 minecraft:lava
execute if score #zs room matches 12 run fill 43 189 34 46 201 38 minecraft:air
execute if score #zs room matches 12 positioned 51 202 17 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 12 positioned 47 201 21 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 12 positioned 34 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 12 positioned 43 201 33 run function rlk:room/prop/m_post
execute if score #zs room matches 12 positioned 27 201 11 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 12 positioned 31 201 14 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 12 positioned 24 202 4 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 12 positioned 55 201 34 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 12 positioned 42 201 0 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 12 positioned 38 201 15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 12 positioned 57 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 56 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 58 201 24 run function rlk:room/prop/m_torch
execute if score #zs room matches 12 positioned 47 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 12 positioned 37 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 12 positioned 47 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 46 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 12 positioned 49 202 29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 45 202 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 12 positioned 45 201 0 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 12 positioned 55 202 20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 42 201 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 12 positioned 46 201 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 12 run setblock 58 203 1 minecraft:wall_torch[facing=west]
execute if score #zs room matches 12 run setblock 41 203 36 minecraft:wall_torch[facing=east]
execute if score #zs room matches 12 run setblock 53 204 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 12 run setblock 41 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 12 run setblock 58 203 23 minecraft:wall_torch[facing=west]
execute if score #zs room matches 12 run setblock 41 203 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 12 run setblock 58 205 -17 minecraft:wall_torch[facing=west]
execute if score #zs room matches 12 run setblock 41 203 26 minecraft:wall_torch[facing=east]
return 13
