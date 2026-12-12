# 구역 건설 (normal11_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -31 200 24 -30 200 27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -29 200 30 -26 200 32 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 26 -40 210 31 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 22 -40 210 26 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 35 -40 210 38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 30 -21 207 35 minecraft:granite
execute if score #zs room matches 2 run fill -21 209 21 -21 210 24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 37 -21 210 37 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 35 -21 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 204 20 -26 207 20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -31 210 20 -28 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 209 20 -24 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -34 210 20 -32 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 205 20 -26 208 20 minecraft:tuff
execute if score #zs room matches 2 run fill -37 209 39 -34 209 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 208 39 -28 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -25 210 39 -23 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -29 201 35 -27 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 36 -22 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 38 -30 206 38 minecraft:stone
execute if score #zs room matches 2 run fill -34 207 38 -30 207 38 minecraft:podzol
execute if score #zs room matches 2 positioned -37 201 26 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -25 202 36 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -39 201 33 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned -28 201 22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -22 201 29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -36 201 31 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 201 24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -22 201 29 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -22 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -35 201 34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -34 201 21 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -33 208 38 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -32 208 38 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -30 208 38 minecraft:azalea_leaves[persistent=true] keep
return 3
