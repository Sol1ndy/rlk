# 구역 건설 (levelup2_7, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -58 200 26 -55 200 27 minecraft:deepslate
execute if score #zs room matches 2 run fill -56 200 25 -54 200 28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 201 20 -60 201 25 minecraft:andesite
execute if score #zs room matches 2 run fill -60 201 25 -60 203 29 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 208 26 -60 210 27 minecraft:coal_ore
execute if score #zs room matches 2 run fill -41 209 31 -41 210 36 minecraft:tuff
execute if score #zs room matches 2 run fill -41 209 20 -41 210 21 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -41 201 36 -41 202 38 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 202 31 -41 203 32 minecraft:deepslate
execute if score #zs room matches 2 run fill -48 203 20 -47 205 20 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 207 20 -56 208 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -58 203 20 -55 203 20 minecraft:spruce_planks
execute if score #zs room matches 2 run fill -54 206 20 -49 208 20 minecraft:andesite
execute if score #zs room matches 2 run fill -58 203 39 -58 203 39 minecraft:deepslate
execute if score #zs room matches 2 run fill -55 201 39 -54 201 39 minecraft:deepslate
execute if score #zs room matches 2 run fill -53 209 39 -48 210 39 minecraft:deepslate
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -59 201 30 -58 201 31 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 32 -58 201 33 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 34 -55 201 34 minecraft:tuff
execute if score #zs room matches 2 run fill -55 201 35 -54 201 37 minecraft:tuff
execute if score #zs room matches 2 run fill -50 201 35 -46 201 35 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 36 -50 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -46 201 36 -45 201 36 minecraft:tuff
execute if score #zs room matches 2 run fill -51 201 37 -51 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -45 201 37 -45 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -52 201 38 -52 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -44 201 38 -44 201 38 minecraft:tuff
execute if score #zs room matches 2 run fill -59 201 32 -59 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -59 202 32 -59 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -58 201 34 -58 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -58 202 34 -58 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 35 -56 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -57 202 35 -56 202 37 minecraft:tuff
execute if score #zs room matches 2 run fill -49 201 36 -47 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -49 202 36 -47 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -50 201 37 -50 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -50 202 37 -50 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -46 201 37 -46 201 38 minecraft:cobbled_deepslate
execute if score #zs room matches 2 run fill -46 202 37 -46 202 38 minecraft:tuff
execute if score #zs room matches 2 run fill -57 201 38 -55 207 38 minecraft:deepslate
execute if score #zs room matches 2 run fill -57 208 38 -55 208 38 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 38 -54 207 38 minecraft:stone
execute if score #zs room matches 2 run fill -54 208 38 -54 208 38 minecraft:tuff
execute if score #zs room matches 2 positioned -50 202 35 run function rlk:room/prop/m_work
execute if score #zs room matches 2 positioned -46 203 38 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 2 positioned -52 201 21 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 2 positioned -56 201 30 run function rlk:room/prop/m_pebble
execute if score #zs room matches 2 run setblock -47 203 21 minecraft:wall_torch[facing=south]
execute if score #zs room matches 2 run setblock -59 203 21 minecraft:wall_torch[facing=south]
return 3
