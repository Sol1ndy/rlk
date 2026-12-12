# 구역 건설 (first9_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 6 -23 200 9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -29 200 4 -28 200 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 12 -40 210 12 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 203 13 -40 206 17 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 204 4 -40 204 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 16 -40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 202 5 -40 204 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 9 -40 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 1 -21 210 4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 3 -21 210 3 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 201 8 -21 210 8 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 208 12 -21 209 14 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -32 209 0 -27 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 210 0 -24 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 201 0 -38 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -33 208 19 -28 208 19 minecraft:stone
execute if score #zs room matches 2 run fill -33 209 19 -28 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -37 201 19 -32 201 19 minecraft:stone
execute if score #zs room matches 2 run fill -25 201 19 -22 202 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 17 -34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -26 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 18 -33 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 16 -28 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 16 -28 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 17 -33 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 17 -33 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 17 -27 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 17 -27 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 9 -36 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 10 -37 186 18 minecraft:moss_block
execute if score #zs room matches 3 run fill -39 187 10 -37 188 18 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 positioned -37 201 1 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -24 201 16 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 3 positioned -37 201 8 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -24 201 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned -33 201 8 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -25 201 7 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -23 201 8 run function rlk:room/prop/f_petal
return 4
