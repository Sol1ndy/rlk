# 구역 건설 (first6_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -1 minecraft:light[level=15]
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 0 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 0 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -20 58 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 -19 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 40 209 -19 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 51 200 -5 52 200 -3 minecraft:gravel
execute if score #zs room matches 4 run fill 36 200 -5 37 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 40 200 -14 41 200 -12 minecraft:gravel
execute if score #zs room matches 4 run fill 23 200 10 25 200 11 minecraft:cobblestone
execute if score #zs room matches 4 run fill 22 200 -12 23 200 -11 minecraft:deepslate
execute if score #zs room matches 4 run fill 32 200 13 35 200 16 minecraft:deepslate
execute if score #zs room matches 4 run fill 44 200 -9 46 200 -6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 32 200 -12 36 200 -11 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 207 -10 20 210 -10 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 206 -17 20 209 -16 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 207 -13 20 207 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -10 20 203 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 203 -13 20 203 -9 minecraft:cobblestone
execute if score #zs room matches 4 run fill 24 208 -20 28 210 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 38 209 -20 39 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 38 208 -20 39 210 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 24 209 -20 27 210 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 30 206 -20 30 207 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 206 6 20 208 10 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 209 7 20 210 10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 2 20 210 3 minecraft:andesite
execute if score #zs room matches 4 run fill 39 201 15 39 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill 39 208 4 39 210 5 minecraft:copper_ore
execute if score #zs room matches 4 run fill 39 208 2 39 210 7 minecraft:andesite
execute if score #zs room matches 4 run fill 29 205 19 33 205 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 31 208 19 31 210 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill 21 210 19 22 210 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 23 209 19 23 210 19 minecraft:andesite
execute if score #zs room matches 4 run fill 29 205 19 34 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill 59 202 -8 59 203 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 209 -19 59 210 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 59 208 -9 59 209 -4 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 207 -20 59 210 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 59 206 -19 59 208 -16 minecraft:andesite
execute if score #zs room matches 4 run fill 51 210 -20 51 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 47 202 -20 47 205 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill 41 203 -20 41 203 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 45 203 -20 47 203 -20 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 50 201 -20 52 202 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill 54 202 -1 58 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 -1 43 210 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 45 203 -1 46 204 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 46 204 -1 51 206 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 53 203 -1 56 206 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 55 203 -1 58 203 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -19 39 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 0 38 210 18 minecraft:air
execute if score #zs room matches 4 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -20 58 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 -19 58 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 53 201 -12 58 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 53 201 -11 54 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 -9 58 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -5 32 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 -4 25 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 33 201 -4 33 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 -2 31 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 -1 25 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 8 31 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 9 27 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 31 201 9 31 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 12 30 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 13 30 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 17 26 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 -11 58 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 202 -11 58 202 -10 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 9 30 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 28 202 9 30 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill 30 201 10 30 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 30 202 10 30 202 11 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 16 25 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 16 25 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 16 24 201 16 minecraft:stone
execute if score #zs room matches 4 run fill 24 202 16 24 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 16 26 201 16 minecraft:stone
execute if score #zs room matches 4 run fill 26 202 16 26 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 12 26 202 13 minecraft:deepslate
execute if score #zs room matches 4 run fill 24 203 12 26 203 13 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 12 23 202 15 minecraft:stone
execute if score #zs room matches 4 run fill 21 203 12 23 203 15 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 14 26 202 15 minecraft:stone
execute if score #zs room matches 4 run fill 24 203 14 26 203 15 minecraft:tuff
execute if score #zs room matches 4 run fill 28 201 10 29 207 11 minecraft:stone
execute if score #zs room matches 4 run fill 28 208 10 29 208 11 minecraft:tuff
execute if score #zs room matches 4 run fill 39 186 -7 46 199 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 33 186 -1 37 199 12 minecraft:deepslate
execute if score #zs room matches 6 run fill 20 186 2 24 199 6 minecraft:deepslate
execute if score #zs room matches 6 run fill 26 186 2 31 199 6 minecraft:deepslate
execute if score #zs room matches 7 run fill 36 186 2 39 199 6 minecraft:deepslate
execute if score #zs room matches 7 run fill 33 186 14 37 199 19 minecraft:deepslate
execute if score #zs room matches 7 run fill 40 186 -6 45 186 -2 minecraft:deepslate
execute if score #zs room matches 7 run fill 40 187 -6 45 188 -2 minecraft:lava
execute if score #zs room matches 7 run fill 40 189 -6 45 201 -2 minecraft:air
execute if score #zs room matches 7 run fill 34 186 0 36 186 11 minecraft:deepslate
execute if score #zs room matches 7 run fill 34 187 0 36 188 11 minecraft:lava
execute if score #zs room matches 7 run fill 34 189 0 36 201 11 minecraft:air
execute if score #zs room matches 7 run fill 21 186 3 23 186 5 minecraft:deepslate
execute if score #zs room matches 7 run fill 21 187 3 23 188 5 minecraft:lava
execute if score #zs room matches 7 run fill 21 189 3 23 201 5 minecraft:air
execute if score #zs room matches 7 run fill 27 186 3 30 186 5 minecraft:deepslate
execute if score #zs room matches 7 run fill 27 187 3 30 188 5 minecraft:lava
execute if score #zs room matches 7 run fill 27 189 3 30 201 5 minecraft:air
execute if score #zs room matches 7 run fill 37 186 3 38 186 5 minecraft:deepslate
execute if score #zs room matches 7 run fill 37 187 3 38 188 5 minecraft:lava
execute if score #zs room matches 8 run fill 37 189 3 38 201 5 minecraft:air
execute if score #zs room matches 8 run fill 34 186 15 36 186 18 minecraft:deepslate
execute if score #zs room matches 8 run fill 34 187 15 36 188 18 minecraft:lava
execute if score #zs room matches 8 run fill 34 189 15 36 201 18 minecraft:air
execute if score #zs room matches 8 positioned 51 201 -8 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 48 201 -2 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned 58 201 -5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 33 201 9 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 8 positioned 52 201 -11 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 21 204 12 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 8 positioned 39 201 -9 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 35 201 -8 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 23 202 -2 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 30 201 -13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 46 201 -18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 24 202 17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 25 204 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 23 201 -18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 46 201 -7 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 45 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 run setblock 37 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 47 206 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock 26 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 21 203 6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 21 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 58 204 -12 minecraft:wall_torch[facing=west]
return 9
