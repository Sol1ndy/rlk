# 구역 건설 (first6_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 -15 15 200 -13 minecraft:gravel
execute if score #zs room matches 2 run fill 8 200 -9 12 200 -7 minecraft:gravel
execute if score #zs room matches 2 run fill 16 200 -17 18 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill 0 202 -10 0 205 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 203 -11 0 206 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -18 0 210 -13 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 206 -19 0 206 -14 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 204 -12 19 206 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 202 -10 19 204 -9 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 204 -8 19 206 -6 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 209 -12 19 210 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 209 -20 19 210 -16 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 203 -15 19 204 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 16 205 -20 17 208 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 12 207 -20 16 210 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 12 209 -20 17 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 9 205 -1 14 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 15 201 -1 18 204 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill 2 210 -1 5 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 2 201 -1 2 201 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 17 206 -1 19 207 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 4 201 -1 4 202 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 4 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -18 4 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -15 4 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -14 3 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -13 1 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -19 2 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -19 2 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 3 201 -18 3 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 3 202 -18 3 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -2 12 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 8 206 -2 12 206 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -17 10 207 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 208 -17 10 208 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -17 5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 4 208 -17 5 208 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 5 201 -5 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 2 positioned 17 201 -16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 11 201 -7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock 18 203 -5 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 4 204 -19 minecraft:wall_torch[facing=south]
return 3
