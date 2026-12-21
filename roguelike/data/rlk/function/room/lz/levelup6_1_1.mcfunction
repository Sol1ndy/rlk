# 구역 건설 (levelup6_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 6 200 -2 7 200 1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 13 200 1 17 200 4 minecraft:gravel
execute if score #zs room matches 3 run fill 1 200 -7 3 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 208 -17 0 210 -12 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 203 -18 0 204 -15 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 209 -20 0 210 -19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 0 210 -17 0 210 -16 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 201 -9 19 204 -8 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 203 -6 19 203 -1 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 210 -9 19 210 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 0 204 -20 3 207 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 6 210 -20 10 210 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 2 203 -20 4 205 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 7 208 -20 9 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill 16 202 -20 17 205 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 12 203 -20 17 205 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 207 3 0 210 8 minecraft:andesite
execute if score #zs room matches 3 run fill 0 207 3 0 207 4 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 6 0 203 8 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 207 2 0 209 2 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 206 2 0 206 2 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 208 15 0 209 18 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 203 13 19 205 18 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 207 1 19 208 3 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 209 1 19 209 3 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 210 4 19 210 6 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 206 15 19 206 17 minecraft:tuff
execute if score #zs room matches 3 run fill 19 208 15 19 210 15 minecraft:copper_ore
execute if score #zs room matches 3 run fill 11 206 19 12 208 19 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 202 19 11 202 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 9 206 19 9 207 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 9 201 19 9 202 19 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 14 201 -10 18 201 -10 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -9 15 201 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -9 18 201 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -8 14 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 12 201 -6 13 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -4 15 201 0 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 -1 18 201 0 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 0 17 201 0 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 6 3 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 7 2 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 7 5 201 7 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 8 1 201 8 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 8 5 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 12 1 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 13 4 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 14 3 201 14 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 -9 16 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 16 202 -9 16 202 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -8 15 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 15 202 -8 15 202 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -8 18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 17 202 -8 18 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -6 14 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 14 202 -6 14 202 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -1 17 201 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 17 202 -1 17 202 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 8 4 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 2 202 8 4 202 8 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 9 2 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 1 202 9 2 202 11 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 11 4 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 3 202 11 4 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 12 2 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 2 202 12 2 202 12 minecraft:tuff
execute if score #zs room matches 3 run fill 1 201 -1 1 205 1 minecraft:stone
execute if score #zs room matches 3 run fill 1 206 -1 1 206 1 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 14 4 206 16 minecraft:stone
execute if score #zs room matches 3 run fill 4 207 14 4 207 16 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 15 3 206 15 minecraft:stone
execute if score #zs room matches 3 run fill 3 207 15 3 207 15 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 15 5 206 15 minecraft:stone
execute if score #zs room matches 3 run fill 5 207 15 5 207 15 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 9 4 207 10 minecraft:stone
execute if score #zs room matches 3 run fill 3 208 9 4 208 10 minecraft:tuff
execute if score #zs room matches 3 positioned 15 201 12 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 3 positioned 3 201 -4 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 3 positioned 14 202 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 7 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 12 201 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 16 201 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 7 201 7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 12 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 8 201 13 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 run setblock 1 203 -16 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 6 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 5 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 18 203 -13 minecraft:wall_torch[facing=west]
return 4
