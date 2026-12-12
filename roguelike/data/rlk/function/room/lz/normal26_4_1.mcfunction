# 구역 건설 (normal26_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 19 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 19 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 19 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 39 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 19 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 1 39 208 18 minecraft:air
execute if score #zs room matches 2 run fill 20 209 1 39 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 0 58 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 1 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 40 209 1 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 50 200 3 53 200 4 minecraft:deepslate
execute if score #zs room matches 4 run fill 7 200 2 10 200 4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 53 200 3 56 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 14 200 15 16 200 18 minecraft:deepslate
execute if score #zs room matches 4 run fill 51 200 4 55 200 5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 9 200 1 11 200 4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 206 3 0 206 7 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 208 1 0 210 1 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 208 0 10 208 0 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 0 15 202 0 minecraft:copper_ore
execute if score #zs room matches 4 run fill 1 204 19 5 206 19 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 19 6 202 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill 3 201 19 7 202 19 minecraft:tuff
execute if score #zs room matches 4 run fill 4 203 19 7 204 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 13 202 19 17 205 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill 8 205 19 9 206 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 32 201 0 35 204 0 minecraft:copper_ore
execute if score #zs room matches 4 run fill 32 201 0 37 203 0 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 37 210 0 38 210 0 minecraft:copper_ore
execute if score #zs room matches 4 run fill 36 209 19 37 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill 32 201 19 37 201 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 21 205 19 23 208 19 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 19 24 202 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 25 209 19 26 209 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 202 11 59 202 13 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 4 59 203 9 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 206 2 59 207 6 minecraft:tuff
execute if score #zs room matches 4 run fill 49 210 0 52 210 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill 46 202 0 49 205 0 minecraft:tuff
execute if score #zs room matches 4 run fill 52 210 0 57 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 48 203 0 53 206 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill 43 208 0 43 209 0 minecraft:tuff
execute if score #zs room matches 4 run fill 45 203 19 49 204 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 51 206 19 55 209 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 49 203 19 54 204 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill 55 207 19 58 207 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 19 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 1 19 210 18 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 39 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 19 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 20 210 1 39 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 0 58 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 1 58 210 18 minecraft:air
execute if score #zs room matches 4 run fill 23 201 1 24 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 1 35 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 34 201 2 35 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 5 19 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 5 33 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 6 15 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 6 21 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 6 25 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 7 12 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 7 19 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 7 22 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 8 25 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 9 11 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 9 21 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 9 23 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 11 18 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 12 19 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 12 24 201 12 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 13 21 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 14 20 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 17 57 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 18 51 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 18 57 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 1 32 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 30 202 1 32 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 2 33 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 2 33 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 4 29 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 25 202 4 29 202 4 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 7 18 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 7 18 202 10 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 8 15 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 15 202 8 15 202 10 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 8 19 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 19 202 8 19 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 9 20 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 20 202 9 20 202 13 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 10 14 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 10 14 202 10 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 10 21 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 10 21 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 18 56 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 18 56 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 1 29 207 1 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 208 1 29 208 1 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 2 26 207 3 minecraft:deepslate
execute if score #zs room matches 5 run fill 25 208 2 26 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 8 14 207 9 minecraft:deepslate
execute if score #zs room matches 5 run fill 13 208 8 14 208 9 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 9 12 207 10 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 208 9 12 208 10 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 10 13 207 10 minecraft:deepslate
execute if score #zs room matches 5 run fill 13 208 10 13 208 10 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 1 26 207 1 minecraft:stone
execute if score #zs room matches 5 run fill 25 208 1 26 208 1 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 2 29 207 3 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 2 29 208 3 minecraft:tuff
execute if score #zs room matches 5 run fill 39 186 2 46 199 8 minecraft:deepslate
execute if score #zs room matches 6 run fill 48 186 2 59 199 8 minecraft:deepslate
execute if score #zs room matches 7 run fill 3 186 8 8 199 19 minecraft:deepslate
execute if score #zs room matches 7 run fill 39 186 10 50 199 15 minecraft:deepslate
execute if score #zs room matches 8 run fill 40 186 3 45 186 7 minecraft:deepslate
execute if score #zs room matches 8 run fill 40 187 3 45 188 7 minecraft:lava
execute if score #zs room matches 8 run fill 40 189 3 45 201 7 minecraft:air
execute if score #zs room matches 9 run fill 49 186 3 58 186 7 minecraft:deepslate
execute if score #zs room matches 9 run fill 49 187 3 58 188 7 minecraft:lava
execute if score #zs room matches 9 run fill 49 189 3 58 201 7 minecraft:air
execute if score #zs room matches 9 run fill 4 186 9 7 186 18 minecraft:deepslate
execute if score #zs room matches 9 run fill 4 187 9 7 188 18 minecraft:lava
execute if score #zs room matches 9 run fill 4 189 9 7 201 18 minecraft:air
execute if score #zs room matches 10 run fill 40 186 11 49 186 14 minecraft:deepslate
execute if score #zs room matches 10 run fill 40 187 11 49 188 14 minecraft:lava
execute if score #zs room matches 10 run fill 40 189 11 49 201 14 minecraft:air
execute if score #zs room matches 10 positioned 38 201 17 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 10 positioned 52 201 14 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 58 201 10 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned 45 201 8 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned 4 201 6 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 10 positioned 43 201 15 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned 36 201 8 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned 53 201 12 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 10 positioned 19 203 9 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 10 positioned 44 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 25 201 9 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned 50 201 15 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned 26 201 16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 29 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 32 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 2 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 21 202 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned 1 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 6 201 3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned 13 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned 29 201 14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock 1 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 52 205 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 9 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 17 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock 33 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock 17 203 1 minecraft:wall_torch[facing=south]
return 11
