# 구역 건설 (normal10_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 -44 -6 200 -43 minecraft:gravel
execute if score #zs room matches 2 run fill -7 200 -59 -5 200 -58 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -49 -20 204 -46 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -60 -20 205 -56 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 203 -46 -20 206 -41 minecraft:iron_ore
execute if score #zs room matches 2 run fill -20 201 -54 -20 203 -54 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 -58 -20 203 -54 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -20 209 -56 -20 210 -52 minecraft:iron_ore
execute if score #zs room matches 2 run fill -1 203 -45 -1 203 -43 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 204 -54 -1 205 -51 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 207 -58 -1 209 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -56 -1 202 -53 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 207 -50 -1 208 -47 minecraft:andesite
execute if score #zs room matches 2 run fill -19 209 -60 -19 210 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -16 202 -60 -14 205 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -9 209 -60 -6 210 -60 minecraft:coal_ore
execute if score #zs room matches 2 run fill -8 206 -41 -5 208 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -4 203 -41 -4 204 -41 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -6 203 -41 -4 205 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -13 206 -41 -13 206 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -6 210 -41 -5 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:tuff
execute if score #zs room matches 2 positioned -17 203 -55 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -4 201 -57 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -11 201 -59 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -8 201 -44 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -7 201 -52 run function rlk:room/prop/m_torch
execute if score #zs room matches 2 run setblock -19 204 -59 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -10 203 -59 minecraft:wall_torch[facing=south]
return 3
