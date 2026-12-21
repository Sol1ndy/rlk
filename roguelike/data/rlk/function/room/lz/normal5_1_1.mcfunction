# 구역 건설 (normal5_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -12 -14 200 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -15 200 -12 -14 200 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -17 -20 205 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -16 -20 203 -13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 201 -13 -20 204 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 -5 -1 204 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -1 205 -15 -1 208 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 -8 -1 206 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -8 -1 209 -4 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 205 -13 -1 205 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 -16 -1 207 -13 minecraft:copper_ore
execute if score #zs room matches 2 run fill -4 210 -20 -1 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -10 205 -20 -5 207 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -8 203 -20 -7 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -3 208 -20 -2 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -19 209 -20 -17 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -5 206 -1 -3 206 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -10 201 -1 -6 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -9 209 -1 -6 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 202 -1 -13 203 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -19 -4 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -17 -2 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -7 -17 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -6 -17 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -19 -2 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 -19 -2 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -6 -18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -6 -18 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -5 -19 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -5 -19 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -8 -19 207 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 208 -8 -19 208 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -9 -19 207 -9 minecraft:stone
execute if score #zs room matches 2 run fill -19 208 -9 -19 208 -9 minecraft:tuff
execute if score #zs room matches 2 positioned -2 201 -2 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -19 201 -16 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -5 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -16 201 -16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -2 203 -8 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -2 203 -14 minecraft:wall_torch[facing=west]
return 3
