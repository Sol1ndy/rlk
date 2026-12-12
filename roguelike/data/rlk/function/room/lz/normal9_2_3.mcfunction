# 구역 건설 (normal9_2, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -40 19 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -40 18 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -21 18 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -39 18 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -39 18 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 13 200 -25 17 200 -23 minecraft:moss_block
execute if score #zs room matches 2 run fill 12 200 -23 15 200 -22 minecraft:gravel
execute if score #zs room matches 2 run fill 0 210 -28 0 210 -24 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -30 0 210 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -30 0 210 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -39 0 210 -39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 207 -30 0 207 -25 minecraft:granite
execute if score #zs room matches 2 run fill 0 210 -38 0 210 -37 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 204 -34 19 205 -31 minecraft:tuff
execute if score #zs room matches 2 run fill 19 207 -38 19 208 -37 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 202 -29 19 203 -27 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 -35 19 210 -30 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 210 -34 19 210 -32 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 -37 19 210 -34 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 6 206 -40 7 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 1 201 -40 4 202 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 5 210 -40 5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 210 -40 5 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 202 -40 19 204 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 210 -40 18 210 -40 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 210 -21 7 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 209 -21 14 210 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -21 5 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 12 205 -21 15 205 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -40 18 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -21 18 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -39 18 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 2 201 -35 8 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -34 5 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -33 2 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -33 5 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -32 1 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -27 2 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -27 4 201 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -26 3 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -33 4 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -33 4 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 -32 2 201 -28 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 -32 2 202 -28 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -27 3 201 -27 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -27 3 202 -27 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -36 5 207 -36 minecraft:andesite
execute if score #zs room matches 2 run fill 5 208 -36 5 208 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -37 6 207 -37 minecraft:stone
execute if score #zs room matches 2 run fill 5 208 -37 6 208 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -36 6 207 -36 minecraft:stone
execute if score #zs room matches 2 run fill 6 208 -36 6 208 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 16 201 -24 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 1 201 -24 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 8 201 -27 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 5 201 -23 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 1 202 -32 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 -28 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 13 201 -29 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 5 209 -36 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 6 209 -37 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 3 positioned 12 201 -35 run function rlk:room/prop/p_birch
execute if score #zs room matches 3 positioned 15 201 -30 run function rlk:room/prop/p_birch
return 3
