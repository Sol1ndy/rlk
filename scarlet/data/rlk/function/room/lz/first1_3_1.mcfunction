# 구역 건설 (first1_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 -46 -11 200 -45 minecraft:deepslate
execute if score #zs room matches 2 run fill -11 200 -44 -8 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 207 -59 -20 210 -57 minecraft:tuff
execute if score #zs room matches 2 run fill -20 206 -51 -20 208 -46 minecraft:tuff
execute if score #zs room matches 2 run fill -20 206 -56 -20 208 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -20 207 -54 -20 207 -49 minecraft:copper_ore
execute if score #zs room matches 2 run fill -20 202 -46 -20 204 -42 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 207 -56 -1 208 -54 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -51 -1 210 -48 minecraft:copper_ore
execute if score #zs room matches 2 run fill -1 202 -50 -1 202 -47 minecraft:coal_ore
execute if score #zs room matches 2 run fill -1 210 -53 -1 210 -49 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -55 -1 203 -53 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -48 -1 210 -43 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 206 -60 -19 209 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 208 -60 -14 209 -60 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -14 202 -60 -10 202 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill -8 208 -41 -8 208 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 204 -41 -5 207 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -41 -3 203 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -41 -2 203 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -18 210 -41 -13 210 -41 minecraft:coal_ore
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -9 201 -59 -9 201 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -56 -8 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -55 -6 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -54 -2 201 -54 minecraft:tuff
execute if score #zs room matches 2 run fill -18 201 -45 -17 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -19 201 -44 -19 201 -42 minecraft:tuff
execute if score #zs room matches 2 run fill -8 201 -59 -8 201 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -8 202 -59 -8 202 -57 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -58 -7 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -7 202 -58 -7 202 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -3 201 -56 -2 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -3 202 -56 -2 202 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -5 201 -55 -4 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -5 202 -55 -4 202 -55 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -59 -2 202 -59 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -7 203 -59 -2 203 -59 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -58 -2 202 -58 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -6 203 -58 -2 203 -58 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -57 -2 202 -57 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 203 -57 -2 203 -57 minecraft:tuff
execute if score #zs room matches 2 run fill -4 201 -56 -4 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -4 203 -56 -4 203 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -56 -5 207 -56 minecraft:deepslate
execute if score #zs room matches 2 run fill -6 208 -56 -5 208 -56 minecraft:tuff
execute if score #zs room matches 2 run fill -6 201 -57 -5 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill -6 208 -57 -5 208 -57 minecraft:tuff
execute if score #zs room matches 2 positioned -12 201 -55 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -2 201 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -4 201 -49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -19 203 -52 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -19 203 -46 minecraft:wall_torch[facing=east]
return 3
