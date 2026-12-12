# 구역 건설 (boss7_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 29 200 15 33 200 16 minecraft:deepslate
execute if score #zs room matches 5 run fill 34 200 -12 36 200 -9 minecraft:gravel
execute if score #zs room matches 5 run fill 28 200 9 32 200 11 minecraft:gravel
execute if score #zs room matches 5 run fill 41 200 4 42 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 -6 30 200 -3 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 200 -14 48 200 -13 minecraft:cobblestone
execute if score #zs room matches 5 run fill 47 200 11 49 200 12 minecraft:deepslate
execute if score #zs room matches 5 run fill 57 200 -5 58 200 -2 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 29 200 -13 32 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 34 200 -2 36 200 -1 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 35 200 -3 37 200 0 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 20 205 -12 20 208 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 206 -7 20 207 -5 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 204 -1 20 207 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 29 203 -20 33 203 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 202 -20 35 204 -20 minecraft:iron_ore
execute if score #zs room matches 5 run fill 21 204 -20 21 207 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 206 -20 39 209 -20 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 204 -20 22 205 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 205 19 20 207 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 205 4 20 207 8 minecraft:tuff
execute if score #zs room matches 5 run fill 20 207 10 20 209 15 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 203 14 20 203 17 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 209 16 20 209 16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 206 0 20 207 1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 25 205 19 26 208 19 minecraft:deepslate
execute if score #zs room matches 5 run fill 25 207 19 26 209 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 25 202 19 30 202 19 minecraft:iron_ore
execute if score #zs room matches 5 run fill 32 202 19 34 203 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 203 19 32 205 19 minecraft:tuff
execute if score #zs room matches 5 run fill 34 204 19 39 204 19 minecraft:tuff
execute if score #zs room matches 5 run fill 59 210 -19 59 210 -14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 207 -15 59 208 -13 minecraft:tuff
execute if score #zs room matches 5 run fill 59 206 -8 59 206 -8 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 201 -20 59 202 -19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 59 205 -8 59 205 -5 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 201 -20 58 204 -20 minecraft:copper_ore
execute if score #zs room matches 5 run fill 50 208 -20 54 208 -20 minecraft:andesite
execute if score #zs room matches 5 run fill 49 207 -20 54 209 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 50 203 -20 52 205 -20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 54 204 -20 56 207 -20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 46 207 -20 47 207 -20 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 209 11 59 209 15 minecraft:iron_ore
execute if score #zs room matches 5 run fill 59 203 1 59 206 6 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 208 17 59 210 17 minecraft:iron_ore
execute if score #zs room matches 5 run fill 53 208 19 56 208 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 43 206 19 46 207 19 minecraft:tuff
execute if score #zs room matches 5 run fill 46 209 19 46 210 19 minecraft:iron_ore
execute if score #zs room matches 5 run fill 50 205 19 50 206 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 18 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -19 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 positioned 28 201 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 38 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 22 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 25 201 3 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 47 201 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 36 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 29 201 2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 51 201 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 28 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 54 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 34 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 21 203 -9 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 40 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 29 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 58 203 9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 21 203 -8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 21 203 18 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 45 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 21 203 17 minecraft:wall_torch[facing=east]
return 6
