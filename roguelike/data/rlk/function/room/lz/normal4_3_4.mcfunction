# 구역 건설 (normal4_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 2 -52 200 4 minecraft:moss_block
execute if score #zs room matches 2 run fill -53 200 17 -52 200 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 200 3 -57 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 209 2 -60 210 2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 208 14 -60 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 201 13 -60 210 13 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -60 205 12 -60 206 15 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 8 -60 210 9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 7 -41 208 11 minecraft:calcite
execute if score #zs room matches 2 run fill -41 209 12 -41 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 206 3 -41 207 5 minecraft:andesite
execute if score #zs room matches 2 run fill -46 210 0 -43 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -51 201 0 -51 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -50 210 0 -50 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -50 206 0 -45 208 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -47 206 19 -46 208 19 minecraft:tuff
execute if score #zs room matches 2 run fill -46 201 19 -46 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -46 201 19 -46 202 19 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 19 -60 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -58 204 19 -57 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 0 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 0 -42 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 19 -42 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 1 -42 210 18 minecraft:air
execute if score #zs room matches 2 run fill -58 201 10 -56 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 11 -55 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 14 -57 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 16 -42 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 17 -44 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 17 -42 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 17 -42 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:podzol
execute if score #zs room matches 2 positioned -56 201 6 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -55 201 8 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned -59 202 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -52 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -52 201 12 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -54 201 1 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -49 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -52 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -46 201 16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock -59 208 11 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -59 208 12 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -59 208 13 minecraft:short_grass keep
return 3
