# 구역 건설 (normal15_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 208 -5 -20 209 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -20 201 -10 -20 201 -10 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 -14 -20 204 -10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 204 -17 -20 205 -13 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 202 -15 -20 203 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -13 -1 201 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -17 -1 210 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 -17 -1 202 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 -14 -1 210 -13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -19 207 -20 -18 207 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -11 203 -20 -10 203 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -8 204 -20 -3 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -15 208 -20 -14 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 209 -1 -8 209 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill -14 209 -1 -10 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -15 210 -1 -11 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -16 204 -1 -11 206 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 202 -1 -6 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -17 201 -1 -14 202 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -3 -18 201 -2 minecraft:tuff
execute if score #zs room matches 2 positioned -19 202 -2 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned -18 201 -17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -2 201 -6 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -9 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -18 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -19 203 -19 minecraft:wall_torch[facing=south]
return 3
