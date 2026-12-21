# 구역 건설 (normal28_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 31 200 40 35 200 42 minecraft:cobblestone
execute if score #zs room matches 5 run fill 28 200 29 32 200 32 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 200 10 37 200 11 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 14 37 200 16 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 200 36 37 200 37 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 30 200 26 34 200 28 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 200 42 27 200 44 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 200 36 36 200 38 minecraft:gravel
execute if score #zs room matches 5 run fill 0 202 22 0 203 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 204 31 0 205 31 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 205 24 0 207 27 minecraft:andesite
execute if score #zs room matches 5 run fill 0 203 34 0 204 36 minecraft:iron_ore
execute if score #zs room matches 5 run fill 0 210 22 0 210 25 minecraft:copper_ore
execute if score #zs room matches 5 run fill 17 203 20 19 205 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 10 209 20 10 210 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 2 210 20 2 210 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 11 210 39 11 210 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill 3 203 39 3 204 39 minecraft:tuff
execute if score #zs room matches 5 run fill 10 210 39 14 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill 2 209 39 6 209 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 5 207 39 6 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 14 201 39 16 204 39 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 10 20 207 10 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 13 20 210 14 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 208 7 20 208 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 8 20 210 13 minecraft:copper_ore
execute if score #zs room matches 5 run fill 20 201 10 20 203 14 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 203 7 39 203 12 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 206 13 39 207 16 minecraft:andesite
execute if score #zs room matches 5 run fill 39 205 12 39 205 12 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 209 15 39 210 17 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 4 39 201 6 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 201 2 39 202 3 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 29 201 0 30 202 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 201 0 38 201 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 35 203 0 37 204 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 29 202 0 33 203 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill 25 201 0 26 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill 27 209 0 30 210 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 201 32 39 202 32 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 209 22 39 210 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 207 20 39 209 21 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 205 30 39 206 34 minecraft:andesite
execute if score #zs room matches 5 run fill 20 208 52 20 209 52 minecraft:tuff
execute if score #zs room matches 5 run fill 20 202 50 20 203 55 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 201 47 20 202 48 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 202 54 20 202 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 208 47 20 208 52 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 201 52 39 201 56 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 203 55 39 206 57 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 39 202 44 39 204 44 minecraft:tuff
execute if score #zs room matches 5 run fill 39 205 58 39 205 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 207 48 39 208 53 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 206 59 38 206 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 205 59 34 205 59 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 59 31 201 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 201 59 34 203 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 22 201 59 24 201 59 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 38 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 33 201 7 38 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 10 31 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 11 28 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 12 27 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 12 31 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 17 30 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 17 34 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 18 33 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 21 29 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 22 31 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 23 27 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 23 32 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 24 26 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 24 32 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 25 25 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 25 31 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 25 33 201 25 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 26 21 201 27 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 27 20 201 27 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 27 22 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 28 19 201 28 minecraft:tuff
execute if score #zs room matches 6 run fill 18 201 29 18 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 17 201 30 17 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 32 8 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 32 19 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 33 3 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 33 9 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 33 21 201 33 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 34 2 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 10 201 34 10 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 34 21 201 34 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 47 22 201 49 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 50 38 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 53 26 201 53 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 53 38 201 54 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 54 25 201 54 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 54 28 201 54 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 55 24 201 55 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 55 29 201 55 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 55 37 201 55 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 56 23 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 56 29 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill 22 201 57 22 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 57 30 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 12 30 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 29 202 12 30 202 12 minecraft:tuff
execute if score #zs room matches 6 run fill 30 201 13 30 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 30 202 13 30 202 16 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 20 28 201 20 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 20 28 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 23 30 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 202 23 30 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 24 27 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 27 202 24 27 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 31 201 24 31 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 31 202 24 31 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill 20 201 28 21 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 20 202 28 21 202 32 minecraft:tuff
execute if score #zs room matches 6 run fill 19 201 29 19 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 19 202 29 19 202 31 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 33 8 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 33 8 202 33 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 34 4 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 34 4 202 34 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 34 9 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 34 9 202 34 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 35 3 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 35 3 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 9 201 35 9 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 9 202 35 9 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 38 4 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 38 4 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 38 8 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 202 38 8 202 38 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 48 23 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 23 202 48 23 202 48 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 56 25 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 202 56 25 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 56 28 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 27 202 56 28 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 57 26 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 26 202 57 26 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 47 23 201 47 minecraft:deepslate
execute if score #zs room matches 6 run fill 23 202 47 23 202 47 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 20 27 201 20 minecraft:stone
execute if score #zs room matches 6 run fill 27 202 20 27 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 20 29 201 20 minecraft:stone
execute if score #zs room matches 6 run fill 29 202 20 29 202 20 minecraft:tuff
execute if score #zs room matches 6 run fill 23 201 49 23 201 49 minecraft:stone
execute if score #zs room matches 6 run fill 23 202 49 23 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill 28 201 19 28 202 19 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 28 203 19 28 203 19 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 34 7 202 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 203 34 7 203 38 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 35 4 202 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 203 35 4 203 37 minecraft:tuff
execute if score #zs room matches 6 run fill 8 201 35 8 202 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 8 203 35 8 203 37 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 48 24 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 24 203 48 24 203 48 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 19 27 202 19 minecraft:stone
execute if score #zs room matches 6 run fill 27 203 19 27 203 19 minecraft:tuff
execute if score #zs room matches 6 run fill 29 201 19 29 202 19 minecraft:stone
execute if score #zs room matches 6 run fill 29 203 19 29 203 19 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 47 24 202 47 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 47 24 203 47 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 49 24 202 49 minecraft:stone
execute if score #zs room matches 6 run fill 24 203 49 24 203 49 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 13 26 203 13 minecraft:deepslate
execute if score #zs room matches 6 run fill 25 204 13 26 204 13 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 14 29 203 15 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 204 14 29 204 15 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 18 26 203 18 minecraft:deepslate
execute if score #zs room matches 6 run fill 25 204 18 26 204 18 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 47 29 203 47 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 204 47 29 204 47 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 13 29 203 13 minecraft:stone
execute if score #zs room matches 6 run fill 27 204 13 29 204 13 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 14 26 203 17 minecraft:stone
execute if score #zs room matches 6 run fill 25 204 14 26 204 17 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 16 29 203 18 minecraft:stone
execute if score #zs room matches 6 run fill 27 204 16 29 204 18 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 47 26 203 51 minecraft:stone
execute if score #zs room matches 6 run fill 25 204 47 26 204 51 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 48 29 203 51 minecraft:stone
execute if score #zs room matches 6 run fill 27 204 48 29 204 51 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 23 2 205 25 minecraft:deepslate
execute if score #zs room matches 6 run fill 1 206 23 2 206 25 minecraft:tuff
execute if score #zs room matches 6 run fill 24 201 8 25 205 9 minecraft:stone
execute if score #zs room matches 6 run fill 24 206 8 25 206 9 minecraft:tuff
execute if score #zs room matches 6 run fill 21 201 40 22 205 42 minecraft:stone
execute if score #zs room matches 6 run fill 21 206 40 22 206 42 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 53 33 207 53 minecraft:deepslate
execute if score #zs room matches 6 run fill 33 208 53 33 208 53 minecraft:tuff
execute if score #zs room matches 6 run fill 27 201 55 27 207 55 minecraft:deepslate
execute if score #zs room matches 6 run fill 27 208 55 27 208 55 minecraft:tuff
execute if score #zs room matches 6 run fill 34 201 23 35 207 24 minecraft:stone
execute if score #zs room matches 6 run fill 34 208 23 35 208 24 minecraft:tuff
execute if score #zs room matches 6 run fill 32 201 53 32 207 54 minecraft:stone
execute if score #zs room matches 6 run fill 32 208 53 32 208 54 minecraft:tuff
execute if score #zs room matches 6 run fill 26 201 54 26 207 56 minecraft:stone
execute if score #zs room matches 6 run fill 26 208 54 26 208 56 minecraft:tuff
execute if score #zs room matches 6 run fill 33 201 54 33 207 54 minecraft:stone
execute if score #zs room matches 6 run fill 33 208 54 33 208 54 minecraft:tuff
execute if score #zs room matches 6 run fill 25 201 55 25 207 55 minecraft:stone
execute if score #zs room matches 6 run fill 25 208 55 25 208 55 minecraft:tuff
execute if score #zs room matches 6 positioned 21 202 33 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 29 205 47 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 6 positioned 19 203 30 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 6 positioned 19 201 35 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 6 positioned 31 201 47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 38 201 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 28 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 29 201 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 30 201 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 33 202 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 32 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 3 201 25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 6 positioned 31 201 55 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 26 205 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 34 201 18 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 positioned 32 201 44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 29 201 39 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 6 positioned 38 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 6 positioned 28 203 58 run function rlk:room/prop/m_torch
execute if score #zs room matches 6 run setblock 38 203 47 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 5 206 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 34 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 6 run setblock 13 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 6 run setblock 1 203 37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 21 203 48 minecraft:wall_torch[facing=east]
execute if score #zs room matches 6 run setblock 38 204 50 minecraft:wall_torch[facing=west]
execute if score #zs room matches 6 run setblock 21 203 11 minecraft:wall_torch[facing=east]
return 7
