# 구역 건설 (levelup6_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -24 11 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 4 200 -26 5 200 -24 minecraft:gravel
execute if score #zs room matches 2 run fill 0 210 -34 0 210 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 -29 0 208 -27 minecraft:granite
execute if score #zs room matches 2 run fill 0 210 -22 0 210 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 203 -27 0 205 -24 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 203 -31 0 204 -27 minecraft:andesite
execute if score #zs room matches 2 run fill 19 205 -29 19 206 -26 minecraft:tuff
execute if score #zs room matches 2 run fill 19 208 -37 19 210 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 203 -33 19 203 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -28 19 210 -23 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 204 -40 11 207 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 4 201 -40 6 202 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 11 201 -40 11 202 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 210 -40 16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 209 -40 16 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 203 -21 9 205 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 209 -21 11 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 3 203 -21 7 204 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 5 209 -21 10 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 210 -21 9 210 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 8 202 -21 10 205 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -39 2 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -39 9 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -37 5 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -35 8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -39 4 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -39 4 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -39 8 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 -39 8 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -38 5 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -38 5 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -37 6 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -37 6 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -36 7 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -36 7 202 -36 minecraft:podzol
execute if score #zs room matches 3 run fill 5 201 -39 7 202 -39 minecraft:dirt
execute if score #zs room matches 3 run fill 5 203 -39 7 203 -39 minecraft:podzol
execute if score #zs room matches 3 run fill 6 201 -38 7 202 -38 minecraft:dirt
execute if score #zs room matches 3 run fill 6 203 -38 7 203 -38 minecraft:podzol
execute if score #zs room matches 3 run fill 7 201 -37 7 202 -37 minecraft:dirt
execute if score #zs room matches 3 run fill 7 203 -37 7 203 -37 minecraft:podzol
execute if score #zs room matches 3 run fill 11 186 -40 16 199 -35 minecraft:stone
execute if score #zs room matches 3 run fill 12 186 -39 15 186 -36 minecraft:dirt
execute if score #zs room matches 3 run fill 12 187 -39 15 188 -36 minecraft:azalea_leaves[persistent=true]
execute if score #zs room matches 3 run fill 12 189 -39 15 201 -36 minecraft:air
execute if score #zs room matches 3 positioned 15 201 -27 run function rlk:room/prop/p_shrub_tree
execute if score #zs room matches 3 positioned 8 201 -31 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 15 201 -38 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 2 201 -30 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 9 201 -31 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 13 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 3 positioned 12 201 -31 run function rlk:room/prop/p_litter
execute if score #zs room matches 3 positioned 8 201 -33 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 3 positioned 6 203 -37 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned 4 201 -23 run function rlk:room/prop/p_dandelion
return 4
