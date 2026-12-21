# 구역 건설 (normal3_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 40 39 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 40 20 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 40 39 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 40 38 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 59 38 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 41 38 208 58 minecraft:air
execute if score #zs room matches 2 run fill 21 209 41 38 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 30 200 51 31 200 52 minecraft:packed_mud
execute if score #zs room matches 2 run fill 20 201 44 20 210 44 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 201 46 20 202 48 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 207 59 39 210 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 41 39 210 43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 204 56 39 207 59 minecraft:tuff
execute if score #zs room matches 2 run fill 39 207 53 39 209 53 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 203 56 39 204 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 203 42 39 203 47 minecraft:cobblestone
execute if score #zs room matches 2 run fill 22 201 40 22 210 40 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 33 209 40 38 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 21 210 40 23 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 23 205 59 23 207 59 minecraft:tuff
execute if score #zs room matches 2 run fill 34 207 59 35 210 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 27 206 59 31 206 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 29 209 59 33 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 207 59 37 207 59 minecraft:andesite
execute if score #zs room matches 2 run fill 20 210 40 20 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 40 39 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 40 38 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 59 38 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 41 38 210 58 minecraft:air
execute if score #zs room matches 2 run fill 35 201 53 38 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 54 35 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 54 38 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 55 34 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 32 201 56 32 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 36 201 54 37 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 36 202 54 37 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 35 201 55 35 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 35 202 55 35 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 38 201 55 38 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 38 202 55 38 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 56 34 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 33 202 56 34 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 38 201 43 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned 32 202 58 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 26 201 55 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned 29 201 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 26 201 58 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 30 201 46 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 35 203 57 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 22 201 47 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 24 201 46 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 31 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 32 201 54 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 22 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 35 201 47 run function rlk:room/prop/i_sakura_big
return 3
