# 구역 건설 (normal16_2, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 20 19 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 20 0 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 20 19 209 39 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 20 18 209 20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 39 18 209 39 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 21 18 208 38 minecraft:air
execute if score #zs room matches 2 run fill 1 209 21 18 209 38 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 2 200 33 4 200 34 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 204 28 0 207 30 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 22 0 210 25 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 208 34 0 210 36 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 202 31 19 203 35 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 33 19 210 35 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 26 19 206 30 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 25 19 210 26 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 201 20 19 201 24 minecraft:tuff
execute if score #zs room matches 2 run fill 19 201 24 19 204 26 minecraft:calcite
execute if score #zs room matches 2 run fill 12 209 20 16 210 20 minecraft:calcite
execute if score #zs room matches 2 run fill 3 207 20 8 209 20 minecraft:andesite
execute if score #zs room matches 2 run fill 5 209 20 5 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 20 0 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 210 20 15 210 20 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 201 39 10 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 201 39 0 210 39 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 2 204 39 5 205 39 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 20 0 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 20 19 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 20 18 210 20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 39 18 210 39 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 21 18 210 38 minecraft:air
execute if score #zs room matches 2 run fill 3 201 21 3 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 24 2 201 24 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 25 1 201 25 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 35 13 201 35 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 36 9 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 36 17 201 36 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 37 10 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 37 17 201 38 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 21 2 201 23 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 21 2 202 23 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 36 13 201 36 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 36 13 202 36 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 37 15 201 38 minecraft:dirt
execute if score #zs room matches 2 run fill 11 202 37 15 202 38 minecraft:podzol
execute if score #zs room matches 2 run fill 0 186 30 4 199 39 minecraft:stone
execute if score #zs room matches 3 run fill 1 186 31 3 186 38 minecraft:dirt
execute if score #zs room matches 3 run fill 1 187 31 3 188 38 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 1 189 31 3 201 38 minecraft:air
execute if score #zs room matches 3 positioned 5 201 28 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 3 201 27 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 4 201 36 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned 4 201 31 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 3 201 35 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 3 202 23 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 4 201 25 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 13 201 32 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 16 201 31 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 13 201 26 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 6 201 38 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 4 201 29 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 1 201 34 run function rlk:room/prop/i_petal
return 4
