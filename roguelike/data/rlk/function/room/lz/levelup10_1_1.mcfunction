# 구역 건설 (levelup10_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 3 run fill 3 200 -5 6 200 -4 minecraft:deepslate
execute if score #zs room matches 3 run fill 3 200 15 4 200 16 minecraft:gravel
execute if score #zs room matches 3 run fill 9 200 -10 11 200 -8 minecraft:gravel
execute if score #zs room matches 3 run fill 6 200 -12 10 200 -10 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 202 -11 0 203 -8 minecraft:andesite
execute if score #zs room matches 3 run fill 0 206 -14 0 209 -12 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 204 -5 0 204 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 204 -19 0 205 -14 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 202 -8 0 202 -7 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 0 209 -17 0 210 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 207 -19 19 207 -14 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 205 -11 19 208 -9 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 -19 19 210 -19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 11 203 -20 15 203 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 11 203 -20 13 206 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 17 205 -20 19 208 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 0 204 7 0 207 8 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 206 6 0 208 7 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 208 10 0 210 13 minecraft:coal_ore
execute if score #zs room matches 3 run fill 0 209 5 0 210 9 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 201 6 0 202 8 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 210 8 19 210 13 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 204 5 19 205 5 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 204 5 19 204 7 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 208 12 19 209 15 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 210 14 19 210 15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 206 1 19 209 5 minecraft:tuff
execute if score #zs room matches 3 run fill 13 208 19 16 210 19 minecraft:andesite
execute if score #zs room matches 3 run fill 7 205 19 10 206 19 minecraft:copper_ore
execute if score #zs room matches 3 run fill 3 207 19 8 209 19 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 3 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill 14 201 -8 18 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 -6 13 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 -6 18 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -5 9 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -4 15 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 2 18 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 3 17 201 4 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 10 16 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 11 15 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 11 17 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 12 18 201 12 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 13 14 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 14 13 201 14 minecraft:tuff
execute if score #zs room matches 3 run fill 11 201 15 12 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill 10 201 16 10 201 16 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 -6 17 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 14 202 -6 17 202 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 -5 18 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 15 202 -5 18 202 -5 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 -4 16 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 16 202 -4 16 202 2 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -1 18 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 17 202 -1 18 202 1 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 2 17 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 17 202 2 17 202 2 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 13 18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 15 202 13 18 202 18 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 14 14 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 14 202 14 14 202 18 minecraft:tuff
execute if score #zs room matches 3 run fill 13 201 15 13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 13 202 15 13 202 18 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 6 4 206 7 minecraft:stone
execute if score #zs room matches 3 run fill 3 207 6 4 207 7 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -4 18 207 -2 minecraft:deepslate
execute if score #zs room matches 3 run fill 17 208 -4 18 208 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 10 18 207 11 minecraft:deepslate
execute if score #zs room matches 3 run fill 18 208 10 18 208 11 minecraft:tuff
execute if score #zs room matches 3 run fill 18 201 9 18 207 9 minecraft:stone
execute if score #zs room matches 3 run fill 18 208 9 18 208 9 minecraft:tuff
execute if score #zs room matches 3 positioned 1 201 -9 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 3 positioned 3 201 -2 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 3 positioned 1 201 12 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned 8 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 17 201 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 4 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 15 202 1 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 16 201 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 15 203 14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 5 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock 1 203 -3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 1 203 8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 18 203 5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 1 203 0 minecraft:wall_torch[facing=east]
return 4
