# 구역 건설 (levelup6_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -1 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 2 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 0 18 208 18 minecraft:air
execute if score #zs room matches 3 run fill 1 209 0 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 12 200 3 13 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 8 200 10 12 200 13 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 14 200 2 15 200 4 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill 0 210 -17 0 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 209 -4 0 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 210 -15 0 210 -11 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill 0 206 -4 0 209 -3 minecraft:calcite
execute if score #zs room matches 3 run fill 0 210 -16 0 210 -13 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 204 -8 19 204 -6 minecraft:moss_block
execute if score #zs room matches 3 run fill 19 203 -3 19 204 -3 minecraft:tuff
execute if score #zs room matches 3 run fill 19 204 -18 19 204 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 -5 19 207 -5 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 -6 19 210 -3 minecraft:andesite
execute if score #zs room matches 4 run fill 19 205 -5 19 208 -2 minecraft:calcite
execute if score #zs room matches 4 run fill 0 208 -20 1 209 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 11 203 -20 14 205 -20 minecraft:andesite
execute if score #zs room matches 4 run fill 13 201 -20 18 204 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 3 202 -20 6 203 -20 minecraft:moss_block
execute if score #zs room matches 4 run fill 0 209 13 0 210 17 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 207 14 0 210 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 6 0 210 7 minecraft:calcite
execute if score #zs room matches 4 run fill 19 210 13 19 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 210 11 19 210 14 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 207 0 19 209 1 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 209 5 19 210 10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 19 202 11 19 204 12 minecraft:moss_block
execute if score #zs room matches 4 run fill 12 205 19 16 208 19 minecraft:andesite
execute if score #zs room matches 4 run fill 14 209 19 18 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 3 210 19 4 210 19 minecraft:calcite
execute if score #zs room matches 4 run fill 3 210 19 7 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 6 209 19 6 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 8 210 19 12 210 19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -19 18 210 -1 minecraft:air
execute if score #zs room matches 4 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 0 18 210 18 minecraft:air
execute if score #zs room matches 4 run fill 14 201 -10 18 201 -10 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -9 15 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -9 18 201 -9 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -8 14 201 -7 minecraft:podzol
execute if score #zs room matches 4 run fill 12 201 -6 13 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -5 14 201 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -4 15 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 18 201 -1 18 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 0 17 201 0 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 6 3 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 7 2 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 7 5 201 7 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 8 1 201 8 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 8 5 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 12 1 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 13 4 201 13 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 14 3 201 14 minecraft:podzol
execute if score #zs room matches 4 run fill 16 201 -9 16 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 16 202 -9 16 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 15 201 -8 15 201 -5 minecraft:dirt
execute if score #zs room matches 4 run fill 15 202 -8 15 202 -5 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -8 18 201 -2 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -8 18 202 -2 minecraft:podzol
execute if score #zs room matches 4 run fill 14 201 -6 14 201 -6 minecraft:dirt
execute if score #zs room matches 4 run fill 14 202 -6 14 202 -6 minecraft:podzol
execute if score #zs room matches 4 run fill 17 201 -1 17 201 -1 minecraft:dirt
execute if score #zs room matches 4 run fill 17 202 -1 17 202 -1 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 8 4 201 8 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 8 4 202 8 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 9 2 201 11 minecraft:dirt
execute if score #zs room matches 4 run fill 1 202 9 2 202 11 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 11 4 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 3 202 11 4 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 2 201 12 2 201 12 minecraft:dirt
execute if score #zs room matches 4 run fill 2 202 12 2 202 12 minecraft:podzol
execute if score #zs room matches 4 run fill 1 201 -1 1 205 1 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 1 206 -1 1 206 1 minecraft:podzol
execute if score #zs room matches 4 run fill 4 201 14 4 206 16 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 4 207 14 4 207 16 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 15 3 206 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 207 15 3 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill 5 201 15 5 206 15 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 5 207 15 5 207 15 minecraft:podzol
execute if score #zs room matches 4 run fill 3 201 9 4 207 10 minecraft:stone_bricks
execute if score #zs room matches 4 run fill 3 208 9 4 208 10 minecraft:podzol
execute if score #zs room matches 4 positioned 9 201 16 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 4 positioned 1 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 18 201 6 run function rlk:room/prop/i_lantern
execute if score #zs room matches 4 positioned 1 201 16 run function rlk:room/prop/i_pillar
execute if score #zs room matches 4 positioned 5 201 -9 run function rlk:room/prop/i_sakura
execute if score #zs room matches 4 positioned 16 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 4 201 -19 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 1 201 15 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 1 201 -4 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 3 202 7 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 2 202 7 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 11 201 3 run function rlk:room/prop/i_grass
execute if score #zs room matches 4 positioned 6 201 10 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 9 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 15 203 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 14 201 8 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 10 201 17 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 16 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 7 201 5 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 positioned 13 201 -9 run function rlk:room/prop/i_flower
execute if score #zs room matches 4 positioned 9 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 4 run setblock 1 207 -1 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 207 0 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 1 207 1 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 209 9 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 3 208 15 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 209 10 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 208 14 minecraft:short_grass keep
execute if score #zs room matches 4 run setblock 4 208 15 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 4 run setblock 4 208 16 minecraft:short_grass keep
execute if score #zs room matches 5 positioned 14 201 11 run function rlk:room/prop/i_sakura_big
return 5
