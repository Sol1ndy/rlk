# 구역 건설 (first4_2, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -28 200 12 -27 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 203 6 -40 205 11 minecraft:stone
execute if score #zs room matches 2 run fill -40 202 12 -40 202 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 206 7 -40 207 10 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 209 17 -40 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 15 -40 210 16 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 207 14 -21 209 18 minecraft:stone
execute if score #zs room matches 2 run fill -21 210 5 -21 210 8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 11 -21 209 15 minecraft:moss_block
execute if score #zs room matches 2 run fill -30 209 0 -26 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -25 201 0 -25 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -34 209 0 -33 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 209 19 -25 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -24 210 19 -23 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 19 -35 208 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 209 19 -32 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -28 203 19 -26 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -36 209 19 -34 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -29 202 15 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -33 201 3 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -33 201 16 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -27 203 1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -27 203 2 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -24 201 12 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -31 201 4 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -33 201 8 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -35 201 12 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -32 201 13 run function rlk:room/prop/f_flower
return 3
