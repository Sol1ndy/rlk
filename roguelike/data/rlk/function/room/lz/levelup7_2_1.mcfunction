# 구역 건설 (levelup7_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -1 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 21 -1 208 39 minecraft:air
execute if score #zs room matches 1 run fill -19 209 21 -1 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 40 -20 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 59 -1 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 40 -1 208 58 minecraft:air
execute if score #zs room matches 2 run fill -19 209 40 -1 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 21 18 208 39 minecraft:air
execute if score #zs room matches 3 run fill 0 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 40 18 208 58 minecraft:air
execute if score #zs room matches 5 run fill 0 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -14 200 30 -11 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -15 200 38 -12 200 41 minecraft:cobblestone
execute if score #zs room matches 5 run fill 7 200 22 10 200 25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 51 14 200 53 minecraft:gravel
execute if score #zs room matches 5 run fill 16 200 45 17 200 46 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 209 26 -20 210 29 minecraft:tuff
execute if score #zs room matches 5 run fill -20 202 22 -20 204 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill -10 207 20 -6 207 20 minecraft:deepslate
execute if score #zs room matches 5 run fill -13 205 20 -8 206 20 minecraft:tuff
execute if score #zs room matches 5 run fill -18 201 20 -18 202 20 minecraft:andesite
execute if score #zs room matches 5 run fill -20 201 44 -20 202 46 minecraft:tuff
execute if score #zs room matches 5 run fill -20 207 51 -20 210 51 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 202 47 -20 203 50 minecraft:tuff
execute if score #zs room matches 5 run fill -20 210 47 -20 210 50 minecraft:tuff
execute if score #zs room matches 5 run fill -18 204 59 -16 207 59 minecraft:tuff
execute if score #zs room matches 5 run fill -5 202 59 -1 205 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill -4 207 59 -3 208 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 210 33 19 210 36 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 208 31 19 209 33 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 202 28 19 205 30 minecraft:coal_ore
execute if score #zs room matches 5 run fill 19 203 24 19 206 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 205 33 19 206 38 minecraft:copper_ore
execute if score #zs room matches 5 run fill 19 201 34 19 204 38 minecraft:copper_ore
execute if score #zs room matches 5 run fill 14 202 20 14 203 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 203 20 0 205 20 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 20 5 208 20 minecraft:tuff
execute if score #zs room matches 5 run fill 19 210 42 19 210 46 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 205 59 17 207 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 7 210 59 7 210 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 15 207 59 19 210 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill 14 203 59 16 204 59 minecraft:andesite
execute if score #zs room matches 5 run fill 11 201 59 12 202 59 minecraft:andesite
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 21 -1 210 39 minecraft:air
execute if score #zs room matches 5 run fill -20 210 40 -20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 59 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 40 -1 210 58 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 21 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 40 18 210 58 minecraft:air
execute if score #zs room matches 5 run fill 3 201 24 3 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 26 -8 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 26 2 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 26 10 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 27 -10 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 27 -7 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 27 10 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 28 -8 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 29 4 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 29 9 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 30 7 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 32 -9 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 42 12 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 43 -5 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 43 9 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 43 13 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 44 -5 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 44 5 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 44 8 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 44 10 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 45 -11 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 45 0 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 45 11 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -3 201 46 0 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 49 12 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 50 -10 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 50 -4 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 51 -5 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 52 -14 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -1 201 52 0 201 53 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 53 -13 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 56 -15 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 27 -9 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 27 -9 202 31 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 27 8 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 27 8 202 28 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 29 7 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 29 7 202 29 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 44 -6 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 44 -6 202 44 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 44 12 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 11 202 44 12 202 44 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 45 -5 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 45 -5 202 45 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 45 12 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 12 202 45 12 202 48 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 46 -10 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 46 -10 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 46 -4 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -4 202 46 -4 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 49 -9 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 49 -9 202 50 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 49 -5 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 49 -5 202 50 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 50 -6 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 202 50 -6 202 50 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 45 -6 202 47 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 203 45 -6 203 47 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 46 -9 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 203 46 -9 203 48 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 46 -5 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 203 46 -5 203 48 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 48 -6 202 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 203 48 -6 203 49 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 24 -4 207 25 minecraft:deepslate
execute if score #zs room matches 6 run fill -5 208 24 -4 208 25 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 48 -7 207 49 minecraft:deepslate
execute if score #zs room matches 6 run fill -8 208 48 -7 208 49 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 43 -8 207 44 minecraft:stone
execute if score #zs room matches 6 run fill -9 208 43 -8 208 44 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 44 -10 207 45 minecraft:stone
execute if score #zs room matches 6 run fill -10 208 44 -10 208 45 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 45 -9 207 45 minecraft:stone
execute if score #zs room matches 6 run fill -9 208 45 -9 208 45 minecraft:tuff
execute if score #zs room matches 6 run fill -16 186 20 -12 199 30 minecraft:deepslate
execute if score #zs room matches 7 run fill -16 186 32 -12 199 40 minecraft:deepslate
execute if score #zs room matches 7 run fill 15 186 39 19 199 50 minecraft:deepslate
execute if score #zs room matches 8 run fill 2 186 46 9 199 53 minecraft:deepslate
execute if score #zs room matches 9 run fill -15 186 21 -13 186 29 minecraft:deepslate
execute if score #zs room matches 9 run fill -15 187 21 -13 188 29 minecraft:lava
execute if score #zs room matches 9 run fill -15 189 21 -13 201 29 minecraft:air
execute if score #zs room matches 9 run fill -15 186 33 -13 186 39 minecraft:deepslate
execute if score #zs room matches 9 run fill -15 187 33 -13 188 39 minecraft:lava
execute if score #zs room matches 9 run fill -15 189 33 -13 201 39 minecraft:air
execute if score #zs room matches 9 run fill 16 186 40 18 186 49 minecraft:deepslate
execute if score #zs room matches 9 run fill 16 187 40 18 188 49 minecraft:lava
execute if score #zs room matches 9 run fill 16 189 40 18 201 49 minecraft:air
execute if score #zs room matches 10 run fill 3 186 47 8 186 52 minecraft:deepslate
execute if score #zs room matches 10 run fill 3 187 47 8 188 52 minecraft:lava
execute if score #zs room matches 10 run fill 3 189 47 8 201 52 minecraft:air
execute if score #zs room matches 10 positioned 11 201 26 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -17 201 43 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -9 201 21 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 10 positioned 9 201 52 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned -6 201 42 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -9 203 31 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned -13 201 51 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 10 positioned 10 201 34 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned -7 201 37 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 10 positioned -12 201 27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -14 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 5 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 2 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 3 201 35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -12 201 44 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 14 201 34 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned 0 201 58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned -13 201 41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -6 202 51 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 17 201 42 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 14 201 23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 18 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 18 201 58 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock -19 203 25 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 18 203 53 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -19 203 44 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 8 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 18 204 25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock -9 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock -19 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock -16 204 58 minecraft:wall_torch[facing=north]
return 11
