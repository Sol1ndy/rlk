# 구역 건설 (normal13_6, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -60 40 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 59 201 -60 59 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -60 58 209 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -41 58 209 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill 41 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 47 200 -55 48 200 -52 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 52 200 -50 55 200 -49 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 40 201 -53 40 210 -53 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 209 -53 40 210 -48 minecraft:moss_block
execute if score #zs room matches 2 run fill 59 204 -46 59 206 -43 minecraft:stone
execute if score #zs room matches 2 run fill 59 209 -47 59 210 -47 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 206 -51 59 206 -48 minecraft:stone
execute if score #zs room matches 2 run fill 59 207 -54 59 208 -52 minecraft:stone
execute if score #zs room matches 2 run fill 59 201 -45 59 210 -45 minecraft:oak_log
execute if score #zs room matches 2 run fill 47 201 -60 47 210 -60 minecraft:oak_log
execute if score #zs room matches 2 run fill 55 201 -60 59 201 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 47 201 -60 52 202 -60 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 48 201 -41 53 202 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill 51 202 -41 54 204 -41 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 59 201 -41 59 210 -41 minecraft:oak_log
execute if score #zs room matches 2 run fill 47 201 -41 47 210 -41 minecraft:oak_log
execute if score #zs room matches 2 run fill 40 210 -60 40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -60 59 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -60 58 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -41 58 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -59 58 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 48 201 -59 48 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -57 45 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -56 47 201 -56 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -55 46 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -48 55 201 -46 minecraft:podzol
execute if score #zs room matches 2 run fill 56 201 -46 56 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -45 54 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -44 47 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -44 55 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -43 47 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -42 48 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 54 201 -42 54 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -59 41 201 -58 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -59 41 202 -58 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -59 47 201 -57 minecraft:dirt
execute if score #zs room matches 2 run fill 47 202 -59 47 202 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -58 45 201 -58 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -58 45 202 -58 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -57 46 201 -57 minecraft:dirt
execute if score #zs room matches 2 run fill 46 202 -57 46 202 -57 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 -45 55 201 -45 minecraft:dirt
execute if score #zs room matches 2 run fill 55 202 -45 55 202 -45 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -44 54 201 -44 minecraft:dirt
execute if score #zs room matches 2 run fill 48 202 -44 54 202 -44 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -43 49 201 -43 minecraft:dirt
execute if score #zs room matches 2 run fill 48 202 -43 49 202 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 53 201 -43 54 201 -43 minecraft:dirt
execute if score #zs room matches 2 run fill 53 202 -43 54 202 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 49 201 -42 53 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 49 202 -42 53 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -59 46 202 -59 minecraft:dirt
execute if score #zs room matches 2 run fill 42 203 -59 46 203 -59 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -58 46 202 -58 minecraft:dirt
execute if score #zs room matches 2 run fill 46 203 -58 46 203 -58 minecraft:podzol
execute if score #zs room matches 2 run fill 50 201 -43 52 202 -43 minecraft:dirt
execute if score #zs room matches 2 run fill 50 203 -43 52 203 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 50 186 -60 59 199 -55 minecraft:stone
execute if score #zs room matches 3 run fill 51 186 -59 58 186 -56 minecraft:moss_block
execute if score #zs room matches 3 run fill 51 187 -59 58 188 -56 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill 51 189 -59 58 201 -56 minecraft:air
execute if score #zs room matches 3 positioned 46 202 -56 run function rlk:room/prop/f_ruin_b
execute if score #zs room matches 3 positioned 54 202 -42 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned 58 201 -57 run function rlk:room/prop/f_flower
execute if score #zs room matches 3 positioned 55 203 -45 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned 52 201 -48 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned 48 201 -53 run function rlk:room/prop/f_moss
return 4
