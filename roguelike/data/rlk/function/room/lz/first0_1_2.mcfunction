# 구역 건설 (first0_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -8 200 12 -5 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -3 200 7 -2 200 9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -5 200 12 -3 200 14 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 208 15 -20 209 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 10 -20 210 15 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 13 -20 210 16 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 203 5 -20 206 9 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 209 16 -20 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 3 -1 205 4 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 19 -1 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 202 15 -1 204 18 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 9 -1 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 201 1 -1 204 5 minecraft:stone
execute if score #zs room matches 2 run fill -1 204 5 -1 206 6 minecraft:stone
execute if score #zs room matches 2 run fill -19 209 0 -19 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -16 201 0 -16 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -15 206 0 -10 206 0 minecraft:stone
execute if score #zs room matches 2 run fill -19 204 0 -17 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 0 -20 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 207 19 -9 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 210 19 -3 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -3 201 19 -3 210 19 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 4 -14 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 5 -17 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 5 -12 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 6 -19 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 6 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 14 -18 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 15 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 16 -16 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 16 -16 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 14 -16 207 15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -17 208 14 -16 208 15 minecraft:podzol
execute if score #zs room matches 2 positioned -16 202 4 run function rlk:room/prop/f_ruin_a
execute if score #zs room matches 2 positioned -13 201 1 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -17 201 3 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 202 11 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 201 2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -16 202 13 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -9 201 18 run function rlk:room/prop/f_flower
return 3
