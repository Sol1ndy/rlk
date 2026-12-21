# 구역 건설 (normal3_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 4 16 200 5 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 4 200 1 5 200 3 minecraft:gravel
execute if score #zs room matches 2 run fill 14 200 8 16 200 11 minecraft:gravel
execute if score #zs room matches 2 run fill 0 208 3 0 210 6 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 2 0 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 3 0 210 6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 6 0 210 11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 202 5 0 205 6 minecraft:andesite
execute if score #zs room matches 2 run fill 19 210 8 19 210 8 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 16 19 210 16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 2 19 210 6 minecraft:tuff
execute if score #zs room matches 2 run fill 9 210 0 11 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 204 0 12 205 0 minecraft:calcite
execute if score #zs room matches 2 run fill 0 210 0 2 210 0 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 208 19 14 208 19 minecraft:calcite
execute if score #zs room matches 2 run fill 14 210 19 15 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 19 3 210 19 minecraft:andesite
execute if score #zs room matches 2 run fill 17 210 19 19 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 11 5 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 12 1 201 12 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 12 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 14 3 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 12 4 201 12 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 12 4 202 12 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 13 3 201 13 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 13 3 202 13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 14 2 201 14 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 14 2 202 14 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 15 2 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 2 202 15 2 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 15 1 202 18 minecraft:dirt
execute if score #zs room matches 2 run fill 1 203 15 1 203 18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 8 4 205 9 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 3 206 8 4 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 3 1 207 3 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 1 208 3 1 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 4 1 207 5 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 1 208 4 1 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 11 201 5 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 7 201 4 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 16 201 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 7 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 1 201 6 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 4 201 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 1 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 5 202 13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 17 201 7 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 11 201 17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 1 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 3 207 8 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 3 207 9 minecraft:cherry_leaves[persistent=true] keep
return 3
