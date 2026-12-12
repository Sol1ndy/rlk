# 구역 건설 (normal4_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 -19 12 200 -18 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 201 -17 0 201 -15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 208 -7 0 210 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 209 -3 0 210 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -14 0 201 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -18 19 210 -14 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 205 -17 19 206 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 -3 19 204 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 8 201 -20 10 202 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 -20 19 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 3 210 -20 7 210 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 207 -20 4 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 4 205 -20 5 208 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 13 208 -1 15 208 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 207 -1 11 209 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -1 18 202 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 15 201 -6 16 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -4 5 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -4 17 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -2 4 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 -2 14 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -4 14 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 -4 14 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -3 5 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 -3 5 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -3 14 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 13 202 -3 14 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -2 5 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -2 5 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -2 13 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 12 202 -2 13 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -3 12 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 203 -3 12 203 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -17 14 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 13 208 -17 14 208 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -2 11 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -2 11 208 -2 minecraft:tuff
execute if score #zs room matches 2 positioned 15 202 -5 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 8 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 3 201 -7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 7 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 9 201 -15 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 18 203 -3 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 1 203 -7 minecraft:wall_torch[facing=east]
return 3
