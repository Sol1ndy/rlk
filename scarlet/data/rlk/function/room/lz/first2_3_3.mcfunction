# 구역 건설 (first2_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -50 200 -17 -48 200 -16 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 200 -6 -53 200 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 209 -20 -60 210 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -16 minecraft:granite
execute if score #zs room matches 2 run fill -60 202 -5 -60 204 -3 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 206 -19 -41 209 -16 minecraft:andesite
execute if score #zs room matches 2 run fill -41 209 -16 -41 210 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 202 -18 -41 203 -17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -53 205 -20 -53 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -58 205 -20 -54 205 -20 minecraft:tuff
execute if score #zs room matches 2 run fill -44 205 -20 -42 207 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -44 210 -20 -43 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -52 204 -20 -52 206 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -49 202 -20 -48 202 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -52 209 -1 -51 209 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -41 204 -1 -41 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -57 203 -1 -57 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 201 -19 -56 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -18 -55 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -17 -56 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -17 -54 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -53 201 -15 -53 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -14 -56 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -58 201 -13 -58 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -10 -59 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -7 -42 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -6 -43 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -5 -44 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -17 -57 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -17 -57 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -16 -56 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -16 -56 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -14 -58 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -14 -58 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -13 -59 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -13 -59 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -5 -42 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -5 -42 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -18 -42 206 -18 minecraft:andesite
execute if score #zs room matches 2 run fill -44 207 -18 -42 207 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -19 -42 206 -19 minecraft:stone
execute if score #zs room matches 2 run fill -44 207 -19 -42 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned -55 201 -19 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned -59 203 -12 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -47 201 -11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -54 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -43 201 -11 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -55 202 -17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -54 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -48 201 -16 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -53 202 -15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -43 203 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -43 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -42 208 -19 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -42 208 -18 minecraft:azalea_leaves[persistent=true] keep
return 3
