# 구역 건설 (normal29_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -41 -22 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -24 200 -51 -23 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -31 200 -47 -28 200 -45 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 206 -49 -40 209 -47 minecraft:stone
execute if score #zs room matches 2 run fill -40 201 -55 -40 210 -55 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 205 -50 -40 208 -50 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -40 202 -52 -40 205 -49 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 208 -56 -21 209 -53 minecraft:stone
execute if score #zs room matches 2 run fill -21 202 -50 -21 204 -49 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 209 -45 -21 210 -44 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 -55 -21 210 -51 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 -60 -21 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -22 210 -60 -22 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 209 -60 -27 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 -60 -38 210 -60 minecraft:stone
execute if score #zs room matches 2 run fill -23 203 -60 -21 203 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 201 -60 -38 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill -33 205 -41 -29 207 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -37 207 -41 -35 210 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 201 -41 -33 210 -41 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -39 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 3 run fill -27 201 -59 -27 201 -55 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -57 -22 201 -57 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 -44 -22 201 -44 minecraft:podzol
execute if score #zs room matches 3 run fill -24 201 -43 -24 201 -42 minecraft:podzol
execute if score #zs room matches 3 run fill -26 201 -59 -22 201 -58 minecraft:dirt
execute if score #zs room matches 3 run fill -26 202 -59 -22 202 -58 minecraft:podzol
execute if score #zs room matches 3 run fill -23 201 -43 -22 201 -42 minecraft:dirt
execute if score #zs room matches 3 run fill -23 202 -43 -22 202 -42 minecraft:podzol
execute if score #zs room matches 3 run fill -34 186 -60 -29 199 -55 minecraft:stone
execute if score #zs room matches 3 run fill -33 186 -59 -30 186 -56 minecraft:moss_block
execute if score #zs room matches 3 run fill -33 187 -59 -30 188 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 189 -59 -30 201 -56 minecraft:air
execute if score #zs room matches 3 positioned -22 203 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -28 201 -50 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -26 201 -43 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -36 201 -55 run function rlk:room/prop/f_flower
execute if score #zs room matches 4 positioned -37 201 -44 run function rlk:room/prop/f_tree_a
return 4
