# 구역 건설 (first7_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 0 39 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 0 20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 0 39 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 0 38 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 19 38 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 1 38 208 18 minecraft:air
execute if score #zs room matches 2 run fill 21 209 1 38 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 33 200 3 35 200 4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 209 14 20 210 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 204 3 20 207 4 minecraft:tuff
execute if score #zs room matches 2 run fill 20 206 18 20 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill 20 206 4 20 206 4 minecraft:tuff
execute if score #zs room matches 2 run fill 20 207 13 20 208 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill 39 202 14 39 205 15 minecraft:andesite
execute if score #zs room matches 2 run fill 39 208 17 39 210 18 minecraft:andesite
execute if score #zs room matches 2 run fill 39 202 10 39 202 13 minecraft:tuff
execute if score #zs room matches 2 run fill 39 201 8 39 202 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 39 204 8 39 204 12 minecraft:deepslate
execute if score #zs room matches 2 run fill 22 208 0 27 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 38 208 0 39 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 28 204 0 29 204 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 20 203 0 25 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill 31 210 0 34 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 23 202 0 25 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 39 207 19 39 208 19 minecraft:andesite
execute if score #zs room matches 2 run fill 31 206 19 31 208 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 28 206 19 29 207 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 34 206 19 36 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 20 210 0 20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 0 39 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 0 38 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 19 38 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 1 38 210 18 minecraft:air
execute if score #zs room matches 2 run fill 22 201 1 22 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 1 30 201 2 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 3 25 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 4 26 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 5 30 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 15 33 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 24 201 16 25 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 16 34 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 23 201 1 24 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 23 202 1 24 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 1 29 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 1 29 202 1 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 2 25 201 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 25 202 2 25 202 2 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 2 29 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 29 202 2 29 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 3 26 201 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 26 202 3 26 202 3 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 4 28 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 27 202 4 28 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 16 32 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 26 202 16 32 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 18 26 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 26 202 18 26 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 25 201 1 27 202 1 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 25 203 1 27 203 1 minecraft:tuff
execute if score #zs room matches 2 run fill 26 201 2 28 202 2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 26 203 2 28 203 2 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 3 28 202 3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 27 203 3 28 203 3 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 3 31 207 4 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 208 3 31 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 18 32 207 18 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 208 18 32 208 18 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 18 29 207 18 minecraft:stone
execute if score #zs room matches 2 run fill 27 208 18 29 208 18 minecraft:tuff
execute if score #zs room matches 2 positioned 26 201 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 34 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 37 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 27 206 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 26 206 1 minecraft:wall_torch[facing=south]
return 3
