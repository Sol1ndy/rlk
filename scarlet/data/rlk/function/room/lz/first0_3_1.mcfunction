# 구역 건설 (first0_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 19 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 19 208 38 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 19 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 20 39 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 20 39 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 20 38 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 20 201 21 38 208 39 minecraft:air
execute if score #zs room matches 2 run fill 20 209 21 38 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 40 39 208 58 minecraft:air
execute if score #zs room matches 3 run fill 21 209 40 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 5 run fill 40 201 41 58 208 58 minecraft:air
execute if score #zs room matches 5 run fill 40 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill 53 200 52 54 200 54 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill 11 200 22 12 200 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 43 200 49 44 200 50 minecraft:cobblestone
execute if score #zs room matches 5 run fill 52 200 46 53 200 47 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 200 43 26 200 46 minecraft:deepslate
execute if score #zs room matches 5 run fill 36 200 46 40 200 48 minecraft:gravel
execute if score #zs room matches 5 run fill 10 200 32 12 200 33 minecraft:cobblestone
execute if score #zs room matches 5 run fill 20 200 37 21 200 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 1 200 31 3 200 34 minecraft:gravel
execute if score #zs room matches 5 run fill 0 208 34 0 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill 0 203 35 0 205 36 minecraft:andesite
execute if score #zs room matches 5 run fill 0 209 24 0 210 28 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 207 20 0 207 21 minecraft:andesite
execute if score #zs room matches 5 run fill 0 206 21 0 209 26 minecraft:cobblestone
execute if score #zs room matches 5 run fill 11 207 20 12 207 20 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 0 210 20 2 210 20 minecraft:iron_ore
execute if score #zs room matches 5 run fill 15 204 20 15 206 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill 6 201 39 11 202 39 minecraft:deepslate
execute if score #zs room matches 5 run fill 9 210 39 10 210 39 minecraft:tuff
execute if score #zs room matches 5 run fill 15 208 39 16 209 39 minecraft:iron_ore
execute if score #zs room matches 5 run fill 39 207 30 39 209 30 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 207 35 39 210 37 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 201 34 39 203 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 208 20 39 210 25 minecraft:cobblestone
execute if score #zs room matches 5 run fill 39 209 30 39 209 34 minecraft:tuff
execute if score #zs room matches 5 run fill 39 209 35 39 210 35 minecraft:coal_ore
execute if score #zs room matches 5 run fill 31 204 20 32 204 20 minecraft:iron_ore
execute if score #zs room matches 5 run fill 35 209 20 36 209 20 minecraft:tuff
execute if score #zs room matches 5 run fill 33 206 20 34 206 20 minecraft:deepslate
execute if score #zs room matches 5 run fill 25 208 20 27 210 20 minecraft:tuff
execute if score #zs room matches 5 run fill 20 202 48 20 204 48 minecraft:andesite
execute if score #zs room matches 5 run fill 20 204 47 20 204 48 minecraft:tuff
execute if score #zs room matches 5 run fill 20 206 43 20 206 45 minecraft:deepslate
execute if score #zs room matches 5 run fill 20 209 42 20 210 42 minecraft:andesite
execute if score #zs room matches 5 run fill 29 204 59 31 205 59 minecraft:andesite
execute if score #zs room matches 5 run fill 33 210 59 33 210 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 201 59 33 201 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 203 59 31 205 59 minecraft:andesite
execute if score #zs room matches 5 run fill 59 210 40 59 210 45 minecraft:cobblestone
execute if score #zs room matches 5 run fill 59 201 50 59 202 51 minecraft:iron_ore
execute if score #zs room matches 5 run fill 59 208 47 59 210 49 minecraft:coal_ore
execute if score #zs room matches 5 run fill 59 203 45 59 205 48 minecraft:andesite
execute if score #zs room matches 5 run fill 41 209 40 46 210 40 minecraft:andesite
execute if score #zs room matches 5 run fill 43 208 40 44 210 40 minecraft:copper_ore
execute if score #zs room matches 5 run fill 42 207 40 45 210 40 minecraft:deepslate
execute if score #zs room matches 5 run fill 53 207 40 56 208 40 minecraft:coal_ore
execute if score #zs room matches 5 run fill 58 207 59 58 209 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 49 203 59 50 205 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 56 202 59 57 204 59 minecraft:andesite
execute if score #zs room matches 5 run fill 42 201 59 42 204 59 minecraft:cobblestone
execute if score #zs room matches 5 run fill 54 208 59 57 210 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill 55 205 59 58 208 59 minecraft:deepslate
execute if score #zs room matches 5 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 20 19 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 39 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 19 210 38 minecraft:air
execute if score #zs room matches 5 run fill 39 210 20 39 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 20 38 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 21 38 210 39 minecraft:air
execute if score #zs room matches 5 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 40 39 210 58 minecraft:air
execute if score #zs room matches 5 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 41 58 210 58 minecraft:air
execute if score #zs room matches 5 run fill 16 201 21 16 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 21 23 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 23 3 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill 2 201 25 2 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 26 15 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 26 25 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 27 12 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 27 24 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 28 13 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 28 23 201 30 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 29 11 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 29 21 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 30 22 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 41 49 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 41 55 201 42 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 42 54 201 42 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 43 51 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 44 50 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 48 32 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 49 27 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 49 32 201 54 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 50 26 201 54 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 55 39 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 56 32 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 57 38 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 21 18 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 21 18 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 22 201 21 22 201 29 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 22 202 21 22 202 29 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 23 17 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 202 23 17 202 25 minecraft:tuff
execute if score #zs room matches 5 run fill 3 201 26 3 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 3 202 26 3 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 26 16 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 202 26 16 202 26 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 26 23 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 23 202 26 23 202 27 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 27 11 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 27 11 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 13 201 27 15 201 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 13 202 27 15 202 27 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 28 21 201 28 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 14 202 28 21 202 28 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 41 50 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 202 41 50 202 43 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 41 54 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 41 54 202 41 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 42 51 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 202 42 51 202 42 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 49 31 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 49 31 202 49 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 50 28 201 50 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 50 28 202 50 minecraft:tuff
execute if score #zs room matches 5 run fill 31 201 50 31 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 31 202 50 31 202 55 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 51 27 201 53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 51 27 202 53 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 54 28 201 54 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 202 54 28 202 54 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 55 30 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 55 30 202 55 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 55 32 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 32 202 55 32 202 55 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 21 21 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 19 203 21 21 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 23 18 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 18 203 23 18 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 17 201 26 17 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 17 203 26 17 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 16 201 27 16 202 27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 16 203 27 16 203 27 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 41 51 202 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 203 41 51 203 41 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 50 30 202 54 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 203 50 30 203 54 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 51 28 202 53 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 28 203 51 28 203 53 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 34 38 205 35 minecraft:deepslate
execute if score #zs room matches 5 run fill 38 206 34 38 206 35 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 36 38 205 36 minecraft:stone
execute if score #zs room matches 5 run fill 38 206 36 38 206 36 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 54 27 207 55 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 208 54 27 208 55 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 55 28 207 55 minecraft:deepslate
execute if score #zs room matches 5 run fill 28 208 55 28 208 55 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 55 26 207 55 minecraft:stone
execute if score #zs room matches 5 run fill 26 208 55 26 208 55 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 56 27 207 56 minecraft:stone
execute if score #zs room matches 5 run fill 27 208 56 27 208 56 minecraft:tuff
execute if score #zs room matches 5 run fill 0 186 31 6 199 37 minecraft:deepslate
execute if score #zs room matches 6 run fill 8 186 31 20 199 37 minecraft:deepslate
execute if score #zs room matches 7 run fill 43 186 40 47 199 52 minecraft:deepslate
execute if score #zs room matches 8 run fill 41 186 46 44 199 52 minecraft:deepslate
execute if score #zs room matches 9 run fill 46 186 46 49 199 52 minecraft:deepslate
execute if score #zs room matches 9 run fill 43 186 53 47 199 59 minecraft:deepslate
execute if score #zs room matches 9 run fill 1 186 32 5 186 36 minecraft:deepslate
execute if score #zs room matches 9 run fill 1 187 32 5 188 36 minecraft:lava
execute if score #zs room matches 9 run fill 1 189 32 5 201 36 minecraft:air
execute if score #zs room matches 10 run fill 9 186 32 19 186 36 minecraft:deepslate
execute if score #zs room matches 10 run fill 9 187 32 19 188 36 minecraft:lava
execute if score #zs room matches 10 run fill 9 189 32 19 201 36 minecraft:air
execute if score #zs room matches 10 run fill 44 186 41 46 186 51 minecraft:deepslate
execute if score #zs room matches 10 run fill 44 187 41 46 188 51 minecraft:lava
execute if score #zs room matches 10 run fill 44 189 41 46 201 51 minecraft:air
execute if score #zs room matches 10 run fill 42 186 47 43 186 51 minecraft:deepslate
execute if score #zs room matches 10 run fill 42 187 47 43 188 51 minecraft:lava
execute if score #zs room matches 10 run fill 42 189 47 43 201 51 minecraft:air
execute if score #zs room matches 10 run fill 47 186 47 48 186 51 minecraft:deepslate
execute if score #zs room matches 10 run fill 47 187 47 48 188 51 minecraft:lava
execute if score #zs room matches 11 run fill 47 189 47 48 201 51 minecraft:air
execute if score #zs room matches 11 run fill 44 186 54 46 186 58 minecraft:deepslate
execute if score #zs room matches 11 run fill 44 187 54 46 188 58 minecraft:lava
execute if score #zs room matches 11 run fill 44 189 54 46 201 58 minecraft:air
execute if score #zs room matches 11 positioned 25 201 40 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 11 positioned 31 201 46 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 11 positioned 1 201 31 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 23 201 32 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 11 positioned 36 201 26 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 11 positioned 40 201 53 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 11 positioned 33 201 48 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 34 201 42 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 29 201 36 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 11 positioned 17 201 37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 11 positioned 21 201 48 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 11 positioned 17 203 21 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 11 positioned 49 202 41 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 58 201 52 run function rlk:room/prop/m_post
execute if score #zs room matches 11 positioned 53 201 47 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 11 positioned 7 201 23 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned 35 202 58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 53 201 49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 9 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 36 201 42 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 34 202 55 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 37 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 4 201 21 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 29 201 42 run function rlk:room/prop/m_pebble
execute if score #zs room matches 11 positioned 42 201 48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 positioned 32 202 54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 11 positioned 58 201 57 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 11 run setblock 51 206 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 11 run setblock 7 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 11 run setblock 58 203 58 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 38 203 32 minecraft:wall_torch[facing=west]
execute if score #zs room matches 11 run setblock 28 204 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 11 run setblock 48 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 11 run setblock 4 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 11 run setblock 25 203 21 minecraft:wall_torch[facing=south]
return 12
