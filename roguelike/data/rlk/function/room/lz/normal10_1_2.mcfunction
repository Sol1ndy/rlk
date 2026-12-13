# 구역 건설 (normal10_1, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -20 -1 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -20 -20 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -20 -1 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -20 -2 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -1 -2 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -19 -2 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -19 -2 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -13 200 -11 -9 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -9 200 -6 -6 200 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 200 -5 -16 200 -4 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -12 200 -7 -8 200 -4 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 201 -9 -20 202 -8 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -20 -20 210 -20 minecraft:oak_log
execute if score #zs room matches 2 run fill -20 201 -17 -20 203 -13 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 202 -10 -20 205 -9 minecraft:stone
execute if score #zs room matches 2 run fill -20 209 -13 -20 210 -8 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -8 -20 210 -7 minecraft:stone
execute if score #zs room matches 2 run fill -1 203 -17 -1 205 -17 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -1 201 -12 -1 210 -12 minecraft:oak_log
execute if score #zs room matches 2 run fill -1 201 -7 -1 210 -7 minecraft:oak_log
execute if score #zs room matches 2 run fill -4 207 -20 -2 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 210 -20 -14 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 202 -20 -1 203 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -4 209 -20 -1 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -5 202 -20 -4 204 -20 minecraft:stone
execute if score #zs room matches 2 run fill -3 208 -1 -2 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -6 201 -1 -6 210 -1 minecraft:oak_log
execute if score #zs room matches 2 run fill -12 209 -1 -8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -1 -6 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 -1 -8 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -20 -20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -20 -1 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -20 -2 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -1 -2 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -19 -2 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -12 201 -19 -12 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 -18 -11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -15 -12 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -15 -4 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -14 -15 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -14 -2 201 -7 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -11 -19 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -10 -16 201 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -6 -2 201 -6 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -5 -4 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -19 -19 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -19 -19 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -19 -13 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -19 -13 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -18 -13 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -18 -13 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -17 -12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 -17 -12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -16 -14 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -16 -14 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -15 -15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -15 -15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -14 -16 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -16 202 -14 -16 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -13 -19 201 -12 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -13 -19 202 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -12 -17 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 -12 -17 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -19 -16 202 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -19 -16 203 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -18 -19 202 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -19 203 -18 -19 203 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -18 -15 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -15 203 -18 -15 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -17 -14 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -14 203 -17 -14 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -14 -17 202 -13 minecraft:dirt
execute if score #zs room matches 2 run fill -18 203 -14 -17 203 -13 minecraft:podzol
execute if score #zs room matches 2 positioned -4 202 -12 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -14 203 -18 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -4 202 -15 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -7 201 -16 run function rlk:room/prop/f_petal
execute if score #zs room matches 2 positioned -4 202 -8 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 -2 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -6 201 -4 run function rlk:room/prop/f_grass
return 3
