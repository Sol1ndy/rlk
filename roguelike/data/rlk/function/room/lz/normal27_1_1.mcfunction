# 구역 건설 (normal27_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -7 13 200 -6 minecraft:gravel
execute if score #zs room matches 2 run fill 0 206 -15 0 209 -14 minecraft:tuff
execute if score #zs room matches 2 run fill 0 208 -8 0 210 -3 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 204 -13 0 206 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -15 0 210 -10 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 0 202 -19 0 203 -16 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 204 -17 0 207 -17 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 -1 19 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 19 203 -5 19 203 -5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 -14 19 203 -13 minecraft:spruce_planks
execute if score #zs room matches 2 run fill 19 204 -16 19 204 -13 minecraft:copper_ore
execute if score #zs room matches 2 run fill 1 201 -20 2 202 -20 minecraft:coal_ore
execute if score #zs room matches 2 run fill 10 209 -20 10 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 10 207 -20 12 209 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 3 208 -20 8 208 -20 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 209 -20 12 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 209 -1 16 210 -1 minecraft:deepslate
execute if score #zs room matches 2 run fill 9 202 -1 14 203 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 9 203 -1 9 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 12 210 -1 15 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 7 210 -1 9 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 8 204 -1 13 204 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 201 -10 5 201 -10 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -9 1 201 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -9 5 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -5 9 201 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 9 201 -4 9 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 8 201 -2 8 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -9 4 201 -8 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -9 4 202 -8 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -8 1 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -8 1 202 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -7 4 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 202 -7 4 202 -6 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -5 5 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -5 5 202 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -4 1 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 202 -4 1 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -4 8 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 202 -4 8 202 -4 minecraft:tuff
execute if score #zs room matches 2 run fill 7 201 -3 8 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 7 202 -3 8 202 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -2 3 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 202 -2 3 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -2 7 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 202 -2 7 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 2 201 -7 3 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 2 203 -7 3 203 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 1 201 -5 1 202 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 1 203 -5 1 203 -5 minecraft:tuff
execute if score #zs room matches 2 run fill 4 201 -5 4 202 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 4 203 -5 4 203 -2 minecraft:tuff
execute if score #zs room matches 2 run fill 5 201 -4 5 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 5 203 -4 5 203 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 6 201 -3 6 202 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 6 203 -3 6 203 -3 minecraft:tuff
execute if score #zs room matches 2 positioned 8 201 -15 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 2 positioned 15 201 -19 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 4 201 -18 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 11 201 -14 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 5 201 -14 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 run setblock 1 205 -4 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock 2 203 -19 minecraft:wall_torch[facing=south]
return 3
