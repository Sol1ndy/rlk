# 구역 건설 (root0_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 3 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -13 200 -11 -12 200 -10 minecraft:cobblestone
execute if score #zs room matches 3 run fill 7 200 -4 9 200 -2 minecraft:cobblestone
execute if score #zs room matches 3 run fill 6 200 -6 8 200 -5 minecraft:gravel
execute if score #zs room matches 3 run fill -1 200 -10 3 200 -7 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 200 -11 3 200 -9 minecraft:gravel
execute if score #zs room matches 3 run fill -20 203 -5 -20 203 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 204 -3 -20 205 -2 minecraft:andesite
execute if score #zs room matches 3 run fill -20 201 -17 -20 203 -17 minecraft:copper_ore
execute if score #zs room matches 3 run fill -20 203 -13 -20 203 -11 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -20 209 -17 -20 210 -14 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 209 -9 -20 210 -5 minecraft:iron_ore
execute if score #zs room matches 4 run fill -18 203 -20 -18 206 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -6 202 -20 -5 204 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -19 203 -20 -15 206 -20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -5 205 -20 -1 205 -20 minecraft:iron_ore
execute if score #zs room matches 4 run fill -5 208 -20 -4 210 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -6 204 -1 -3 205 -1 minecraft:andesite
execute if score #zs room matches 4 run fill -7 204 -1 -3 205 -1 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 210 -1 -16 210 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 206 -1 -6 207 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill -10 210 -1 -5 210 -1 minecraft:tuff
execute if score #zs room matches 4 run fill -6 202 -1 -3 203 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 204 -9 19 204 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 19 202 -15 19 202 -13 minecraft:andesite
execute if score #zs room matches 4 run fill 19 207 -19 19 207 -17 minecraft:tuff
execute if score #zs room matches 4 run fill 19 204 -19 19 205 -18 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 208 -13 19 208 -11 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 -8 19 203 -7 minecraft:andesite
execute if score #zs room matches 4 run fill 12 201 -20 13 204 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 9 209 -20 13 210 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 6 207 -20 10 210 -20 minecraft:copper_ore
execute if score #zs room matches 4 run fill 14 209 -1 19 210 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 12 210 -1 16 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 13 207 -1 15 208 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 12 208 -1 15 210 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 5 210 -1 10 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 4 201 -19 6 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -19 16 201 -17 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -17 6 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -16 15 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -15 13 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -14 14 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -13 18 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -12 15 201 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 -10 -5 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -6 -7 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -6 -5 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -6 13 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -5 -12 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -5 4 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 -4 -13 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -4 4 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 -3 -6 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -3 2 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -2 -12 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 -2 -8 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -19 13 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 7 202 -19 13 202 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 -6 -6 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 -6 -6 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -5 -7 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -5 -7 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 -5 -5 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 -5 -5 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 -4 -12 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 -4 -12 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -4 2 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 -4 2 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -3 -8 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -3 -8 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -3 1 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 -3 1 202 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 -2 -9 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 -2 -9 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 -2 -2 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 -2 -2 202 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -2 4 207 -2 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 208 -2 4 208 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -17 4 207 -16 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 -17 4 208 -16 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 -2 2 207 -2 minecraft:stone
execute if score #zs room matches 4 run fill -1 208 -2 2 208 -2 minecraft:tuff
execute if score #zs room matches 4 positioned -12 201 -15 run function rlk:room/prop/m_work
execute if score #zs room matches 4 positioned 6 202 -15 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 4 positioned -6 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -8 201 -10 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 16 202 -6 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned -9 201 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -19 201 -9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 run setblock 18 203 -18 minecraft:wall_torch[facing=west]
execute if score #zs room matches 4 run setblock -19 205 -6 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -3 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 4 run setblock -18 203 -19 minecraft:wall_torch[facing=south]
return 5
