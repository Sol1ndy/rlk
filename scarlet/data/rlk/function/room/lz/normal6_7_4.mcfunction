# 구역 건설 (normal6_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 44 200 -23 45 200 -22 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 204 -22 40 204 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 40 209 -31 40 210 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 40 209 -32 40 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 -27 59 209 -24 minecraft:andesite
execute if score #zs room matches 2 run fill 59 209 -40 59 210 -36 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 208 -33 59 208 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 59 209 -33 59 210 -28 minecraft:calcite
execute if score #zs room matches 2 run fill 50 209 -40 52 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 47 210 -40 50 210 -40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 47 209 -40 50 210 -40 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 203 -40 44 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 54 201 -40 57 203 -40 minecraft:andesite
execute if score #zs room matches 2 run fill 48 210 -21 53 210 -21 minecraft:calcite
execute if score #zs room matches 2 run fill 49 209 -21 50 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 53 203 -21 54 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 48 204 -21 50 207 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 40 208 -21 43 208 -21 minecraft:moss_block
execute if score #zs room matches 2 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 201 -39 41 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -39 48 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -38 48 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -35 41 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -35 47 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -34 45 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -33 42 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -26 44 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -25 41 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -25 43 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -39 46 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -39 46 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -38 41 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -38 41 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -38 47 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 47 202 -38 47 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -35 45 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -35 45 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -25 42 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -25 42 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -24 41 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -24 41 202 -22 minecraft:podzol
execute if score #zs room matches 2 positioned 43 203 -36 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 50 201 -39 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 41 201 -32 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 48 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 51 201 -37 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 49 201 -38 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 51 201 -32 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 52 201 -27 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 55 201 -23 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 57 201 -28 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 41 201 -27 run function rlk:room/prop/i_flower
return 3
