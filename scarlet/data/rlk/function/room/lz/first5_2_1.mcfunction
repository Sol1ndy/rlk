# 구역 건설 (first5_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 7 24 200 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 21 200 9 24 200 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 34 200 8 37 200 11 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 201 8 20 203 8 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 202 13 20 204 16 minecraft:iron_ore
execute if score #zs room matches 2 run fill 20 202 5 20 204 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 202 7 20 202 10 minecraft:coal_ore
execute if score #zs room matches 2 run fill 20 209 7 20 210 9 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 208 2 39 210 2 minecraft:andesite
execute if score #zs room matches 2 run fill 39 210 6 39 210 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 201 5 39 202 5 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 201 12 39 202 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 205 0 27 208 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 23 201 0 24 201 0 minecraft:tuff
execute if score #zs room matches 2 run fill 23 202 0 24 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 27 206 0 28 207 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 22 205 0 26 206 0 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 19 28 203 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 30 201 19 32 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 19 24 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 37 208 19 39 209 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 31 203 19 31 206 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 25 201 1 34 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 2 34 201 2 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 3 32 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 4 32 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 4 37 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 5 36 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 6 35 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 1 24 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 21 202 1 24 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 4 34 207 4 minecraft:deepslate
execute if score #zs room matches 2 run fill 33 208 4 34 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 1 38 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 35 208 1 38 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 3 34 207 3 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 3 34 208 3 minecraft:tuff
execute if score #zs room matches 2 positioned 36 201 18 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 29 202 1 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 38 201 8 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 2 positioned 27 202 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 34 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 29 202 1 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 35 201 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 34 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 22 205 1 minecraft:wall_torch[facing=south]
return 3
