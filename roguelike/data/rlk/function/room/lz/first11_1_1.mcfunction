# 구역 건설 (first11_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 12 6 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 205 13 0 205 16 minecraft:andesite
execute if score #zs room matches 2 run fill 0 208 0 0 210 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 204 3 0 206 8 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 206 1 0 206 4 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 207 13 0 207 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 208 9 0 209 9 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 6 19 208 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 5 19 207 7 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 201 12 19 204 14 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 8 19 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 8 19 210 11 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 206 4 19 206 6 minecraft:coal_ore
execute if score #zs room matches 2 run fill 13 205 0 17 205 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 2 209 0 6 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 206 0 7 208 0 minecraft:copper_ore
execute if score #zs room matches 2 run fill 10 210 0 13 210 0 minecraft:coal_ore
execute if score #zs room matches 2 run fill 6 207 0 10 207 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 11 207 0 15 209 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 1 205 19 3 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 203 19 16 205 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 1 209 19 5 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 4 201 3 6 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 4 2 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 4 8 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 5 8 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 6 1 201 8 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 6 5 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 9 3 201 10 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 10 4 201 11 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 5 5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 5 5 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 6 4 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 6 4 202 8 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 9 4 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 9 4 202 9 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:tuff
execute if score #zs room matches 2 positioned 8 201 1 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 5 202 7 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 18 201 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 4 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 1 203 16 minecraft:wall_torch[facing=east]
return 3
