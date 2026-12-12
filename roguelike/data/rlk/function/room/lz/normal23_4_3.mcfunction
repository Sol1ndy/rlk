# 구역 건설 (normal23_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -40 -21 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -22 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -21 -22 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -39 -22 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -39 -22 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -30 200 -28 -27 200 -25 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -31 200 -32 -28 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -39 200 -28 -38 200 -27 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 204 -33 -40 207 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 205 -25 -40 208 -22 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 207 -37 -40 210 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 201 -29 -40 202 -25 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 209 -21 -21 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -21 210 -30 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 206 -23 -21 208 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 -28 -21 204 -23 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -21 209 -34 -21 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 -30 -21 210 -28 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -27 204 -40 -26 204 -40 minecraft:granite
execute if score #zs room matches 2 run fill -40 210 -40 -39 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill -29 207 -40 -26 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -27 207 -40 -22 210 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -30 203 -40 -25 204 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -29 210 -40 -25 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -32 209 -21 -29 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 210 -21 -30 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 203 -21 -29 205 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill -27 208 -21 -23 210 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -40 -21 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -40 -22 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -21 -22 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -39 -22 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -24 201 -36 -23 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -35 -22 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 -34 -25 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -26 -24 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -24 -22 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -23 -23 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -34 -23 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 -34 -23 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 -33 -22 201 -25 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 -33 -22 202 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -26 -23 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -26 -23 202 -24 minecraft:podzol
execute if score #zs room matches 2 positioned -22 203 -28 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -24 203 -33 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -24 201 -37 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -24 202 -35 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -36 201 -35 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -25 202 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -24 203 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -25 201 -24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -30 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -31 201 -25 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -26 201 -31 run function rlk:room/prop/p_wildflower
return 3
