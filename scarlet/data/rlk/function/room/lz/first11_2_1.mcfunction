# 구역 건설 (first11_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 201 23 0 204 25 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 204 34 0 204 39 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 205 23 0 208 26 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 204 33 0 205 35 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 23 0 208 24 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 205 32 19 206 36 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 32 19 207 36 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 34 19 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 25 19 203 27 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 29 19 209 33 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 32 19 210 37 minecraft:coal_ore
execute if score #zs room matches 2 run fill 7 203 20 8 203 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 9 209 20 14 210 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 18 202 20 19 203 20 minecraft:andesite
execute if score #zs room matches 2 run fill 6 209 20 6 210 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 11 201 20 14 202 20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 10 202 39 14 205 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 8 206 39 10 206 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 203 39 5 203 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 202 39 3 205 39 minecraft:coal_ore
execute if score #zs room matches 2 run fill 13 202 39 14 204 39 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 6 201 35 13 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 36 6 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 36 13 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 37 5 201 37 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 37 14 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 36 12 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 36 12 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 37 13 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 13 202 37 13 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 30 1 205 31 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 206 30 1 206 31 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 26 1 205 29 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 26 1 206 29 minecraft:tuff
execute if score #zs room matches 2 positioned 3 201 32 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 5 201 30 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 12 202 35 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 7 203 36 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned 1 201 32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 7 201 28 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 positioned 12 201 26 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 11 205 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 18 205 32 minecraft:wall_torch[facing=west]
return 3
