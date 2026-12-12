# 구역 건설 (normal4_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 2 run fill -39 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -32 200 14 -29 200 15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -31 200 9 -28 200 12 minecraft:packed_mud
execute if score #zs room matches 2 run fill -28 200 16 -25 200 17 minecraft:packed_mud
execute if score #zs room matches 2 run fill -40 210 3 -40 210 7 minecraft:andesite
execute if score #zs room matches 2 run fill -40 201 13 -40 202 15 minecraft:calcite
execute if score #zs room matches 2 run fill -40 207 15 -40 207 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 209 2 -40 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 3 -40 206 7 minecraft:tuff
execute if score #zs room matches 2 run fill -40 209 5 -40 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 205 12 -21 206 12 minecraft:cobblestone
execute if score #zs room matches 2 run fill -21 210 1 -21 210 1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 210 7 -21 210 7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -24 201 0 -22 202 0 minecraft:tuff
execute if score #zs room matches 2 run fill -24 209 0 -23 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -25 201 0 -25 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -37 201 19 -34 201 19 minecraft:calcite
execute if score #zs room matches 2 run fill -40 207 19 -37 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -24 201 19 -23 202 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 2 run fill -27 201 1 -27 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 3 -22 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 1 -22 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 1 -22 202 2 minecraft:podzol
execute if score #zs room matches 2 positioned -30 201 5 run function rlk:room/prop/i_house_a_r2
execute if score #zs room matches 2 positioned -34 201 15 run function rlk:room/prop/i_shop
execute if score #zs room matches 2 positioned -30 201 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -24 201 4 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -34 201 9 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -37 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -39 201 2 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 201 18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -22 201 4 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -36 201 15 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -23 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -26 201 17 run function rlk:room/prop/i_flower
return 3
