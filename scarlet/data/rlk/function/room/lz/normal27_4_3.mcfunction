# 구역 건설 (normal27_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 23 200 -24 24 200 -22 minecraft:moss_block
execute if score #zs room matches 2 run fill 27 200 -31 28 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 29 200 -31 32 200 -30 minecraft:gravel
execute if score #zs room matches 2 run fill 20 201 -27 20 204 -24 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -28 20 210 -26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 202 -39 20 203 -37 minecraft:tuff
execute if score #zs room matches 2 run fill 20 208 -30 20 210 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 206 -23 20 209 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 39 209 -25 39 210 -22 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -22 39 210 -22 minecraft:andesite
execute if score #zs room matches 2 run fill 39 201 -37 39 201 -36 minecraft:andesite
execute if score #zs room matches 2 run fill 39 206 -37 39 209 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill 22 204 -40 25 207 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 37 207 -40 37 210 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 24 202 -40 25 204 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 31 210 -40 31 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 36 209 -40 38 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 201 -40 35 202 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 36 203 -21 37 204 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 30 208 -21 31 209 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 23 208 -21 28 208 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 23 209 -21 27 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 32 209 -21 34 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 30 203 -36 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 21 201 -22 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 33 201 -23 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 23 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 34 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 30 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 24 201 -29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 30 201 -28 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 27 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 34 201 -32 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 29 203 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 28 201 -33 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 24 201 -24 run function rlk:room/prop/p_birch
execute if score #zs room matches 3 positioned 31 201 -25 run function rlk:room/prop/p_birch
return 3
