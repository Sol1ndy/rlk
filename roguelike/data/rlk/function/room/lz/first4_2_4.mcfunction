# 구역 건설 (first4_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -27 200 10 -26 200 13 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 209 9 -40 210 12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 204 9 -40 207 10 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 10 -40 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 12 -40 208 16 minecraft:andesite
execute if score #zs room matches 2 run fill -21 209 14 -21 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 3 -21 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 201 2 -21 201 6 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 12 -21 210 12 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -24 210 0 -22 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 210 0 -25 210 0 minecraft:calcite
execute if score #zs room matches 2 run fill -39 209 0 -34 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 210 0 -37 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -39 210 19 -35 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -31 201 19 -27 203 19 minecraft:andesite
execute if score #zs room matches 2 run fill -30 210 19 -25 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -31 201 1 -30 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 1 -23 201 1 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 2 -30 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 2 -24 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 3 -29 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -25 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 4 -27 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 5 -27 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 16 -28 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 16 -22 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 1 -25 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 1 -25 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 3 -27 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill -28 202 3 -27 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -27 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 16 -27 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -22 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 17 -22 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -25 202 3 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -24 202 16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -28 203 3 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -29 202 15 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -24 201 11 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -39 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -27 202 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -34 201 12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -24 201 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -36 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -27 202 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -24 202 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -23 201 7 run function rlk:room/prop/i_petal
return 3
