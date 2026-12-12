# 구역 건설 (normal6_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -17 200 -4 -13 200 -3 minecraft:gravel
execute if score #zs room matches 2 run fill -11 200 -13 -10 200 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -5 200 -19 -4 200 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -19 -20 210 -14 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 202 -10 -20 205 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 204 -19 -20 206 -14 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 204 -10 -20 204 -5 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 201 -18 -20 201 -15 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 201 -20 -20 203 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 210 -11 -1 210 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -1 205 -18 -1 206 -18 minecraft:andesite
execute if score #zs room matches 2 run fill -1 206 -6 -1 206 -3 minecraft:andesite
execute if score #zs room matches 2 run fill -6 203 -20 -3 205 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -7 202 -20 -4 202 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 202 -20 -8 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -18 202 -20 -16 204 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -9 206 -20 -8 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -20 203 -20 -20 206 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -7 210 -1 -2 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -18 205 -1 -16 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -6 206 -1 -2 206 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -12 204 -1 -8 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 208 -1 -4 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -19 -10 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -15 -11 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -14 -15 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -19 -17 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 -19 -17 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -19 -11 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -11 202 -19 -11 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -16 -16 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 -16 -16 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -16 -12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 202 -16 -12 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -19 -12 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 203 -19 -12 203 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -17 -15 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 203 -17 -15 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -17 -12 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 203 -17 -12 203 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -16 -15 202 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -15 203 -16 -15 203 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -14 -18 206 -13 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 207 -14 -18 207 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -12 -18 206 -12 minecraft:stone
execute if score #zs room matches 2 run fill -19 207 -12 -18 207 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -16 -13 207 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 208 -16 -13 208 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -17 -13 207 -17 minecraft:stone
execute if score #zs room matches 2 run fill -14 208 -17 -13 208 -17 minecraft:tuff
execute if score #zs room matches 2 positioned -11 202 -15 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -5 201 -8 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -16 201 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -10 201 -13 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -2 203 -6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -16 206 -19 minecraft:wall_torch[facing=south]
return 3
