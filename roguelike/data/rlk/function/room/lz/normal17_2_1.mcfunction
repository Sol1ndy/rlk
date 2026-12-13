# 구역 건설 (normal17_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 19 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 20 18 208 39 minecraft:air
execute if score #zs room matches 2 run fill 1 209 20 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 40 19 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 59 18 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 40 18 208 58 minecraft:air
execute if score #zs room matches 4 run fill 1 209 40 18 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 4 200 5 5 200 8 minecraft:gravel
execute if score #zs room matches 4 run fill 12 200 12 16 200 14 minecraft:gravel
execute if score #zs room matches 4 run fill 12 200 13 14 200 15 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 13 200 46 17 200 47 minecraft:deepslate
execute if score #zs room matches 4 run fill 8 200 34 11 200 35 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 208 8 0 209 10 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 204 18 0 204 19 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 9 0 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill 0 203 8 0 205 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 10 19 208 15 minecraft:andesite
execute if score #zs room matches 4 run fill 19 210 16 19 210 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 208 6 19 210 6 minecraft:tuff
execute if score #zs room matches 4 run fill 19 208 2 19 208 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 8 201 0 12 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 16 202 0 18 202 0 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 210 0 13 210 0 minecraft:tuff
execute if score #zs room matches 4 run fill 0 201 32 0 201 32 minecraft:tuff
execute if score #zs room matches 4 run fill 0 207 36 0 208 38 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 202 32 0 204 35 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 205 29 0 208 34 minecraft:tuff
execute if score #zs room matches 4 run fill 0 202 23 0 205 24 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 34 0 210 36 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 205 26 19 208 28 minecraft:tuff
execute if score #zs room matches 4 run fill 19 203 28 19 206 30 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 205 37 19 207 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 208 26 19 209 28 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 44 0 203 44 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 41 0 210 44 minecraft:tuff
execute if score #zs room matches 4 run fill 0 205 52 0 205 53 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 208 54 0 210 55 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 54 0 207 57 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 54 0 210 54 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 209 43 19 210 48 minecraft:tuff
execute if score #zs room matches 4 run fill 19 207 41 19 210 45 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 207 48 19 209 49 minecraft:andesite
execute if score #zs room matches 4 run fill 19 201 51 19 201 51 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 206 52 19 209 54 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 204 59 13 204 59 minecraft:andesite
execute if score #zs room matches 4 run fill 5 203 59 7 206 59 minecraft:deepslate
execute if score #zs room matches 4 run fill 7 203 59 12 206 59 minecraft:deepslate
execute if score #zs room matches 4 run fill 16 208 59 18 208 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 204 59 2 204 59 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 18 210 19 minecraft:air
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 39 minecraft:air
execute if score #zs room matches 4 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 40 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 59 18 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 40 18 210 58 minecraft:air
execute if score #zs room matches 4 run fill 7 201 6 9 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 7 6 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 8 7 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 8 9 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 16 5 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 16 7 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 17 8 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 18 5 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 22 18 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 24 15 201 26 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 25 14 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 26 16 201 27 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 37 8 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 38 7 201 38 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 38 9 201 44 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 39 6 201 40 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 41 7 201 41 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 42 8 201 43 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 54 9 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 56 8 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 8 8 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 8 8 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 9 7 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 9 7 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 23 18 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 23 18 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 24 18 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 24 18 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 25 16 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 25 16 202 25 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 39 8 201 40 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 39 8 202 40 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 41 8 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 41 8 202 41 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 23 14 207 24 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 208 23 14 208 24 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 25 18 207 27 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 208 25 18 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 28 17 207 29 minecraft:deepslate
execute if score #zs room matches 4 run fill 17 208 28 17 208 29 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 25 17 207 27 minecraft:stone
execute if score #zs room matches 4 run fill 17 208 25 17 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 28 18 207 30 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 28 18 208 30 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 30 17 207 30 minecraft:stone
execute if score #zs room matches 4 run fill 17 208 30 17 208 30 minecraft:tuff
execute if score #zs room matches 4 run fill 11 186 0 17 199 4 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 186 6 17 199 12 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 186 14 17 199 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 11 186 39 15 199 44 minecraft:deepslate
execute if score #zs room matches 6 run fill 11 186 46 15 199 59 minecraft:deepslate
execute if score #zs room matches 7 run fill 14 186 50 19 199 59 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 186 1 16 186 3 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 1 16 188 3 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 1 16 201 3 minecraft:air
execute if score #zs room matches 9 run fill 12 186 7 16 186 11 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 7 16 188 11 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 7 16 201 11 minecraft:air
execute if score #zs room matches 9 run fill 12 186 15 16 186 19 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 15 16 188 19 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 15 16 201 19 minecraft:air
execute if score #zs room matches 9 run fill 12 186 40 14 186 43 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 40 14 188 43 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 40 14 201 43 minecraft:air
execute if score #zs room matches 9 run fill 12 186 47 14 186 58 minecraft:deepslate
execute if score #zs room matches 9 run fill 12 187 47 14 188 58 minecraft:lava
execute if score #zs room matches 9 run fill 12 189 47 14 201 58 minecraft:air
execute if score #zs room matches 9 run fill 15 186 51 18 186 58 minecraft:deepslate
execute if score #zs room matches 9 run fill 15 187 51 18 188 58 minecraft:lava
execute if score #zs room matches 10 run fill 15 189 51 18 201 58 minecraft:air
execute if score #zs room matches 10 positioned 17 201 44 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned 7 202 17 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 10 positioned 10 201 43 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 10 positioned 7 203 40 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned 9 201 1 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 10 positioned 9 201 24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 10 positioned 11 201 20 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 9 201 53 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 10 positioned 17 201 10 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned 6 201 5 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 10 positioned 1 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 3 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 2 201 26 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 17 201 53 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 1 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 2 201 40 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 15 201 42 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock 1 203 5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 7 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock 18 203 42 minecraft:wall_torch[facing=west]
execute if score #zs room matches 10 run setblock 1 204 16 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 1 203 37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock 18 203 13 minecraft:wall_torch[facing=west]
return 11
