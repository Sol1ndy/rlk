# 구역 건설 (normal13_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -60 40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -60 59 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -60 58 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -41 58 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -59 58 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 -49 49 200 -47 minecraft:gravel
execute if score #zs room matches 2 run fill 41 200 -54 45 200 -51 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 209 -59 40 210 -56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 201 -55 40 204 -53 minecraft:tuff
execute if score #zs room matches 2 run fill 40 206 -51 40 209 -49 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 -58 40 210 -55 minecraft:calcite
execute if score #zs room matches 2 run fill 59 210 -46 59 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 202 -55 59 203 -54 minecraft:andesite
execute if score #zs room matches 2 run fill 59 210 -46 59 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 201 -46 59 210 -46 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 41 210 -60 41 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 201 -60 43 201 -60 minecraft:andesite
execute if score #zs room matches 2 run fill 49 210 -60 53 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 45 201 -60 49 201 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill 43 210 -60 43 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 49 210 -41 49 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 201 -41 50 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 49 210 -41 54 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 44 202 -41 44 204 -41 minecraft:calcite
execute if score #zs room matches 2 run fill 45 204 -41 45 207 -41 minecraft:andesite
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
execute if score #zs room matches 3 run fill 51 186 -59 58 186 -56 minecraft:dirt
execute if score #zs room matches 3 run fill 51 187 -59 58 188 -56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 51 189 -59 58 201 -56 minecraft:air
execute if score #zs room matches 3 positioned 51 201 -55 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 3 positioned 41 201 -44 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 3 positioned 51 202 -45 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 47 202 -45 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 56 201 -53 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 55 201 -51 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 3 positioned 41 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 50 201 -56 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 57 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 45 204 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 45 201 -52 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 51 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 41 201 -46 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 50 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 49 202 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 55 201 -50 run function rlk:room/prop/i_petal
return 4
