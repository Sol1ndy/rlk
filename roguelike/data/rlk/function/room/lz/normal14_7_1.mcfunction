# 구역 건설 (normal14_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -41 210 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 210 19 minecraft:air
execute if score #zs room matches 3 run fill -59 209 1 -42 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 5 run fill -60 201 20 -41 210 39 minecraft:stone
execute if score #zs room matches 6 run fill -59 201 20 -42 210 39 minecraft:air
execute if score #zs room matches 7 run fill -59 209 20 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 8 run fill -60 200 40 -41 200 59 minecraft:tuff
execute if score #zs room matches 9 run fill -60 201 40 -41 210 59 minecraft:stone
execute if score #zs room matches 10 run fill -59 201 40 -42 210 58 minecraft:air
execute if score #zs room matches 11 run fill -59 209 40 -42 209 58 minecraft:light[level=15]
execute if score #zs room matches 12 run fill -46 200 9 -44 200 12 minecraft:gravel
execute if score #zs room matches 13 run fill -55 200 53 -52 200 54 minecraft:deepslate
execute if score #zs room matches 14 run fill -59 200 46 -55 200 49 minecraft:gravel
execute if score #zs room matches 15 run fill -54 200 51 -53 200 52 minecraft:coarse_dirt
execute if score #zs room matches 16 run fill -57 200 26 -53 200 29 minecraft:coarse_dirt
execute if score #zs room matches 17 run fill -49 200 29 -47 200 32 minecraft:cobblestone
execute if score #zs room matches 18 run fill -60 202 0 -60 203 1 minecraft:andesite
execute if score #zs room matches 19 run fill -60 205 10 -60 205 15 minecraft:copper_ore
execute if score #zs room matches 20 run fill -60 201 16 -60 203 16 minecraft:deepslate
execute if score #zs room matches 21 run fill -41 204 2 -41 204 3 minecraft:andesite
execute if score #zs room matches 22 run fill -41 210 1 -41 210 1 minecraft:andesite
execute if score #zs room matches 22 run fill -41 201 5 -41 204 9 minecraft:deepslate
execute if score #zs room matches 22 run fill -42 208 0 -42 210 0 minecraft:andesite
execute if score #zs room matches 22 run fill -43 206 0 -43 207 0 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 208 0 -60 210 0 minecraft:copper_ore
execute if score #zs room matches 22 run fill -55 201 0 -52 201 0 minecraft:coal_ore
execute if score #zs room matches 22 run fill -57 206 0 -53 208 0 minecraft:andesite
execute if score #zs room matches 22 run fill -51 208 0 -51 210 0 minecraft:andesite
execute if score #zs room matches 22 run fill -60 208 21 -60 209 21 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 208 24 -60 210 28 minecraft:copper_ore
execute if score #zs room matches 22 run fill -60 210 26 -60 210 26 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 205 32 -60 208 37 minecraft:tuff
execute if score #zs room matches 22 run fill -60 204 27 -60 206 32 minecraft:iron_ore
execute if score #zs room matches 22 run fill -60 207 24 -60 209 27 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 206 20 -41 209 20 minecraft:andesite
execute if score #zs room matches 22 run fill -41 202 24 -41 205 24 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 206 24 -41 208 29 minecraft:copper_ore
execute if score #zs room matches 22 run fill -41 205 24 -41 206 24 minecraft:deepslate
execute if score #zs room matches 22 run fill -60 202 54 -60 204 54 minecraft:andesite
execute if score #zs room matches 22 run fill -60 204 58 -60 205 59 minecraft:deepslate
execute if score #zs room matches 22 run fill -60 202 45 -60 205 46 minecraft:cobblestone
execute if score #zs room matches 22 run fill -60 208 43 -60 210 48 minecraft:deepslate
execute if score #zs room matches 22 run fill -41 209 52 -41 210 56 minecraft:iron_ore
execute if score #zs room matches 22 run fill -41 205 47 -41 208 52 minecraft:cobblestone
execute if score #zs room matches 22 run fill -41 208 52 -41 210 52 minecraft:deepslate
execute if score #zs room matches 22 run fill -41 210 49 -41 210 53 minecraft:andesite
execute if score #zs room matches 22 run fill -47 205 59 -47 206 59 minecraft:tuff
execute if score #zs room matches 22 run fill -44 203 59 -43 205 59 minecraft:tuff
execute if score #zs room matches 22 run fill -51 203 59 -47 206 59 minecraft:spruce_planks
execute if score #zs room matches 22 run fill -50 203 59 -49 203 59 minecraft:deepslate
execute if score #zs room matches 22 run fill -59 201 1 -46 201 1 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 2 -59 201 2 minecraft:tuff
execute if score #zs room matches 22 run fill -55 201 2 -46 201 2 minecraft:tuff
execute if score #zs room matches 22 run fill -53 201 3 -46 201 3 minecraft:tuff
execute if score #zs room matches 22 run fill -53 201 4 -47 201 4 minecraft:tuff
execute if score #zs room matches 22 run fill -52 201 5 -47 201 5 minecraft:tuff
execute if score #zs room matches 22 run fill -50 201 6 -48 201 6 minecraft:tuff
execute if score #zs room matches 22 run fill -53 201 8 -51 201 9 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 10 -59 201 11 minecraft:tuff
execute if score #zs room matches 22 run fill -55 201 10 -52 201 10 minecraft:tuff
execute if score #zs room matches 22 run fill -58 201 11 -53 201 11 minecraft:tuff
execute if score #zs room matches 22 run fill -46 201 16 -46 201 16 minecraft:tuff
execute if score #zs room matches 22 run fill -49 201 17 -47 201 17 minecraft:tuff
execute if score #zs room matches 22 run fill -45 201 17 -43 201 17 minecraft:tuff
execute if score #zs room matches 22 run fill -50 201 18 -49 201 18 minecraft:tuff
execute if score #zs room matches 22 run fill -43 201 18 -42 201 18 minecraft:tuff
execute if score #zs room matches 22 run fill -50 201 19 -50 201 20 minecraft:tuff
execute if score #zs room matches 22 run fill -51 201 21 -51 201 21 minecraft:tuff
execute if score #zs room matches 22 run fill -50 201 24 -46 201 24 minecraft:tuff
execute if score #zs room matches 22 run fill -43 201 24 -42 201 24 minecraft:tuff
execute if score #zs room matches 22 run fill -45 201 25 -43 201 25 minecraft:tuff
execute if score #zs room matches 22 run fill -57 201 31 -57 201 32 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 32 -58 201 32 minecraft:tuff
execute if score #zs room matches 22 run fill -56 201 32 -56 201 34 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 33 -59 201 33 minecraft:tuff
execute if score #zs room matches 22 run fill -55 201 35 -53 201 35 minecraft:tuff
execute if score #zs room matches 22 run fill -54 201 36 -54 201 37 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 37 -59 201 38 minecraft:tuff
execute if score #zs room matches 22 run fill -55 201 37 -55 201 38 minecraft:tuff
execute if score #zs room matches 22 run fill -58 201 38 -56 201 38 minecraft:tuff
execute if score #zs room matches 22 run fill -57 201 39 -57 201 39 minecraft:tuff
execute if score #zs room matches 22 run fill -50 201 45 -50 201 51 minecraft:tuff
execute if score #zs room matches 22 run fill -49 201 52 -49 201 53 minecraft:tuff
execute if score #zs room matches 22 run fill -48 201 53 -48 201 55 minecraft:tuff
execute if score #zs room matches 22 run fill -58 201 2 -56 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 22 run fill -58 202 2 -56 202 10 minecraft:tuff
execute if score #zs room matches 22 run fill -59 201 3 -59 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 22 run fill -59 202 3 -59 202 9 minecraft:tuff
execute if score #zs room matches 22 run fill -55 201 3 -54 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 22 run fill -55 202 3 -54 202 9 minecraft:tuff
execute if score #zs room matches 22 run fill -53 201 5 -53 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -53 202 5 -53 202 7 minecraft:tuff
execute if score #zs room matches 23 run fill -46 201 17 -46 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -46 202 17 -46 202 18 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 18 -47 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -48 202 18 -47 202 18 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 18 -44 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -45 202 18 -44 202 18 minecraft:tuff
execute if score #zs room matches 23 run fill -49 201 19 -48 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -49 202 19 -48 202 19 minecraft:tuff
execute if score #zs room matches 23 run fill -44 201 19 -44 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -44 202 19 -44 202 19 minecraft:tuff
execute if score #zs room matches 23 run fill -49 201 20 -49 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -49 202 20 -49 202 23 minecraft:tuff
execute if score #zs room matches 23 run fill -50 201 21 -50 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -50 202 21 -50 202 21 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 23 -46 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -48 202 23 -46 202 23 minecraft:tuff
execute if score #zs room matches 23 run fill -44 201 23 -44 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -44 202 23 -44 202 24 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 24 -45 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -45 202 24 -45 202 24 minecraft:tuff
execute if score #zs room matches 23 run fill -58 201 33 -57 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -58 202 33 -57 202 37 minecraft:tuff
execute if score #zs room matches 23 run fill -59 201 34 -59 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -59 202 34 -59 202 36 minecraft:tuff
execute if score #zs room matches 23 run fill -56 201 35 -56 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -56 202 35 -56 202 37 minecraft:tuff
execute if score #zs room matches 23 run fill -55 201 36 -55 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -55 202 36 -55 202 36 minecraft:tuff
execute if score #zs room matches 23 run fill -49 201 46 -49 201 51 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -49 202 46 -49 202 51 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 50 -48 201 52 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -48 202 50 -48 202 52 minecraft:tuff
execute if score #zs room matches 23 run fill -42 201 50 -42 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -42 202 50 -42 202 50 minecraft:tuff
execute if score #zs room matches 23 run fill -47 201 52 -47 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -47 202 52 -47 202 55 minecraft:tuff
execute if score #zs room matches 23 run fill -46 201 53 -46 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -46 202 53 -46 202 55 minecraft:tuff
execute if score #zs room matches 23 run fill -43 201 58 -42 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -43 202 58 -42 202 58 minecraft:tuff
execute if score #zs room matches 23 run fill -49 201 45 -49 201 45 minecraft:stone
execute if score #zs room matches 23 run fill -49 202 45 -49 202 45 minecraft:tuff
execute if score #zs room matches 23 run fill -47 201 19 -45 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -47 203 19 -45 203 22 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 20 -48 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -48 203 20 -48 203 22 minecraft:tuff
execute if score #zs room matches 23 run fill -44 201 20 -44 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -44 203 20 -44 203 22 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 23 -45 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -45 203 23 -45 203 23 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 49 -42 202 49 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -48 203 49 -42 203 49 minecraft:tuff
execute if score #zs room matches 23 run fill -47 201 50 -43 202 50 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -47 203 50 -43 203 50 minecraft:tuff
execute if score #zs room matches 23 run fill -47 201 51 -46 202 51 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -47 203 51 -46 203 51 minecraft:tuff
execute if score #zs room matches 23 run fill -44 201 51 -42 202 51 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -44 203 51 -42 203 51 minecraft:tuff
execute if score #zs room matches 23 run fill -43 201 52 -42 202 57 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -43 203 52 -42 203 57 minecraft:tuff
execute if score #zs room matches 23 run fill -44 201 53 -44 202 55 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -44 203 53 -44 203 55 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 54 -45 202 55 minecraft:cobbled_deepslate
execute if score #zs room matches 23 run fill -45 203 54 -45 203 55 minecraft:tuff
execute if score #zs room matches 23 run fill -42 201 42 -42 202 43 minecraft:deepslate
execute if score #zs room matches 23 run fill -42 203 42 -42 203 43 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 44 -43 202 45 minecraft:deepslate
execute if score #zs room matches 23 run fill -45 203 44 -43 203 45 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 42 -43 202 43 minecraft:stone
execute if score #zs room matches 23 run fill -48 203 42 -43 203 43 minecraft:tuff
execute if score #zs room matches 23 run fill -48 201 44 -46 202 48 minecraft:stone
execute if score #zs room matches 23 run fill -48 203 44 -46 203 48 minecraft:tuff
execute if score #zs room matches 23 run fill -42 201 44 -42 202 48 minecraft:stone
execute if score #zs room matches 23 run fill -42 203 44 -42 203 48 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 46 -43 202 48 minecraft:stone
execute if score #zs room matches 23 run fill -45 203 46 -43 203 48 minecraft:tuff
execute if score #zs room matches 23 run fill -54 201 42 -54 206 43 minecraft:deepslate
execute if score #zs room matches 23 run fill -54 207 42 -54 207 43 minecraft:tuff
execute if score #zs room matches 23 run fill -53 201 43 -53 206 43 minecraft:deepslate
execute if score #zs room matches 23 run fill -53 207 43 -53 207 43 minecraft:tuff
execute if score #zs room matches 23 run fill -43 201 31 -42 206 33 minecraft:stone
execute if score #zs room matches 23 run fill -43 207 31 -42 207 33 minecraft:tuff
execute if score #zs room matches 23 run fill -55 201 43 -55 206 43 minecraft:stone
execute if score #zs room matches 23 run fill -55 207 43 -55 207 43 minecraft:tuff
execute if score #zs room matches 23 run fill -54 201 44 -54 206 44 minecraft:stone
execute if score #zs room matches 23 run fill -54 207 44 -54 207 44 minecraft:tuff
execute if score #zs room matches 23 run fill -52 201 6 -51 207 7 minecraft:deepslate
execute if score #zs room matches 23 run fill -52 208 6 -51 208 7 minecraft:tuff
execute if score #zs room matches 23 run fill -42 201 19 -42 207 23 minecraft:deepslate
execute if score #zs room matches 23 run fill -42 208 19 -42 208 23 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 52 -44 207 52 minecraft:deepslate
execute if score #zs room matches 23 run fill -45 208 52 -44 208 52 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 53 -45 207 53 minecraft:deepslate
execute if score #zs room matches 23 run fill -45 208 53 -45 208 53 minecraft:tuff
execute if score #zs room matches 23 run fill -43 201 19 -43 207 23 minecraft:stone
execute if score #zs room matches 23 run fill -43 208 19 -43 208 23 minecraft:tuff
execute if score #zs room matches 23 run fill -51 201 22 -50 207 23 minecraft:stone
execute if score #zs room matches 23 run fill -51 208 22 -50 208 23 minecraft:tuff
execute if score #zs room matches 23 run fill -45 201 51 -45 207 51 minecraft:stone
execute if score #zs room matches 23 run fill -45 208 51 -45 208 51 minecraft:tuff
execute if score #zs room matches 23 run fill -46 201 52 -46 207 52 minecraft:stone
execute if score #zs room matches 23 run fill -46 208 52 -46 208 52 minecraft:tuff
execute if score #zs room matches 23 run fill -49 201 56 -44 207 58 minecraft:stone
execute if score #zs room matches 23 run fill -49 208 56 -44 208 58 minecraft:tuff
execute if score #zs room matches 23 positioned -47 204 20 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 23 positioned -59 201 39 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 23 positioned -48 201 12 run function rlk:room/prop/m_post
execute if score #zs room matches 23 positioned -54 201 14 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 23 positioned -55 201 23 run function rlk:room/prop/m_torch
execute if score #zs room matches 23 positioned -45 201 40 run function rlk:room/prop/m_pebble
execute if score #zs room matches 23 positioned -54 203 4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 23 positioned -50 202 24 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 23 positioned -53 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 23 positioned -57 201 45 run function rlk:room/prop/m_pebble
execute if score #zs room matches 23 positioned -58 201 44 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 23 positioned -44 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 23 positioned -53 201 44 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 23 run setblock -59 203 45 minecraft:wall_torch[facing=east]
execute if score #zs room matches 23 run setblock -59 203 46 minecraft:wall_torch[facing=east]
execute if score #zs room matches 23 run setblock -59 204 38 minecraft:wall_torch[facing=east]
execute if score #zs room matches 23 run setblock -42 203 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 23 run setblock -42 203 2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 23 run setblock -42 206 55 minecraft:wall_torch[facing=west]
return 24
