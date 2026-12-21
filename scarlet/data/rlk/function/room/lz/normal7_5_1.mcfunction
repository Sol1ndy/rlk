# 구역 건설 (normal7_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 31 16 200 33 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 203 22 0 203 24 minecraft:tuff
execute if score #zs room matches 2 run fill 0 206 20 0 206 24 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 203 32 0 203 37 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 203 30 0 205 35 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 207 23 0 208 28 minecraft:tuff
execute if score #zs room matches 2 run fill 0 203 20 0 206 24 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 204 24 19 207 28 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 25 19 210 28 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 23 19 201 25 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 203 38 19 206 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill 6 206 20 11 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill 1 210 20 6 210 20 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 204 20 7 206 20 minecraft:andesite
execute if score #zs room matches 2 run fill 3 210 20 6 210 20 minecraft:tuff
execute if score #zs room matches 2 run fill 8 202 20 13 202 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 10 208 39 15 210 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 13 202 39 15 203 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 203 39 2 203 39 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 10 203 39 13 203 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 11 207 39 11 209 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill 2 205 39 3 205 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 27 5 201 28 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 28 2 201 29 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 29 5 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 30 1 201 30 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 35 8 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 36 7 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 36 18 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 37 5 201 37 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 37 14 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 30 2 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 30 2 202 32 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 31 1 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 31 1 202 32 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 31 4 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 31 4 202 32 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 33 4 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 33 4 202 35 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 35 5 201 35 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 35 5 202 35 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 37 18 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 15 202 37 18 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 29 4 207 29 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 208 29 4 208 29 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 33 2 207 33 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 208 33 2 208 33 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 34 3 207 37 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 208 34 3 208 37 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 38 2 207 38 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 208 38 2 208 38 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 30 4 207 30 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 30 4 208 30 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 33 3 207 33 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 33 3 208 33 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 34 2 207 37 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 34 2 208 37 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 38 3 207 38 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 38 3 208 38 minecraft:tuff
execute if score #zs room matches 2 positioned 8 201 36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 6 201 38 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 18 201 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 11 201 36 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 18 201 29 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 17 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 205 32 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 18 203 27 minecraft:wall_torch[facing=west]
return 3
