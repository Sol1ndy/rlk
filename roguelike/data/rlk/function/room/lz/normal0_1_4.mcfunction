# 구역 건설 (normal0_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 15 8 200 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 200 11 11 200 14 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 200 13 12 200 16 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 203 0 0 205 1 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 13 0 210 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 8 0 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 18 0 205 18 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 5 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 9 19 208 10 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 11 19 203 11 minecraft:andesite
execute if score #zs room matches 2 run fill 19 206 5 19 206 6 minecraft:andesite
execute if score #zs room matches 2 run fill 10 201 0 12 201 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill 13 209 0 16 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 8 207 0 11 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 6 210 19 7 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 6 209 19 6 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 19 2 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 8 210 19 11 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 210 19 4 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 203 19 13 203 19 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 16 201 1 16 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 5 17 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 6 18 201 6 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 1 18 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 17 202 1 18 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 5 18 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 5 18 202 5 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 10 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 16 202 4 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 6 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 4 201 14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 15 201 6 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 6 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 8 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 16 202 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 2 201 13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 13 201 16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 3 201 17 run function rlk:room/prop/i_grass
return 3
