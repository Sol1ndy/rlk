# 구역 건설 (first7_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 0 58 208 19 minecraft:air
execute if score #zs room matches 2 run fill 41 209 0 58 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 20 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 41 209 20 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 52 200 -9 56 200 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 42 200 -8 43 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 41 200 -12 44 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 43 200 35 47 200 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 48 200 35 49 200 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 43 200 8 47 200 9 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 41 200 -3 42 200 -2 minecraft:cobblestone
execute if score #zs room matches 4 run fill 41 200 25 43 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 41 200 25 45 200 27 minecraft:gravel
execute if score #zs room matches 4 run fill 40 207 -10 40 209 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill 40 208 -9 40 210 -6 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 -16 40 210 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 207 -14 59 209 -13 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 208 -14 59 208 -12 minecraft:copper_ore
execute if score #zs room matches 4 run fill 59 201 -9 59 203 -5 minecraft:andesite
execute if score #zs room matches 4 run fill 52 206 -20 52 208 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 53 205 -20 58 206 -20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 49 204 -20 49 207 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 40 201 11 40 201 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 40 202 2 40 202 2 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 40 205 2 40 206 6 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 208 6 59 210 7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 3 59 206 3 minecraft:tuff
execute if score #zs room matches 4 run fill 59 209 1 59 210 3 minecraft:tuff
execute if score #zs room matches 4 run fill 59 203 3 59 205 6 minecraft:tuff
execute if score #zs room matches 4 run fill 59 202 14 59 204 15 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 201 14 59 202 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 40 208 31 40 209 36 minecraft:tuff
execute if score #zs room matches 4 run fill 40 203 34 40 205 38 minecraft:copper_ore
execute if score #zs room matches 4 run fill 40 203 21 40 205 26 minecraft:iron_ore
execute if score #zs room matches 4 run fill 40 201 32 40 204 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 207 28 59 207 31 minecraft:tuff
execute if score #zs room matches 4 run fill 59 209 39 59 209 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 201 23 59 203 28 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 204 31 59 206 33 minecraft:andesite
execute if score #zs room matches 4 run fill 59 207 25 59 210 27 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 206 25 59 206 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 55 204 39 56 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 51 203 39 56 204 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 51 204 39 53 207 39 minecraft:tuff
execute if score #zs room matches 4 run fill 53 206 39 57 208 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 0 58 210 19 minecraft:air
execute if score #zs room matches 5 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 20 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 42 201 -19 48 201 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -16 44 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -16 48 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -15 43 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -14 43 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -14 47 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -6 58 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -5 53 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -3 50 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -2 43 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -2 51 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -1 42 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -1 44 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -1 50 201 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -1 52 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 0 41 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 3 45 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 4 46 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 5 51 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 20 50 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 23 55 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 24 56 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 25 57 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 26 58 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 27 54 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 29 53 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 30 53 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 31 53 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 32 54 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 33 55 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 34 58 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -1 49 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 45 202 -1 49 202 2 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 0 44 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 44 202 0 44 202 2 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 0 50 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 202 0 50 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 1 43 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 202 1 43 202 2 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 1 51 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 202 1 51 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 3 49 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 3 49 202 3 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 4 51 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 47 202 4 51 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 21 49 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 49 202 21 49 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 27 58 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 56 202 27 58 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 28 55 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 55 202 28 55 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 29 54 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 202 29 54 202 31 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 21 48 201 21 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 202 21 48 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 21 50 201 21 minecraft:deepslate
execute if score #zs room matches 5 run fill 50 202 21 50 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 24 47 202 25 minecraft:deepslate
execute if score #zs room matches 5 run fill 47 203 24 47 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 24 54 202 26 minecraft:deepslate
execute if score #zs room matches 5 run fill 54 203 24 54 203 26 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 26 50 202 26 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 203 26 50 203 26 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 22 54 202 23 minecraft:stone
execute if score #zs room matches 5 run fill 47 203 22 54 203 23 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 24 53 202 25 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 24 53 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 26 47 202 26 minecraft:stone
execute if score #zs room matches 5 run fill 47 203 26 47 203 26 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 26 53 202 26 minecraft:stone
execute if score #zs room matches 5 run fill 51 203 26 53 203 26 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -16 46 206 -15 minecraft:deepslate
execute if score #zs room matches 5 run fill 45 207 -16 46 207 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -14 45 206 -14 minecraft:deepslate
execute if score #zs room matches 5 run fill 45 207 -14 45 207 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -15 44 206 -14 minecraft:stone
execute if score #zs room matches 5 run fill 44 207 -15 44 207 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -19 53 207 -19 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 208 -19 53 208 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 2 51 207 3 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 208 2 51 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -19 56 207 -19 minecraft:stone
execute if score #zs room matches 5 run fill 54 208 -19 56 208 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -12 51 207 -11 minecraft:stone
execute if score #zs room matches 5 run fill 50 208 -12 51 208 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -11 49 207 -10 minecraft:stone
execute if score #zs room matches 5 run fill 49 208 -11 49 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -10 50 207 -10 minecraft:stone
execute if score #zs room matches 5 run fill 50 208 -10 50 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 2 50 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 50 208 2 50 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 30 45 207 31 minecraft:stone
execute if score #zs room matches 5 run fill 44 208 30 45 208 31 minecraft:tuff
execute if score #zs room matches 5 positioned 46 201 18 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned 43 201 -8 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 54 202 -6 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 5 positioned 43 203 1 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned 45 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 58 201 36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 55 201 10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 41 202 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 58 202 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 48 201 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 58 203 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 58 203 4 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 58 203 -13 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 58 203 14 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 41 204 1 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 57 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 41 203 15 minecraft:wall_torch[facing=east]
return 6
