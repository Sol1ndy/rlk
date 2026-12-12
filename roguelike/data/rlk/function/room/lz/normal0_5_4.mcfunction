# 구역 건설 (normal0_5, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -41 18 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -59 18 208 -42 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -59 18 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 11 200 -55 13 200 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 -53 0 210 -53 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 -45 0 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 204 -53 0 205 -50 minecraft:calcite
execute if score #zs room matches 2 run fill 19 210 -55 19 210 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -56 19 210 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 208 -46 19 210 -44 minecraft:calcite
execute if score #zs room matches 2 run fill 19 201 -57 19 210 -57 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 19 210 -52 19 210 -52 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 209 -60 6 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 209 -60 12 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 18 209 -60 19 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 206 -60 7 206 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 209 -41 10 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 209 -41 19 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -41 0 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 5 210 -41 8 210 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 209 -41 7 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 2 201 -41 2 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -41 18 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -59 18 210 -42 minecraft:air
execute if score #zs room matches 2 run fill 8 201 -45 14 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -44 7 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 -44 15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -42 6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -44 13 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 -44 13 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -42 7 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -42 7 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -59 13 206 -59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 12 207 -59 13 207 -59 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -59 11 206 -59 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 10 207 -59 11 207 -59 minecraft:podzol
execute if score #zs room matches 2 positioned 15 201 -55 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 14 202 -44 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 4 201 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 12 203 -42 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 7 201 -59 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 6 201 -56 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 7 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 4 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 15 201 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 17 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 11 201 -56 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 3 201 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 17 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock 11 208 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 13 208 -59 minecraft:cherry_leaves[persistent=true] keep
return 3
