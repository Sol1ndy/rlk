# 구역 건설 (levelup5_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 21 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 16 200 24 17 200 25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -10 200 42 -9 200 44 minecraft:gravel
execute if score #zs room matches 4 run fill -6 200 21 -2 200 23 minecraft:cobblestone
execute if score #zs room matches 4 run fill -7 200 52 -4 200 54 minecraft:gravel
execute if score #zs room matches 4 run fill -16 200 24 -13 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 6 200 26 9 200 28 minecraft:gravel
execute if score #zs room matches 4 run fill -3 200 24 0 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -20 207 20 -20 207 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 206 22 -20 207 26 minecraft:iron_ore
execute if score #zs room matches 4 run fill -20 201 24 -20 202 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 20 -17 208 20 minecraft:tuff
execute if score #zs room matches 4 run fill -15 209 20 -13 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -4 201 20 -2 204 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -5 206 20 -5 206 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -17 202 20 -12 202 20 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 202 20 -7 203 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 207 46 -20 210 49 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 207 44 -20 207 49 minecraft:andesite
execute if score #zs room matches 4 run fill -20 201 56 -20 201 59 minecraft:tuff
execute if score #zs room matches 4 run fill -20 205 43 -20 205 47 minecraft:tuff
execute if score #zs room matches 4 run fill -20 209 49 -20 209 54 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 202 57 -20 203 58 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 207 48 -1 207 52 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 203 44 -1 206 47 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 210 40 -1 210 44 minecraft:copper_ore
execute if score #zs room matches 4 run fill -19 210 59 -15 210 59 minecraft:iron_ore
execute if score #zs room matches 4 run fill -14 201 59 -13 201 59 minecraft:tuff
execute if score #zs room matches 4 run fill -15 207 59 -14 210 59 minecraft:andesite
execute if score #zs room matches 4 run fill -20 204 59 -18 207 59 minecraft:deepslate
execute if score #zs room matches 4 run fill -5 206 59 -2 208 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -13 205 59 -8 208 59 minecraft:tuff
execute if score #zs room matches 4 run fill 19 203 30 19 206 32 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 210 29 19 210 34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 24 19 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 19 208 36 19 210 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 18 203 20 19 204 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 6 208 20 7 210 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 9 207 20 12 207 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 16 207 20 19 209 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 3 205 39 3 205 39 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 1 205 39 3 208 39 minecraft:tuff
execute if score #zs room matches 4 run fill 4 205 39 4 207 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 9 207 39 10 209 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 4 210 39 5 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 4 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 21 18 210 38 minecraft:air
execute if score #zs room matches 4 run fill -3 201 29 -3 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 30 -4 201 32 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 30 2 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 31 -5 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 31 3 201 32 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 31 10 201 32 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 32 7 201 33 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 32 11 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 33 3 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 34 -4 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 34 2 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 34 6 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 35 5 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 36 -2 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 36 1 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 37 -1 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 37 14 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 38 6 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 38 13 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 44 -16 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 46 -15 201 48 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 50 -17 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 51 -18 201 51 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 51 -13 201 53 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 52 -14 201 53 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 52 -11 201 53 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 53 -17 201 55 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 54 -18 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 54 -16 201 54 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 54 -11 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 55 -19 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 31 1 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 31 1 202 35 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 33 -4 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 33 -4 202 33 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 33 2 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 33 2 202 33 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 33 10 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 33 10 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 34 7 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 34 7 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 35 6 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 35 6 202 37 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 36 -1 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -1 202 36 -1 202 36 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 37 11 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 11 202 37 11 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 46 -17 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 46 -17 202 49 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 54 -12 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 54 -12 202 58 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 55 -16 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 55 -16 202 58 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 56 -17 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 56 -17 202 58 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 25 12 207 25 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 208 25 12 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 34 5 207 34 minecraft:deepslate
execute if score #zs room matches 4 run fill 4 208 34 5 208 34 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 25 11 207 27 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 25 11 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 26 10 207 27 minecraft:stone
execute if score #zs room matches 4 run fill 10 208 26 10 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 26 12 207 26 minecraft:stone
execute if score #zs room matches 4 run fill 12 208 26 12 208 26 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 33 5 207 33 minecraft:stone
execute if score #zs room matches 4 run fill 4 208 33 5 208 33 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 42 -17 207 45 minecraft:stone
execute if score #zs room matches 4 run fill -19 208 42 -17 208 45 minecraft:tuff
execute if score #zs room matches 4 run fill -1 186 20 5 199 28 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 186 39 -3 199 44 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 186 42 -8 199 50 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 186 43 -6 199 51 minecraft:deepslate
execute if score #zs room matches 4 run fill -7 186 46 -3 199 51 minecraft:deepslate
execute if score #zs room matches 4 run fill -9 186 53 -3 199 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 186 21 4 186 27 minecraft:deepslate
execute if score #zs room matches 6 run fill 0 187 21 4 188 27 minecraft:lava
execute if score #zs room matches 7 run fill 0 189 21 4 201 27 minecraft:air
execute if score #zs room matches 8 run fill -8 186 40 -4 186 43 minecraft:deepslate
execute if score #zs room matches 8 run fill -8 187 40 -4 188 43 minecraft:lava
execute if score #zs room matches 8 run fill -8 189 40 -4 201 43 minecraft:air
execute if score #zs room matches 8 run fill -10 186 43 -9 186 49 minecraft:deepslate
execute if score #zs room matches 8 run fill -10 187 43 -9 188 49 minecraft:lava
execute if score #zs room matches 8 run fill -10 189 43 -9 201 49 minecraft:air
execute if score #zs room matches 8 run fill -8 186 44 -7 186 50 minecraft:deepslate
execute if score #zs room matches 8 run fill -8 187 44 -7 188 50 minecraft:lava
execute if score #zs room matches 8 run fill -8 189 44 -7 201 50 minecraft:air
execute if score #zs room matches 8 run fill -6 186 47 -4 186 50 minecraft:deepslate
execute if score #zs room matches 8 run fill -6 187 47 -4 188 50 minecraft:lava
execute if score #zs room matches 9 run fill -6 189 47 -4 201 50 minecraft:air
execute if score #zs room matches 9 run fill -8 186 54 -4 186 58 minecraft:deepslate
execute if score #zs room matches 9 run fill -8 187 54 -4 188 58 minecraft:lava
execute if score #zs room matches 9 run fill -8 189 54 -4 201 58 minecraft:air
execute if score #zs room matches 9 positioned 15 201 31 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 13 201 32 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -3 203 35 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -16 201 51 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -6 201 53 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -5 201 26 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 8 203 36 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -9 201 52 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -18 203 47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -2 201 44 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -19 203 49 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 9 201 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 15 201 38 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 9 201 27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -18 201 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -2 201 48 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 run setblock -19 203 22 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -2 203 42 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -2 203 50 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -2 203 53 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 4 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -2 203 49 minecraft:wall_torch[facing=west]
return 10
