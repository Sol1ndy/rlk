# 구역 건설 (levelup11_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 39 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 41 39 208 58 minecraft:air
execute if score #zs room matches 1 run fill 21 209 41 39 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 20 59 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 20 40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 20 59 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 20 58 209 20 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 208 39 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 40 59 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 3 run fill 40 201 40 58 208 58 minecraft:air
execute if score #zs room matches 4 run fill 40 209 40 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 39 200 46 43 200 49 minecraft:deepslate
execute if score #zs room matches 4 run fill 24 200 53 26 200 54 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 28 200 55 30 200 56 minecraft:gravel
execute if score #zs room matches 4 run fill 55 200 24 58 200 27 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 20 204 43 20 207 48 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 210 42 20 210 45 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 201 40 34 202 40 minecraft:andesite
execute if score #zs room matches 4 run fill 38 201 40 38 202 40 minecraft:iron_ore
execute if score #zs room matches 4 run fill 24 207 40 25 210 40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 34 202 40 36 203 40 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 29 201 40 32 203 40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 22 203 59 24 206 59 minecraft:tuff
execute if score #zs room matches 4 run fill 40 207 21 40 208 23 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 24 40 201 29 minecraft:tuff
execute if score #zs room matches 4 run fill 40 210 21 40 210 21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 206 30 40 208 35 minecraft:iron_ore
execute if score #zs room matches 4 run fill 40 205 28 40 207 32 minecraft:tuff
execute if score #zs room matches 4 run fill 59 207 23 59 209 26 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 208 32 59 208 36 minecraft:copper_ore
execute if score #zs room matches 4 run fill 44 204 20 49 204 20 minecraft:deepslate
execute if score #zs room matches 4 run fill 55 205 20 58 208 20 minecraft:andesite
execute if score #zs room matches 4 run fill 57 209 20 58 210 20 minecraft:tuff
execute if score #zs room matches 4 run fill 51 204 20 55 205 20 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 20 48 203 20 minecraft:andesite
execute if score #zs room matches 4 run fill 59 207 50 59 207 52 minecraft:andesite
execute if score #zs room matches 4 run fill 59 201 46 59 203 48 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 210 54 59 210 58 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 49 205 59 52 207 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 41 210 59 45 210 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill 43 209 59 44 210 59 minecraft:deepslate
execute if score #zs room matches 4 run fill 53 210 59 58 210 59 minecraft:iron_ore
execute if score #zs room matches 4 run fill 40 201 59 41 203 59 minecraft:andesite
execute if score #zs room matches 4 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 40 39 210 40 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 59 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 41 39 210 58 minecraft:air
execute if score #zs room matches 4 run fill 40 210 20 40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 20 59 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 20 58 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 21 58 210 39 minecraft:air
execute if score #zs room matches 4 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 40 210 40 58 210 58 minecraft:air
execute if score #zs room matches 4 run fill 43 201 21 43 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 25 42 201 25 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 34 46 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 35 42 201 35 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 35 46 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 38 43 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 38 56 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 39 45 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 39 47 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 39 54 201 39 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 39 58 201 41 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 40 45 201 40 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 40 52 201 40 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 40 56 201 40 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 41 51 201 41 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 42 50 201 42 minecraft:tuff
execute if score #zs room matches 4 run fill 58 201 42 58 201 42 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 43 23 201 43 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 43 49 201 45 minecraft:tuff
execute if score #zs room matches 4 run fill 23 201 44 23 201 45 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 45 54 201 45 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 46 27 201 46 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 46 55 201 54 minecraft:tuff
execute if score #zs room matches 4 run fill 58 201 46 58 201 49 minecraft:tuff
execute if score #zs room matches 4 run fill 26 201 47 26 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 47 57 201 49 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 48 56 201 52 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 49 28 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 50 25 201 50 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 51 57 201 53 minecraft:tuff
execute if score #zs room matches 4 run fill 58 201 52 58 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 55 54 201 55 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 56 50 201 56 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 57 51 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 57 57 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 52 201 58 52 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 58 56 201 58 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 21 42 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 42 202 21 42 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 24 41 201 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 202 24 41 202 24 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 35 45 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 45 202 35 45 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 37 44 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 43 202 37 44 202 37 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 38 44 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 44 202 38 44 202 38 minecraft:tuff
execute if score #zs room matches 4 run fill 53 201 40 55 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 53 202 40 55 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill 52 201 41 52 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 52 202 41 52 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 41 56 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 56 202 41 56 202 47 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 42 51 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 51 202 42 51 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 42 57 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 57 202 42 57 202 46 minecraft:tuff
execute if score #zs room matches 4 run fill 50 201 43 50 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 50 202 43 50 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill 58 201 43 58 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 58 202 43 58 202 45 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 44 22 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 44 22 202 44 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 45 22 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 202 45 22 202 45 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 45 55 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 202 45 55 202 45 minecraft:tuff
execute if score #zs room matches 4 run fill 23 201 46 23 201 46 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 23 202 46 23 202 46 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 47 25 201 47 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 24 202 47 25 202 47 minecraft:tuff
execute if score #zs room matches 4 run fill 25 201 48 25 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 25 202 48 25 202 49 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 49 24 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 202 49 24 202 49 minecraft:tuff
execute if score #zs room matches 4 run fill 56 201 53 56 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 56 202 53 56 202 57 minecraft:tuff
execute if score #zs room matches 4 run fill 57 201 54 57 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 57 202 54 57 202 56 minecraft:tuff
execute if score #zs room matches 4 run fill 55 201 55 55 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 55 202 55 55 202 58 minecraft:tuff
execute if score #zs room matches 4 run fill 51 201 56 54 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 51 202 56 54 202 56 minecraft:tuff
execute if score #zs room matches 4 run fill 52 201 57 54 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 52 202 57 54 202 57 minecraft:tuff
execute if score #zs room matches 4 run fill 53 201 58 54 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 53 202 58 54 202 58 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 21 41 202 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 203 21 41 203 23 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 45 21 202 45 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 21 203 45 21 203 45 minecraft:tuff
execute if score #zs room matches 4 run fill 22 201 46 22 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 22 203 46 22 203 48 minecraft:tuff
execute if score #zs room matches 4 run fill 23 201 47 23 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 23 203 47 23 203 48 minecraft:tuff
execute if score #zs room matches 4 run fill 24 201 48 24 202 48 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 24 203 48 24 203 48 minecraft:tuff
execute if score #zs room matches 4 run fill 40 201 40 42 205 42 minecraft:deepslate
execute if score #zs room matches 4 run fill 40 206 40 42 206 42 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 43 43 205 43 minecraft:deepslate
execute if score #zs room matches 4 run fill 42 206 43 43 206 43 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 44 43 205 44 minecraft:stone
execute if score #zs room matches 4 run fill 42 206 44 43 206 44 minecraft:tuff
execute if score #zs room matches 4 run fill 43 201 35 44 207 35 minecraft:deepslate
execute if score #zs room matches 4 run fill 43 208 35 44 208 35 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 46 21 207 47 minecraft:deepslate
execute if score #zs room matches 4 run fill 21 208 46 21 208 47 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 47 28 207 47 minecraft:deepslate
execute if score #zs room matches 4 run fill 27 208 47 28 208 47 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 36 44 207 36 minecraft:stone
execute if score #zs room matches 4 run fill 41 208 36 44 208 36 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 37 42 207 39 minecraft:stone
execute if score #zs room matches 4 run fill 41 208 37 42 208 39 minecraft:tuff
execute if score #zs room matches 4 run fill 21 201 48 21 207 48 minecraft:stone
execute if score #zs room matches 4 run fill 21 208 48 21 208 48 minecraft:tuff
execute if score #zs room matches 4 run fill 27 201 48 28 207 48 minecraft:stone
execute if score #zs room matches 4 run fill 27 208 48 28 208 48 minecraft:tuff
execute if score #zs room matches 4 run fill 48 186 29 53 199 37 minecraft:deepslate
execute if score #zs room matches 4 run fill 32 186 48 38 199 56 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 186 52 29 199 56 minecraft:deepslate
execute if score #zs room matches 5 run fill 31 186 52 33 199 56 minecraft:deepslate
execute if score #zs room matches 6 run fill 37 186 52 40 199 56 minecraft:deepslate
execute if score #zs room matches 7 run fill 49 186 30 52 186 36 minecraft:deepslate
execute if score #zs room matches 7 run fill 49 187 30 52 188 36 minecraft:lava
execute if score #zs room matches 7 run fill 49 189 30 52 201 36 minecraft:air
execute if score #zs room matches 8 run fill 33 186 49 37 186 55 minecraft:deepslate
execute if score #zs room matches 8 run fill 33 187 49 37 188 55 minecraft:lava
execute if score #zs room matches 8 run fill 33 189 49 37 201 55 minecraft:air
execute if score #zs room matches 8 run fill 21 186 53 28 186 55 minecraft:deepslate
execute if score #zs room matches 8 run fill 21 187 53 28 188 55 minecraft:lava
execute if score #zs room matches 8 run fill 21 189 53 28 201 55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 53 32 186 55 minecraft:deepslate
execute if score #zs room matches 8 run fill 32 187 53 32 188 55 minecraft:lava
execute if score #zs room matches 8 run fill 32 189 53 32 201 55 minecraft:air
execute if score #zs room matches 8 run fill 38 186 53 39 186 55 minecraft:deepslate
execute if score #zs room matches 8 run fill 38 187 53 39 188 55 minecraft:lava
execute if score #zs room matches 8 run fill 38 189 53 39 201 55 minecraft:air
execute if score #zs room matches 8 positioned 55 202 48 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 35 201 56 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned 47 201 37 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 46 201 56 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 8 positioned 53 203 40 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 43 201 48 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 28 201 56 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 37 201 45 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned 46 201 31 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 55 203 41 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 41 201 46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 57 201 29 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 23 201 51 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 43 202 23 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 47 201 57 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 45 201 53 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 run setblock 29 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 41 206 23 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 41 203 29 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 36 203 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock 58 204 58 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 47 203 58 minecraft:wall_torch[facing=north]
return 9
