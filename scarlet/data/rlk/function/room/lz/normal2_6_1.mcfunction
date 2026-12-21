# 구역 건설 (normal2_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 29 200 11 31 200 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 34 200 12 38 200 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 24 200 13 26 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 201 4 20 204 9 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 201 12 20 204 12 minecraft:andesite
execute if score #zs room matches 2 run fill 20 209 10 20 210 12 minecraft:coal_ore
execute if score #zs room matches 2 run fill 39 209 15 39 210 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 203 16 39 205 18 minecraft:copper_ore
execute if score #zs room matches 2 run fill 39 204 12 39 206 12 minecraft:tuff
execute if score #zs room matches 2 run fill 39 205 12 39 205 16 minecraft:deepslate
execute if score #zs room matches 2 run fill 26 201 0 26 204 0 minecraft:tuff
execute if score #zs room matches 2 run fill 31 205 0 33 207 0 minecraft:tuff
execute if score #zs room matches 2 run fill 25 203 0 26 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 39 207 0 39 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 28 201 19 33 204 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 21 206 19 21 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 27 209 19 28 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 3 23 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 21 201 4 21 201 8 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 5 23 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 6 25 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 7 25 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 8 22 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 9 24 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill 22 201 5 22 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 22 202 5 22 202 7 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 6 23 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 23 202 6 23 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 7 24 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 24 202 7 24 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 30 186 15 39 199 19 minecraft:deepslate
execute if score #zs room matches 3 run fill 31 186 16 38 186 18 minecraft:deepslate
execute if score #zs room matches 3 run fill 31 187 16 38 188 18 minecraft:lava
execute if score #zs room matches 3 run fill 31 189 16 38 201 18 minecraft:air
execute if score #zs room matches 3 positioned 30 201 15 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 3 positioned 34 201 15 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 3 positioned 38 201 3 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 3 positioned 35 201 3 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned 21 201 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 29 201 18 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 36 201 16 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 run setblock 21 203 9 minecraft:wall_torch[facing=east]
execute if score #zs room matches 3 run setblock 21 204 4 minecraft:wall_torch[facing=east]
return 4
