# 구역 건설 (normal27_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -40 39 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -40 38 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -21 38 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -39 38 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -39 38 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 27 200 -31 29 200 -29 minecraft:moss_block
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -28 20 201 -23 minecraft:tuff
execute if score #zs room matches 2 run fill 20 209 -27 20 210 -23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 20 201 -24 20 201 -24 minecraft:andesite
execute if score #zs room matches 2 run fill 20 204 -31 20 207 -31 minecraft:tuff
execute if score #zs room matches 2 run fill 20 207 -35 20 210 -33 minecraft:moss_block
execute if score #zs room matches 2 run fill 39 209 -29 39 210 -25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 210 -31 39 210 -26 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 39 206 -24 39 209 -22 minecraft:andesite
execute if score #zs room matches 2 run fill 39 210 -36 39 210 -35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 33 206 -40 35 207 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 32 201 -40 36 201 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 30 209 -40 33 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 29 205 -40 33 208 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 34 207 -21 36 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 28 205 -21 29 208 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 25 201 -21 25 210 -21 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -40 38 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -21 38 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 21 210 -39 38 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 25 201 -39 27 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 34 201 -39 34 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 26 201 -38 27 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 33 201 -38 33 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -36 28 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 27 201 -35 27 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -35 32 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -39 33 201 -39 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -39 33 202 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 28 201 -38 32 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill 28 202 -38 32 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill 29 201 -36 32 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 29 202 -36 32 202 -36 minecraft:podzol
execute if score #zs room matches 2 positioned 21 201 -37 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 34 201 -25 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 34 201 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 26 202 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 28 202 -35 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 33 202 -37 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 27 202 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 31 202 -35 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 37 201 -31 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 38 201 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 36 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 35 201 -37 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 33 202 -38 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 33 203 -39 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 28 201 -31 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 38 201 -24 run function rlk:room/prop/i_grass
return 3
