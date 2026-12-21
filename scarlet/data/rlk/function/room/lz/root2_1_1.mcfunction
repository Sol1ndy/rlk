# 구역 건설 (root2_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -1 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 0 -2 208 18 minecraft:air
execute if score #zs room matches 3 run fill -19 209 0 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -17 200 3 -14 200 4 minecraft:cobblestone
execute if score #zs room matches 3 run fill -6 200 -1 -3 200 0 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 201 -2 -20 201 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 -7 -20 204 -5 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 208 -14 -20 210 -11 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 209 -20 -20 210 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 201 -3 -20 201 -2 minecraft:andesite
execute if score #zs room matches 3 run fill -20 202 -8 -20 204 -4 minecraft:tuff
execute if score #zs room matches 3 run fill -1 204 -19 -1 204 -18 minecraft:andesite
execute if score #zs room matches 3 run fill -1 206 -20 -1 208 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -1 208 -6 -1 210 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -1 202 -17 -1 203 -13 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 202 -16 -1 205 -16 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -1 203 -12 -1 205 -11 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 206 -20 -2 209 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -19 206 -20 -18 209 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -5 208 -20 -2 208 -20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -15 209 -20 -11 209 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -11 207 -20 -11 207 -20 minecraft:tuff
execute if score #zs room matches 4 run fill -20 210 11 -20 210 13 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 201 6 -20 203 8 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 208 3 -20 209 3 minecraft:tuff
execute if score #zs room matches 4 run fill -20 206 8 -20 209 8 minecraft:andesite
execute if score #zs room matches 4 run fill -20 207 12 -20 210 15 minecraft:coal_ore
execute if score #zs room matches 4 run fill -20 209 12 -20 210 13 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 208 7 -1 208 9 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 208 15 -1 210 17 minecraft:andesite
execute if score #zs room matches 4 run fill -1 208 1 -1 210 3 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 205 9 -1 206 12 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 204 3 -1 206 4 minecraft:iron_ore
execute if score #zs room matches 4 run fill -11 207 19 -9 207 19 minecraft:tuff
execute if score #zs room matches 4 run fill -18 210 19 -18 210 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -9 203 19 -5 203 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -14 204 19 -9 204 19 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -17 209 19 -16 210 19 minecraft:tuff
execute if score #zs room matches 4 run fill -18 203 19 -14 206 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 -19 -2 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 0 -2 210 18 minecraft:air
execute if score #zs room matches 4 run fill -17 201 -19 -17 201 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -14 -15 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -13 -15 201 -7 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -11 -16 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -10 -16 201 -10 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 -6 -13 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -5 -14 201 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -4 -15 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -3 -17 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 5 -2 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 6 -4 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 6 -2 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 7 -6 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 12 -17 201 12 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 13 -16 201 13 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 14 -15 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 14 -7 201 14 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 15 -15 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 15 -7 201 15 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 16 -4 201 16 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 16 -2 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 17 -3 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 18 -16 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -19 -18 201 -19 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -19 -18 202 -19 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -18 -18 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -18 -18 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 -14 -17 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 -14 -17 202 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -13 -19 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -13 -19 202 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -13 -16 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -13 -16 202 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -12 -18 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 202 -12 -18 202 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -10 -17 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 -10 -17 202 -4 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 -9 -16 201 -5 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 -9 -16 202 -5 minecraft:tuff
execute if score #zs room matches 4 run fill -15 201 -6 -15 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -15 202 -6 -15 202 -6 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 6 -3 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 6 -3 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 7 -4 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 7 -4 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 7 -2 201 7 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -2 202 7 -2 202 7 minecraft:tuff
execute if score #zs room matches 4 run fill -5 201 8 -5 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -5 202 8 -5 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 13 -18 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 202 13 -18 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 14 -17 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -17 202 14 -17 202 18 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 14 -6 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -6 202 14 -6 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -16 201 15 -16 201 17 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -16 202 15 -16 202 17 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 15 -2 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 202 15 -2 202 15 minecraft:tuff
execute if score #zs room matches 4 run fill -3 201 16 -3 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -3 202 16 -3 202 16 minecraft:tuff
execute if score #zs room matches 4 run fill -19 201 -18 -19 202 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -19 203 -18 -19 203 -14 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 -14 -18 202 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -18 203 -14 -18 203 -13 minecraft:tuff
execute if score #zs room matches 4 run fill -4 201 8 -2 202 14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -4 203 8 -2 203 14 minecraft:tuff
execute if score #zs room matches 4 positioned -15 201 5 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 4 positioned -19 203 17 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 4 positioned -6 201 -13 run function rlk:room/prop/m_arch_x5
execute if score #zs room matches 4 positioned -2 202 17 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -10 201 -11 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 4 positioned -10 201 3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -8 201 -13 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 positioned -10 201 16 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 4 positioned -4 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 4 run setblock -3 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 4 run setblock -19 205 13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -19 206 -17 minecraft:wall_torch[facing=east]
execute if score #zs room matches 4 run setblock -2 203 -15 minecraft:wall_torch[facing=west]
return 5
