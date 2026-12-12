# 구역 건설 (root1_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -1 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 1 -1 208 18 minecraft:air
execute if score #zs room matches 1 run fill -19 209 1 -1 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 0 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 3 200 12 4 200 13 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 206 5 -20 209 6 minecraft:spruce_planks
execute if score #zs room matches 3 run fill -20 209 17 -20 210 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 207 15 -20 209 17 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 207 2 -20 208 2 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 203 15 -20 205 18 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 202 6 -20 204 9 minecraft:copper_ore
execute if score #zs room matches 3 run fill -10 208 0 -9 208 0 minecraft:tuff
execute if score #zs room matches 3 run fill -3 208 0 -3 208 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -1 201 0 -1 201 0 minecraft:iron_ore
execute if score #zs room matches 3 run fill -12 205 0 -7 207 0 minecraft:coal_ore
execute if score #zs room matches 3 run fill -8 202 19 -5 204 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -11 206 19 -10 208 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill -9 206 19 -7 208 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill -11 209 19 -10 209 19 minecraft:iron_ore
execute if score #zs room matches 3 run fill 19 209 13 19 210 14 minecraft:andesite
execute if score #zs room matches 3 run fill 19 210 12 19 210 14 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 19 206 11 19 207 14 minecraft:cobblestone
execute if score #zs room matches 3 run fill 19 204 4 19 207 6 minecraft:copper_ore
execute if score #zs room matches 3 run fill 19 201 0 19 204 1 minecraft:deepslate
execute if score #zs room matches 3 run fill 12 203 0 17 205 0 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 12 203 0 17 205 0 minecraft:copper_ore
execute if score #zs room matches 3 run fill 6 202 0 9 203 0 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 7 208 19 9 208 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill 10 202 19 11 202 19 minecraft:coal_ore
execute if score #zs room matches 3 run fill 4 203 19 5 205 19 minecraft:cobblestone
execute if score #zs room matches 3 run fill 2 201 19 7 201 19 minecraft:tuff
execute if score #zs room matches 3 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 0 -1 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 19 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 1 -1 210 18 minecraft:air
execute if score #zs room matches 3 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 1 18 210 18 minecraft:air
execute if score #zs room matches 3 run fill -3 201 3 -2 201 3 minecraft:tuff
execute if score #zs room matches 3 run fill -10 201 4 -8 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 4 -1 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 5 -7 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 5 -3 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 5 0 201 5 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 6 -5 201 13 minecraft:tuff
execute if score #zs room matches 3 run fill 16 201 13 18 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 14 -7 201 14 minecraft:tuff
execute if score #zs room matches 3 run fill -5 201 14 -5 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill 15 201 14 15 201 18 minecraft:tuff
execute if score #zs room matches 3 run fill -8 201 15 -6 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill -4 201 15 -2 201 15 minecraft:tuff
execute if score #zs room matches 3 run fill 14 201 15 14 201 17 minecraft:tuff
execute if score #zs room matches 3 run fill -7 201 4 -3 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -7 202 4 -3 202 4 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 5 -5 201 5 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -6 202 5 -5 202 5 minecraft:tuff
execute if score #zs room matches 3 run fill -6 201 14 -6 201 14 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -6 202 14 -6 202 14 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 3 10 206 4 minecraft:stone
execute if score #zs room matches 3 run fill 9 207 3 10 207 4 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 1 -4 207 1 minecraft:deepslate
execute if score #zs room matches 3 run fill -9 208 1 -4 208 1 minecraft:tuff
execute if score #zs room matches 3 run fill -9 201 2 -4 207 3 minecraft:stone
execute if score #zs room matches 3 run fill -9 208 2 -4 208 3 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 3 5 207 4 minecraft:stone
execute if score #zs room matches 3 run fill 4 208 3 5 208 4 minecraft:tuff
execute if score #zs room matches 3 positioned -5 202 6 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 3 positioned 5 201 14 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 3 positioned -16 201 13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 15 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 8 201 12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 16 201 2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 7 201 11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned -18 201 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 run setblock -19 204 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -1 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 11 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 3 run setblock 18 204 15 minecraft:wall_torch[facing=west]
return 4
