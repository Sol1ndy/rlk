# 구역 건설 (normal20_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 11 200 39 14 200 40 minecraft:deepslate
execute if score #zs room matches 3 run fill 11 200 38 13 200 39 minecraft:gravel
execute if score #zs room matches 3 run fill 0 208 37 0 208 37 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 202 30 0 203 35 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 203 29 0 205 30 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 203 23 19 203 26 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 206 31 19 207 34 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 201 27 19 201 28 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 208 20 18 209 20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 9 208 20 9 209 20 minecraft:deepslate
execute if score #zs room matches 3 run fill 13 203 20 15 205 20 minecraft:tuff
execute if score #zs room matches 3 run fill 13 202 20 13 205 20 minecraft:tuff
execute if score #zs room matches 3 run fill 9 210 20 14 210 20 minecraft:andesite
execute if score #zs room matches 3 run fill 0 206 50 0 206 53 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 206 57 0 206 59 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 209 51 0 210 53 minecraft:tuff
execute if score #zs room matches 3 run fill 19 205 46 19 208 51 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 206 45 19 207 47 minecraft:tuff
execute if score #zs room matches 3 run fill 19 208 52 19 209 55 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 201 54 19 202 58 minecraft:cobblestone
execute if score #zs room matches 3 run fill 17 207 59 19 208 59 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 207 59 15 209 59 minecraft:tuff
execute if score #zs room matches 3 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 3 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 13 201 23 14 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 24 16 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 25 16 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 26 9 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 26 17 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 29 10 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 29 16 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 30 11 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 30 18 201 30 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 31 13 201 33 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 34 14 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 34 18 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 35 17 201 36 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 44 17 201 47 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 45 14 201 47 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 48 12 201 48 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 48 16 201 48 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 49 6 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 49 12 201 49 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 50 10 201 54 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 55 9 201 55 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 56 5 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 56 8 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 24 14 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 24 14 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 25 15 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 25 15 202 25 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 26 10 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 202 26 10 202 28 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 26 16 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 26 16 202 28 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 29 11 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 11 202 29 11 202 29 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 30 13 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 202 30 13 202 30 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 30 17 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 30 17 202 34 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 31 15 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 31 15 202 33 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 31 18 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 202 31 18 202 33 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 34 15 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 34 15 202 34 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 48 15 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 48 15 202 48 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 49 8 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 49 8 202 50 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 50 9 201 54 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 9 202 50 9 202 54 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 51 7 201 52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 51 7 202 52 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 55 8 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 55 8 202 55 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 25 14 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 203 25 14 203 28 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 26 11 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 11 203 26 11 203 28 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 26 15 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 203 26 15 203 28 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 29 13 202 29 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 12 203 29 13 203 29 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 49 14 202 49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 203 49 14 203 49 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 51 8 202 52 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 203 51 8 203 52 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 49 13 202 49 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 203 49 13 203 49 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 49 15 202 49 minecraft:stone
execute if score #zs room matches 4 run fill 15 203 49 15 203 49 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 50 17 203 53 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 204 50 17 204 53 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 52 11 203 53 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 204 52 11 204 53 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 54 14 203 55 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 204 54 14 204 55 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 50 14 203 51 minecraft:stone
execute if score #zs room matches 4 run fill 11 204 50 14 204 51 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 50 18 203 56 minecraft:stone
execute if score #zs room matches 4 run fill 18 204 50 18 204 56 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 52 14 203 53 minecraft:stone
execute if score #zs room matches 4 run fill 12 204 52 14 204 53 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 54 11 203 56 minecraft:stone
execute if score #zs room matches 4 run fill 11 204 54 11 204 56 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 54 17 203 56 minecraft:stone
execute if score #zs room matches 4 run fill 15 204 54 17 204 56 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 56 14 203 56 minecraft:stone
execute if score #zs room matches 4 run fill 12 204 56 14 204 56 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 23 12 207 24 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 208 23 12 208 24 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 24 18 207 27 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 208 24 18 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 29 15 207 29 minecraft:deepslate
execute if score #zs room matches 4 run fill 15 208 29 15 208 29 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 30 14 207 30 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 208 30 14 208 30 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 53 8 207 53 minecraft:deepslate
execute if score #zs room matches 4 run fill 7 208 53 8 208 53 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 23 11 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 11 208 23 11 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 24 10 207 25 minecraft:stone
execute if score #zs room matches 4 run fill 10 208 24 10 208 25 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 28 18 207 29 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 28 18 208 29 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 29 14 207 29 minecraft:stone
execute if score #zs room matches 4 run fill 14 208 29 14 208 29 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 30 15 207 30 minecraft:stone
execute if score #zs room matches 4 run fill 15 208 30 15 208 30 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 54 8 207 54 minecraft:stone
execute if score #zs room matches 4 run fill 7 208 54 8 208 54 minecraft:tuff
execute if score #zs room matches 4 positioned 4 202 56 run function rlk:room/prop/m_post
execute if score #zs room matches 4 positioned 1 201 29 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 4 positioned 6 201 31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned 13 201 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 13 203 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 13 201 41 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned 14 205 53 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 16 202 45 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 2 201 48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 8 201 44 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock 15 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 18 207 53 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock 5 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock 18 207 55 minecraft:wall_torch[facing=west]
return 5
