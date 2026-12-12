# 구역 건설 (normal25_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 1 -8 200 2 minecraft:deepslate
execute if score #zs room matches 2 run fill -10 200 8 -7 200 9 minecraft:gravel
execute if score #zs room matches 2 run fill -20 210 14 -20 210 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 3 -20 203 8 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 204 4 -20 206 7 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 207 10 -1 209 11 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 210 12 -1 210 16 minecraft:deepslate
execute if score #zs room matches 2 run fill -1 202 14 -1 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill -1 207 9 -1 209 13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 202 10 -1 202 11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 203 0 -17 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 201 0 -11 201 0 minecraft:deepslate
execute if score #zs room matches 2 run fill -9 210 0 -9 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill -9 203 0 -8 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -4 207 0 -3 210 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill -2 205 19 -1 205 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -9 210 19 -6 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -12 206 19 -10 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 202 19 -3 205 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -13 201 19 -9 202 19 minecraft:tuff
execute if score #zs room matches 2 run fill -4 205 19 -3 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned -17 201 1 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned -11 201 11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -12 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -2 201 2 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -7 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock -19 203 3 minecraft:wall_torch[facing=east]
return 3
