# 구역 건설 (first5_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 4 10 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 13 18 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 8 200 6 10 200 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 11 0 208 12 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 205 13 0 208 14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 15 0 201 18 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 14 0 202 16 minecraft:tuff
execute if score #zs room matches 2 run fill 19 205 9 19 207 11 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 207 4 19 210 8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 13 19 204 15 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 207 14 19 210 17 minecraft:andesite
execute if score #zs room matches 2 run fill 1 201 0 5 204 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 4 207 0 4 210 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 2 203 0 6 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill 4 206 0 4 206 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 3 210 0 8 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 3 210 0 6 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill 14 208 19 14 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 210 19 9 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 6 206 19 8 208 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:tuff
execute if score #zs room matches 2 positioned 5 201 15 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 2 positioned 14 201 7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 2 201 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 15 201 13 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 1 203 1 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 10 205 18 minecraft:wall_torch[facing=north]
return 3
