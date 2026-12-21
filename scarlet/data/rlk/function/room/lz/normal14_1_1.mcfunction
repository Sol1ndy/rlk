# 구역 건설 (normal14_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -15 12 200 -13 minecraft:gravel
execute if score #zs room matches 2 run fill 2 200 -6 6 200 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 14 200 -14 17 200 -13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 14 200 -11 16 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 210 -9 0 210 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -10 0 203 -8 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 -2 0 203 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 -17 19 209 -12 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 207 -2 19 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 206 -19 19 209 -14 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 202 -9 19 202 -4 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 205 -9 19 207 -6 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 207 -8 19 209 -5 minecraft:copper_ore
execute if score #zs room matches 2 run fill 10 208 -20 13 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 11 202 -20 14 203 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill 15 207 -20 16 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 17 203 -20 18 204 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 0 208 -1 5 209 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 9 204 -1 14 205 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 1 205 -1 5 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 208 -1 3 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 10 201 -1 13 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 15 201 -1 15 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -4 3 201 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -3 3 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -3 2 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -3 2 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -4 18 205 -2 minecraft:deepslate
execute if score #zs room matches 2 run fill 18 206 -4 18 206 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -7 18 205 -5 minecraft:stone
execute if score #zs room matches 2 run fill 18 206 -7 18 206 -5 minecraft:tuff
execute if score #zs room matches 2 positioned 3 201 -19 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned 13 201 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 12 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 14 201 -9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 203 -14 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 1 203 -19 minecraft:wall_torch[facing=east]
return 3
