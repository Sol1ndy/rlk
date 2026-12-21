# 구역 건설 (normal29_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -23 200 -24 -22 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -34 200 -37 -30 200 -35 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -29 200 -30 -27 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 210 -37 -40 210 -34 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 -29 -40 210 -25 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 204 -37 -40 204 -32 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 206 -35 -40 207 -35 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -27 -21 202 -26 minecraft:andesite
execute if score #zs room matches 2 run fill -21 210 -38 -21 210 -38 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 202 -40 -21 202 -39 minecraft:andesite
execute if score #zs room matches 2 run fill -21 205 -37 -21 205 -36 minecraft:tuff
execute if score #zs room matches 2 run fill -38 202 -40 -37 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -37 202 -40 -37 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -39 210 -40 -39 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -35 209 -40 -35 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 209 -40 -32 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 208 -21 -24 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -39 206 -21 -35 208 -21 minecraft:granite
execute if score #zs room matches 2 run fill -40 208 -21 -38 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -24 210 -21 -22 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 201 -21 -26 201 -21 minecraft:granite
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -36 201 -34 -35 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -33 -37 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -32 -38 201 -32 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -32 -35 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -31 -39 201 -30 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -27 -36 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -26 -37 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -32 -36 201 -31 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -32 -36 202 -31 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 -31 -38 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 -31 -38 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -30 -36 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -30 -36 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -29 -39 201 -29 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 -29 -39 202 -29 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -27 -37 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -27 -37 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -30 -37 202 -28 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 -30 -37 203 -28 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -28 -39 206 -27 minecraft:andesite
execute if score #zs room matches 2 run fill -39 207 -28 -39 207 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -26 -39 206 -24 minecraft:stone
execute if score #zs room matches 2 run fill -39 207 -26 -39 207 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -23 201 -34 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -35 202 -32 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -24 201 -26 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned -32 201 -30 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -25 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -28 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -28 201 -32 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -29 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -35 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -32 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -39 208 -28 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 208 -27 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 208 -26 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -39 208 -25 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -39 208 -24 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned -25 201 -28 run function rlk:room/prop/p_oak
execute if score #zs room matches 3 positioned -24 201 -36 run function rlk:room/prop/p_oak
return 3
