# 구역 건설 (boss2_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 6 8 200 7 minecraft:packed_mud
execute if score #zs room matches 2 run fill 8 200 11 12 200 12 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 0 207 4 0 208 8 minecraft:tuff
execute if score #zs room matches 2 run fill 0 206 2 0 209 4 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 13 0 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 9 0 201 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 10 0 203 10 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 14 19 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 5 19 210 5 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 4 19 202 7 minecraft:tuff
execute if score #zs room matches 2 run fill 14 210 0 17 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 10 204 0 13 205 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 11 208 0 12 208 0 minecraft:calcite
execute if score #zs room matches 2 run fill 13 209 0 14 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 203 0 14 205 0 minecraft:andesite
execute if score #zs room matches 2 run fill 1 210 0 3 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 209 19 16 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 201 19 5 210 19 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 5 205 19 5 206 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 5 2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 4 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 7 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 13 201 5 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 2 positioned 5 201 16 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 2 positioned 15 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 2 202 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 10 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 15 201 17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 1 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 11 201 9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 2 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 14 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 4 209 4 minecraft:cherry_leaves[persistent=true] keep
return 3
