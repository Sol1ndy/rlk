# 구역 건설 (normal1_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 207 -9 0 207 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 205 -19 0 206 -18 minecraft:coal_ore
execute if score #zs room matches 2 run fill 0 203 -9 0 206 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 201 -9 0 203 -5 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 -8 0 207 -5 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 204 -20 19 207 -17 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 210 -16 19 210 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 -6 19 205 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 -18 19 203 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill 3 201 -20 8 204 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 9 207 -20 13 208 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 13 207 -20 14 209 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 11 204 -20 15 207 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 13 210 -1 17 210 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 204 -1 5 205 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 4 202 -1 4 203 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -19 6 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -19 17 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 14 201 -18 14 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -17 13 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -16 12 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -15 11 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -19 14 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -19 14 202 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -18 13 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -18 13 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -17 12 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -17 12 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -16 11 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -16 11 202 -16 minecraft:tuff
execute if score #zs room matches 2 positioned 10 203 -19 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 2 positioned 1 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 14 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 1 201 -11 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 18 204 -15 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 3 203 -2 minecraft:wall_torch[facing=north]
return 3
