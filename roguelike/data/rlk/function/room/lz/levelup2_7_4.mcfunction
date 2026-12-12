# 구역 건설 (levelup2_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -58 200 21 -54 200 22 minecraft:moss_block
execute if score #zs room matches 2 run fill -57 200 25 -56 200 28 minecraft:packed_mud
execute if score #zs room matches 2 run fill -50 200 31 -46 200 34 minecraft:packed_mud
execute if score #zs room matches 2 run fill -60 207 25 -60 207 29 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 21 -60 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 201 27 -60 202 30 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 210 34 -60 210 37 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 201 34 -41 204 39 minecraft:tuff
execute if score #zs room matches 2 run fill -41 210 30 -41 210 32 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 203 35 -41 205 39 minecraft:tuff
execute if score #zs room matches 2 run fill -41 201 38 -41 210 38 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -57 201 20 -57 210 20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -50 204 39 -48 207 39 minecraft:tuff
execute if score #zs room matches 2 run fill -54 202 39 -54 204 39 minecraft:andesite
execute if score #zs room matches 2 run fill -47 202 39 -43 204 39 minecraft:tuff
execute if score #zs room matches 2 run fill -54 201 39 -53 202 39 minecraft:andesite
execute if score #zs room matches 2 run fill -49 209 39 -45 209 39 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -59 201 30 -58 201 31 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 32 -58 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 34 -55 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 35 -54 201 37 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 35 -46 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 36 -50 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 36 -45 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 37 -51 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 37 -45 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -52 201 38 -52 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 38 -44 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 32 -59 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 32 -59 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 34 -58 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -58 202 34 -58 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 35 -56 201 37 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 35 -56 202 37 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 36 -47 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -49 202 36 -47 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -50 201 37 -50 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -50 202 37 -50 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 37 -46 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -46 202 37 -46 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 38 -55 207 38 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -57 208 38 -55 208 38 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 38 -54 207 38 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -54 208 38 -54 208 38 minecraft:podzol
execute if score #zs room matches 2 positioned -57 201 23 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned -55 202 34 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -45 202 36 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -51 201 30 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -50 201 27 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -58 202 30 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -42 201 37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -51 201 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -45 201 29 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -57 209 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -56 209 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -54 209 38 minecraft:cherry_leaves[persistent=true] keep
return 3
