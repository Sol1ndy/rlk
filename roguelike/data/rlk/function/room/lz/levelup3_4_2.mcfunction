# 구역 건설 (levelup3_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 20 -21 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 20 -40 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 20 -21 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 20 -22 209 20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 39 -22 209 39 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -39 201 21 -22 208 38 minecraft:air
execute if score #zs room matches 2 run fill -39 209 21 -22 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -36 200 34 -33 200 35 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 200 25 -23 200 27 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -28 200 23 -24 200 25 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -37 200 35 -36 200 38 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 210 28 -40 210 30 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 209 38 -40 210 38 minecraft:stone
execute if score #zs room matches 2 run fill -40 202 35 -40 203 39 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 25 -40 210 25 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 207 27 -40 209 31 minecraft:stone
execute if score #zs room matches 2 run fill -21 205 24 -21 208 25 minecraft:stone
execute if score #zs room matches 2 run fill -21 204 38 -21 207 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 203 20 -21 205 23 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 20 -21 210 23 minecraft:moss_block
execute if score #zs room matches 2 run fill -31 208 20 -27 210 20 minecraft:stone
execute if score #zs room matches 2 run fill -33 204 20 -30 204 20 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 204 20 minecraft:stone
execute if score #zs room matches 2 run fill -27 205 20 -23 205 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -35 207 20 -35 208 20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 209 39 -35 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -35 203 39 -30 205 39 minecraft:stone
execute if score #zs room matches 2 run fill -33 210 39 -32 210 39 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -33 209 39 -33 210 39 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 39 -22 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 21 -22 210 38 minecraft:air
execute if score #zs room matches 2 run fill -25 201 30 -24 201 31 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 31 -22 201 32 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 32 -25 201 34 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 33 -22 201 33 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 35 -26 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 36 -30 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 32 -24 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -24 202 32 -24 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 33 -23 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 33 -23 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -22 201 34 -22 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -22 202 34 -22 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -25 201 35 -25 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -25 202 35 -25 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 36 -26 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 36 -26 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 37 -26 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 37 -26 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill -31 201 37 -27 207 38 minecraft:stone
execute if score #zs room matches 2 run fill -31 208 37 -27 208 38 minecraft:podzol
execute if score #zs room matches 2 positioned -25 201 29 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 2 positioned -36 201 35 run function rlk:room/prop/f_rock_a
execute if score #zs room matches 2 positioned -34 201 29 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -38 201 26 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -27 201 21 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -36 201 32 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -38 201 28 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -39 201 21 run function rlk:room/prop/f_flower
return 3
