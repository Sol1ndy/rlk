# 구역 건설 (root4_1, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -20 -1 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -1 -1 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -19 -1 208 -2 minecraft:air
execute if score #zs room matches 1 run fill -19 209 -19 -1 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 0 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 0 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -12 200 -7 -11 200 -4 minecraft:deepslate
execute if score #zs room matches 3 run fill -8 200 -15 -6 200 -14 minecraft:cobblestone
execute if score #zs room matches 3 run fill -11 200 -11 -9 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -7 200 -7 -6 200 -6 minecraft:cobblestone
execute if score #zs room matches 3 run fill 9 200 -14 10 200 -13 minecraft:deepslate
execute if score #zs room matches 3 run fill -8 200 -18 -6 200 -17 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 205 -18 -20 207 -18 minecraft:andesite
execute if score #zs room matches 3 run fill -20 207 -19 -20 208 -14 minecraft:coal_ore
execute if score #zs room matches 3 run fill -20 210 -10 -20 210 -7 minecraft:deepslate
execute if score #zs room matches 3 run fill -20 202 -11 -20 205 -7 minecraft:tuff
execute if score #zs room matches 3 run fill -2 208 -20 -2 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -20 203 -20 -17 203 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -13 210 -20 -9 210 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill -3 207 -1 -1 207 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -12 205 -1 -12 205 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill -8 204 -1 -6 204 -1 minecraft:andesite
execute if score #zs room matches 3 run fill -9 204 -1 -7 204 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -17 210 -1 -13 210 -1 minecraft:andesite
execute if score #zs room matches 3 run fill 19 206 -20 19 209 -19 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 204 -11 19 206 -8 minecraft:coal_ore
execute if score #zs room matches 3 run fill 19 201 -5 19 202 -1 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 210 -9 19 210 -9 minecraft:deepslate
execute if score #zs room matches 3 run fill 19 203 -12 19 206 -7 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 7 209 -20 10 210 -20 minecraft:andesite
execute if score #zs room matches 3 run fill 9 208 -20 10 210 -20 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 14 207 -20 14 210 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 16 203 -20 16 204 -20 minecraft:cobblestone
execute if score #zs room matches 3 run fill 14 209 -20 19 209 -20 minecraft:tuff
execute if score #zs room matches 3 run fill 8 210 -20 11 210 -20 minecraft:deepslate
execute if score #zs room matches 3 run fill 1 209 -1 6 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill 15 205 -1 19 208 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 14 204 -1 17 205 -1 minecraft:spruce_planks
execute if score #zs room matches 3 run fill 15 208 -1 19 209 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 3 206 -1 7 208 -1 minecraft:iron_ore
execute if score #zs room matches 3 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -20 -1 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -1 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -19 210 -19 -1 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill 0 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 3 run fill 10 201 -19 10 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 9 201 -18 9 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 -16 -1 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -17 201 -15 -13 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -15 4 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -15 8 201 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -14 -15 201 -9 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -14 5 201 -11 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -13 -19 201 -10 minecraft:tuff
execute if score #zs room matches 3 run fill -16 201 -8 -15 201 -7 minecraft:tuff
execute if score #zs room matches 3 run fill -15 201 -6 -15 201 -4 minecraft:tuff
execute if score #zs room matches 3 run fill -16 201 -5 -16 201 -3 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -3 -17 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -2 -19 201 -2 minecraft:tuff
execute if score #zs room matches 3 run fill 2 201 -19 3 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 2 202 -19 3 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -18 8 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 4 202 -18 8 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -16 1 201 -16 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 0 202 -16 1 202 -16 minecraft:tuff
execute if score #zs room matches 3 run fill 5 201 -15 5 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill 5 202 -15 5 202 -15 minecraft:tuff
execute if score #zs room matches 3 run fill -19 201 -9 -19 201 -3 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -19 202 -9 -19 202 -3 minecraft:tuff
execute if score #zs room matches 3 run fill -18 201 -8 -17 201 -4 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -18 202 -8 -17 202 -4 minecraft:tuff
execute if score #zs room matches 3 run fill -16 201 -6 -16 201 -6 minecraft:cobbled_deepslate
execute if score #zs room matches 3 run fill -16 202 -6 -16 202 -6 minecraft:tuff
execute if score #zs room matches 3 run fill 4 201 -19 5 207 -19 minecraft:deepslate
execute if score #zs room matches 3 run fill 4 208 -19 5 208 -19 minecraft:tuff
execute if score #zs room matches 3 run fill -2 201 -19 1 207 -17 minecraft:stone
execute if score #zs room matches 3 run fill -2 208 -19 1 208 -17 minecraft:tuff
execute if score #zs room matches 3 run fill 6 201 -19 9 207 -19 minecraft:stone
execute if score #zs room matches 3 run fill 6 208 -19 9 208 -19 minecraft:tuff
execute if score #zs room matches 3 positioned -6 201 -19 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 3 positioned -19 203 -6 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 3 positioned 2 202 -15 run function rlk:room/prop/m_post
execute if score #zs room matches 3 positioned 6 201 -2 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 positioned 17 201 -7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 3 positioned 4 202 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -16 202 -12 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -8 201 -9 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned 4 201 -5 run function rlk:room/prop/m_pebble
execute if score #zs room matches 3 positioned -6 201 -3 run function rlk:room/prop/m_torch
execute if score #zs room matches 3 positioned -7 201 -8 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 3 run setblock 15 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock -2 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 3 run setblock 18 205 -6 minecraft:wall_torch[facing=west]
execute if score #zs room matches 3 run setblock 18 203 -19 minecraft:wall_torch[facing=west]
return 4
