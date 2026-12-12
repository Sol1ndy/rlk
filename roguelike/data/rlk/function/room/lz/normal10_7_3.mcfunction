# 구역 건설 (normal10_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -16 200 -49 -13 200 -47 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -5 200 -59 -4 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -3 200 -51 -2 200 -48 minecraft:gravel
execute if score #zs room matches 2 run fill -20 204 -50 -20 207 -48 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -50 -20 210 -46 minecraft:tuff
execute if score #zs room matches 2 run fill -20 203 -60 -20 204 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -60 -20 201 -59 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 208 -55 -1 210 -51 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -50 -1 207 -45 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -58 -1 205 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 -43 -1 202 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 210 -60 -10 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -60 -12 201 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 -60 -8 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 201 -41 -5 201 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 204 -41 -8 207 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -9 210 -41 -5 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -4 201 -44 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -19 203 -45 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -6 201 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -5 201 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -43 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -18 203 -56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -16 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -50 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -3 201 -55 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -12 201 -57 run function rlk:room/prop/p_wildflower
return 3
