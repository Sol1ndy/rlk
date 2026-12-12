# 구역 건설 (root7_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -18 200 -17 -16 200 -14 minecraft:deepslate
execute if score #zs room matches 3 run fill 7 200 -12 9 200 -10 minecraft:deepslate
execute if score #zs room matches 3 run fill 2 200 -7 6 200 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 204 -11 -20 207 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -20 202 -17 -20 205 -13 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 -3 -20 206 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 204 -20 -20 207 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill -10 208 -20 -7 208 -20 minecraft:copper_ore
execute if score #zs room matches 3 run fill -12 207 -20 -10 209 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill -5 201 -1 -4 204 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -7 201 -1 -4 203 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -7 201 -1 -5 202 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -17 210 -1 -16 210 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -20 206 -1 -16 207 -1 minecraft:copper_ore
execute if score #zs room matches 3 run fill -13 205 -1 -11 207 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 19 201 -19 19 201 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 19 208 -13 19 210 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 19 203 -14 19 206 -10 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 206 -12 19 208 -10 minecraft:andesite
execute if score #zs room matches 3 run fill 19 204 -7 19 207 -3 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 206 -9 19 209 -5 minecraft:deepslate
execute if score #zs room matches 3 run fill 3 209 -20 4 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill 9 205 -20 11 208 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 7 204 -20 9 204 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 2 202 -20 6 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 208 -20 3 210 -20 minecraft:iron_ore
execute if score #zs room matches 3 run fill 10 210 -1 14 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 4 201 -1 9 203 -1 minecraft:copper_ore
execute if score #zs room matches 3 run fill 11 205 -1 12 208 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 14 208 -1 17 209 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 206 -1 16 207 -1 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 9 201 -19 15 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 8 201 -18 8 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 -18 16 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 7 201 -17 7 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 17 201 -17 17 201 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -16 13 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -8 -15 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -7 -19 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -6 -18 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -14 201 -6 -10 201 -6 minecraft:tuff
execute if score #zs room matches 3 run fill -11 201 -5 -10 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 -6 -15 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -17 202 -6 -15 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -5 -18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -18 202 -5 -18 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -14 201 -5 -12 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -14 202 -5 -12 202 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 -19 5 205 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill 3 206 -19 5 206 -19 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 -19 2 205 -18 minecraft:stone
execute if score #zs room matches 3 run fill 2 206 -19 2 206 -18 minecraft:tuff
execute if score #zs room matches 3 run fill 3 201 -18 5 205 -18 minecraft:stone
execute if score #zs room matches 3 run fill 3 206 -18 5 206 -18 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 -19 -7 206 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill -9 207 -19 -7 207 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -11 201 -19 -10 206 -18 minecraft:stone
execute if score #zs room matches 3 run fill -11 207 -19 -10 207 -18 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 -18 -7 206 -18 minecraft:stone
execute if score #zs room matches 3 run fill -9 207 -18 -7 207 -18 minecraft:tuff
execute if score #zs room matches 3 positioned -5 201 -5 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 3 positioned -2 201 -19 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned 5 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -13 202 -6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 10 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 12 202 -19 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned 1 201 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock 18 203 -6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock -12 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock -19 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock -14 205 -2 minecraft:wall_torch[facing=north]
return 4
