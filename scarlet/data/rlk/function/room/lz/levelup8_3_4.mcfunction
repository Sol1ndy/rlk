# 구역 건설 (levelup8_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -57 200 -5 -53 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -57 200 -15 -56 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -60 201 -5 -60 204 -3 minecraft:calcite
execute if score #zs room matches 2 run fill -60 210 -3 -60 210 -2 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 209 -14 -60 210 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 202 -11 -60 205 -7 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 209 -9 -41 210 -7 minecraft:calcite
execute if score #zs room matches 2 run fill -41 204 -19 -41 206 -17 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 -11 -41 210 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -41 205 -14 -41 207 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -57 201 -20 -57 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -46 207 -20 -45 209 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -51 210 -20 -51 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 201 -20 -53 201 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -51 210 -20 -47 210 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -47 210 -1 -42 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -50 202 -1 -46 202 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -50 209 -1 -48 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -54 206 -1 -52 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -5 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -57 201 -12 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -57 201 -7 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned -55 201 -8 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -55 201 -14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -47 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -55 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -46 201 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -45 201 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -42 201 -18 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -49 201 -5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -53 201 -10 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -44 201 -11 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -58 201 -19 run function rlk:room/prop/i_petal
return 3
