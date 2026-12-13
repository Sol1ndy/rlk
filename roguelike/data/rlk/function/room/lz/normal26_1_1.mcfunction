# 구역 건설 (normal26_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 5 200 -14 6 200 -12 minecraft:gravel
execute if score #zs room matches 2 run fill 9 200 -14 12 200 -12 minecraft:deepslate
execute if score #zs room matches 2 run fill 0 206 -7 0 208 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 -5 0 204 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -10 0 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 0 202 -5 0 204 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -8 0 210 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 202 -19 0 203 -14 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 -4 19 210 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -8 19 210 -7 minecraft:copper_ore
execute if score #zs room matches 2 run fill 19 202 -6 19 205 -3 minecraft:iron_ore
execute if score #zs room matches 2 run fill 19 206 -9 19 206 -8 minecraft:coal_ore
execute if score #zs room matches 2 run fill 19 202 -13 19 205 -9 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 11 209 -20 14 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -20 19 205 -20 minecraft:iron_ore
execute if score #zs room matches 2 run fill 15 206 -20 19 209 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 7 208 -1 10 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 5 202 -1 10 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 4 203 -1 5 204 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 11 201 -19 12 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -19 17 201 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 -18 11 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 17 201 -18 17 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 10 201 -17 10 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -17 18 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -15 14 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -15 16 201 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -14 18 201 -13 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -8 18 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 13 201 -19 15 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 13 202 -19 15 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 12 201 -18 12 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 12 202 -18 12 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -18 16 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -18 16 202 -16 minecraft:tuff
execute if score #zs room matches 2 run fill 15 201 -15 15 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 15 202 -15 15 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill 18 201 -12 18 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 18 202 -12 18 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 16 201 -11 17 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 16 202 -11 17 202 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -19 5 206 -19 minecraft:deepslate
execute if score #zs room matches 2 run fill 5 207 -19 5 207 -19 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -19 10 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill 6 207 -19 10 207 -19 minecraft:tuff
execute if score #zs room matches 2 positioned 18 203 -12 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned 7 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 6 201 -4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 12 201 -8 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned 6 201 -2 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock 12 205 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 2 run setblock 1 203 -14 minecraft:wall_torch[facing=east]
return 3
