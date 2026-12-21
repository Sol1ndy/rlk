# 구역 건설 (normal18_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 -5 4 200 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 200 -13 10 200 -11 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 202 -9 0 204 -7 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 209 -5 0 209 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 205 -7 0 205 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -16 0 205 -15 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 205 -11 19 206 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 19 205 -11 19 205 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -20 19 210 -16 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 206 -5 19 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 10 207 -20 10 208 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 12 202 -20 14 205 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 5 204 -20 5 207 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 12 201 -20 17 201 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 2 204 -20 3 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 4 208 -1 7 210 -1 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 10 204 -1 10 207 -1 minecraft:coal_ore
execute if score #zs room matches 2 run fill 5 201 -1 6 204 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 3 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 -19 11 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -17 5 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -16 6 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -16 10 201 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -19 4 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 -19 4 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -19 10 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 10 202 -19 10 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -18 5 201 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -18 5 202 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 -17 6 202 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -17 9 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 9 202 -17 9 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -16 8 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -16 8 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -19 9 202 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 203 -19 9 203 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -18 9 202 -18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 203 -18 9 203 -18 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -17 8 202 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 203 -17 8 203 -17 minecraft:tuff
execute if score #zs room matches 2 positioned 8 201 -4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 13 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 1 201 -9 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 1 203 -16 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 18 203 -3 minecraft:wall_torch[facing=west]
return 3
