# 구역 건설 (normal8_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -12 -8 200 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -16 -20 205 -14 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 209 -9 -20 209 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 204 -8 -20 204 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -6 -1 209 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -18 -1 209 -18 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -14 -1 209 -13 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 -19 -1 209 -14 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 208 -18 -1 210 -17 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 -10 -1 205 -10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -8 204 -20 -8 207 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 203 -20 -15 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -18 204 -20 -15 204 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 206 -20 -11 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -6 205 -20 -2 207 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -15 203 -1 -11 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -16 209 -1 -11 210 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -16 209 -1 -12 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -19 -18 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -18 -17 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -17 -16 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -12 -18 201 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -17 -18 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -17 -18 202 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -16 -17 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 -16 -17 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -7 -16 207 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 208 -7 -16 208 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -3 -13 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill -15 208 -3 -13 208 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -19 203 -15 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -15 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -3 201 -18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -16 202 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -9 201 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -2 205 -8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 204 -6 minecraft:wall_torch[facing=west]
return 3
