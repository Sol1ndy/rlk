# 구역 건설 (normal6_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 19 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 19 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 39 -1 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 20 -1 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 20 -1 209 38 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 1 18 208 19 minecraft:air
execute if score #zs room matches 3 run fill 0 209 1 18 209 19 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 4 run fill 0 201 20 18 208 38 minecraft:air
execute if score #zs room matches 4 run fill 0 209 20 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -2 200 30 1 200 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill -10 200 17 -9 200 20 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 13 200 8 16 200 10 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 200 33 -11 200 35 minecraft:deepslate
execute if score #zs room matches 5 run fill -7 200 11 -6 200 12 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -6 200 4 -4 200 5 minecraft:gravel
execute if score #zs room matches 5 run fill -18 200 17 -14 200 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -11 200 30 -8 200 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 12 200 4 13 200 6 minecraft:cobblestone
execute if score #zs room matches 5 run fill -2 200 23 1 200 24 minecraft:cobblestone
execute if score #zs room matches 5 run fill 4 200 4 8 200 5 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -7 200 2 -6 200 4 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -10 200 34 -9 200 37 minecraft:cobblestone
execute if score #zs room matches 5 run fill -16 200 36 -15 200 37 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 203 5 -20 203 5 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 208 6 -20 210 9 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 202 14 -20 204 19 minecraft:deepslate
execute if score #zs room matches 5 run fill -20 205 16 -20 205 19 minecraft:iron_ore
execute if score #zs room matches 5 run fill -10 206 0 -9 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill -8 203 0 -4 203 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill -18 207 0 -18 208 0 minecraft:tuff
execute if score #zs room matches 5 run fill -20 202 33 -20 205 35 minecraft:andesite
execute if score #zs room matches 5 run fill -20 208 20 -20 209 23 minecraft:copper_ore
execute if score #zs room matches 5 run fill -20 205 23 -20 206 27 minecraft:coal_ore
execute if score #zs room matches 5 run fill -20 206 26 -20 207 26 minecraft:tuff
execute if score #zs room matches 5 run fill -20 202 26 -20 203 28 minecraft:andesite
execute if score #zs room matches 5 run fill -17 201 39 -17 204 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -10 210 39 -6 210 39 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -16 210 39 -14 210 39 minecraft:coal_ore
execute if score #zs room matches 5 run fill -16 207 39 -11 207 39 minecraft:tuff
execute if score #zs room matches 5 run fill -13 210 39 -8 210 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -5 205 39 -2 208 39 minecraft:tuff
execute if score #zs room matches 5 run fill 19 209 6 19 209 7 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 3 19 208 5 minecraft:andesite
execute if score #zs room matches 5 run fill 19 208 16 19 210 17 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 201 8 19 204 8 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 201 5 19 204 5 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 206 13 19 209 14 minecraft:cobblestone
execute if score #zs room matches 5 run fill 1 209 0 6 210 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill 11 201 0 14 204 0 minecraft:copper_ore
execute if score #zs room matches 5 run fill 12 207 0 17 207 0 minecraft:cobblestone
execute if score #zs room matches 5 run fill 3 204 0 8 205 0 minecraft:andesite
execute if score #zs room matches 5 run fill 8 208 0 9 210 0 minecraft:coal_ore
execute if score #zs room matches 5 run fill 11 207 0 11 209 0 minecraft:andesite
execute if score #zs room matches 5 run fill 19 201 21 19 203 24 minecraft:tuff
execute if score #zs room matches 5 run fill 19 208 24 19 210 28 minecraft:andesite
execute if score #zs room matches 5 run fill 19 205 37 19 206 38 minecraft:deepslate
execute if score #zs room matches 5 run fill 19 206 26 19 207 27 minecraft:cobblestone
execute if score #zs room matches 5 run fill 19 208 29 19 210 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 0 205 39 4 205 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 1 204 39 4 205 39 minecraft:tuff
execute if score #zs room matches 5 run fill 7 205 39 8 205 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill 0 202 39 4 205 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill 5 202 39 9 203 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 1 -1 210 19 minecraft:air
execute if score #zs room matches 5 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 39 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -19 210 20 -1 210 38 minecraft:air
execute if score #zs room matches 5 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 1 18 210 19 minecraft:air
execute if score #zs room matches 5 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 0 210 20 18 210 38 minecraft:air
execute if score #zs room matches 5 run fill 0 201 9 3 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 0 201 10 0 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 10 4 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 11 4 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 14 -1 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 14 3 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 15 -6 201 21 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 15 2 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 16 -5 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill -13 201 22 -7 201 22 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 23 -12 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 6 201 24 6 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -11 201 25 -11 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 25 -1 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 25 5 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 7 201 25 8 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -10 201 26 -10 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 26 -2 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 26 4 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 26 8 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -9 201 27 -9 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill -5 201 27 -5 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 27 3 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill -4 201 28 -3 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 28 2 201 31 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 29 -4 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 29 1 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 31 7 201 31 minecraft:tuff
execute if score #zs room matches 6 run fill 1 201 10 2 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 1 202 10 2 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 11 3 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 11 3 202 13 minecraft:tuff
execute if score #zs room matches 6 run fill 0 201 14 0 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 0 202 14 0 202 14 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 15 -5 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 15 -5 202 15 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 22 -6 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 202 22 -6 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 23 -7 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 23 -7 202 24 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 25 -7 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 25 -7 202 25 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 25 -5 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 25 -5 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 26 -7 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 26 -7 202 26 minecraft:tuff
execute if score #zs room matches 6 run fill 5 201 26 7 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 5 202 26 7 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 27 -8 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 202 27 -8 202 28 minecraft:tuff
execute if score #zs room matches 6 run fill 4 201 27 4 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 4 202 27 4 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 28 -9 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 28 -9 202 28 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 28 -5 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -5 202 28 -5 202 28 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 28 3 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill 3 202 28 3 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 7 4 205 8 minecraft:stone
execute if score #zs room matches 6 run fill 3 206 7 4 206 8 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 8 -9 206 8 minecraft:deepslate
execute if score #zs room matches 6 run fill -11 207 8 -9 207 8 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 9 -10 206 9 minecraft:deepslate
execute if score #zs room matches 6 run fill -11 207 9 -10 207 9 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 7 -9 206 7 minecraft:stone
execute if score #zs room matches 6 run fill -10 207 7 -9 207 7 minecraft:tuff
execute if score #zs room matches 6 run fill 6 201 1 6 207 1 minecraft:deepslate
execute if score #zs room matches 6 run fill 6 208 1 6 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 2 2 207 2 minecraft:deepslate
execute if score #zs room matches 6 run fill 2 208 2 2 208 2 minecraft:tuff
execute if score #zs room matches 6 run fill 12 201 9 12 207 10 minecraft:deepslate
execute if score #zs room matches 6 run fill 12 208 9 12 208 10 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 28 -6 207 28 minecraft:deepslate
execute if score #zs room matches 6 run fill -6 208 28 -6 208 28 minecraft:tuff
execute if score #zs room matches 6 run fill 2 201 1 5 207 1 minecraft:stone
execute if score #zs room matches 6 run fill 2 208 1 5 208 1 minecraft:tuff
execute if score #zs room matches 6 run fill 3 201 2 6 207 2 minecraft:stone
execute if score #zs room matches 6 run fill 3 208 2 6 208 2 minecraft:tuff
execute if score #zs room matches 6 run fill 11 201 9 11 207 10 minecraft:stone
execute if score #zs room matches 6 run fill 11 208 9 11 208 10 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 27 -6 207 27 minecraft:stone
execute if score #zs room matches 6 run fill -7 208 27 -6 208 27 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 28 -7 207 28 minecraft:stone
execute if score #zs room matches 6 run fill -7 208 28 -7 208 28 minecraft:tuff
execute if score #zs room matches 6 run fill -15 186 14 -8 199 20 minecraft:deepslate
execute if score #zs room matches 7 run fill -20 186 31 -11 199 36 minecraft:deepslate
execute if score #zs room matches 7 run fill -9 186 31 0 199 36 minecraft:deepslate
execute if score #zs room matches 8 run fill -14 186 15 -9 186 19 minecraft:deepslate
execute if score #zs room matches 8 run fill -14 187 15 -9 188 19 minecraft:lava
execute if score #zs room matches 8 run fill -14 189 15 -9 201 19 minecraft:air
execute if score #zs room matches 9 run fill -19 186 32 -12 186 35 minecraft:deepslate
execute if score #zs room matches 9 run fill -19 187 32 -12 188 35 minecraft:lava
execute if score #zs room matches 9 run fill -19 189 32 -12 201 35 minecraft:air
execute if score #zs room matches 9 run fill -8 186 32 -1 186 35 minecraft:deepslate
execute if score #zs room matches 9 run fill -8 187 32 -1 188 35 minecraft:lava
execute if score #zs room matches 9 run fill -8 189 32 -1 201 35 minecraft:air
execute if score #zs room matches 9 positioned 6 201 18 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned -4 201 31 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -4 202 25 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 0 201 4 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -4 201 12 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 12 201 13 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 4 201 34 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 3 202 31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 11 201 21 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -5 201 9 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 8 201 7 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned 10 201 25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -15 201 18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 1 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -16 201 34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -3 201 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -4 201 19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -14 201 8 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -17 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -7 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -6 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -8 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -11 201 10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 run setblock 0 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -6 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 18 208 27 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -13 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -3 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 16 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock 18 203 5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 17 205 38 minecraft:wall_torch[facing=north]
return 10
