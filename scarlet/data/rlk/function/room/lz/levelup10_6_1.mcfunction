# 구역 건설 (levelup10_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 38 minecraft:air
execute if score #zs room matches 2 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 54 200 23 56 200 24 minecraft:cobblestone
execute if score #zs room matches 2 run fill 50 200 24 51 200 25 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 207 23 40 207 26 minecraft:copper_ore
execute if score #zs room matches 2 run fill 40 207 20 40 207 25 minecraft:andesite
execute if score #zs room matches 2 run fill 40 207 27 40 209 28 minecraft:andesite
execute if score #zs room matches 2 run fill 59 206 24 59 209 27 minecraft:iron_ore
execute if score #zs room matches 2 run fill 59 210 22 59 210 22 minecraft:andesite
execute if score #zs room matches 2 run fill 59 208 25 59 210 30 minecraft:deepslate
execute if score #zs room matches 2 run fill 41 204 20 41 205 20 minecraft:tuff
execute if score #zs room matches 2 run fill 46 204 20 49 206 20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 48 210 20 53 210 20 minecraft:andesite
execute if score #zs room matches 2 run fill 46 203 20 50 205 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 42 206 39 42 207 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 57 207 39 58 209 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 57 201 39 58 202 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 40 206 39 42 209 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 21 58 210 38 minecraft:air
execute if score #zs room matches 2 run fill 51 201 35 55 201 37 minecraft:tuff
execute if score #zs room matches 2 run fill 50 201 36 50 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 56 201 36 56 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 49 201 38 49 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 54 201 38 55 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 57 201 38 57 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 51 201 38 53 206 38 minecraft:stone
execute if score #zs room matches 2 run fill 51 207 38 53 207 38 minecraft:tuff
execute if score #zs room matches 2 positioned 43 201 38 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 56 201 31 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 48 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 43 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 56 201 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 43 201 32 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 41 203 37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 58 203 28 minecraft:wall_torch[facing=west]
return 3
