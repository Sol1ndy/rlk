# 구역 건설 (normal25_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -14 200 9 -10 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 201 16 -20 201 16 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 201 5 -20 210 5 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 204 7 -20 205 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 205 12 -20 208 17 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 14 -20 210 15 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 202 7 -1 202 9 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 205 7 -1 205 9 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 13 -1 210 18 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 209 19 -1 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 201 0 -15 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -17 206 0 -15 208 0 minecraft:stone
execute if score #zs room matches 2 run fill -4 202 0 -3 202 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -16 201 0 -11 203 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 201 0 -12 210 0 minecraft:oak_log
execute if score #zs room matches 2 run fill -17 206 0 -14 206 0 minecraft:stone
execute if score #zs room matches 2 run fill -18 204 19 -16 206 19 minecraft:stone
execute if score #zs room matches 2 run fill -12 209 19 -10 209 19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -12 210 19 -7 210 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -13 201 15 -7 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -13 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -8 201 16 -7 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 17 -14 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 17 -8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 18 -15 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -10 201 18 -10 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 16 -9 201 16 minecraft:dirt
execute if score #zs room matches 2 run fill -12 202 16 -9 202 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -10 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -10 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 18 -11 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 18 -11 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 3 -8 207 4 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 3 -8 208 4 minecraft:podzol
execute if score #zs room matches 2 positioned -7 201 18 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -5 201 1 run function rlk:room/prop/f_bush_b
execute if score #zs room matches 2 positioned -3 201 5 run function rlk:room/prop/f_moss
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -9 203 16 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -12 203 17 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -6 201 3 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -10 201 6 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -11 203 16 run function rlk:room/prop/f_flower
return 3
