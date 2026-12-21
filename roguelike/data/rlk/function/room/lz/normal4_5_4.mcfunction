# 구역 건설 (normal4_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -57 200 26 -55 200 27 minecraft:gravel
execute if score #zs room matches 2 run fill -54 200 27 -52 200 28 minecraft:packed_mud
execute if score #zs room matches 2 run fill -53 200 24 -52 200 25 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -53 200 28 -50 200 31 minecraft:packed_mud
execute if score #zs room matches 2 run fill -60 210 24 -60 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 209 21 -60 210 24 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 210 26 -60 210 28 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 203 21 -60 203 23 minecraft:tuff
execute if score #zs room matches 2 run fill -41 201 24 -41 210 24 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -52 210 20 -49 210 20 minecraft:calcite
execute if score #zs room matches 2 run fill -52 210 20 -50 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -46 206 20 -45 207 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -59 209 39 -57 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -44 201 39 -44 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -52 206 39 -47 206 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 203 39 -57 205 39 minecraft:calcite
execute if score #zs room matches 2 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 39 -42 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 21 -42 210 38 minecraft:air
execute if score #zs room matches 2 run fill -44 201 24 -42 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 26 -45 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 26 -42 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 33 -57 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 34 -56 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 34 -42 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 35 -55 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -49 201 35 -46 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 35 -43 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 36 -55 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 36 -46 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 26 -43 201 34 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 26 -43 202 34 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 27 -42 201 33 minecraft:dirt
execute if score #zs room matches 2 run fill -42 202 27 -42 202 33 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 34 -58 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 34 -58 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 35 -57 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -57 202 35 -57 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 36 -56 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 36 -56 202 38 minecraft:podzol
execute if score #zs room matches 2 positioned -55 201 27 run function rlk:room/prop/i_sakura
execute if score #zs room matches 2 positioned -59 201 23 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -52 201 38 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -46 202 35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -54 201 28 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -57 201 28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -53 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -59 203 35 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -46 201 27 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -50 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -53 201 25 run function rlk:room/prop/i_flower
return 3
