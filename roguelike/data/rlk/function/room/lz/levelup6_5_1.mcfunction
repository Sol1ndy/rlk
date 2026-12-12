# 구역 건설 (levelup6_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:tuff
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -39 58 208 -21 minecraft:air
execute if score #zs room matches 1 run fill 41 209 -39 58 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 40 200 -20 59 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 40 201 -20 40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -20 59 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -20 58 208 -1 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -20 58 209 -1 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 40 200 0 59 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 0 40 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 59 201 0 59 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 19 58 209 19 minecraft:stone
execute if score #zs room matches 4 run fill 41 201 0 58 208 18 minecraft:air
execute if score #zs room matches 4 run fill 41 209 0 58 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 54 200 -17 56 200 -15 minecraft:gravel
execute if score #zs room matches 4 run fill 54 200 0 55 200 2 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 42 200 -26 43 200 -24 minecraft:deepslate
execute if score #zs room matches 4 run fill 54 200 7 58 200 10 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 52 200 -33 54 200 -31 minecraft:deepslate
execute if score #zs room matches 4 run fill 55 200 -22 56 200 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 202 -31 40 202 -30 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 209 -35 40 210 -35 minecraft:andesite
execute if score #zs room matches 4 run fill 40 204 -37 40 205 -36 minecraft:copper_ore
execute if score #zs room matches 4 run fill 59 202 -39 59 202 -34 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 207 -27 59 208 -26 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 -26 59 203 -23 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 59 202 -32 59 204 -32 minecraft:tuff
execute if score #zs room matches 4 run fill 59 205 -36 59 205 -33 minecraft:copper_ore
execute if score #zs room matches 4 run fill 40 205 -40 40 207 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 44 205 -40 47 208 -40 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 207 -40 41 207 -40 minecraft:andesite
execute if score #zs room matches 4 run fill 46 203 -40 49 206 -40 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 204 -12 40 207 -8 minecraft:coal_ore
execute if score #zs room matches 4 run fill 40 207 -8 40 210 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 202 -12 40 205 -10 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 209 -6 59 209 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 59 202 -9 59 203 -4 minecraft:coal_ore
execute if score #zs room matches 4 run fill 59 201 -7 59 201 -2 minecraft:copper_ore
execute if score #zs room matches 4 run fill 59 203 -7 59 203 -5 minecraft:deepslate
execute if score #zs room matches 4 run fill 59 208 -17 59 210 -13 minecraft:andesite
execute if score #zs room matches 4 run fill 40 209 12 40 209 12 minecraft:andesite
execute if score #zs room matches 4 run fill 59 203 0 59 206 1 minecraft:iron_ore
execute if score #zs room matches 4 run fill 59 202 3 59 204 6 minecraft:andesite
execute if score #zs room matches 4 run fill 59 201 2 59 204 7 minecraft:iron_ore
execute if score #zs room matches 4 run fill 49 202 19 50 202 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 50 210 19 50 210 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill 42 204 19 47 206 19 minecraft:tuff
execute if score #zs room matches 4 run fill 58 205 19 59 205 19 minecraft:andesite
execute if score #zs room matches 4 run fill 43 202 19 44 204 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 5 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 -20 58 210 -1 minecraft:air
execute if score #zs room matches 5 run fill 40 210 0 40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 59 210 0 59 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 19 58 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 41 210 0 58 210 18 minecraft:air
execute if score #zs room matches 5 run fill 43 201 -39 43 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -38 42 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 -34 51 201 -33 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -32 51 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -32 58 201 -32 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -31 57 201 -31 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -30 50 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 54 201 -30 55 201 -30 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -29 49 201 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -28 48 201 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 55 201 -25 57 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -24 58 201 -24 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -8 42 201 -7 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -7 41 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -6 45 201 -6 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -5 50 201 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -4 51 201 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -1 50 201 0 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 0 49 201 1 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 1 48 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 2 47 201 2 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 3 46 201 3 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 4 44 201 4 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 5 41 201 5 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 9 50 201 9 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 10 46 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 10 51 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 11 45 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 11 52 201 11 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 12 44 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 52 201 12 52 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 15 45 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 15 51 201 16 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 16 46 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 16 50 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 17 49 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -31 58 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 58 202 -31 58 202 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 56 201 -30 57 201 -26 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 56 202 -30 57 202 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -28 49 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 49 202 -28 49 202 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -6 42 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 -6 42 202 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 41 201 -5 41 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 41 202 -5 41 202 3 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -5 45 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 202 -5 45 202 -5 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -4 49 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 -4 49 202 -4 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -3 49 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 49 202 -3 49 202 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -1 42 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 202 -1 42 202 3 minecraft:tuff
execute if score #zs room matches 5 run fill 48 201 -1 48 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 48 202 -1 48 202 0 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 0 43 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 202 0 43 202 2 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 0 47 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 47 202 0 47 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 1 46 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 44 202 1 46 202 1 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 10 49 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 47 202 10 49 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 11 46 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 202 11 46 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 11 50 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 50 202 11 50 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 12 45 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 45 202 12 45 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 12 51 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 51 202 12 51 202 14 minecraft:tuff
execute if score #zs room matches 5 run fill 49 201 -26 49 201 -26 minecraft:stone
execute if score #zs room matches 5 run fill 49 202 -26 49 202 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 42 201 -4 45 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 42 203 -4 45 203 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -3 48 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 46 203 -3 48 203 -2 minecraft:tuff
execute if score #zs room matches 5 run fill 43 201 -1 47 202 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 43 203 -1 47 203 -1 minecraft:tuff
execute if score #zs room matches 5 run fill 44 201 0 46 202 0 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 44 203 0 46 203 0 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -28 55 202 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 51 203 -28 55 203 -27 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -29 55 202 -29 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 -29 55 203 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 50 201 -28 50 202 -26 minecraft:stone
execute if score #zs room matches 5 run fill 50 203 -28 50 203 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 51 201 -26 55 202 -26 minecraft:stone
execute if score #zs room matches 5 run fill 51 203 -26 55 203 -26 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -19 58 206 -19 minecraft:deepslate
execute if score #zs room matches 5 run fill 58 207 -19 58 207 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -16 58 206 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill 58 207 -16 58 207 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 1 58 206 1 minecraft:deepslate
execute if score #zs room matches 5 run fill 58 207 1 58 207 1 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 -18 58 206 -17 minecraft:stone
execute if score #zs room matches 5 run fill 58 207 -18 58 207 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 58 201 2 58 206 6 minecraft:stone
execute if score #zs room matches 5 run fill 58 207 2 58 207 6 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -16 46 207 -16 minecraft:deepslate
execute if score #zs room matches 5 run fill 46 208 -16 46 208 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 46 201 -18 46 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill 46 208 -18 46 208 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 45 201 -17 45 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill 45 208 -17 45 208 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 47 201 -17 47 207 -17 minecraft:stone
execute if score #zs room matches 5 run fill 47 208 -17 47 208 -17 minecraft:tuff
execute if score #zs room matches 5 positioned 50 201 1 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned 52 201 4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 5 positioned 41 201 -25 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 5 positioned 51 201 -19 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 5 positioned 51 201 0 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 41 202 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 46 202 -34 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 43 203 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 46 201 6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 51 201 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned 52 202 11 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned 51 202 10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 42 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock 55 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 51 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 41 203 -11 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 58 203 -37 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 53 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 5 run setblock 58 203 -15 minecraft:wall_torch[facing=west]
return 6
