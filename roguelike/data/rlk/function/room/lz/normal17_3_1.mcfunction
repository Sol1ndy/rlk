# 구역 건설 (normal17_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -21 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 21 -21 208 39 minecraft:air
execute if score #zs room matches 1 run fill -39 209 21 -21 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 40 -21 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 40 -40 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 2 run fill -39 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 21 -2 208 39 minecraft:air
execute if score #zs room matches 3 run fill -20 209 21 -2 209 39 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 208 58 minecraft:air
execute if score #zs room matches 4 run fill -20 209 40 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -37 200 47 -34 200 50 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 24 -15 200 25 minecraft:gravel
execute if score #zs room matches 5 run fill -34 200 41 -30 200 43 minecraft:cobblestone
execute if score #zs room matches 5 run fill -39 200 30 -35 200 32 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -14 200 54 -11 200 55 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 200 41 -13 200 43 minecraft:gravel
execute if score #zs room matches 5 run fill -19 200 40 -18 200 42 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 204 22 -40 206 26 minecraft:tuff
execute if score #zs room matches 5 run fill -40 205 33 -40 206 34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 207 34 -40 210 39 minecraft:andesite
execute if score #zs room matches 5 run fill -40 202 20 -35 205 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill -38 204 20 -37 205 20 minecraft:andesite
execute if score #zs room matches 5 run fill -39 203 20 -37 206 20 minecraft:copper_ore
execute if score #zs room matches 5 run fill -40 204 49 -40 206 54 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 205 42 -40 208 42 minecraft:tuff
execute if score #zs room matches 5 run fill -40 207 44 -40 208 47 minecraft:andesite
execute if score #zs room matches 5 run fill -40 202 41 -40 204 44 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -35 210 59 -34 210 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -33 208 59 -29 208 59 minecraft:andesite
execute if score #zs room matches 5 run fill -23 205 59 -21 208 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 203 30 -1 205 31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 203 24 -1 206 26 minecraft:andesite
execute if score #zs room matches 5 run fill -1 205 32 -1 207 35 minecraft:coal_ore
execute if score #zs room matches 5 run fill -1 207 37 -1 207 39 minecraft:copper_ore
execute if score #zs room matches 5 run fill -5 206 20 -1 208 20 minecraft:coal_ore
execute if score #zs room matches 5 run fill -13 201 20 -9 203 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -12 207 20 -10 210 20 minecraft:andesite
execute if score #zs room matches 5 run fill -6 206 20 -6 208 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 201 41 -1 203 42 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 203 53 -1 206 53 minecraft:deepslate
execute if score #zs room matches 5 run fill -1 206 54 -1 207 56 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 201 59 -14 203 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill -19 204 59 -18 207 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -20 201 59 -18 202 59 minecraft:andesite
execute if score #zs room matches 5 run fill -7 201 59 -4 201 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -6 207 59 -1 208 59 minecraft:andesite
execute if score #zs room matches 5 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 20 -21 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 21 -21 210 39 minecraft:air
execute if score #zs room matches 5 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 5 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 21 -2 210 39 minecraft:air
execute if score #zs room matches 5 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 40 -2 210 58 minecraft:air
execute if score #zs room matches 5 run fill -31 201 26 -23 201 26 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 27 -29 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill -23 201 27 -23 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 27 -8 201 28 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 28 -30 201 32 minecraft:tuff
execute if score #zs room matches 5 run fill -7 201 28 -7 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -12 201 29 -12 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -8 201 29 -8 201 29 minecraft:tuff
execute if score #zs room matches 5 run fill -29 201 31 -29 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -30 201 33 -30 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -28 201 33 -27 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 34 -37 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 34 -24 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 34 -21 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 34 -13 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 35 -36 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill -22 201 35 -22 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -16 201 35 -14 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -35 201 36 -35 201 40 minecraft:tuff
execute if score #zs room matches 5 run fill -15 201 36 -14 201 37 minecraft:tuff
execute if score #zs room matches 5 run fill -6 201 36 -5 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 37 -12 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 37 -7 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill -14 201 38 -14 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 38 -9 201 39 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 38 -6 201 38 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 39 -12 201 39 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 39 -8 201 39 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 40 -39 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 42 -37 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 45 -16 201 45 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 46 -18 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 46 -16 201 46 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 47 -20 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 47 -8 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 48 -10 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 50 -23 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 50 -11 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 50 -9 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 51 -27 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 51 -22 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 51 -17 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 52 -28 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 52 -21 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 52 -17 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 52 -7 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 53 -21 201 56 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 56 -29 201 56 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 56 -22 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 56 -3 201 56 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 57 -39 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 57 -29 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 57 -27 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 57 -23 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -4 201 57 -3 201 57 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 58 -24 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -5 201 58 -4 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 27 -24 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -28 202 27 -24 202 32 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 28 -29 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -29 202 28 -29 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 29 -9 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 29 -9 202 30 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 30 -8 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -8 202 30 -8 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 31 -11 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 31 -11 202 31 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 31 -9 201 31 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 31 -9 202 31 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 33 -24 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 33 -24 202 33 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 33 -11 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -11 202 33 -11 202 34 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 33 -9 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -9 202 33 -9 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 34 -12 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -12 202 34 -12 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 34 -10 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 34 -10 202 35 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 35 -13 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 35 -13 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 36 -7 201 36 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -7 202 36 -7 202 36 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 37 -10 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 37 -10 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill -17 201 46 -17 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -17 202 46 -17 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill -16 201 47 -16 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -16 202 47 -16 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill -13 201 48 -11 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -13 202 48 -11 202 49 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 51 -24 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 51 -24 202 57 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 52 -27 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -27 202 52 -27 202 56 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 52 -23 201 56 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -23 202 52 -23 202 56 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 53 -22 201 55 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 202 53 -22 202 55 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 57 -30 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -38 202 57 -30 202 57 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 57 -5 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 202 57 -5 202 57 minecraft:tuff
execute if score #zs room matches 6 run fill -38 201 58 -31 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -38 202 58 -31 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill -6 201 58 -6 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -6 202 58 -6 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 35 -39 206 35 minecraft:deepslate
execute if score #zs room matches 6 run fill -39 207 35 -39 207 35 minecraft:tuff
execute if score #zs room matches 6 run fill -39 201 36 -39 206 39 minecraft:stone
execute if score #zs room matches 6 run fill -39 207 36 -39 207 39 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 31 -10 207 33 minecraft:deepslate
execute if score #zs room matches 6 run fill -10 208 31 -10 208 33 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 32 -11 207 32 minecraft:deepslate
execute if score #zs room matches 6 run fill -11 208 32 -11 208 32 minecraft:tuff
execute if score #zs room matches 6 run fill -15 201 48 -14 207 49 minecraft:deepslate
execute if score #zs room matches 6 run fill -15 208 48 -14 208 49 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 48 -8 207 49 minecraft:deepslate
execute if score #zs room matches 6 run fill -9 208 48 -8 208 49 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 58 -25 207 58 minecraft:deepslate
execute if score #zs room matches 6 run fill -27 208 58 -25 208 58 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 32 -9 207 32 minecraft:stone
execute if score #zs room matches 6 run fill -9 208 32 -9 208 32 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 35 -11 207 37 minecraft:stone
execute if score #zs room matches 6 run fill -11 208 35 -11 208 37 minecraft:tuff
execute if score #zs room matches 6 run fill -12 201 36 -12 207 36 minecraft:stone
execute if score #zs room matches 6 run fill -12 208 36 -12 208 36 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 36 -10 207 36 minecraft:stone
execute if score #zs room matches 6 run fill -10 208 36 -10 208 36 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 58 -28 207 58 minecraft:stone
execute if score #zs room matches 6 run fill -30 208 58 -28 208 58 minecraft:tuff
execute if score #zs room matches 6 run fill -21 186 27 -14 199 32 minecraft:deepslate
execute if score #zs room matches 7 run fill -40 186 49 -30 199 54 minecraft:deepslate
execute if score #zs room matches 8 run fill -15 186 52 -9 199 57 minecraft:deepslate
execute if score #zs room matches 8 run fill -20 186 28 -15 186 31 minecraft:deepslate
execute if score #zs room matches 8 run fill -20 187 28 -15 188 31 minecraft:lava
execute if score #zs room matches 8 run fill -20 189 28 -15 201 31 minecraft:air
execute if score #zs room matches 9 run fill -39 186 50 -31 186 53 minecraft:deepslate
execute if score #zs room matches 9 run fill -39 187 50 -31 188 53 minecraft:lava
execute if score #zs room matches 9 run fill -39 189 50 -31 201 53 minecraft:air
execute if score #zs room matches 9 run fill -14 186 53 -10 186 56 minecraft:deepslate
execute if score #zs room matches 9 run fill -14 187 53 -10 188 56 minecraft:lava
execute if score #zs room matches 9 run fill -14 189 53 -10 201 56 minecraft:air
execute if score #zs room matches 9 positioned -36 201 24 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -39 201 27 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -29 202 26 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -11 203 29 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned -9 201 40 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned -30 201 24 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned -30 201 52 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned -32 202 56 run function rlk:room/prop/m_work
execute if score #zs room matches 9 positioned -27 203 53 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 9 positioned -23 201 24 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -20 201 55 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -31 201 49 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -26 201 48 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -33 201 49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -8 203 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -35 201 47 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -33 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -19 202 47 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -17 202 51 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -13 201 54 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -20 201 35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -8 201 57 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -26 203 27 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned -6 201 32 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -25 202 35 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -27 201 45 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -5 201 25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -26 203 52 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -2 205 21 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock -17 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -7 205 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -39 204 42 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -38 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -39 203 21 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -19 205 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -39 203 22 minecraft:wall_torch[facing=east]
return 10
