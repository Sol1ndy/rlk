# 구역 건설 (normal2_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 20 39 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 39 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 39 208 38 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 39 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 39 58 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 21 58 208 38 minecraft:air
execute if score #zs room matches 4 run fill 40 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 56 200 27 58 200 30 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 43 200 34 47 200 37 minecraft:deepslate
execute if score #zs room matches 4 run fill 52 200 35 54 200 38 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 37 200 34 41 200 36 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 46 200 36 47 200 38 minecraft:gravel
execute if score #zs room matches 4 run fill 11 200 25 12 200 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 46 200 22 49 200 24 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 202 32 0 202 36 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 29 0 210 30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 21 0 201 22 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 20 0 206 21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 11 205 20 15 208 20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 11 202 20 12 203 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 20 0 204 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 207 39 3 209 39 minecraft:tuff
execute if score #zs room matches 4 run fill 13 209 39 13 209 39 minecraft:copper_ore
execute if score #zs room matches 4 run fill 15 204 39 16 207 39 minecraft:andesite
execute if score #zs room matches 4 run fill 11 207 39 11 210 39 minecraft:iron_ore
execute if score #zs room matches 4 run fill 6 202 39 10 204 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 33 206 20 37 208 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill 28 201 20 32 204 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 203 20 22 204 20 minecraft:andesite
execute if score #zs room matches 4 run fill 31 203 20 36 204 20 minecraft:andesite
execute if score #zs room matches 4 run fill 31 202 20 34 202 20 minecraft:andesite
execute if score #zs room matches 4 run fill 22 206 20 27 206 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 28 208 39 33 209 39 minecraft:andesite
execute if score #zs room matches 4 run fill 27 205 39 30 206 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill 34 210 39 35 210 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 21 204 39 25 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill 33 204 39 36 205 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 209 31 59 210 34 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 205 27 59 206 30 minecraft:andesite
execute if score #zs room matches 4 run fill 59 206 24 59 208 25 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 205 32 59 208 37 minecraft:iron_ore
execute if score #zs room matches 4 run fill 58 210 20 59 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 52 205 20 56 208 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 50 210 20 50 210 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 56 208 20 58 208 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 57 203 20 57 205 20 minecraft:tuff
execute if score #zs room matches 4 run fill 56 206 39 58 207 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 54 206 39 55 208 39 minecraft:tuff
execute if score #zs room matches 4 run fill 47 205 39 50 206 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill 51 207 39 55 210 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 39 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 39 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 39 58 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 21 58 210 38 minecraft:air
execute if score #zs room matches 5 run fill 16 201 21 16 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 21 22 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 21 39 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 22 39 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 23 35 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 24 21 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 24 34 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 25 20 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 25 33 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 26 15 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 26 19 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 26 35 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 27 53 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 29 45 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 30 36 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 31 39 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 32 44 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 33 43 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 21 20 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 21 20 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 22 38 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 22 38 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 23 36 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 23 36 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 24 35 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 24 35 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 24 38 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 38 202 24 38 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 25 19 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 25 19 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 26 36 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 26 36 202 29 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 28 52 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 28 52 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 29 37 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 202 29 37 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 29 39 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 39 202 29 39 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 28 51 201 28 minecraft:stone
execute if score #zs room matches 5 run fill 51 202 28 51 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 28 53 201 28 minecraft:stone
execute if score #zs room matches 5 run fill 53 202 28 53 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 24 37 202 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 37 203 24 37 203 28 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 25 36 202 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 203 25 36 203 25 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 29 50 202 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 50 203 29 50 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 29 54 202 29 minecraft:deepslate
execute if score #zs room matches 5 run fill 54 203 29 54 203 29 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 32 54 202 34 minecraft:deepslate
execute if score #zs room matches 5 run fill 54 203 32 54 203 34 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 34 53 202 34 minecraft:deepslate
execute if score #zs room matches 5 run fill 50 203 34 53 203 34 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 29 53 202 33 minecraft:stone
execute if score #zs room matches 5 run fill 51 203 29 53 203 33 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 30 50 202 33 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 30 50 203 33 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 30 54 202 31 minecraft:stone
execute if score #zs room matches 5 run fill 54 203 30 54 203 31 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 31 2 205 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 206 31 2 206 33 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 34 2 205 36 minecraft:stone
execute if score #zs room matches 5 run fill 1 206 34 2 206 36 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 21 36 206 22 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 207 21 36 207 22 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 21 35 206 22 minecraft:stone
execute if score #zs room matches 5 run fill 31 207 21 35 207 22 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 23 53 206 24 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 23 53 207 24 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 24 51 206 25 minecraft:stone
execute if score #zs room matches 5 run fill 51 207 24 51 207 25 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 25 52 206 25 minecraft:stone
execute if score #zs room matches 5 run fill 52 207 25 52 207 25 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 32 7 207 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 208 32 7 208 33 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 24 23 207 25 minecraft:stone
execute if score #zs room matches 5 run fill 22 208 24 23 208 25 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 29 23 207 31 minecraft:stone
execute if score #zs room matches 5 run fill 23 208 29 23 208 31 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 30 22 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 22 208 30 22 208 30 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 30 24 207 30 minecraft:stone
execute if score #zs room matches 5 run fill 24 208 30 24 208 30 minecraft:tuff
execute if score #zs room matches 5 positioned 10 201 26 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned 50 204 32 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 41 201 21 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned 10 201 30 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 5 positioned 15 201 34 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 22 201 35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 44 201 38 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 5 positioned 28 201 24 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 5 positioned 42 201 23 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 52 204 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 23 201 34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 30 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 54 201 27 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 3 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 40 201 23 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 45 201 38 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 16 201 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 1 203 28 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 56 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 32 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 37 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 25 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 47 203 38 minecraft:wall_torch[facing=north]
return 6
