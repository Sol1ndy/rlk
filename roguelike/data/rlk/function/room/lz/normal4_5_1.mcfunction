# 구역 건설 (normal4_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 27 -50 200 28 minecraft:gravel
execute if score #zs room matches 2 run fill -51 200 30 -49 200 32 minecraft:deepslate
execute if score #zs room matches 2 run fill -55 200 28 -52 200 31 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -50 200 24 -47 200 27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 210 28 -60 210 28 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -60 207 27 -60 210 29 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 209 20 -41 209 20 minecraft:copper_ore
execute if score #zs room matches 2 run fill -41 206 27 -41 208 28 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -41 208 31 -41 209 33 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 204 22 -41 205 24 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 207 29 -41 208 29 minecraft:deepslate
execute if score #zs room matches 2 run fill -46 206 20 -43 208 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -54 208 20 -54 208 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -55 206 20 -50 206 20 minecraft:andesite
execute if score #zs room matches 2 run fill -46 202 20 -41 203 20 minecraft:andesite
execute if score #zs room matches 2 run fill -45 205 20 -41 207 20 minecraft:coal_ore
execute if score #zs room matches 2 run fill -53 204 39 -49 207 39 minecraft:andesite
execute if score #zs room matches 2 run fill -56 208 39 -53 210 39 minecraft:tuff
execute if score #zs room matches 2 run fill -57 207 39 -53 207 39 minecraft:copper_ore
execute if score #zs room matches 2 run fill -57 205 39 -56 205 39 minecraft:andesite
execute if score #zs room matches 2 run fill -58 204 39 -54 207 39 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -44 201 24 -42 201 25 minecraft:tuff
execute if score #zs room matches 2 run fill -45 201 26 -45 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 26 -42 201 26 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 33 -57 201 33 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 34 -56 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 34 -42 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 35 -55 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill -49 201 35 -46 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 35 -43 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 36 -55 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -48 201 36 -46 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 26 -43 201 34 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -44 202 26 -43 202 34 minecraft:tuff
execute if score #zs room matches 2 run fill -42 201 27 -42 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -42 202 27 -42 202 33 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 34 -58 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 34 -58 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 35 -57 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 35 -57 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -56 201 36 -56 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -56 202 36 -56 202 38 minecraft:tuff
execute if score #zs room matches 2 positioned -44 203 34 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned -48 201 38 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 2 positioned -59 203 35 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -56 201 29 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -42 202 24 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -59 203 26 minecraft:wall_torch[facing=east]
execute if score #zs room matches 2 run setblock -56 203 21 minecraft:wall_torch[facing=south]
return 3
