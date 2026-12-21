# 구역 건설 (levelup2_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 8 200 9 9 200 11 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 200 -4 12 200 -2 minecraft:deepslate
execute if score #zs room matches 3 run fill 9 200 6 10 200 8 minecraft:deepslate
execute if score #zs room matches 3 run fill 6 200 0 8 200 1 minecraft:gravel
execute if score #zs room matches 3 run fill 3 200 -18 7 200 -15 minecraft:deepslate
execute if score #zs room matches 3 run fill 0 206 -11 0 207 -8 minecraft:iron_ore
execute if score #zs room matches 3 run fill 0 210 -15 0 210 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill 0 210 -16 0 210 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 0 206 -17 0 209 -15 minecraft:copper_ore
execute if score #zs room matches 3 run fill 0 201 -7 0 201 -4 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 202 -6 19 202 -4 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 -18 19 210 -17 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 210 -10 19 210 -6 minecraft:andesite
execute if score #zs room matches 3 run fill 19 205 -16 19 207 -15 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 202 -16 19 204 -12 minecraft:tuff
execute if score #zs room matches 3 run fill 2 207 -20 2 209 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 4 202 -20 8 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 207 -20 16 208 -20 minecraft:coal_ore
execute if score #zs room matches 3 run fill 10 209 -20 14 210 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 6 207 -20 11 208 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 0 206 4 0 208 8 minecraft:andesite
execute if score #zs room matches 4 run fill 0 208 16 0 210 17 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 203 2 0 203 4 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 203 11 0 206 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 201 8 19 204 12 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 206 11 19 206 12 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 206 12 19 207 16 minecraft:coal_ore
execute if score #zs room matches 4 run fill 11 204 19 14 205 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 12 202 19 16 205 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 2 203 19 6 206 19 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 205 19 14 208 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 16 201 -15 16 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -14 15 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -14 18 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -11 17 201 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -6 14 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -5 14 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -4 15 201 1 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 1 16 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 2 18 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 5 15 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 6 14 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 6 17 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 7 18 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 8 18 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 9 4 201 11 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 10 3 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 10 5 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 12 18 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 13 17 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 14 8 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 11 201 14 13 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 14 16 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 15 8 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 15 15 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 17 6 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 18 7 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -7 17 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 -7 17 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -6 16 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 -6 16 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -5 15 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 -5 15 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -4 16 201 0 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 -4 16 202 0 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 0 18 201 1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 0 18 202 1 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 6 15 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 6 15 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 7 16 201 8 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 7 16 202 8 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 8 17 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 202 8 17 202 12 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 9 18 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 202 9 18 202 11 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 11 3 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 11 3 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 12 4 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 4 202 12 4 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 12 16 201 13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 202 12 16 202 13 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 14 5 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 14 5 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 14 14 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 14 14 202 14 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 15 6 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 15 6 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -5 18 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 203 -5 18 203 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 17 201 -4 18 202 -1 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 17 203 -4 18 203 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 9 16 202 11 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 16 203 9 16 203 11 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -11 18 207 -11 minecraft:deepslate
execute if score #zs room matches 4 run fill 18 208 -11 18 208 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 8 2 207 9 minecraft:deepslate
execute if score #zs room matches 4 run fill 1 208 8 2 208 9 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -10 18 207 -6 minecraft:stone
execute if score #zs room matches 4 run fill 18 208 -10 18 208 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 6 3 207 7 minecraft:stone
execute if score #zs room matches 4 run fill 1 208 6 3 208 7 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 8 3 207 9 minecraft:stone
execute if score #zs room matches 4 run fill 3 208 8 3 208 9 minecraft:tuff
execute if score #zs room matches 4 positioned 15 202 1 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 4 positioned 9 201 5 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 4 positioned 11 201 16 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned 17 203 12 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned 12 201 18 run function rlk:room/prop/m_torch
execute if score #zs room matches 4 positioned 18 203 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 run setblock 1 205 15 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 1 205 11 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock 11 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock 15 203 -19 minecraft:wall_torch[facing=south]
return 5
