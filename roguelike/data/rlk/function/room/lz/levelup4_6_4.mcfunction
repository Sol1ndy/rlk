# 구역 건설 (levelup4_6, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 47 200 42 49 200 43 minecraft:moss_block
execute if score #zs room matches 2 run fill 48 200 53 49 200 54 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 205 54 40 207 59 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 58 40 203 58 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 209 59 40 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 204 40 40 206 42 minecraft:andesite
execute if score #zs room matches 2 run fill 40 201 54 40 210 54 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 59 204 46 59 206 48 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 209 40 59 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 57 59 210 57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 203 46 59 206 50 minecraft:cobblestone
execute if score #zs room matches 2 run fill 59 206 53 59 209 58 minecraft:andesite
execute if score #zs room matches 2 run fill 48 205 40 50 208 40 minecraft:tuff
execute if score #zs room matches 2 run fill 46 209 40 46 209 40 minecraft:andesite
execute if score #zs room matches 2 run fill 53 209 40 58 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 46 209 40 47 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 50 201 40 51 201 40 minecraft:andesite
execute if score #zs room matches 2 run fill 55 206 59 58 209 59 minecraft:calcite
execute if score #zs room matches 2 run fill 47 203 59 48 205 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill 53 202 59 53 202 59 minecraft:moss_block
execute if score #zs room matches 2 run fill 41 210 59 45 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 41 201 52 42 201 53 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 54 44 201 54 minecraft:podzol
execute if score #zs room matches 2 run fill 55 201 54 56 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 55 54 201 57 minecraft:podzol
execute if score #zs room matches 2 run fill 57 201 55 57 201 55 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 58 44 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 58 54 201 58 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 54 42 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 54 42 202 58 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 55 43 201 58 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 55 43 202 58 minecraft:podzol
execute if score #zs room matches 2 positioned 51 202 55 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 2 positioned 44 201 45 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 47 201 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 55 201 42 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 44 202 57 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 47 201 52 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 43 203 56 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 45 201 48 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 43 203 55 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 44 202 55 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 45 202 56 run function rlk:room/prop/i_flower
return 3
