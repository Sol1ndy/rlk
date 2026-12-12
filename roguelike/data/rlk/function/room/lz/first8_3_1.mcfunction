# 구역 건설 (first8_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -41 38 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -59 38 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -59 38 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 26 200 -52 29 200 -50 minecraft:deepslate
execute if score #zs room matches 2 run fill 33 200 -48 37 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 23 200 -49 26 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 20 208 -51 20 210 -46 minecraft:deepslate
execute if score #zs room matches 2 run fill 20 201 -54 20 203 -49 minecraft:andesite
execute if score #zs room matches 2 run fill 39 208 -48 39 210 -44 minecraft:andesite
execute if score #zs room matches 2 run fill 39 202 -50 39 202 -49 minecraft:coal_ore
execute if score #zs room matches 2 run fill 36 201 -60 39 202 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill 33 209 -60 35 210 -60 minecraft:deepslate
execute if score #zs room matches 2 run fill 31 210 -60 32 210 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 24 210 -41 26 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 20 204 -41 25 205 -41 minecraft:andesite
execute if score #zs room matches 2 run fill 26 206 -41 29 206 -41 minecraft:coal_ore
execute if score #zs room matches 2 run fill 22 206 -41 27 207 -41 minecraft:tuff
execute if score #zs room matches 2 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -41 38 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -59 38 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 26 201 -59 27 201 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 27 201 -56 27 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -55 34 201 -55 minecraft:tuff
execute if score #zs room matches 2 run fill 38 201 -55 38 201 -52 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -54 37 201 -54 minecraft:tuff
execute if score #zs room matches 2 run fill 28 201 -59 28 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 28 202 -59 28 202 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 37 201 -59 38 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 37 202 -59 38 202 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -56 34 201 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 29 202 -56 34 202 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -55 37 201 -55 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 202 -55 37 202 -55 minecraft:tuff
execute if score #zs room matches 2 run fill 35 201 -59 36 202 -56 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill 35 203 -59 36 203 -56 minecraft:tuff
execute if score #zs room matches 2 run fill 30 201 -59 32 207 -57 minecraft:deepslate
execute if score #zs room matches 2 run fill 30 208 -59 32 208 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 29 201 -59 29 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill 29 208 -59 29 208 -57 minecraft:tuff
execute if score #zs room matches 2 run fill 33 201 -59 34 207 -57 minecraft:stone
execute if score #zs room matches 2 run fill 33 208 -59 34 208 -57 minecraft:tuff
execute if score #zs room matches 2 positioned 26 201 -45 run function rlk:room/prop/m_post
execute if score #zs room matches 2 positioned 23 201 -57 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned 26 201 -46 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 positioned 30 201 -49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned 27 201 -48 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 run setblock 38 205 -57 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock 38 203 -47 minecraft:wall_torch[facing=west]
return 3
