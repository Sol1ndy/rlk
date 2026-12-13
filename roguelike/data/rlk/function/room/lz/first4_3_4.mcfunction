# 구역 건설 (first4_3, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 1 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 1 200 8 4 200 9 minecraft:packed_mud
execute if score #zs room matches 2 run fill 0 201 0 0 210 0 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 209 4 0 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill 0 203 7 0 206 10 minecraft:andesite
execute if score #zs room matches 2 run fill 19 206 7 19 206 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 7 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 2 19 210 5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 3 19 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 204 0 10 207 0 minecraft:andesite
execute if score #zs room matches 2 run fill 8 210 0 9 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 15 209 0 19 209 0 minecraft:tuff
execute if score #zs room matches 2 run fill 2 205 19 3 207 19 minecraft:calcite
execute if score #zs room matches 2 run fill 7 210 19 9 210 19 minecraft:calcite
execute if score #zs room matches 2 run fill 7 209 19 7 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 1 2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 1 13 201 2 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 3 5 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 3 13 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 4 6 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 5 12 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 1 11 201 2 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 1 11 202 2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 3 10 201 3 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 3 10 202 3 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 4 10 201 4 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 4 10 202 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 3 12 207 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 12 208 3 12 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 3 11 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 11 208 3 11 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 4 12 207 4 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 12 208 4 12 208 4 minecraft:podzol
execute if score #zs room matches 2 run fill 15 186 0 19 199 12 minecraft:stone
execute if score #zs room matches 3 run fill 16 186 1 18 186 11 minecraft:dirt
execute if score #zs room matches 3 run fill 16 187 1 18 188 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 16 189 1 18 201 11 minecraft:air
execute if score #zs room matches 3 positioned 7 201 15 run function rlk:room/prop/i_shop
execute if score #zs room matches 3 positioned 8 203 4 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 15 201 12 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 15 201 7 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned 6 203 1 run function rlk:room/prop/i_fence_x
execute if score #zs room matches 3 positioned 14 201 2 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned 5 202 3 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 7 201 10 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 18 201 3 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 5 201 9 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 13 202 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned 13 201 11 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned 6 201 18 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 run setblock 11 209 4 minecraft:cherry_leaves[persistent=true] keep
return 4
