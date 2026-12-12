# 구역 건설 (normal24_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -46 200 -29 -43 200 -27 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -50 200 -33 -49 200 -30 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 205 -37 -60 206 -34 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 207 -29 -60 209 -28 minecraft:cobblestone
execute if score #zs room matches 2 run fill -60 202 -31 -60 202 -31 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 210 -33 -41 210 -28 minecraft:stone
execute if score #zs room matches 2 run fill -41 202 -37 -41 203 -32 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 201 -29 -41 210 -29 minecraft:oak_log
execute if score #zs room matches 2 run fill -41 209 -34 -41 210 -30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -51 201 -40 -51 202 -40 minecraft:stone
execute if score #zs room matches 2 run fill -45 201 -40 -45 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill -51 201 -40 -51 210 -40 minecraft:oak_log
execute if score #zs room matches 2 run fill -56 207 -21 -56 210 -21 minecraft:stone
execute if score #zs room matches 2 run fill -58 208 -21 -57 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill -51 209 -21 -49 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -57 210 -21 -54 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -55 204 -21 -53 206 -21 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -39 -57 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -39 -50 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -38 -57 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -38 -51 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -37 -56 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -52 201 -37 -52 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -36 -53 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -35 -54 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -25 -47 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 -24 -42 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 -23 -47 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -39 -52 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -39 -52 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -37 -53 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -55 202 -37 -53 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -23 -49 206 -22 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -51 207 -23 -49 207 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -36 -56 207 -35 minecraft:stone
execute if score #zs room matches 2 run fill -57 208 -36 -56 208 -35 minecraft:podzol
execute if score #zs room matches 2 positioned -46 201 -39 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -47 201 -26 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -47 201 -33 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -53 201 -22 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -45 201 -31 run function rlk:room/prop/f_moss
return 3
