# 구역 건설 (boss1_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 5 run fill -35 200 -27 -34 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -10 200 -10 -7 200 -7 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -6 200 -21 -4 200 -18 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 -38 -9 200 -35 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -38 200 -5 -35 200 -3 minecraft:gravel
execute if score #zs room matches 5 run fill -25 200 -5 -21 200 -2 minecraft:gravel
execute if score #zs room matches 5 run fill -13 200 -29 -9 200 -26 minecraft:rooted_dirt
execute if score #zs room matches 5 run fill -8 200 -24 -5 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -40 203 -38 -40 203 -34 minecraft:andesite
execute if score #zs room matches 5 run fill -40 205 -38 -40 205 -35 minecraft:andesite
execute if score #zs room matches 5 run fill -40 203 -37 -40 203 -36 minecraft:tuff
execute if score #zs room matches 5 run fill -40 203 -38 -40 206 -35 minecraft:andesite
execute if score #zs room matches 5 run fill -40 203 -37 -40 206 -32 minecraft:tuff
execute if score #zs room matches 5 run fill -33 210 -40 -32 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -38 205 -40 -38 207 -40 minecraft:tuff
execute if score #zs room matches 5 run fill -32 209 -40 -30 210 -40 minecraft:andesite
execute if score #zs room matches 5 run fill -40 204 -19 -40 207 -18 minecraft:andesite
execute if score #zs room matches 5 run fill -40 204 -16 -40 204 -15 minecraft:moss_block
execute if score #zs room matches 5 run fill -40 205 -19 -40 206 -14 minecraft:cobblestone
execute if score #zs room matches 5 run fill -35 210 -1 -31 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -26 210 -1 -22 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -36 203 -1 -35 206 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -32 210 -1 -32 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -35 -1 207 -34 minecraft:cobblestone
execute if score #zs room matches 5 run fill -1 206 -27 -1 206 -27 minecraft:tuff
execute if score #zs room matches 5 run fill -1 209 -26 -1 210 -25 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 205 -35 -1 205 -33 minecraft:tuff
execute if score #zs room matches 5 run fill -9 209 -40 -6 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -17 209 -40 -13 210 -40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 208 -40 -12 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 210 -20 -1 210 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -1 204 -9 -1 206 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -1 207 -11 -1 210 -7 minecraft:mossy_cobblestone
execute if score #zs room matches 5 run fill -1 210 -17 -1 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 5 run fill -1 207 -10 -1 208 -9 minecraft:andesite
execute if score #zs room matches 5 run fill -17 201 -1 -13 204 -1 minecraft:andesite
execute if score #zs room matches 5 run fill -11 207 -1 -7 208 -1 minecraft:moss_block
execute if score #zs room matches 5 run fill -20 210 -1 -20 210 -1 minecraft:oak_leaves[persistent=true]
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
execute if score #zs room matches 5 positioned -14 201 -17 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -6 201 -29 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -25 201 -26 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -6 201 -37 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -2 201 -27 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -35 201 -30 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -6 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -12 201 -36 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -7 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -33 201 -27 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -34 201 -11 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -26 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -27 201 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -32 201 -13 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -12 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -12 201 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 5 positioned -9 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -13 201 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -29 201 -20 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -2 201 -24 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -14 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -12 201 -34 run function rlk:room/prop/p_litter
execute if score #zs room matches 5 positioned -15 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -21 201 -6 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -12 201 -32 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 5 positioned -16 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -32 201 -8 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -13 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -21 201 -4 run function rlk:room/prop/p_grass
return 6
