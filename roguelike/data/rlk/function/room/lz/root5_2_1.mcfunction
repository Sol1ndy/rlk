# 구역 건설 (root5_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 20 -2 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 21 -2 208 38 minecraft:air
execute if score #zs room matches 2 run fill -19 209 21 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 23 -16 200 25 minecraft:gravel
execute if score #zs room matches 2 run fill -11 200 35 -8 200 38 minecraft:gravel
execute if score #zs room matches 2 run fill -20 205 26 -20 208 28 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 202 36 -20 204 37 minecraft:tuff
execute if score #zs room matches 2 run fill -20 208 36 -20 209 37 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 204 29 -20 205 30 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 204 24 -20 207 25 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 208 21 -20 210 21 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 209 28 -1 210 32 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 203 21 -1 206 26 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 205 21 -1 206 25 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 203 24 -1 206 29 minecraft:tuff
execute if score #zs room matches 2 run fill -1 202 36 -1 204 38 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 203 20 -9 204 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill -5 207 20 -1 209 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -18 205 20 -17 205 20 minecraft:deepslate
execute if score #zs room matches 2 run fill -17 205 39 -17 207 39 minecraft:andesite
execute if score #zs room matches 2 run fill -20 204 39 -17 207 39 minecraft:tuff
execute if score #zs room matches 2 run fill -19 205 39 -16 208 39 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 20 -2 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 21 -2 210 38 minecraft:air
execute if score #zs room matches 2 run fill -4 201 21 -3 201 22 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 22 -2 201 22 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 23 -4 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 26 -5 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 26 -3 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 27 -2 201 30 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 23 -2 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 23 -2 202 25 minecraft:tuff
execute if score #zs room matches 2 run fill -2 201 26 -2 201 26 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -2 202 26 -2 202 26 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 38 -12 206 38 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 207 38 -12 207 38 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 37 -12 206 37 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 37 -12 207 37 minecraft:tuff
execute if score #zs room matches 2 run fill -15 201 38 -13 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -15 207 38 -13 207 38 minecraft:tuff
execute if score #zs room matches 2 positioned -19 201 32 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -6 201 36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -2 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock -10 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -19 203 24 minecraft:wall_torch[facing=east]
return 3
