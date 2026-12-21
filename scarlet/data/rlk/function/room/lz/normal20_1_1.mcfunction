# 구역 건설 (normal20_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 202 -8 -20 202 -4 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -5 -20 202 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 -8 -20 207 -7 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 -5 -20 206 -2 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 207 -11 -20 207 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -20 204 -18 -20 205 -17 minecraft:andesite
execute if score #zs room matches 2 run fill -1 206 -10 -1 208 -10 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -18 -1 210 -17 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 209 -6 -1 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 207 -15 -1 207 -13 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 204 -18 -1 205 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -2 202 -20 -2 203 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill -18 204 -20 -18 207 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -19 208 -20 -19 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -7 204 -20 -4 206 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 208 -20 -16 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -10 210 -20 -7 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -5 208 -1 -5 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -8 201 -1 -3 201 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 207 -1 -13 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -4 210 -1 -4 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -10 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -19 -4 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -18 -11 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -18 -3 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -17 -3 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -15 -6 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -14 -5 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -13 -4 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 -19 -7 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 -19 -7 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -18 -10 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -10 202 -18 -10 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -18 -6 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 202 -18 -6 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -11 201 -17 -11 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -11 202 -17 -11 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -17 -5 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -17 -5 202 -15 minecraft:tuff
execute if score #zs room matches 2 positioned -5 201 -9 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned -2 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -2 201 -13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -11 201 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -12 201 -3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -16 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -19 204 -5 minecraft:wall_torch[facing=east]
return 3
