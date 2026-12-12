# 구역 건설 (normal18_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 20 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 21 200 29 23 200 31 minecraft:gravel
execute if score #zs room matches 5 run fill 23 200 35 26 200 38 minecraft:gravel
execute if score #zs room matches 5 run fill 15 200 30 16 200 32 minecraft:gravel
execute if score #zs room matches 5 run fill 13 200 25 15 200 27 minecraft:cobblestone
execute if score #zs room matches 5 run fill 34 200 21 38 200 23 minecraft:gravel
execute if score #zs room matches 5 run fill 50 200 14 53 200 16 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 57 200 6 58 200 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 12 200 32 14 200 35 minecraft:cobblestone
execute if score #zs room matches 5 run fill 36 200 20 38 200 21 minecraft:cobblestone
execute if score #zs room matches 5 run fill 31 200 36 35 200 37 minecraft:gravel
execute if score #zs room matches 5 run fill 45 200 15 48 200 18 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 200 36 36 200 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 204 32 0 205 35 minecraft:coal_ore
execute if score #zs room matches 5 run fill 0 202 28 0 204 31 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 209 28 0 210 28 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 21 0 204 26 minecraft:andesite
execute if score #zs room matches 5 run fill 0 201 32 0 201 37 minecraft:andesite
execute if score #zs room matches 5 run fill 0 208 33 0 208 37 minecraft:deepslate
execute if score #zs room matches 5 run fill 4 209 20 4 209 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill 14 208 20 19 209 20 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 20 2 202 20 minecraft:tuff
execute if score #zs room matches 5 run fill 3 206 39 7 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 8 207 39 12 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 17 203 39 17 205 39 minecraft:andesite
execute if score #zs room matches 5 run fill 3 209 39 8 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill 15 205 39 18 207 39 minecraft:andesite
execute if score #zs room matches 5 run fill 9 207 39 14 209 39 minecraft:andesite
execute if score #zs room matches 5 run fill 20 203 5 20 204 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 203 1 20 206 4 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 0 20 203 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 20 208 3 20 210 4 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 201 4 20 203 4 minecraft:tuff
execute if score #zs room matches 5 run fill 25 208 0 26 210 0 minecraft:andesite
execute if score #zs room matches 5 run fill 25 208 0 27 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill 35 209 0 37 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill 33 210 0 34 210 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 28 204 0 32 206 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill 33 209 0 37 209 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 20 39 201 23 minecraft:coal_ore
execute if score #zs room matches 5 run fill 39 208 23 39 210 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 33 39 203 37 minecraft:deepslate
execute if score #zs room matches 5 run fill 39 204 34 39 204 39 minecraft:tuff
execute if score #zs room matches 5 run fill 39 203 38 39 205 39 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 30 39 210 30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 33 202 39 38 204 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 29 206 39 31 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill 20 208 39 24 210 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill 22 206 39 25 209 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 205 9 59 205 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 204 15 59 205 16 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 59 202 12 59 203 12 minecraft:andesite
execute if score #zs room matches 5 run fill 59 203 8 59 203 11 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 202 4 59 205 4 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 208 8 59 208 13 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 0 43 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 51 203 0 51 204 0 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 55 205 19 58 206 19 minecraft:coal_ore
execute if score #zs room matches 5 run fill 46 207 19 47 208 19 minecraft:cobblestone
execute if score #zs room matches 5 run fill 44 209 19 49 210 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 38 201 1 42 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 4 42 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 11 37 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 12 39 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 13 22 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 13 35 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 13 39 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 14 24 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 14 40 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 15 25 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 15 34 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 16 33 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 17 27 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 17 33 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 18 29 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 18 38 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 19 37 201 19 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 20 23 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 20 27 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 21 10 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 22 5 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 11 201 22 11 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 23 4 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 24 26 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 27 3 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 28 9 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 28 24 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 29 6 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 29 9 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 33 31 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 13 38 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 36 202 13 38 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 15 35 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 35 202 15 35 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 16 24 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 24 202 16 24 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 16 34 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 34 202 16 34 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 18 23 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 18 23 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 19 27 201 19 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 25 202 19 27 202 19 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 20 26 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 25 202 20 26 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 34 32 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 34 32 202 34 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 33 32 201 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 202 33 32 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 35 32 201 35 minecraft:deepslate
execute if score #zs room matches 5 run fill 32 202 35 32 202 35 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 34 38 202 35 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 203 34 38 203 35 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 31 38 202 33 minecraft:stone
execute if score #zs room matches 5 run fill 33 203 31 38 203 33 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 34 35 202 35 minecraft:stone
execute if score #zs room matches 5 run fill 33 203 34 35 203 35 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 11 43 205 12 minecraft:deepslate
execute if score #zs room matches 5 run fill 42 206 11 43 206 12 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 30 8 207 30 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 208 30 8 208 30 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 31 7 207 31 minecraft:deepslate
execute if score #zs room matches 5 run fill 6 208 31 7 208 31 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 14 23 207 17 minecraft:stone
execute if score #zs room matches 5 run fill 21 208 14 23 208 17 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 29 8 207 29 minecraft:stone
execute if score #zs room matches 5 run fill 7 208 29 8 208 29 minecraft:tuff
execute if score #zs room matches 5 run fill 44 186 2 49 199 7 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 186 30 26 199 39 minecraft:deepslate
execute if score #zs room matches 6 run fill 45 186 3 48 186 6 minecraft:deepslate
execute if score #zs room matches 7 run fill 45 187 3 48 188 6 minecraft:lava
execute if score #zs room matches 8 run fill 45 189 3 48 201 6 minecraft:air
execute if score #zs room matches 8 run fill 20 186 31 25 186 38 minecraft:deepslate
execute if score #zs room matches 8 run fill 20 187 31 25 188 38 minecraft:lava
execute if score #zs room matches 8 run fill 20 189 31 25 201 38 minecraft:air
execute if score #zs room matches 8 positioned 46 201 9 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 8 positioned 17 201 27 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 8 positioned 30 201 17 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 41 201 5 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned 36 203 13 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 35 201 10 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 26 201 29 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 26 202 17 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 11 202 25 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 3 201 31 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned 31 201 21 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned 49 201 1 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 33 202 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 56 201 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 36 203 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 28 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 21 201 33 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 22 201 31 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 34 201 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 2 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 46 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 20 201 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 51 201 18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 26 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 53 201 1 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 34 201 25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 13 201 25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 58 203 5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 52 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 58 203 17 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 45 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 10 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 21 203 6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 38 203 37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 50 203 18 minecraft:wall_torch[facing=north]
return 9
