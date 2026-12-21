# 구역 건설 (normal4_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -52 200 4 -51 200 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 201 16 -60 203 19 minecraft:copper_ore
execute if score #zs room matches 2 run fill -60 210 12 -60 210 17 minecraft:iron_ore
execute if score #zs room matches 2 run fill -60 202 8 -60 203 10 minecraft:deepslate
execute if score #zs room matches 2 run fill -41 203 18 -41 204 18 minecraft:tuff
execute if score #zs room matches 2 run fill -41 209 7 -41 210 12 minecraft:andesite
execute if score #zs room matches 2 run fill -59 208 0 -56 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -46 202 0 -43 202 0 minecraft:tuff
execute if score #zs room matches 2 run fill -58 209 0 -53 210 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -50 208 19 -48 210 19 minecraft:coal_ore
execute if score #zs room matches 2 run fill -54 209 19 -54 209 19 minecraft:deepslate
execute if score #zs room matches 2 run fill -52 207 19 -50 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -43 210 19 -41 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill -59 202 19 -57 202 19 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -58 201 10 -56 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 11 -55 201 13 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 14 -57 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 16 -42 201 16 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 17 -44 201 18 minecraft:tuff
execute if score #zs room matches 2 run fill -43 201 17 -42 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -43 202 17 -42 202 18 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:deepslate
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:stone
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:tuff
execute if score #zs room matches 2 positioned -44 201 1 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 2 positioned -56 202 12 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 2 positioned -48 201 10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 2 positioned -47 201 18 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -43 201 6 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -42 205 17 minecraft:wall_torch[facing=west]
execute if score #zs room matches 2 run setblock -45 203 1 minecraft:wall_torch[facing=south]
return 3
