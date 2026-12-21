# 구역 건설 (normal11_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -16 -8 200 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 200 -12 -10 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill -20 208 -4 -20 208 -4 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 203 -16 -20 204 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -12 -20 204 -11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 209 -13 -20 210 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -6 -1 207 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 -1 -1 204 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 208 -20 -1 209 -15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 203 -18 -1 203 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 206 -17 -1 209 -15 minecraft:iron_ore
execute if score #zs room matches 2 run fill -11 209 -20 -9 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 209 -20 -16 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -13 204 -20 -9 206 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -11 207 -1 -10 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -13 210 -1 -10 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -16 209 -1 -13 210 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -10 210 -1 -9 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -13 202 -1 -12 204 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -15 -17 201 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -10 -17 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -7 -15 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -6 -18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -6 -18 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -10 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -10 -19 208 -9 minecraft:tuff
execute if score #zs room matches 2 positioned -4 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -17 201 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -8 201 -13 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -9 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -2 203 -2 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 203 -2 minecraft:wall_torch[facing=north]
return 3
