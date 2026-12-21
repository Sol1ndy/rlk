# 구역 건설 (first11_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 21 39 208 38 minecraft:air
execute if score #zs room matches 1 run fill 21 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 40 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 28 200 32 32 200 35 minecraft:gravel
execute if score #zs room matches 4 run fill 43 200 28 45 200 29 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 55 200 37 58 200 40 minecraft:deepslate
execute if score #zs room matches 4 run fill 43 200 26 45 200 29 minecraft:deepslate
execute if score #zs room matches 4 run fill 41 200 46 43 200 48 minecraft:gravel
execute if score #zs room matches 4 run fill 20 205 21 20 208 26 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 203 34 20 206 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 208 28 20 210 31 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 206 34 20 207 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 25 201 20 30 203 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 206 20 33 208 20 minecraft:andesite
execute if score #zs room matches 4 run fill 32 209 20 34 210 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 24 204 39 28 206 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 37 207 39 38 207 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 31 201 39 33 201 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 24 59 207 26 minecraft:andesite
execute if score #zs room matches 4 run fill 59 210 30 59 210 35 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 201 26 59 201 31 minecraft:andesite
execute if score #zs room matches 4 run fill 59 204 21 59 204 24 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 48 201 20 50 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 47 210 20 51 210 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 55 206 20 55 208 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 210 40 40 210 42 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 202 43 40 203 45 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 40 204 42 40 207 45 minecraft:tuff
execute if score #zs room matches 4 run fill 40 202 49 40 204 53 minecraft:tuff
execute if score #zs room matches 4 run fill 40 203 40 40 203 40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 202 55 40 205 57 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 207 46 59 210 51 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 206 53 59 206 57 minecraft:copper_ore
execute if score #zs room matches 4 run fill 42 209 59 44 209 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 53 205 59 58 208 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 52 201 59 52 203 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 5 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 22 201 21 32 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 21 54 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 22 21 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 22 33 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 22 53 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 23 28 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 23 32 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 24 28 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 25 30 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 26 31 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 26 58 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 27 29 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 27 41 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 27 58 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 28 40 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 28 42 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 29 39 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 30 38 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 31 37 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 33 39 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 34 41 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 34 43 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 35 41 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 44 58 201 54 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 45 55 201 53 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 46 54 201 55 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 47 53 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 50 52 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 51 48 201 51 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 21 58 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 55 202 21 58 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 27 30 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 27 30 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 29 41 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 29 41 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 30 39 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 39 202 30 39 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 29 30 201 29 minecraft:stone
execute if score #zs room matches 5 run fill 30 202 29 30 202 29 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 28 31 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 203 28 31 203 28 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 27 31 202 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 203 27 31 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 29 31 202 29 minecraft:stone
execute if score #zs room matches 5 run fill 31 203 29 31 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 26 32 203 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 204 26 32 204 27 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 26 38 203 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 204 26 38 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 26 35 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 33 204 26 35 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 28 32 203 29 minecraft:stone
execute if score #zs room matches 5 run fill 32 204 28 32 204 29 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 48 52 205 48 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 206 48 52 206 48 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 47 52 205 47 minecraft:stone
execute if score #zs room matches 5 run fill 51 206 47 52 206 47 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 21 38 207 23 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 208 21 38 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 24 47 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 47 208 24 47 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 23 30 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 23 30 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 23 48 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 47 208 23 48 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 24 29 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 24 29 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 24 48 207 24 minecraft:stone
execute if score #zs room matches 5 run fill 48 208 24 48 208 24 minecraft:tuff
execute if score #zs room matches 5 positioned 44 201 47 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 24 201 36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 27 201 38 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 51 201 21 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 26 201 35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 40 201 37 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 46 201 33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 44 201 22 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 40 202 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 48 201 47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 52 202 55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 26 202 27 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 47 201 56 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 42 201 27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 55 205 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 41 203 58 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 58 204 45 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 36 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 58 203 30 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 58 203 41 minecraft:wall_torch[facing=west]
return 6
