# 구역 건설 (normal28_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 7 200 10 9 200 11 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 201 13 0 202 15 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 2 0 201 6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 11 0 205 16 minecraft:andesite
execute if score #zs room matches 2 run fill 19 204 1 19 204 1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 3 19 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill 19 206 13 19 208 13 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 15 19 201 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 206 14 19 208 18 minecraft:copper_ore
execute if score #zs room matches 2 run fill 14 202 0 16 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 16 201 0 16 203 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 14 201 0 18 204 0 minecraft:tuff
execute if score #zs room matches 2 run fill 4 207 19 6 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 206 19 13 207 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 2 210 19 6 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 205 19 15 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 207 19 10 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 2 201 1 3 201 1 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 2 3 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 6 4 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 7 5 201 9 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 7 18 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 8 4 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 8 16 201 8 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 9 3 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 9 15 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 10 1 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 11 2 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 15 14 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 16 13 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 17 14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 18 16 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 1 1 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 1 1 202 9 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 2 2 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 2 2 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 6 3 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 6 3 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 7 4 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 7 4 202 7 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 8 18 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 8 18 202 9 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 9 16 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 9 16 202 14 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 15 15 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 15 202 15 15 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 16 14 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 14 202 16 14 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 16 16 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 16 16 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 17 18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 17 18 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 10 18 202 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 203 10 18 203 16 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 15 16 202 15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 203 15 16 203 15 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 12 2 205 15 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 12 2 206 15 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 12 4 206 13 minecraft:stone
execute if score #zs room matches 2 run fill 3 207 12 4 207 13 minecraft:tuff
execute if score #zs room matches 2 positioned 6 201 16 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 2 positioned 16 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 3 201 17 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 13 201 8 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 18 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 1 205 1 minecraft:wall_torch[facing=east]
return 3
