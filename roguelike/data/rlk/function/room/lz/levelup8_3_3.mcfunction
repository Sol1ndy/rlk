# 구역 건설 (levelup8_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -54 200 -18 -53 200 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 200 -18 -53 200 -17 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -54 200 -12 -50 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill -60 209 -13 -60 210 -9 minecraft:andesite
execute if score #zs room matches 2 run fill -60 206 -13 -60 209 -9 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -19 -60 210 -19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 204 -7 -60 204 -2 minecraft:andesite
execute if score #zs room matches 2 run fill -60 210 -18 -60 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 204 -17 -41 206 -17 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 209 -5 -41 210 -5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 202 -20 -41 204 -15 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 207 -7 -41 208 -5 minecraft:moss_block
execute if score #zs room matches 2 run fill -59 210 -20 -56 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -42 207 -20 -42 210 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -45 201 -20 -45 201 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -52 207 -1 -48 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -57 209 -1 -54 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -47 202 -1 -44 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill -48 203 -1 -44 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -56 207 -1 -53 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -48 210 -1 -45 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -5 -42 201 -2 minecraft:podzol
execute if score #zs room matches 2 positioned -57 201 -14 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 2 positioned -56 201 -10 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -44 202 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -50 201 -18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -45 201 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -43 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -42 201 -7 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -45 201 -16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -47 201 -3 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -55 201 -2 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned -55 201 -7 run function rlk:room/prop/p_oak_big
return 3
