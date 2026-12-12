# 구역 건설 (normal2_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 13 14 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 9 200 12 13 200 13 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 0 0 203 3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 203 2 0 204 5 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 209 14 0 210 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 203 8 19 204 13 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 203 13 19 204 18 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 5 19 208 6 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 207 8 19 208 10 minecraft:tuff
execute if score #zs room matches 2 run fill 0 204 0 3 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 1 205 0 6 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 11 203 0 14 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 4 205 0 8 206 0 minecraft:andesite
execute if score #zs room matches 2 run fill 9 208 0 13 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill 7 206 0 8 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 19 19 201 19 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 207 19 3 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 204 19 4 205 19 minecraft:tuff
execute if score #zs room matches 2 run fill 1 203 19 5 204 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 2 18 201 2 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 3 16 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 6 15 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 12 18 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 3 18 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 3 18 202 4 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 5 17 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 5 17 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 6 16 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 6 16 202 11 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 10 18 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 202 10 18 202 11 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 5 18 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 18 203 5 18 203 9 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 6 17 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 17 203 6 17 203 9 minecraft:tuff
execute if score #zs room matches 2 positioned 17 203 4 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 18 204 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 9 201 3 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 10 201 4 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 4 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 1 203 12 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 18 203 1 minecraft:wall_torch[facing=south]
return 3
