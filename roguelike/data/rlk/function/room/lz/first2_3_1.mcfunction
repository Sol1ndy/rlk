# 구역 건설 (first2_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -47 200 -5 -45 200 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill -50 200 -17 -49 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -48 200 -13 -44 200 -12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -47 200 -14 -44 200 -13 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 202 -6 -60 202 -4 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 202 -13 -60 202 -8 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 203 -9 -60 203 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 208 -17 -60 209 -12 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 206 -20 -41 208 -19 minecraft:tuff
execute if score #zs room matches 2 run fill -41 206 -16 -41 208 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -41 210 -3 -41 210 -2 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -41 201 -10 -41 201 -7 minecraft:cobblestone
execute if score #zs room matches 2 run fill -53 208 -20 -51 210 -20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -57 207 -20 -54 210 -20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -48 204 -20 -44 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -51 207 -1 -50 207 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -48 203 -1 -44 205 -1 minecraft:iron_ore
execute if score #zs room matches 2 run fill -56 201 -1 -56 202 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -59 203 -1 -54 206 -1 minecraft:copper_ore
execute if score #zs room matches 2 run fill -52 207 -1 -51 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -56 206 -1 -54 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -56 201 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 -18 -55 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -17 -56 201 -17 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 -17 -54 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -53 201 -15 -53 201 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 -14 -56 201 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 -13 -58 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -10 -59 201 -8 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 -7 -42 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -6 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -5 -44 201 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -17 -57 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -17 -57 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 -16 -56 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 -16 -56 202 -15 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -14 -58 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -14 -58 202 -14 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 -13 -59 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 -13 -59 202 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -43 201 -5 -42 201 -2 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -43 202 -5 -42 202 -2 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -18 -42 206 -18 minecraft:deepslate
execute if score #zs room matches 2 run fill -44 207 -18 -42 207 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 -19 -42 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -44 207 -19 -42 207 -19 minecraft:tuff
execute if score #zs room matches 2 positioned -50 201 -17 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -49 201 -4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -45 201 -7 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -46 201 -3 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -45 201 -3 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -54 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -42 203 -16 minecraft:wall_torch[facing=west]
return 3
