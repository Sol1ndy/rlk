# 구역 건설 (root7_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 35 200 -18 36 200 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 200 -6 23 200 -5 minecraft:gravel
execute if score #zs room matches 2 run fill 29 200 -10 33 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill 20 207 -7 20 210 -3 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 205 -13 20 206 -9 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 201 -9 20 202 -5 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 20 202 -12 20 205 -11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 20 204 -3 20 205 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 209 -5 39 210 -3 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 209 -9 39 209 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 39 207 -18 39 207 -15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 204 -2 39 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 39 206 -6 39 209 -3 minecraft:copper_ore
execute if score #zs room matches 2 run fill 39 201 -5 39 203 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 34 203 -20 34 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 23 206 -20 27 208 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 21 207 -20 24 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 21 208 -1 24 209 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 25 210 -1 27 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 34 209 -1 39 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 37 204 -1 37 207 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 26 210 -1 28 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 28 201 -19 28 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 -17 25 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 -16 27 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 -19 27 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 27 202 -19 27 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 -18 26 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 202 -18 26 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 -17 26 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 26 202 -17 26 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 -19 26 202 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 203 -19 26 203 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -3 32 205 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 206 -3 32 206 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -3 29 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 29 206 -3 29 206 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -17 31 206 -16 minecraft:stone
execute if score #zs room matches 2 run fill 30 207 -17 31 207 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 37 201 -5 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 27 201 -5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 32 201 -14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 24 201 -9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 30 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 36 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 24 206 -19 minecraft:wall_torch[facing=south]
return 3
