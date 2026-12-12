# 구역 건설 (normal21_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -13 -7 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 207 -16 -20 209 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -19 -20 208 -16 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 203 -9 -20 204 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 208 -16 -1 210 -12 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 201 -20 -1 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -1 210 -12 -1 210 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 -16 -1 210 -13 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 206 -17 -1 208 -16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -14 209 -20 -14 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -8 204 -20 -4 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -11 201 -20 -6 202 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -11 203 -1 -8 203 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 203 -1 -14 203 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -6 210 -1 -2 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 207 -1 -4 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -4 201 -7 -2 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -6 -5 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -5 -6 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -4 -7 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -6 -2 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 202 -6 -2 202 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -5 -5 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -5 -5 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -4 -6 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -4 -6 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -5 -2 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 203 -5 -2 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -4 -5 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 203 -4 -5 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -17 -9 205 -16 minecraft:stone
execute if score #zs room matches 2 run fill -10 206 -17 -9 206 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -19 -8 206 -19 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 207 -19 -8 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -19 -10 206 -18 minecraft:stone
execute if score #zs room matches 2 run fill -11 207 -19 -10 207 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -18 -8 206 -18 minecraft:stone
execute if score #zs room matches 2 run fill -9 207 -18 -8 207 -18 minecraft:tuff
execute if score #zs room matches 2 positioned -15 201 -15 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 2 positioned -2 201 -15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -14 201 -12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -12 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -19 205 -13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -4 203 -19 minecraft:wall_torch[facing=south]
return 3
