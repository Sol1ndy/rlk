# 구역 건설 (first10_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 57 200 -14 58 200 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 54 200 -4 57 200 -2 minecraft:deepslate
execute if score #zs room matches 4 run fill 52 200 -14 53 200 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 30 200 5 31 200 7 minecraft:gravel
execute if score #zs room matches 4 run fill 26 200 -13 28 200 -11 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 207 -18 20 207 -17 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 205 -5 20 207 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 20 202 -16 20 202 -11 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 203 -7 20 203 -6 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 203 -14 20 204 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 20 209 -20 21 210 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 35 201 -20 37 203 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 35 208 -20 39 209 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 205 12 20 208 14 minecraft:tuff
execute if score #zs room matches 4 run fill 20 205 1 20 206 3 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 2 20 210 7 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 209 12 20 209 16 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 206 16 20 208 16 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 205 6 20 206 9 minecraft:tuff
execute if score #zs room matches 4 run fill 39 204 9 39 206 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 210 11 39 210 11 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 205 8 39 207 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 209 2 39 209 4 minecraft:deepslate
execute if score #zs room matches 4 run fill 21 201 19 24 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill 23 204 19 26 207 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill 30 208 19 30 210 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 35 204 19 39 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill 36 209 19 38 210 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 207 19 31 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill 59 207 -9 59 209 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 59 207 -20 59 209 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 204 -16 59 205 -11 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 202 -6 59 203 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 41 209 -20 45 209 -20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 49 205 -20 51 208 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 201 -20 42 202 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 41 209 -20 46 210 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 51 207 -20 56 207 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 52 203 -20 57 204 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 46 210 -1 47 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 49 209 -1 49 210 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 51 204 -1 54 207 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 29 201 -18 33 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -17 29 201 -17 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 -17 34 201 -17 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -17 39 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 34 201 -16 34 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 -15 33 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -14 38 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 -14 41 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 -13 36 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -12 37 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 35 201 -11 35 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -11 47 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -10 46 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 -10 48 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 -7 37 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 -7 45 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -5 34 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -5 39 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 -5 44 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -4 31 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 -4 43 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -3 30 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 -2 31 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -2 41 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -1 30 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 39 201 -1 39 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 0 26 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 32 201 0 32 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 0 38 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 1 34 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 1 37 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 37 201 2 37 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 8 25 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 13 24 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 14 23 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 -17 32 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 30 202 -17 32 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 29 201 -16 29 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 29 202 -16 29 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 -16 33 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 33 202 -16 33 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 -16 40 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 40 202 -16 40 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 -13 41 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 -13 41 202 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -12 39 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 -12 39 202 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -10 37 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 -10 37 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -10 45 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 -10 45 202 -8 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -7 42 201 -7 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 -7 42 202 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -6 37 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 -6 37 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -5 35 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 -5 35 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -5 38 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 -5 38 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -4 34 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 -4 34 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 -3 31 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 -3 31 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 -3 39 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 39 202 -3 39 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 0 34 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 0 34 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 1 25 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 25 202 1 25 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 8 24 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 23 202 8 24 202 8 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 9 24 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 24 202 9 24 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 12 23 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 23 202 12 23 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 13 22 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 13 22 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 -17 40 201 -17 minecraft:stone
execute if score #zs room matches 5 run fill 40 202 -17 40 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 1 24 201 1 minecraft:stone
execute if score #zs room matches 5 run fill 24 202 1 24 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 1 26 201 1 minecraft:stone
execute if score #zs room matches 5 run fill 26 202 1 26 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -16 41 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 41 203 -16 41 203 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 8 22 202 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 203 8 22 203 12 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 9 23 202 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 23 203 9 23 203 11 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 2 26 202 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 24 203 2 26 203 7 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 6 28 202 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 203 6 28 203 7 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -17 41 202 -17 minecraft:stone
execute if score #zs room matches 5 run fill 41 203 -17 41 203 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -15 41 202 -15 minecraft:stone
execute if score #zs room matches 5 run fill 41 203 -15 41 203 -15 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 2 23 202 7 minecraft:stone
execute if score #zs room matches 5 run fill 21 203 2 23 203 7 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 2 28 202 5 minecraft:stone
execute if score #zs room matches 5 run fill 27 203 2 28 203 5 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -16 46 203 -13 minecraft:deepslate
execute if score #zs room matches 5 run fill 45 204 -16 46 204 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -12 44 203 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill 42 204 -12 44 204 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -17 46 203 -17 minecraft:stone
execute if score #zs room matches 5 run fill 42 204 -17 46 204 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -16 44 203 -13 minecraft:stone
execute if score #zs room matches 5 run fill 42 204 -16 44 204 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -12 46 203 -11 minecraft:stone
execute if score #zs room matches 5 run fill 45 204 -12 46 204 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -17 28 206 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 207 -17 28 207 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 4 35 207 4 minecraft:deepslate
execute if score #zs room matches 5 run fill 34 208 4 35 208 4 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -7 44 207 -6 minecraft:stone
execute if score #zs room matches 5 run fill 43 208 -7 44 208 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -6 42 207 -5 minecraft:stone
execute if score #zs room matches 5 run fill 42 208 -6 42 208 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -5 43 207 -5 minecraft:stone
execute if score #zs room matches 5 run fill 43 208 -5 43 208 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 2 36 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 35 208 2 36 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 3 34 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 34 208 3 34 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 51 186 -20 56 199 -9 minecraft:deepslate
execute if score #zs room matches 6 run fill 51 186 -10 55 199 -8 minecraft:deepslate
execute if score #zs room matches 6 run fill 52 186 -7 56 199 -1 minecraft:deepslate
execute if score #zs room matches 7 run fill 51 186 -6 53 199 -1 minecraft:deepslate
execute if score #zs room matches 7 run fill 52 186 -19 55 186 -10 minecraft:deepslate
execute if score #zs room matches 7 run fill 52 187 -19 55 188 -10 minecraft:lava
execute if score #zs room matches 7 run fill 52 189 -19 55 201 -10 minecraft:air
execute if score #zs room matches 7 run fill 52 186 -9 54 186 -9 minecraft:deepslate
execute if score #zs room matches 7 run fill 52 187 -9 54 188 -9 minecraft:lava
execute if score #zs room matches 7 run fill 52 189 -9 54 201 -9 minecraft:air
execute if score #zs room matches 7 run fill 53 186 -6 55 186 -2 minecraft:deepslate
execute if score #zs room matches 7 run fill 53 187 -6 55 188 -2 minecraft:lava
execute if score #zs room matches 7 run fill 53 189 -6 55 201 -2 minecraft:air
execute if score #zs room matches 7 run fill 52 186 -5 52 186 -2 minecraft:deepslate
execute if score #zs room matches 7 run fill 52 187 -5 52 188 -2 minecraft:lava
execute if score #zs room matches 7 run fill 52 189 -5 52 201 -2 minecraft:air
execute if score #zs room matches 7 positioned 35 201 -17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 32 203 -4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 7 positioned 21 204 2 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 7 positioned 30 201 12 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 7 positioned 42 201 -2 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 50 201 -5 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 7 positioned 44 205 -14 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 7 positioned 56 201 -15 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 7 positioned 21 204 6 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 53 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 36 201 7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 30 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 33 203 -1 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned 35 201 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 34 201 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 33 201 10 run function rlk:room/prop/m_torch
execute if score #zs room matches 7 positioned 56 201 -4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 run setblock 46 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 29 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 21 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 38 203 9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 58 203 -9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 58 203 -18 minecraft:wall_torch[facing=west]
return 8
