# 구역 건설 (first4_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 208 1 -20 210 2 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 205 10 -20 208 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 11 -20 209 13 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 1 -1 204 6 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 201 5 -1 203 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 202 6 -1 202 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 208 5 -1 209 8 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 201 0 -3 204 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -9 209 0 -6 209 0 minecraft:andesite
execute if score #zs room matches 2 run fill -5 203 0 -5 205 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -9 208 0 -7 208 0 minecraft:tuff
execute if score #zs room matches 2 run fill -9 203 0 -4 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 0 -17 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 201 19 -9 201 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 201 19 -7 202 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -11 205 19 -6 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill -9 203 19 -6 205 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -12 208 19 -9 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 205 19 -5 207 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -12 201 1 -8 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 2 -7 201 2 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 3 -15 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 3 -7 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 4 -14 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 5 -9 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 1 -13 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 1 -13 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 2 -10 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 202 2 -10 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 3 -13 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -14 202 3 -13 202 3 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 3 -9 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -9 202 3 -9 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 4 -13 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 202 4 -13 202 4 minecraft:tuff
execute if score #zs room matches 2 positioned -6 201 16 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -18 201 8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -6 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -15 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -19 203 18 minecraft:wall_torch[facing=east]
return 3
