# 구역 건설 (normal29_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -10 -2 200 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 200 -11 -13 200 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -7 -20 206 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 -14 -20 205 -11 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -12 -20 205 -11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 205 -20 -20 208 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -17 -20 210 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 -4 -20 208 -3 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 204 -10 -1 207 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -10 -1 202 -9 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 203 -6 -1 204 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 204 -3 -1 207 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 206 -20 -3 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 207 -20 -4 207 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -6 210 -20 -2 210 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -14 201 -20 -10 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -10 206 -1 -10 208 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -18 203 -1 -18 204 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -18 208 -1 -14 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -5 -9 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -4 -15 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -4 -9 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -3 -19 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -3 -8 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -4 -10 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 -4 -10 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -3 -15 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -3 -15 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -3 -10 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -10 202 -3 -10 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -2 -18 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -2 -18 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -2 -9 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 -2 -9 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -3 -11 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 203 -3 -11 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -2 -15 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 203 -2 -15 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -4 -2 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -3 207 -4 -2 207 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -7 201 -15 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -5 201 -19 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -7 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -19 205 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -19 203 -5 minecraft:wall_torch[facing=east]
return 3
