# 구역 건설 (normal26_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 2 run fill 40 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 41 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 47 200 29 49 200 30 minecraft:deepslate
execute if score #zs room matches 4 run fill 51 200 52 55 200 53 minecraft:gravel
execute if score #zs room matches 4 run fill 47 200 35 49 200 36 minecraft:gravel
execute if score #zs room matches 4 run fill 22 200 31 23 200 33 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 34 20 210 36 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 206 27 20 209 32 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 202 27 20 204 29 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 33 201 20 34 201 20 minecraft:andesite
execute if score #zs room matches 4 run fill 30 201 20 31 202 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 210 20 24 210 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 31 201 20 34 201 20 minecraft:tuff
execute if score #zs room matches 4 run fill 22 204 20 25 204 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 25 207 39 26 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 209 20 59 210 24 minecraft:andesite
execute if score #zs room matches 4 run fill 59 210 20 59 210 22 minecraft:tuff
execute if score #zs room matches 4 run fill 59 202 31 59 202 34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 209 38 59 210 38 minecraft:copper_ore
execute if score #zs room matches 4 run fill 59 204 21 59 207 25 minecraft:tuff
execute if score #zs room matches 4 run fill 45 205 20 47 206 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 44 206 20 45 209 20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 51 210 20 52 210 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 203 45 40 205 48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 209 49 40 210 53 minecraft:andesite
execute if score #zs room matches 4 run fill 40 204 50 40 204 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 205 53 59 206 55 minecraft:tuff
execute if score #zs room matches 4 run fill 59 202 46 59 204 46 minecraft:deepslate
execute if score #zs room matches 4 run fill 53 206 59 56 206 59 minecraft:andesite
execute if score #zs room matches 4 run fill 47 206 59 51 208 59 minecraft:deepslate
execute if score #zs room matches 4 run fill 55 202 59 58 202 59 minecraft:iron_ore
execute if score #zs room matches 4 run fill 52 202 59 55 205 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 21 39 210 38 minecraft:air
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 23 201 21 23 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 21 41 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 21 49 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 24 42 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 24 48 201 24 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 25 47 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 26 28 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 27 28 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 28 22 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 28 27 201 28 minecraft:tuff
execute if score #zs room matches 4 run fill 23 201 29 26 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 32 41 201 33 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 33 43 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 34 39 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 34 44 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 36 201 35 37 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 35 43 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 36 45 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 37 43 201 37 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 38 42 201 41 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 41 41 201 42 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 47 42 201 48 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 49 42 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 58 41 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 21 22 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 21 22 202 27 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 21 42 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 42 202 21 42 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 21 48 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 48 202 21 48 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 23 43 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 43 202 23 43 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 23 47 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 47 202 23 47 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 24 44 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 44 202 24 44 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 23 201 26 23 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 23 202 26 23 202 26 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 27 25 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 27 25 202 27 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 34 41 201 39 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 40 202 34 41 202 39 minecraft:tuff
execute if score #zs room matches 4 run fill 38 201 35 39 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 38 202 35 39 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 35 42 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 42 202 35 42 202 37 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 36 43 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 43 202 36 43 202 36 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 40 41 201 40 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 202 40 41 202 40 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 49 41 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 41 202 49 41 202 57 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 21 47 202 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 203 21 47 203 22 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 23 44 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 44 203 23 44 203 23 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 48 53 206 48 minecraft:deepslate
execute if score #zs room matches 5 run fill 52 207 48 53 207 48 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 47 53 206 47 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 47 53 207 47 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 24 46 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 45 208 24 46 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 27 24 207 28 minecraft:deepslate
execute if score #zs room matches 5 run fill 24 208 27 24 208 28 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 27 30 207 27 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 27 30 208 27 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 36 35 207 37 minecraft:deepslate
execute if score #zs room matches 5 run fill 34 208 36 35 208 37 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 40 58 207 41 minecraft:deepslate
execute if score #zs room matches 5 run fill 56 208 40 58 208 41 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 42 56 207 43 minecraft:deepslate
execute if score #zs room matches 5 run fill 56 208 42 56 208 43 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 23 46 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 45 208 23 46 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 27 23 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 27 23 208 28 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 27 29 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 27 29 208 28 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 28 30 207 28 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 28 30 208 28 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 36 37 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 36 208 36 37 208 38 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 38 35 207 38 minecraft:stone
execute if score #zs room matches 5 run fill 34 208 38 35 208 38 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 42 58 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 57 208 42 58 208 44 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 44 56 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 56 208 44 56 208 44 minecraft:tuff
execute if score #zs room matches 5 run fill 20 186 31 27 199 39 minecraft:deepslate
execute if score #zs room matches 6 run fill 44 186 39 49 199 48 minecraft:deepslate
execute if score #zs room matches 7 run fill 44 186 47 48 199 50 minecraft:deepslate
execute if score #zs room matches 7 run fill 44 186 52 48 199 59 minecraft:deepslate
execute if score #zs room matches 7 run fill 21 186 32 26 186 38 minecraft:deepslate
execute if score #zs room matches 7 run fill 21 187 32 26 188 38 minecraft:lava
execute if score #zs room matches 7 run fill 21 189 32 26 201 38 minecraft:air
execute if score #zs room matches 8 run fill 45 186 40 48 186 47 minecraft:deepslate
execute if score #zs room matches 8 run fill 45 187 40 48 188 47 minecraft:lava
execute if score #zs room matches 8 run fill 45 189 40 48 201 47 minecraft:air
execute if score #zs room matches 8 run fill 45 186 48 47 186 49 minecraft:deepslate
execute if score #zs room matches 8 run fill 45 187 48 47 188 49 minecraft:lava
execute if score #zs room matches 8 run fill 45 189 48 47 201 49 minecraft:air
execute if score #zs room matches 8 run fill 45 186 53 47 186 58 minecraft:deepslate
execute if score #zs room matches 8 run fill 45 187 53 47 188 58 minecraft:lava
execute if score #zs room matches 8 run fill 45 189 53 47 201 58 minecraft:air
execute if score #zs room matches 8 positioned 54 201 24 run function rlk:room/prop/m_work
execute if score #zs room matches 8 positioned 50 201 58 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 31 201 35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 39 201 31 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 8 positioned 36 201 25 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 34 201 29 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 45 201 38 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned 57 201 53 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 55 201 27 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned 42 201 27 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 8 positioned 45 201 50 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 52 201 35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 48 201 36 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 51 201 55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 43 201 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 51 201 56 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 54 201 56 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 45 201 34 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 43 201 55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 50 201 52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 55 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 29 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 41 204 47 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 58 203 52 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 41 204 48 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 41 205 56 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 41 205 51 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 40 203 21 minecraft:wall_torch[facing=south]
return 9
