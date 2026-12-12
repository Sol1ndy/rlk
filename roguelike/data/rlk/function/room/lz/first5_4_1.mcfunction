# 구역 건설 (first5_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 3 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 40 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 21 209 40 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 27 200 46 28 200 49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 30 200 27 34 200 29 minecraft:gravel
execute if score #zs room matches 4 run fill 23 200 40 24 200 41 minecraft:cobblestone
execute if score #zs room matches 4 run fill 37 200 33 38 200 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill 7 200 30 11 200 32 minecraft:cobblestone
execute if score #zs room matches 4 run fill 28 200 44 31 200 45 minecraft:gravel
execute if score #zs room matches 4 run fill 30 200 21 32 200 22 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 200 36 17 200 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 200 47 35 200 49 minecraft:gravel
execute if score #zs room matches 4 run fill 10 200 21 13 200 22 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 205 29 0 207 29 minecraft:andesite
execute if score #zs room matches 4 run fill 0 204 24 0 207 27 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 34 0 210 38 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 204 36 0 207 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 206 32 0 206 33 minecraft:tuff
execute if score #zs room matches 4 run fill 0 207 39 0 207 39 minecraft:andesite
execute if score #zs room matches 4 run fill 2 205 20 7 207 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 14 209 20 15 210 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 1 204 20 6 207 20 minecraft:tuff
execute if score #zs room matches 4 run fill 2 208 20 6 210 20 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 39 18 204 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 17 208 39 17 209 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 6 203 39 10 206 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 210 39 8 210 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 201 22 39 203 27 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 208 20 39 209 22 minecraft:andesite
execute if score #zs room matches 4 run fill 39 202 21 39 202 25 minecraft:copper_ore
execute if score #zs room matches 4 run fill 39 209 36 39 210 37 minecraft:deepslate
execute if score #zs room matches 4 run fill 26 204 20 30 204 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 35 202 20 37 205 20 minecraft:tuff
execute if score #zs room matches 4 run fill 35 210 20 38 210 20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 26 204 20 29 205 20 minecraft:andesite
execute if score #zs room matches 4 run fill 26 208 20 27 210 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 35 203 20 37 205 20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 202 40 20 204 42 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 210 47 20 210 51 minecraft:tuff
execute if score #zs room matches 4 run fill 20 209 40 20 210 41 minecraft:andesite
execute if score #zs room matches 4 run fill 20 202 43 20 203 47 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 40 20 205 41 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 201 43 39 203 44 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 201 53 39 203 53 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 201 54 39 203 56 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 202 40 39 203 45 minecraft:cobblestone
execute if score #zs room matches 5 run fill 35 210 59 35 210 59 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 59 34 201 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 22 204 59 27 207 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 203 59 37 206 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 22 205 59 23 208 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 30 205 59 33 207 59 minecraft:andesite
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 1 201 22 5 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 23 6 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 24 7 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 24 38 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 25 8 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 25 37 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 26 21 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 26 35 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 27 6 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 27 18 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 27 22 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 27 38 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 28 17 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 29 16 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 33 21 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 34 21 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 43 23 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 53 31 201 55 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 54 29 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 55 28 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 56 31 201 57 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 58 27 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 58 38 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 24 5 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 24 5 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 25 6 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 6 202 25 6 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 25 38 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 25 38 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 28 21 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 18 202 28 21 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 44 22 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 44 22 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 56 30 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 56 30 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 58 31 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 58 31 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 44 23 201 44 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 202 44 23 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 45 23 202 47 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 203 45 23 203 47 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 45 25 202 48 minecraft:stone
execute if score #zs room matches 5 run fill 24 203 45 25 203 48 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 48 23 202 48 minecraft:stone
execute if score #zs room matches 5 run fill 21 203 48 23 203 48 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 52 23 206 53 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 207 52 23 207 53 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 51 25 206 52 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 51 25 207 52 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 53 24 206 53 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 53 24 207 53 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 38 14 207 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 10 208 38 14 208 38 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 42 38 207 43 minecraft:deepslate
execute if score #zs room matches 5 run fill 38 208 42 38 208 43 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 24 10 207 26 minecraft:stone
execute if score #zs room matches 5 run fill 10 208 24 10 208 26 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 25 9 207 25 minecraft:stone
execute if score #zs room matches 5 run fill 9 208 25 9 208 25 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 25 11 207 25 minecraft:stone
execute if score #zs room matches 5 run fill 11 208 25 11 208 25 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 27 14 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 13 208 27 14 208 28 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 38 15 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 15 208 38 15 208 38 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 41 38 207 41 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 41 38 208 41 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 44 38 207 46 minecraft:stone
execute if score #zs room matches 5 run fill 38 208 44 38 208 46 minecraft:tuff
execute if score #zs room matches 5 positioned 20 201 23 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 32 201 44 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 19 201 35 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 5 positioned 31 201 48 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 34 201 42 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 33 201 57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 29 201 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 9 201 38 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 5 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 27 201 46 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 16 202 30 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 36 201 49 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 21 206 45 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 8 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 3 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 38 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 1 205 25 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 6 203 38 minecraft:wall_torch[facing=north]
return 6
