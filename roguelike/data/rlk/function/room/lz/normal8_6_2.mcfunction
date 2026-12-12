# 구역 건설 (normal8_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -25 200 23 -24 200 25 minecraft:moss_block
execute if score #zs room matches 2 run fill -27 200 29 -24 200 32 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -30 200 32 -26 200 34 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -40 208 27 -40 209 32 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 207 35 -40 207 37 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 28 -40 210 33 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 32 -21 210 32 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 203 26 -21 204 28 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 31 -21 202 31 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 202 27 -21 203 32 minecraft:stone
execute if score #zs room matches 2 run fill -21 203 22 -21 205 25 minecraft:moss_block
execute if score #zs room matches 2 run fill -38 209 20 -36 210 20 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -32 209 20 -29 210 20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 39 -40 210 39 minecraft:oak_log
execute if score #zs room matches 2 run fill -29 209 39 -25 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -39 201 21 -36 201 21 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 21 -29 201 21 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 22 -37 201 22 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 22 -28 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 23 -38 201 30 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 25 -37 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 25 -30 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 26 -35 201 26 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 21 -31 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill -35 202 21 -31 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 22 -36 201 22 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 22 -36 202 22 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 22 -30 201 24 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 22 -30 202 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 25 -35 201 25 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 25 -35 202 25 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 38 -31 205 38 minecraft:stone
execute if score #zs room matches 2 run fill -36 206 38 -31 206 38 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 23 -36 207 23 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -36 208 23 -36 208 23 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 23 -37 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -37 208 23 -37 208 24 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 24 -36 207 24 minecraft:stone
execute if score #zs room matches 2 run fill -36 208 24 -36 208 24 minecraft:podzol
execute if score #zs room matches 2 positioned -34 202 25 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -24 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -24 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -32 203 22 run function rlk:room/prop/f_petal
return 3
