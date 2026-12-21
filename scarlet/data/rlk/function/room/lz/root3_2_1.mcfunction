# 구역 건설 (root3_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 -5 27 200 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 203 -4 20 205 -3 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 20 205 -13 20 206 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 209 -3 20 209 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 203 -19 20 203 -15 minecraft:iron_ore
execute if score #zs room matches 2 run fill 39 202 -10 39 202 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 39 206 -20 39 207 -17 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 208 -18 39 210 -13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 210 -5 39 210 -3 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 202 -13 39 204 -10 minecraft:andesite
execute if score #zs room matches 2 run fill 26 206 -20 29 209 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 207 -20 29 209 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 30 202 -20 35 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 34 210 -1 37 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 208 -1 31 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 25 203 -1 26 204 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 206 -1 22 209 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 29 201 -1 34 203 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 -5 37 201 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -4 31 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 -3 31 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 -2 32 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -5 36 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 -5 36 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 -4 34 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 32 202 -4 34 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 -2 35 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 33 202 -2 35 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 -2 38 206 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 36 207 -2 38 207 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -17 29 207 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill 28 208 -17 29 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 36 201 -14 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 37 201 -13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 32 201 -8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 33 201 -7 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned 30 201 -3 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 21 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 24 203 -19 minecraft:wall_torch[facing=south]
return 3
