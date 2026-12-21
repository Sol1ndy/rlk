# 구역 건설 (first1_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 -10 16 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 3 200 -18 6 200 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 200 -7 16 200 -4 minecraft:gravel
execute if score #zs room matches 2 run fill 0 207 -14 0 210 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 0 206 -2 0 207 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -11 0 210 -11 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 -20 19 207 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 210 -10 19 210 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -17 19 202 -15 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 206 -9 19 206 -7 minecraft:andesite
execute if score #zs room matches 2 run fill 19 202 -6 19 202 -5 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 201 -20 19 202 -17 minecraft:copper_ore
execute if score #zs room matches 2 run fill 8 206 -20 13 206 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 205 -20 11 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 1 208 -20 6 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 14 207 -20 15 210 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 16 208 -1 18 208 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 206 -1 13 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 14 207 -1 19 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -4 4 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 -4 14 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -4 13 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -4 13 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -3 6 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -3 6 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -3 13 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 12 202 -3 13 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -3 11 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 203 -3 11 203 -2 minecraft:tuff
execute if score #zs room matches 2 positioned 1 201 -13 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 2 positioned 4 201 -9 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 2 positioned 10 201 -17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 1 201 -10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 6 201 -15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 203 -15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 18 203 -12 minecraft:wall_torch[facing=west]
return 3
