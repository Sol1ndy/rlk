# 구역 건설 (levelup0_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 32 200 10 33 200 11 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 206 11 20 209 13 minecraft:andesite
execute if score #zs room matches 2 run fill 20 207 13 20 209 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 210 11 20 210 16 minecraft:copper_ore
execute if score #zs room matches 2 run fill 20 202 3 20 203 5 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 205 1 39 207 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 206 13 39 207 15 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 203 14 39 203 15 minecraft:andesite
execute if score #zs room matches 2 run fill 34 210 0 38 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 25 206 0 28 209 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 33 206 0 36 206 0 minecraft:tuff
execute if score #zs room matches 2 run fill 27 210 19 28 210 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 30 205 19 32 206 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 31 202 19 35 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill 26 210 19 31 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 204 19 23 207 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 21 201 5 22 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 6 22 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 7 24 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 8 25 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 8 38 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 14 24 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 15 23 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 31 201 15 34 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 16 34 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 17 34 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 34 201 18 34 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 6 21 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 202 6 21 202 7 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 7 22 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 22 202 7 22 202 7 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 8 24 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 23 202 8 24 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 9 24 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 24 202 9 24 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 13 23 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 23 202 13 23 202 14 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 8 22 202 12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 203 8 22 203 12 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 9 23 202 12 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 23 203 9 23 203 12 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 13 22 207 16 minecraft:stone
execute if score #zs room matches 2 run fill 21 208 13 22 208 16 minecraft:tuff
execute if score #zs room matches 2 positioned 28 201 15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 2 positioned 36 202 12 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned 35 202 8 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 38 201 6 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 23 202 7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 37 201 5 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 35 206 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 23 203 1 minecraft:wall_torch[facing=south]
return 3
