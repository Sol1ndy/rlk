# 구역 건설 (boss0_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -40 -21 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -40 -40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -40 -21 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -39 -21 208 -21 minecraft:air
execute if score #zs room matches 1 run fill -39 209 -39 -21 209 -21 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 2 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -1 -21 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -20 -21 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -20 -21 209 -2 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 3 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 3 run fill -20 201 -39 -2 208 -21 minecraft:air
execute if score #zs room matches 3 run fill -20 209 -39 -2 209 -21 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 4 run fill -1 201 -20 -1 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 -20 -2 208 -2 minecraft:air
execute if score #zs room matches 4 run fill -20 209 -20 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -30 200 -39 -27 200 -36 minecraft:moss_block
execute if score #zs room matches 5 run fill -34 200 -30 -31 200 -29 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -38 200 -9 -37 200 -8 minecraft:gravel
execute if score #zs room matches 5 run fill -14 200 -24 -10 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -26 200 -20 -25 200 -18 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -35 200 -33 -33 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -34 200 -10 -33 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -23 200 -33 -21 200 -31 minecraft:gravel
execute if score #zs room matches 5 run fill -14 200 -32 -11 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -38 200 -16 -37 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -35 200 -30 -33 200 -28 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -16 200 -39 -14 200 -37 minecraft:moss_block
execute if score #zs room matches 5 run fill -22 200 -20 -18 200 -18 minecraft:gravel
execute if score #zs room matches 5 run fill -9 200 -32 -8 200 -30 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -40 209 -33 -40 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 207 -33 -40 209 -30 minecraft:andesite
execute if score #zs room matches 5 run fill -40 203 -28 -40 205 -26 minecraft:andesite
execute if score #zs room matches 5 run fill -40 209 -38 -40 210 -33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 210 -34 -40 210 -31 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 208 -36 -40 208 -35 minecraft:moss_block
execute if score #zs room matches 5 run fill -30 209 -40 -28 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -28 205 -40 -25 206 -40 minecraft:moss_block
execute if score #zs room matches 5 run fill -29 204 -40 -28 205 -40 minecraft:granite
execute if score #zs room matches 5 run fill -40 208 -2 -40 210 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -20 -40 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -40 209 -8 -40 210 -3 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 204 -15 -40 206 -10 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 209 -8 -40 209 -8 minecraft:cobblestone
execute if score #zs room matches 5 run fill -38 204 -1 -38 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -38 203 -1 -38 203 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -32 203 -1 -32 204 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -38 210 -1 -35 210 -1 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 205 -38 -1 206 -36 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 208 -27 -1 210 -23 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 -34 -1 210 -30 minecraft:cobblestone
execute if score #zs room matches 5 run fill -15 208 -40 -14 209 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -17 202 -40 -12 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -17 209 -40 -16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 201 -15 -1 203 -10 minecraft:andesite
execute if score #zs room matches 5 run fill -1 209 -18 -1 210 -16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 202 -19 -1 203 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 205 -7 -1 207 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 205 -20 -1 206 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -8 207 -1 -4 208 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -10 201 -1 -6 203 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -9 203 -1 -5 205 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 210 -40 -40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -40 -21 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -39 -21 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -1 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -39 210 -20 -21 210 -2 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -39 -2 210 -21 minecraft:air
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -20 210 -20 -2 210 -2 minecraft:air
execute if score #zs room matches 5 positioned -21 201 -6 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -20 201 -38 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -9 201 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -17 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -13 201 -26 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -14 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -18 201 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -20 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -35 201 -32 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -38 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -29 201 -29 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -6 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -12 201 -15 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -9 201 -18 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -27 201 -24 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -35 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -26 201 -21 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -4 201 -16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -9 201 -39 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -27 201 -9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -12 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -37 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -8 201 -38 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -4 201 -21 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -7 201 -2 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -37 201 -26 run function rlk:room/prop/p_litter
return 6
