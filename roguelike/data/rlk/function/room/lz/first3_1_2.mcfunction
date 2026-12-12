# 구역 건설 (first3_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -10 200 14 -6 200 17 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 200 4 -3 200 7 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 202 7 -20 203 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 0 -20 202 5 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 5 -20 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 205 6 -1 206 10 minecraft:stone
execute if score #zs room matches 2 run fill -1 209 11 -1 210 14 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 4 -1 206 7 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 14 -1 206 15 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 209 7 -1 209 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 206 7 -1 209 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -8 202 0 -6 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -19 205 0 -15 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 207 0 -9 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -11 209 0 -11 210 0 minecraft:stone
execute if score #zs room matches 2 run fill -11 205 19 -11 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -12 208 19 -12 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 205 19 -14 208 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 209 19 -9 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -17 201 7 -15 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -18 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 18 -2 206 18 minecraft:stone
execute if score #zs room matches 2 run fill -5 207 18 -2 207 18 minecraft:podzol
execute if score #zs room matches 2 positioned -19 201 4 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -15 202 8 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -3 201 5 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -18 201 1 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -15 201 15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -17 202 11 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -13 201 10 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -6 201 2 run function rlk:room/prop/f_moss
return 3
