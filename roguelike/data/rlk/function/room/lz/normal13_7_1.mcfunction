# 구역 건설 (normal13_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -56 -15 200 -55 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -6 200 -51 -2 200 -50 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 209 -44 -20 209 -44 minecraft:andesite
execute if score #zs room matches 2 run fill -20 208 -50 -20 209 -48 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 206 -53 -20 206 -51 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 206 -50 -20 207 -49 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -46 -20 202 -46 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 204 -57 -1 207 -53 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 201 -51 -1 202 -47 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 207 -45 -1 210 -45 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -1 203 -50 -1 204 -48 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 209 -48 -1 210 -45 minecraft:andesite
execute if score #zs room matches 2 run fill -1 202 -52 -1 205 -49 minecraft:andesite
execute if score #zs room matches 2 run fill -12 201 -60 -10 201 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -3 202 -60 -1 204 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 209 -60 -5 210 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -9 206 -60 -7 209 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -19 207 -60 -18 209 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 -41 -15 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 209 -41 -4 210 -41 minecraft:copper_ore
execute if score #zs room matches 2 run fill -4 203 -41 -1 204 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 201 -41 -17 203 -41 minecraft:deepslate
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -43 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -59 -9 205 -59 minecraft:deepslate
execute if score #zs room matches 2 run fill -12 206 -59 -9 206 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -58 -13 205 -58 minecraft:deepslate
execute if score #zs room matches 2 run fill -14 206 -58 -13 206 -58 minecraft:tuff
execute if score #zs room matches 2 run fill -14 201 -59 -13 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -14 206 -59 -13 206 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -12 201 -58 -9 205 -58 minecraft:stone
execute if score #zs room matches 2 run fill -12 206 -58 -9 206 -58 minecraft:tuff
execute if score #zs room matches 2 positioned -19 202 -47 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned -7 201 -47 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock -2 203 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -4 203 -59 minecraft:wall_torch[facing=south]
return 3
