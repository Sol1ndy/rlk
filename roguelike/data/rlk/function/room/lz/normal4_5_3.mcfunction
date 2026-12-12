# 구역 건설 (normal4_5, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 39 -42 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 21 -42 208 38 minecraft:air
execute if score #zs room matches 2 run fill -59 209 21 -42 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -59 200 28 -58 200 31 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -52 200 21 -49 200 22 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -60 208 31 -60 210 31 minecraft:andesite
execute if score #zs room matches 2 run fill -60 203 27 -60 205 30 minecraft:tuff
execute if score #zs room matches 2 run fill -60 209 29 -60 209 30 minecraft:andesite
execute if score #zs room matches 2 run fill -60 204 22 -60 205 22 minecraft:granite
execute if score #zs room matches 2 run fill -41 210 25 -41 210 29 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 204 32 -41 204 34 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 209 21 -41 210 23 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 205 20 -52 206 20 minecraft:andesite
execute if score #zs room matches 2 run fill -53 207 20 -50 209 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -46 202 39 -42 203 39 minecraft:tuff
execute if score #zs room matches 2 run fill -50 210 39 -46 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -59 202 39 -58 205 39 minecraft:andesite
execute if score #zs room matches 2 run fill -48 206 39 -45 206 39 minecraft:mossy_cobblestone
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
execute if score #zs room matches 2 positioned -57 201 28 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 2 positioned -45 202 35 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -57 201 24 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -53 201 38 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned -45 202 27 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -46 201 25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -52 201 23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -56 203 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -48 201 34 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -48 201 28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -55 201 21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -50 201 38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -52 201 30 run function rlk:room/prop/p_litter
return 3
