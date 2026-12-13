# 구역 건설 (normal9_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 1 39 208 19 minecraft:air
execute if score #zs room matches 1 run fill 21 209 1 39 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 20 20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 39 38 209 39 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 20 38 208 38 minecraft:air
execute if score #zs room matches 3 run fill 21 209 20 38 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 26 200 3 27 200 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 28 200 4 32 200 6 minecraft:gravel
execute if score #zs room matches 4 run fill 29 200 16 30 200 17 minecraft:gravel
execute if score #zs room matches 4 run fill 28 200 7 29 200 9 minecraft:deepslate
execute if score #zs room matches 4 run fill 32 200 16 36 200 18 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 205 2 20 205 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 202 11 20 202 14 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 204 18 20 207 19 minecraft:andesite
execute if score #zs room matches 4 run fill 20 204 0 20 204 1 minecraft:andesite
execute if score #zs room matches 4 run fill 20 205 13 20 207 13 minecraft:copper_ore
execute if score #zs room matches 4 run fill 27 210 0 29 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill 21 203 0 21 204 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 33 208 0 36 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 201 36 20 202 37 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 203 30 20 203 33 minecraft:tuff
execute if score #zs room matches 4 run fill 20 203 27 20 205 30 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 201 20 20 202 20 minecraft:tuff
execute if score #zs room matches 4 run fill 20 205 28 20 207 28 minecraft:tuff
execute if score #zs room matches 4 run fill 39 208 23 39 210 28 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 203 20 39 203 25 minecraft:tuff
execute if score #zs room matches 4 run fill 39 206 24 39 206 28 minecraft:tuff
execute if score #zs room matches 4 run fill 39 204 26 39 204 29 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 208 25 39 210 26 minecraft:deepslate
execute if score #zs room matches 4 run fill 35 209 39 39 210 39 minecraft:copper_ore
execute if score #zs room matches 4 run fill 31 205 39 34 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 210 39 39 210 39 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 26 209 39 29 210 39 minecraft:deepslate
execute if score #zs room matches 4 run fill 33 205 39 38 205 39 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 39 33 204 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 204 14 59 204 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 206 6 59 207 10 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 209 2 59 209 7 minecraft:tuff
execute if score #zs room matches 4 run fill 59 203 3 59 205 7 minecraft:coal_ore
execute if score #zs room matches 4 run fill 55 209 0 57 210 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 47 203 0 49 206 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill 48 204 0 50 204 0 minecraft:tuff
execute if score #zs room matches 5 run fill 52 205 0 54 205 0 minecraft:iron_ore
execute if score #zs room matches 5 run fill 53 201 0 53 201 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 203 0 56 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill 46 203 19 49 206 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 43 209 19 45 210 19 minecraft:coal_ore
execute if score #zs room matches 5 run fill 51 209 19 53 210 19 minecraft:andesite
execute if score #zs room matches 5 run fill 51 204 19 52 204 19 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 1 39 210 19 minecraft:air
execute if score #zs room matches 5 run fill 20 210 20 20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 39 38 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 20 38 210 38 minecraft:air
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 41 201 1 45 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 2 40 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill 39 201 3 39 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 3 41 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 3 45 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 4 38 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 7 44 201 7 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 7 58 201 8 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 8 50 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 8 55 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 9 53 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 9 56 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 11 25 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 11 56 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 12 22 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 15 28 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 17 27 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 18 58 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 20 32 201 20 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 21 28 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 21 33 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 22 33 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 25 32 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 26 31 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 3 44 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 3 44 202 6 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 4 41 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 41 202 4 41 202 6 minecraft:tuff
execute if score #zs room matches 5 run fill 40 201 5 40 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 40 202 5 40 202 6 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 9 58 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 57 202 9 58 202 17 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 10 56 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 56 202 10 56 202 10 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 21 31 201 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 21 31 202 21 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 22 29 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 22 29 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 22 32 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 22 32 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 23 32 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 23 32 202 24 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 24 29 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 24 29 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 24 31 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 24 31 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 25 30 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 25 30 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 21 38 205 23 minecraft:deepslate
execute if score #zs room matches 5 run fill 37 206 21 38 206 23 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 24 38 205 24 minecraft:stone
execute if score #zs room matches 5 run fill 37 206 24 38 206 24 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 24 30 207 24 minecraft:deepslate
execute if score #zs room matches 5 run fill 30 208 24 30 208 24 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 22 30 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 30 208 22 30 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 23 29 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 29 208 23 29 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 23 31 207 23 minecraft:stone
execute if score #zs room matches 5 run fill 31 208 23 31 208 23 minecraft:tuff
execute if score #zs room matches 5 run fill 41 186 9 48 199 16 minecraft:deepslate
execute if score #zs room matches 6 run fill 50 186 12 54 199 19 minecraft:deepslate
execute if score #zs room matches 7 run fill 42 186 10 47 186 15 minecraft:deepslate
execute if score #zs room matches 7 run fill 42 187 10 47 188 15 minecraft:lava
execute if score #zs room matches 7 run fill 42 189 10 47 201 15 minecraft:air
execute if score #zs room matches 7 run fill 51 186 13 53 186 18 minecraft:deepslate
execute if score #zs room matches 7 run fill 51 187 13 53 188 18 minecraft:lava
execute if score #zs room matches 7 run fill 51 189 13 53 201 18 minecraft:air
execute if score #zs room matches 7 positioned 34 201 16 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 7 positioned 39 202 3 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 37 201 16 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 7 positioned 50 201 3 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 7 positioned 53 201 1 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 7 positioned 55 201 11 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 37 201 5 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 7 positioned 57 201 4 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 21 201 11 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 7 positioned 23 201 18 run function rlk:room/prop/m_work
execute if score #zs room matches 7 positioned 27 201 24 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 7 positioned 32 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 26 201 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 22 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 56 201 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 25 201 36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 53 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 52 201 7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 37 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 33 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 37 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 run setblock 22 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 58 205 12 minecraft:wall_torch[facing=west]
execute if score #zs room matches 7 run setblock 43 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 21 203 26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 21 203 29 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 44 203 18 minecraft:wall_torch[facing=north]
return 8
