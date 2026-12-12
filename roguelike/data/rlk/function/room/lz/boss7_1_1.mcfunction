# 구역 건설 (boss7_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 9 200 7 10 200 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 5 200 9 8 200 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 1 0 206 6 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 201 15 0 201 16 minecraft:andesite
execute if score #zs room matches 2 run fill 0 208 18 0 209 19 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 202 7 19 205 9 minecraft:tuff
execute if score #zs room matches 2 run fill 19 207 1 19 209 5 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 204 9 19 205 13 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 208 5 19 209 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 202 1 19 205 5 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 1 19 205 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 210 0 5 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 2 204 0 4 204 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 12 203 0 14 203 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 10 210 0 13 210 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 204 0 9 207 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 8 208 19 13 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill 8 207 19 11 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 2 201 19 5 204 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 5 201 11 5 201 14 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 12 4 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 13 3 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 15 13 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 17 4 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 18 14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 14 4 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 14 4 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 15 5 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 15 5 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 16 13 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 16 13 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 17 6 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 17 6 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 17 13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 12 202 17 13 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 18 7 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 18 7 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 18 11 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 11 202 18 11 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 17 11 202 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 203 17 11 203 17 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 18 10 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 8 203 18 10 203 18 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 2 2 206 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 207 2 2 207 3 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 1 2 206 1 minecraft:stone
execute if score #zs room matches 2 run fill 1 207 1 2 207 1 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned 6 201 1 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 6 201 14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 11 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 8 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 15 203 18 minecraft:wall_torch[facing=north]
return 3
