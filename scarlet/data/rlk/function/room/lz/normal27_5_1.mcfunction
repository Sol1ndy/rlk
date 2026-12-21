# 구역 건설 (normal27_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 41 201 -1 58 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 41 201 -20 58 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -20 58 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 46 200 -22 50 200 -21 minecraft:deepslate
execute if score #zs room matches 3 run fill 50 200 -18 52 200 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill 52 200 -8 53 200 -6 minecraft:deepslate
execute if score #zs room matches 3 run fill 52 200 -8 53 200 -5 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 51 200 -17 54 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 40 203 -34 40 205 -34 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 206 -29 40 208 -24 minecraft:tuff
execute if score #zs room matches 3 run fill 40 204 -23 40 204 -22 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 210 -30 40 210 -30 minecraft:cobblestone
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -40 minecraft:iron_ore
execute if score #zs room matches 3 run fill 59 204 -40 59 206 -39 minecraft:coal_ore
execute if score #zs room matches 3 run fill 59 203 -23 59 203 -22 minecraft:copper_ore
execute if score #zs room matches 3 run fill 59 201 -36 59 201 -32 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 207 -28 59 207 -27 minecraft:deepslate
execute if score #zs room matches 3 run fill 53 201 -40 56 201 -40 minecraft:cobblestone
execute if score #zs room matches 3 run fill 56 210 -40 58 210 -40 minecraft:deepslate
execute if score #zs room matches 3 run fill 45 206 -40 45 208 -40 minecraft:deepslate
execute if score #zs room matches 3 run fill 55 205 -40 56 208 -40 minecraft:tuff
execute if score #zs room matches 3 run fill 40 210 -5 40 210 -2 minecraft:coal_ore
execute if score #zs room matches 3 run fill 40 201 -6 40 203 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 40 201 -19 40 201 -15 minecraft:coal_ore
execute if score #zs room matches 3 run fill 40 209 -8 40 210 -5 minecraft:deepslate
execute if score #zs room matches 3 run fill 59 208 -8 59 209 -7 minecraft:andesite
execute if score #zs room matches 3 run fill 59 206 -17 59 207 -14 minecraft:tuff
execute if score #zs room matches 3 run fill 59 201 -6 59 201 -5 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 53 201 -1 57 201 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill 51 201 -1 53 201 -1 minecraft:copper_ore
execute if score #zs room matches 3 run fill 50 201 -1 50 201 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 46 208 -1 46 210 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -39 58 210 -21 minecraft:air
execute if score #zs room matches 3 run fill 40 210 -20 40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 59 210 -20 59 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -1 58 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 41 210 -20 58 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 45 201 -39 46 201 -37 minecraft:tuff
execute if score #zs room matches 3 run fill 41 201 -37 44 201 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -36 46 201 -35 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -31 49 201 -31 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -30 46 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 49 201 -30 50 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -28 48 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 -24 45 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 -23 41 201 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 -21 45 201 -16 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -15 47 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -14 47 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 -13 41 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 -13 46 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 -12 44 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 -11 45 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 -39 44 201 -38 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 202 -39 44 202 -38 minecraft:tuff
execute if score #zs room matches 4 run fill 44 201 -21 44 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 44 202 -21 44 202 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 -18 43 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 41 202 -18 43 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 45 201 -15 45 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 45 202 -15 45 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 46 201 -14 46 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 46 202 -14 46 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 -13 43 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 42 202 -13 43 202 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 47 201 -30 47 206 -29 minecraft:deepslate
execute if score #zs room matches 4 run fill 47 207 -30 47 207 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 48 201 -30 48 206 -29 minecraft:stone
execute if score #zs room matches 4 run fill 48 207 -30 48 207 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 41 201 -21 41 207 -19 minecraft:deepslate
execute if score #zs room matches 4 run fill 41 208 -21 41 208 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 42 201 -21 43 207 -19 minecraft:stone
execute if score #zs room matches 4 run fill 42 208 -21 43 208 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 52 186 -31 57 199 -26 minecraft:deepslate
execute if score #zs room matches 4 run fill 49 186 -15 54 199 -9 minecraft:deepslate
execute if score #zs room matches 5 run fill 53 186 -30 56 186 -27 minecraft:deepslate
execute if score #zs room matches 5 run fill 53 187 -30 56 188 -27 minecraft:lava
execute if score #zs room matches 5 run fill 53 189 -30 56 201 -27 minecraft:air
execute if score #zs room matches 5 run fill 50 186 -14 53 186 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 50 187 -14 53 188 -10 minecraft:lava
execute if score #zs room matches 5 run fill 50 189 -14 53 201 -10 minecraft:air
execute if score #zs room matches 5 positioned 55 201 -21 run function rlk:room/prop/m_post
execute if score #zs room matches 5 positioned 57 201 -28 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 54 201 -37 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 5 positioned 43 201 -8 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned 53 201 -25 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 41 202 -37 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 52 201 -6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned 51 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned 45 202 -24 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 run setblock 58 203 -6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 41 203 -4 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock 58 203 -9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock 58 203 -31 minecraft:wall_torch[facing=west]
return 6
