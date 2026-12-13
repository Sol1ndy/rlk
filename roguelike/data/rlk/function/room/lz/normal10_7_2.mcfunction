# 구역 건설 (normal10_7, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -12 200 -44 -8 200 -42 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -10 200 -50 -9 200 -48 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 205 -51 -20 206 -50 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 201 -54 -20 201 -51 minecraft:stone
execute if score #zs room matches 2 run fill -20 203 -60 -20 204 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 209 -45 -20 210 -42 minecraft:stone
execute if score #zs room matches 2 run fill -20 210 -49 -20 210 -44 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 -44 -20 201 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 208 -57 -1 208 -52 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -43 -1 204 -43 minecraft:stone
execute if score #zs room matches 2 run fill -1 206 -44 -1 208 -43 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 204 -54 -1 206 -49 minecraft:stone
execute if score #zs room matches 2 run fill -5 210 -60 -5 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -13 205 -60 -12 205 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -10 209 -60 -9 209 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 204 -41 -16 206 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -20 210 -41 -19 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -11 207 -41 -7 210 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -4 209 -41 -4 209 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -12 201 -57 run function rlk:room/prop/f_stump
execute if score #zs room matches 2 positioned -16 201 -45 run function rlk:room/prop/f_flower
execute if score #zs room matches 2 positioned -18 202 -47 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 -44 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -11 201 -54 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -15 201 -49 run function rlk:room/prop/f_grass
execute if score #zs room matches 2 positioned -2 201 -43 run function rlk:room/prop/f_grass
return 3
