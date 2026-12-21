# 구역 건설 (first9_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -36 200 6 -32 200 7 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 200 13 -23 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill -40 209 4 -40 210 4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 2 -40 203 4 minecraft:calcite
execute if score #zs room matches 2 run fill -21 210 11 -21 210 13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 5 -21 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 209 14 -21 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 1 -21 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 204 0 -39 207 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 207 0 -34 209 0 minecraft:calcite
execute if score #zs room matches 2 run fill -35 201 0 -35 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -39 209 19 -35 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -29 203 19 -24 204 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 201 19 -24 201 19 minecraft:andesite
execute if score #zs room matches 2 run fill -38 210 19 -38 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 204 19 -28 204 19 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -34 201 15 -27 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 16 -33 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 16 -26 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 17 -34 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 17 -26 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 18 -33 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 18 -27 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -32 201 16 -28 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -32 202 16 -28 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 17 -33 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 17 -33 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 17 -27 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill -27 202 17 -27 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill -40 186 9 -36 199 19 minecraft:stone
execute if score #zs room matches 3 run fill -39 186 10 -37 186 18 minecraft:dirt
execute if score #zs room matches 3 run fill -39 187 10 -37 188 18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -39 189 10 -37 201 18 minecraft:air
execute if score #zs room matches 3 positioned -35 201 5 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 3 positioned -27 201 5 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 3 positioned -23 201 11 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -28 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -33 201 8 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -25 201 5 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -31 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -39 201 18 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -33 201 13 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -38 201 18 run function rlk:room/prop/i_petal
return 4
