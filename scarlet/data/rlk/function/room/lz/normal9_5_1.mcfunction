# 구역 건설 (normal9_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 39 minecraft:air
execute if score #zs room matches 1 run fill 1 209 21 18 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 40 19 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 40 0 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 59 19 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 40 19 208 58 minecraft:air
execute if score #zs room matches 3 run fill 1 209 40 19 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 20 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 4 run fill 20 201 41 38 208 58 minecraft:air
execute if score #zs room matches 4 run fill 20 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 11 200 36 15 200 39 minecraft:cobblestone
execute if score #zs room matches 4 run fill 16 200 56 17 200 57 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 200 40 4 200 41 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 8 200 31 11 200 33 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 200 48 10 200 49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 33 200 44 34 200 45 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 200 54 12 200 57 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 200 32 15 200 33 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 0 207 34 0 208 36 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 206 26 0 206 26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 203 33 0 206 37 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 205 21 0 208 26 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 209 34 19 210 35 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 34 19 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill 19 206 34 19 209 34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 15 207 20 15 207 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 202 20 15 202 20 minecraft:andesite
execute if score #zs room matches 4 run fill 8 204 20 12 207 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 15 204 20 19 206 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 7 206 20 8 207 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 12 208 20 12 208 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 56 0 205 57 minecraft:andesite
execute if score #zs room matches 4 run fill 0 202 49 0 202 49 minecraft:tuff
execute if score #zs room matches 4 run fill 0 206 48 0 207 48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 56 0 208 58 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 203 41 0 205 42 minecraft:tuff
execute if score #zs room matches 4 run fill 5 206 59 8 207 59 minecraft:tuff
execute if score #zs room matches 4 run fill 10 202 59 12 203 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 206 59 1 209 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 210 54 39 210 54 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 207 46 39 210 46 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 204 48 39 205 51 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 201 52 39 201 52 minecraft:deepslate
execute if score #zs room matches 4 run fill 22 207 40 26 209 40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 32 204 40 35 207 40 minecraft:andesite
execute if score #zs room matches 4 run fill 34 201 40 39 204 40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 21 209 40 23 210 40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 34 206 59 37 206 59 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 59 21 202 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 21 18 210 39 minecraft:air
execute if score #zs room matches 5 run fill 0 210 40 0 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 59 19 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 1 210 40 19 210 58 minecraft:air
execute if score #zs room matches 5 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 20 210 41 38 210 58 minecraft:air
execute if score #zs room matches 5 run fill 6 201 21 6 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 23 4 201 23 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 24 5 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 41 13 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill 8 201 42 8 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 14 201 42 14 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 45 13 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 46 27 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 47 31 201 47 minecraft:tuff
execute if score #zs room matches 5 run fill 30 201 48 31 201 57 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 49 22 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 50 20 201 50 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 51 19 201 51 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 52 18 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 52 29 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 55 35 201 55 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 56 34 201 56 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 57 19 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 57 27 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 57 29 201 57 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 57 33 201 57 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 58 20 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 58 26 201 58 minecraft:tuff
execute if score #zs room matches 5 run fill 4 201 21 5 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 4 202 21 5 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 22 3 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 202 22 3 202 22 minecraft:tuff
execute if score #zs room matches 5 run fill 5 201 23 5 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 5 202 23 5 202 23 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 42 13 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 42 13 202 42 minecraft:tuff
execute if score #zs room matches 5 run fill 9 201 43 9 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 9 202 43 9 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 44 11 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 202 44 11 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 47 26 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 47 26 202 47 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 50 22 201 51 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 50 22 202 51 minecraft:tuff
execute if score #zs room matches 5 run fill 20 201 51 20 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 20 202 51 20 202 57 minecraft:tuff
execute if score #zs room matches 5 run fill 19 201 52 19 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 19 202 52 19 202 56 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 52 27 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 52 27 202 56 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 57 26 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 57 26 202 57 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 58 25 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 58 25 202 58 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 47 27 201 47 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 202 47 27 202 47 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 47 25 201 47 minecraft:stone
execute if score #zs room matches 5 run fill 25 202 47 25 202 47 minecraft:tuff
execute if score #zs room matches 5 run fill 1 201 21 3 202 21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 1 203 21 3 203 21 minecraft:tuff
execute if score #zs room matches 5 run fill 10 201 43 11 202 43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 10 203 43 11 203 43 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 52 25 202 56 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 203 52 25 203 56 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 50 23 202 51 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 203 50 23 203 51 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 48 29 202 49 minecraft:stone
execute if score #zs room matches 5 run fill 23 203 48 29 203 49 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 50 29 202 51 minecraft:stone
execute if score #zs room matches 5 run fill 24 203 50 29 203 51 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 32 18 205 33 minecraft:deepslate
execute if score #zs room matches 5 run fill 18 206 32 18 206 33 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 31 18 205 31 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 31 18 206 31 minecraft:tuff
execute if score #zs room matches 5 run fill 18 201 34 18 205 35 minecraft:stone
execute if score #zs room matches 5 run fill 18 206 34 18 206 35 minecraft:tuff
execute if score #zs room matches 5 run fill 15 201 58 17 207 58 minecraft:deepslate
execute if score #zs room matches 5 run fill 15 208 58 17 208 58 minecraft:tuff
execute if score #zs room matches 5 run fill 12 201 43 13 207 44 minecraft:stone
execute if score #zs room matches 5 run fill 12 208 43 13 208 44 minecraft:tuff
execute if score #zs room matches 5 run fill 10 186 20 19 199 26 minecraft:deepslate
execute if score #zs room matches 6 run fill 8 186 27 13 199 32 minecraft:deepslate
execute if score #zs room matches 7 run fill 11 186 21 18 186 25 minecraft:deepslate
execute if score #zs room matches 7 run fill 11 187 21 18 188 25 minecraft:lava
execute if score #zs room matches 7 run fill 11 189 21 18 201 25 minecraft:air
execute if score #zs room matches 7 run fill 9 186 28 12 186 31 minecraft:deepslate
execute if score #zs room matches 7 run fill 9 187 28 12 188 31 minecraft:lava
execute if score #zs room matches 7 run fill 9 189 28 12 201 31 minecraft:air
execute if score #zs room matches 7 positioned 6 201 44 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 7 positioned 4 201 38 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 7 positioned 38 201 45 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 7 positioned 1 201 47 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 7 positioned 1 201 25 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 7 positioned 16 201 45 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 7 positioned 20 203 52 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 3 201 54 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 7 positioned 3 201 32 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 7 positioned 17 201 51 run function rlk:room/prop/m_post
execute if score #zs room matches 7 positioned 7 201 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 23 201 43 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 18 202 52 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 positioned 25 203 58 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 2 201 58 run function rlk:room/prop/m_pebble
execute if score #zs room matches 7 positioned 19 201 47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 7 positioned 4 201 24 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 7 run setblock 1 204 27 minecraft:wall_torch[facing=east]
execute if score #zs room matches 7 run setblock 29 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 27 203 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 7 run setblock 4 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 38 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 7 run setblock 1 203 52 minecraft:wall_torch[facing=east]
return 8
