# 구역 건설 (first10_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 1 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 3 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 47 200 28 49 200 30 minecraft:cobblestone
execute if score #zs room matches 3 run fill 52 200 55 55 200 56 minecraft:gravel
execute if score #zs room matches 3 run fill 48 200 40 50 200 43 minecraft:deepslate
execute if score #zs room matches 3 run fill 57 200 50 58 200 53 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 206 27 40 206 29 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 201 31 40 201 32 minecraft:andesite
execute if score #zs room matches 3 run fill 40 210 29 40 210 30 minecraft:tuff
execute if score #zs room matches 3 run fill 59 208 28 59 210 33 minecraft:tuff
execute if score #zs room matches 3 run fill 59 204 29 59 204 33 minecraft:andesite
execute if score #zs room matches 3 run fill 59 206 27 59 209 28 minecraft:deepslate
execute if score #zs room matches 3 run fill 51 201 20 54 201 20 minecraft:andesite
execute if score #zs room matches 3 run fill 57 204 20 59 206 20 minecraft:copper_ore
execute if score #zs room matches 3 run fill 52 204 20 56 206 20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 52 207 20 52 209 20 minecraft:tuff
execute if score #zs room matches 3 run fill 55 210 20 55 210 20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 40 207 51 40 208 51 minecraft:copper_ore
execute if score #zs room matches 3 run fill 40 210 53 40 210 56 minecraft:tuff
execute if score #zs room matches 3 run fill 40 202 54 40 202 54 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 41 40 203 45 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 201 49 59 202 52 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 202 48 59 205 53 minecraft:copper_ore
execute if score #zs room matches 3 run fill 59 209 54 59 210 56 minecraft:cobblestone
execute if score #zs room matches 3 run fill 59 210 43 59 210 47 minecraft:andesite
execute if score #zs room matches 3 run fill 59 208 43 59 210 44 minecraft:cobblestone
execute if score #zs room matches 3 run fill 44 206 59 45 206 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill 55 209 59 57 210 59 minecraft:copper_ore
execute if score #zs room matches 3 run fill 42 208 59 44 210 59 minecraft:coal_ore
execute if score #zs room matches 3 run fill 44 208 59 49 209 59 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 3 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 3 run fill 55 201 31 58 201 36 minecraft:tuff
execute if score #zs room matches 3 run fill 54 201 32 54 201 35 minecraft:tuff
execute if score #zs room matches 3 run fill 53 201 33 53 201 35 minecraft:tuff
execute if score #zs room matches 3 run fill 58 201 37 58 201 39 minecraft:tuff
execute if score #zs room matches 3 run fill 46 201 48 48 201 51 minecraft:tuff
execute if score #zs room matches 3 run fill 49 201 49 49 201 51 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 51 51 201 52 minecraft:tuff
execute if score #zs room matches 3 run fill 46 201 52 46 201 57 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 53 51 201 57 minecraft:tuff
execute if score #zs room matches 3 run fill 45 201 56 45 201 57 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 56 50 201 57 minecraft:tuff
execute if score #zs room matches 3 run fill 47 201 57 49 201 58 minecraft:tuff
execute if score #zs room matches 3 run fill 47 201 52 49 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 47 202 52 49 202 56 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 53 50 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 50 202 53 50 202 55 minecraft:tuff
execute if score #zs room matches 3 run fill 52 201 48 54 205 48 minecraft:deepslate
execute if score #zs room matches 3 run fill 52 206 48 54 206 48 minecraft:tuff
execute if score #zs room matches 3 run fill 52 201 49 53 205 49 minecraft:deepslate
execute if score #zs room matches 3 run fill 52 206 49 53 206 49 minecraft:tuff
execute if score #zs room matches 3 run fill 51 201 30 51 205 32 minecraft:stone
execute if score #zs room matches 3 run fill 51 206 30 51 206 32 minecraft:tuff
execute if score #zs room matches 3 run fill 50 201 31 50 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 50 206 31 50 206 31 minecraft:tuff
execute if score #zs room matches 3 run fill 52 201 31 52 205 31 minecraft:stone
execute if score #zs room matches 3 run fill 52 206 31 52 206 31 minecraft:tuff
execute if score #zs room matches 3 run fill 53 201 47 54 205 47 minecraft:stone
execute if score #zs room matches 3 run fill 53 206 47 54 206 47 minecraft:tuff
execute if score #zs room matches 3 run fill 42 201 24 42 206 27 minecraft:deepslate
execute if score #zs room matches 3 run fill 42 207 24 42 207 27 minecraft:tuff
execute if score #zs room matches 3 run fill 41 201 26 41 206 27 minecraft:deepslate
execute if score #zs room matches 3 run fill 41 207 26 41 207 27 minecraft:tuff
execute if score #zs room matches 3 run fill 41 201 24 41 206 25 minecraft:stone
execute if score #zs room matches 3 run fill 41 207 24 41 207 25 minecraft:tuff
execute if score #zs room matches 3 positioned 47 202 58 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned 56 202 33 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 3 positioned 53 201 53 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 3 positioned 56 201 41 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 56 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 42 201 47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 42 201 40 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 58 201 24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 54 201 55 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 44 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock 58 204 32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 58 203 22 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 41 203 41 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 49 204 58 minecraft:wall_torch[facing=north]
return 4
