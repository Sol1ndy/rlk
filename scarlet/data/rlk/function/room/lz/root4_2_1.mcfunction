# 구역 건설 (root4_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 30 200 -13 32 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 205 -14 20 208 -9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 206 -17 20 208 -12 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 201 -13 20 204 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 210 -8 39 210 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 210 -19 39 210 -14 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 201 -14 39 202 -13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 30 201 -20 35 201 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 26 202 -20 26 202 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 26 210 -1 31 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 31 208 -1 35 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 24 210 -1 28 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 31 201 -1 34 201 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -5 34 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 -4 26 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 -4 35 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 -4 33 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 27 202 -4 33 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -17 29 205 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill 29 206 -17 29 206 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -17 30 205 -16 minecraft:stone
execute if score #zs room matches 2 run fill 30 206 -17 30 206 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 37 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 36 201 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 34 202 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 38 203 -15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 21 203 -5 minecraft:wall_torch[facing=east]
return 3
