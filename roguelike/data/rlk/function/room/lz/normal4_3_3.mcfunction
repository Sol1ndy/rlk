# 구역 건설 (normal4_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 0 -41 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 0 -41 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 0 -42 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 19 -42 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 1 -42 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 1 -42 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -46 200 5 -43 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -49 200 2 -46 200 3 minecraft:gravel
execute if score #zs room matches 2 run fill -45 200 2 -43 200 4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 210 7 -60 210 9 minecraft:andesite
execute if score #zs room matches 2 run fill -41 204 6 -41 205 11 minecraft:andesite
execute if score #zs room matches 2 run fill -41 201 12 -41 203 12 minecraft:tuff
execute if score #zs room matches 2 run fill -41 201 2 -41 201 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -50 210 0 -46 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -47 203 0 -43 203 0 minecraft:andesite
execute if score #zs room matches 2 run fill -59 201 0 -54 201 0 minecraft:andesite
execute if score #zs room matches 2 run fill -49 203 0 -44 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -54 201 19 -49 203 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -58 209 19 -58 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 201 19 -60 201 19 minecraft:andesite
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
execute if score #zs room matches 2 run fill -59 201 10 -59 206 11 minecraft:andesite
execute if score #zs room matches 2 run fill -59 207 10 -59 207 11 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 12 -59 206 13 minecraft:stone
execute if score #zs room matches 2 run fill -59 207 12 -59 207 13 minecraft:podzol
execute if score #zs room matches 2 positioned -57 202 15 run function rlk:room/prop/p_fence_z
execute if score #zs room matches 2 positioned -52 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -56 202 13 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -47 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -57 202 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -52 201 1 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -54 201 2 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -51 201 7 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -46 201 13 run function rlk:room/prop/p_wildflower
return 3
