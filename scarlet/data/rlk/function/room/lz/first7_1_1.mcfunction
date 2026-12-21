# 구역 건설 (first7_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 17 200 8 18 200 9 minecraft:gravel
execute if score #zs room matches 2 run fill 12 200 9 14 200 10 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 3 12 200 4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 200 6 16 200 7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 14 0 206 15 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 208 10 0 208 15 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 12 0 209 17 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 205 8 0 208 11 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 14 0 201 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 13 0 210 17 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 209 4 19 209 4 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 202 1 19 203 5 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 201 14 19 204 14 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 208 7 19 210 7 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 204 15 19 205 17 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 11 19 210 14 minecraft:coal_ore
execute if score #zs room matches 2 run fill 7 202 0 11 205 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 203 0 16 206 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 203 0 18 203 0 minecraft:iron_ore
execute if score #zs room matches 2 run fill 11 208 0 14 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 207 19 5 207 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 1 201 19 3 201 19 minecraft:andesite
execute if score #zs room matches 2 run fill 18 206 19 19 206 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 7 207 19 7 210 19 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 4 2 201 4 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 4 7 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 5 1 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 5 8 201 5 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 6 5 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 11 1 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 12 2 201 12 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 13 4 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 15 13 201 15 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 16 6 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 16 15 201 17 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 18 7 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 18 14 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 4 5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 4 5 202 5 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 5 2 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 5 2 202 6 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 6 1 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 6 1 202 10 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 6 4 201 10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 6 4 202 10 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 10 2 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 10 2 202 11 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 16 13 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 16 13 202 17 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 18 12 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 8 202 18 12 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 6 3 202 10 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 203 6 3 203 10 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 7 2 202 9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 203 7 2 203 9 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 11 4 207 12 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 11 4 208 12 minecraft:tuff
execute if score #zs room matches 2 positioned 11 201 3 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 2 positioned 12 201 5 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 8 201 8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 17 201 15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 2 201 17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 7 202 5 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 203 15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 18 203 1 minecraft:wall_torch[facing=west]
return 3
