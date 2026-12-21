# 구역 건설 (first0_2, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 5 16 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 6 16 200 9 minecraft:gravel
execute if score #zs room matches 2 run fill 0 203 12 0 205 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 208 18 0 209 18 minecraft:andesite
execute if score #zs room matches 2 run fill 0 205 2 0 205 4 minecraft:tuff
execute if score #zs room matches 2 run fill 0 207 12 0 207 16 minecraft:tuff
execute if score #zs room matches 2 run fill 0 205 8 0 208 8 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 205 15 0 208 16 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 201 2 19 201 4 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 208 2 19 210 4 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 205 3 19 207 5 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 207 16 19 209 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 205 16 19 206 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill 11 206 0 11 206 0 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 208 0 19 209 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 202 0 16 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 0 7 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 12 202 0 17 202 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 7 203 19 10 203 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 19 19 209 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 202 19 2 202 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill 6 209 19 8 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 16 3 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 17 3 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 17 2 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 17 2 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 2 18 206 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 207 2 18 207 3 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 1 18 206 1 minecraft:stone
execute if score #zs room matches 2 run fill 16 207 1 18 207 1 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 2 17 206 3 minecraft:stone
execute if score #zs room matches 2 run fill 16 207 2 17 207 3 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:tuff
execute if score #zs room matches 2 positioned 15 201 9 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 2 positioned 7 201 5 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 4 201 12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 6 201 9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 14 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock 18 203 14 minecraft:wall_torch[facing=west]
return 3
