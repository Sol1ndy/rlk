# 구역 건설 (normal2_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -20 38 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -19 38 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -19 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 35 200 -13 37 200 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill 29 200 -11 33 200 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill 33 200 -11 37 200 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill 29 200 -13 33 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 205 -13 20 208 -8 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 204 -1 20 206 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 20 209 -17 20 210 -15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 201 -18 20 203 -14 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 209 -18 20 209 -14 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 207 -8 39 210 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 201 -8 39 201 -8 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 209 -20 39 210 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 39 201 -8 39 202 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 205 -17 39 207 -12 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 205 -13 39 205 -9 minecraft:copper_ore
execute if score #zs room matches 2 run fill 34 208 -20 36 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 28 206 -20 28 207 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 31 202 -20 35 202 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 37 203 -1 39 205 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 25 205 -1 28 205 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 29 205 -1 34 208 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -20 38 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -19 38 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 30 201 -19 32 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 -19 36 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -18 30 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 -18 37 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -16 29 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 -16 37 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -15 34 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 -15 36 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -14 35 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 -8 38 201 -7 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -6 37 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 -5 34 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 -4 32 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 -19 33 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 33 202 -19 33 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 -18 32 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 31 202 -18 32 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 -18 35 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 34 202 -18 35 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -16 30 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 30 202 -16 30 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 36 201 -16 36 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 36 202 -16 36 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -15 35 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 -15 35 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 -6 38 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 38 202 -6 38 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -5 37 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 -5 37 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 -4 34 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 33 202 -4 34 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -2 30 207 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 208 -2 30 208 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -2 29 207 -2 minecraft:stone
execute if score #zs room matches 2 run fill 28 208 -2 29 208 -2 minecraft:tuff
execute if score #zs room matches 2 positioned 31 202 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 32 203 -18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 32 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 21 203 -3 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 30 204 -19 minecraft:wall_torch[facing=south]
return 3
