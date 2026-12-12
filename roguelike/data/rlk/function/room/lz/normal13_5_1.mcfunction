# 구역 건설 (normal13_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -19 200 -16 -15 200 -15 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -11 -20 203 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -11 -20 209 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 -15 -20 208 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -13 -1 210 -8 minecraft:andesite
execute if score #zs room matches 2 run fill -1 204 -8 -1 206 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 -7 -1 210 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -1 202 -16 -1 203 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -6 206 -20 -4 206 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -18 203 -20 -18 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -16 203 -20 -12 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -6 202 -1 -3 203 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -10 204 -1 -5 207 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -16 201 -1 -13 203 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 202 -1 -15 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 208 -1 -16 209 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 207 -1 -6 209 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -10 -16 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -9 -18 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -9 -15 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -8 -19 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -5 -13 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -4 -19 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -4 -14 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -2 -16 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -8 -18 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -8 -18 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -7 -19 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -7 -19 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -7 -16 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 -7 -16 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -5 -15 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -5 -15 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -2 -8 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -11 207 -2 -8 207 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -8 -16 207 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 208 -8 -16 208 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -9 -16 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -17 208 -9 -16 208 -9 minecraft:tuff
execute if score #zs room matches 2 positioned -4 201 -10 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -4 201 -6 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -17 203 -4 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned -14 201 -16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -17 203 -4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -2 203 -19 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 203 -12 minecraft:wall_torch[facing=west]
return 3
