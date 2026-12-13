# 구역 건설 (levelup1_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 0 40 214 19 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 0 59 214 19 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 0 58 214 0 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 1 58 213 19 minecraft:air
execute if score #zs room matches 2 run fill 41 214 1 58 214 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 20 40 214 39 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 20 59 214 39 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 39 58 214 39 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 20 58 213 38 minecraft:air
execute if score #zs room matches 3 run fill 41 214 20 58 214 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 43 205 14 44 205 15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 53 205 16 57 205 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 45 205 36 49 205 37 minecraft:deepslate
execute if score #zs room matches 3 run fill 47 205 34 49 205 37 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 40 204 9 40 204 9 minecraft:deepslate
execute if score #zs room matches 3 run fill 40 207 11 40 208 11 minecraft:tuff
execute if score #zs room matches 3 run fill 40 208 10 40 210 13 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 40 211 6 40 211 7 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 40 204 9 40 205 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 215 8 59 215 12 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 205 11 59 206 12 minecraft:andesite
execute if score #zs room matches 4 run fill 59 215 19 59 215 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 45 206 0 45 209 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 46 210 0 47 210 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 47 201 0 51 202 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 214 36 40 215 37 minecraft:copper_ore
execute if score #zs room matches 4 run fill 40 204 30 40 205 33 minecraft:deepslate
execute if score #zs room matches 4 run fill 40 207 32 40 209 33 minecraft:tuff
execute if score #zs room matches 4 run fill 40 211 25 40 214 29 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 214 35 40 214 37 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 212 21 59 213 25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 214 35 59 215 35 minecraft:copper_ore
execute if score #zs room matches 4 run fill 59 205 33 59 208 38 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 214 29 59 215 33 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 211 33 59 213 37 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 39 55 203 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 47 206 39 47 209 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 49 202 39 52 204 39 minecraft:tuff
execute if score #zs room matches 4 run fill 53 205 39 56 207 39 minecraft:andesite
execute if score #zs room matches 4 run fill 40 215 0 40 215 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 215 0 59 215 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 0 58 215 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 1 58 215 19 minecraft:air
execute if score #zs room matches 4 run fill 40 215 20 40 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 215 20 59 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 39 58 215 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 215 20 58 215 38 minecraft:air
execute if score #zs room matches 4 run fill 41 201 1 41 204 2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 205 1 41 205 2 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 1 58 204 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 50 205 1 58 205 9 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 8 41 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 205 8 41 205 38 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 8 49 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 49 205 8 49 205 38 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 9 42 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 205 9 42 205 38 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 9 48 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 48 205 9 48 205 38 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 10 47 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 205 10 47 205 38 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 10 57 204 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 205 10 57 205 11 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 12 53 204 12 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 205 12 53 205 12 minecraft:tuff
execute if score #zs room matches 6 run fill 56 201 12 57 204 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 56 205 12 57 205 24 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 13 52 204 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 205 13 52 205 26 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 14 55 204 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 55 205 14 55 205 25 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 15 54 204 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 53 205 15 54 205 26 minecraft:tuff
execute if score #zs room matches 6 run fill 58 201 15 58 204 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 58 205 15 58 205 24 minecraft:tuff
execute if score #zs room matches 6 run fill 50 201 27 51 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 50 205 27 51 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 52 201 29 52 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 52 205 29 52 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 53 201 32 53 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 53 205 32 53 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 54 201 34 54 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 54 205 34 54 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 35 55 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 55 205 35 55 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 56 201 36 58 204 38 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 56 205 36 58 205 38 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 1 42 205 2 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 206 1 42 206 2 minecraft:tuff
execute if score #zs room matches 6 run fill 49 201 1 49 205 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 49 206 1 49 206 7 minecraft:tuff
execute if score #zs room matches 6 run fill 41 201 3 41 205 7 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 41 206 3 41 206 7 minecraft:tuff
execute if score #zs room matches 6 run fill 42 201 8 42 205 8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 42 206 8 42 206 8 minecraft:tuff
execute if score #zs room matches 6 run fill 48 201 8 48 205 8 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 48 206 8 48 206 8 minecraft:tuff
execute if score #zs room matches 6 run fill 43 201 9 44 205 9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 43 206 9 44 206 9 minecraft:tuff
execute if score #zs room matches 6 run fill 47 201 9 47 205 9 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 47 206 9 47 206 9 minecraft:tuff
execute if score #zs room matches 6 run fill 56 201 25 58 205 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 56 206 25 58 206 25 minecraft:tuff
execute if score #zs room matches 6 run fill 55 201 26 56 205 34 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 55 206 26 56 206 34 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 27 54 205 33 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 54 206 27 54 206 33 minecraft:tuff
execute if score #zs room matches 7 run fill 53 201 29 53 205 31 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 53 206 29 53 206 31 minecraft:tuff
execute if score #zs room matches 7 run fill 57 201 30 58 205 35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 57 206 30 58 206 35 minecraft:tuff
execute if score #zs room matches 7 run fill 56 201 35 56 205 35 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 56 206 35 56 206 35 minecraft:tuff
execute if score #zs room matches 7 run fill 43 201 1 48 206 2 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 43 207 1 48 207 2 minecraft:tuff
execute if score #zs room matches 7 run fill 42 201 3 43 206 3 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 42 207 3 43 207 3 minecraft:tuff
execute if score #zs room matches 7 run fill 47 201 3 48 206 3 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 47 207 3 48 207 3 minecraft:tuff
execute if score #zs room matches 7 run fill 42 201 4 42 206 7 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 42 207 4 42 207 7 minecraft:tuff
execute if score #zs room matches 7 run fill 48 201 4 48 206 7 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 48 207 4 48 207 7 minecraft:tuff
execute if score #zs room matches 7 run fill 43 201 7 43 206 8 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 43 207 7 43 207 8 minecraft:tuff
execute if score #zs room matches 7 run fill 47 201 7 47 206 8 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 47 207 7 47 207 8 minecraft:tuff
execute if score #zs room matches 7 run fill 44 201 8 44 206 8 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 44 207 8 44 207 8 minecraft:tuff
execute if score #zs room matches 7 run fill 44 201 3 46 207 7 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 44 208 3 46 208 7 minecraft:tuff
execute if score #zs room matches 7 run fill 43 201 4 43 207 6 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 43 208 4 43 208 6 minecraft:tuff
execute if score #zs room matches 7 run fill 47 201 4 47 207 6 minecraft:cobbled_deepslate
execute if score #zs room matches 7 run fill 47 208 4 47 208 6 minecraft:tuff
execute if score #zs room matches 7 run fill 57 201 26 58 211 29 minecraft:stone
execute if score #zs room matches 7 run fill 57 212 26 58 212 29 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 12 55 212 13 minecraft:deepslate
execute if score #zs room matches 7 run fill 54 213 12 55 213 13 minecraft:tuff
execute if score #zs room matches 7 run fill 45 201 8 46 212 9 minecraft:stone
execute if score #zs room matches 7 run fill 45 213 8 46 213 9 minecraft:tuff
execute if score #zs room matches 7 run fill 58 201 10 58 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 58 213 10 58 213 14 minecraft:tuff
execute if score #zs room matches 7 run fill 53 201 13 53 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 53 213 13 53 213 14 minecraft:tuff
execute if score #zs room matches 7 run fill 54 201 14 54 212 14 minecraft:stone
execute if score #zs room matches 7 run fill 54 213 14 54 213 14 minecraft:tuff
execute if score #zs room matches 7 run fill 52 201 27 53 212 28 minecraft:stone
execute if score #zs room matches 7 run fill 52 213 27 53 213 28 minecraft:tuff
execute if score #zs room matches 7 positioned 51 206 9 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 56 206 8 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 50 206 5 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 55 206 37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 54 206 20 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 42 206 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 47 206 23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 42 206 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 47 206 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 41 206 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 run setblock 58 208 6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 58 208 2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 41 208 26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 41 209 7 minecraft:wall_torch[facing=east]
return 8
