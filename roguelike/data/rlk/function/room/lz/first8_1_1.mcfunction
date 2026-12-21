# 구역 건설 (first8_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 -7 -10 200 -6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -12 -20 207 -10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 206 -16 -20 209 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -6 -20 206 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -11 -20 210 -6 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 204 -5 -20 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 204 -14 -20 207 -9 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 205 -8 -1 205 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -1 204 -7 -1 205 -4 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 208 -11 -1 210 -8 minecraft:copper_ore
execute if score #zs room matches 2 run fill -17 206 -20 -15 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 207 -20 -3 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -9 209 -20 -6 209 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -3 208 -1 -1 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -6 207 -1 -5 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 210 -1 -11 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -1 -7 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -13 208 -1 -8 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -18 201 -19 -18 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -15 -17 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -13 -15 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 -12 -15 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -10 -16 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -9 -17 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -15 -18 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 202 -15 -18 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -13 -17 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 202 -13 -17 202 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 -12 -16 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -16 202 -12 -16 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -11 -17 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -11 -17 202 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -15 -19 202 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 203 -15 -19 203 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -13 -18 202 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -18 203 -13 -18 203 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -12 -17 202 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -17 203 -12 -17 203 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -7 -16 206 -6 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 207 -7 -16 207 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -3 -5 206 -2 minecraft:stone
execute if score #zs room matches 2 run fill -8 207 -3 -5 207 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -19 201 -5 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned -4 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -11 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -19 205 -11 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 203 -7 minecraft:wall_torch[facing=east]
return 3
