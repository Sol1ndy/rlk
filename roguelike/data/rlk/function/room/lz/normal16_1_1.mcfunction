# 구역 건설 (normal16_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 12 200 11 13 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 7 200 10 9 200 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 200 12 17 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 0 207 9 0 207 9 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 209 11 0 210 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 15 0 205 17 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 206 3 19 206 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 16 19 210 17 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 204 12 19 204 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 202 11 19 205 16 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 2 19 205 4 minecraft:tuff
execute if score #zs room matches 2 run fill 19 203 6 19 205 10 minecraft:andesite
execute if score #zs room matches 2 run fill 13 208 0 18 208 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 8 209 0 8 210 0 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 3 208 0 5 209 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 8 208 0 8 208 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 8 204 19 13 206 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 19 2 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 5 202 19 10 202 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 15 205 19 17 207 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 13 201 1 14 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 6 18 201 6 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 7 16 201 7 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 1 18 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 15 202 1 18 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 10 18 207 10 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 208 10 18 208 10 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 7 18 207 9 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 7 18 208 9 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 10 17 207 10 minecraft:stone
execute if score #zs room matches 2 run fill 17 208 10 17 208 10 minecraft:tuff
execute if score #zs room matches 2 positioned 6 201 5 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 2 201 8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 9 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 17 205 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 14 205 18 minecraft:wall_torch[facing=north]
return 3
