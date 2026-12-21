# 구역 건설 (normal12_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 5 -10 200 8 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 203 2 -20 203 2 minecraft:stone
execute if score #zs room matches 2 run fill -20 202 2 -20 205 2 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 0 -20 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 209 16 -20 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 10 -20 210 11 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 5 -20 203 6 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 9 -1 210 9 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 203 2 -1 206 6 minecraft:stone
execute if score #zs room matches 2 run fill -1 201 5 -1 210 5 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 0 -1 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -8 203 0 -8 205 0 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -14 209 0 -9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 210 0 -16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 208 0 -5 208 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 201 0 -18 202 0 minecraft:stone
execute if score #zs room matches 2 run fill -5 207 19 -4 207 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -15 209 19 -15 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 203 19 -13 206 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -5 201 7 -2 201 7 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 8 -5 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 9 -18 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 10 -19 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 10 -15 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 11 -15 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 12 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 14 -2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -14 201 17 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 15 -6 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 16 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 17 -16 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 18 -17 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 8 -2 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill -4 202 8 -2 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 11 -17 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 11 -17 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 12 -16 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 12 -16 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 15 -15 201 15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 15 -15 202 15 minecraft:podzol
execute if score #zs room matches 2 positioned -9 201 15 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -17 203 13 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -3 203 13 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 201 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -9 201 9 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -2 201 16 run function rlk:room/prop/f_grass
return 3
