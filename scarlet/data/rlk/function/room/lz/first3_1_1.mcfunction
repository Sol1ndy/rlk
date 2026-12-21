# 구역 건설 (first3_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 8 -2 200 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 200 4 -16 200 5 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 6 -20 210 11 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 0 -20 201 4 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 206 10 -20 208 14 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 207 13 -20 209 17 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 203 9 -20 206 10 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 4 -20 204 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 16 -1 203 19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 207 11 -1 208 12 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 206 5 -1 209 6 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 210 9 -1 210 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 12 -1 205 17 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 205 0 -16 207 0 minecraft:tuff
execute if score #zs room matches 2 run fill -17 210 0 -16 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 0 -4 201 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill -4 208 0 -3 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -10 202 0 -8 204 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill -9 204 0 -5 206 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -12 209 19 -10 210 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -5 203 19 -1 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 207 19 -17 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill -15 208 19 -15 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -17 201 7 -15 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 8 -18 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 18 -2 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -5 207 18 -2 207 18 minecraft:tuff
execute if score #zs room matches 2 positioned -11 201 17 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned -5 201 1 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -14 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -19 203 14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 203 12 minecraft:wall_torch[facing=east]
return 3
