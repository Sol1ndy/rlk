# 구역 건설 (levelup9_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 39 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -19 39 208 -2 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -19 39 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 40 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 40 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -16 34 200 -14 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 48 200 -18 49 200 -16 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 49 200 -6 50 200 -4 minecraft:cobblestone
execute if score #zs room matches 4 run fill 48 200 -28 49 200 -26 minecraft:gravel
execute if score #zs room matches 4 run fill 26 200 -4 28 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 48 200 -19 51 200 -18 minecraft:cobblestone
execute if score #zs room matches 4 run fill 36 200 -10 39 200 -8 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 201 -4 20 201 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 20 209 -12 20 210 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 203 -4 20 204 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -17 20 201 -13 minecraft:andesite
execute if score #zs room matches 4 run fill 20 205 -10 20 205 -6 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 24 209 -20 26 210 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 32 208 -20 33 208 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 30 206 -20 34 207 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill 31 205 -20 35 207 -20 minecraft:deepslate
execute if score #zs room matches 4 run fill 29 205 -20 31 205 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 32 205 -1 33 206 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 24 209 -1 25 209 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 22 209 -1 26 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 26 207 -1 29 209 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill 40 208 -28 40 209 -28 minecraft:copper_ore
execute if score #zs room matches 5 run fill 59 202 -39 59 205 -36 minecraft:iron_ore
execute if score #zs room matches 5 run fill 59 202 -29 59 205 -24 minecraft:deepslate
execute if score #zs room matches 5 run fill 59 201 -38 59 201 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 47 201 -40 50 202 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill 42 205 -40 42 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill 41 203 -40 41 206 -40 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 59 209 -20 59 210 -16 minecraft:cobblestone
execute if score #zs room matches 5 run fill 41 207 -1 42 209 -1 minecraft:deepslate
execute if score #zs room matches 5 run fill 45 202 -1 50 202 -1 minecraft:coal_ore
execute if score #zs room matches 5 run fill 42 210 -1 46 210 -1 minecraft:iron_ore
execute if score #zs room matches 5 run fill 48 202 -1 48 204 -1 minecraft:spruce_planks
execute if score #zs room matches 5 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 39 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -1 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -19 39 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 40 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 51 201 -39 52 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -38 48 201 -38 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -38 50 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -37 51 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -36 52 201 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -34 53 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -33 55 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 -33 58 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -32 56 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -31 55 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 57 201 -31 57 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -19 23 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -15 22 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -14 25 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -8 58 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -6 57 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -5 54 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -4 53 201 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -3 54 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -3 58 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -2 57 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 53 201 -39 58 201 -35 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 53 202 -39 58 202 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -37 47 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 47 202 -37 47 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 -37 52 201 -37 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 52 202 -37 52 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -34 58 201 -34 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 202 -34 58 202 -34 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -33 56 201 -33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 56 202 -33 56 202 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -19 22 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 21 202 -19 22 202 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -6 58 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 58 202 -6 58 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -5 57 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 55 202 -5 57 202 -3 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -4 54 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 54 202 -4 54 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -37 46 201 -37 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 202 -37 46 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -37 48 201 -37 minecraft:stone
execute if score #zs room matches 5 run fill 48 202 -37 48 202 -37 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -36 47 202 -36 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 47 203 -36 47 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -36 46 202 -36 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 203 -36 46 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -36 48 202 -36 minecraft:stone
execute if score #zs room matches 5 run fill 48 203 -36 48 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -35 47 203 -35 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 204 -35 47 204 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -35 52 203 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 204 -35 52 204 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -34 50 203 -33 minecraft:deepslate
execute if score #zs room matches 5 run fill 48 204 -34 50 204 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -32 47 203 -29 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 204 -32 47 204 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -35 50 203 -35 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -35 50 204 -35 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -34 47 203 -33 minecraft:stone
execute if score #zs room matches 5 run fill 46 204 -34 47 204 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -32 52 203 -29 minecraft:stone
execute if score #zs room matches 5 run fill 48 204 -32 52 204 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -18 43 206 -16 minecraft:stone
execute if score #zs room matches 5 run fill 43 207 -18 43 207 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -17 42 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 42 207 -17 42 207 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -17 44 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 44 207 -17 44 207 -17 minecraft:tuff
execute if score #zs room matches 5 positioned 39 201 -12 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 5 positioned 24 201 -6 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 50 201 -3 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned 36 201 -4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 25 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 41 201 -33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 56 202 -32 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 51 205 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 52 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 42 201 -36 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 40 201 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 49 205 -32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 54 203 -34 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 45 201 -25 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 run setblock 21 203 -7 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 21 203 -4 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 23 204 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock 41 203 -37 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 41 203 -26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 58 203 -16 minecraft:wall_torch[facing=west]
return 6
