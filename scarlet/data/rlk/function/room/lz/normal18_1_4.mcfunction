# 구역 건설 (normal18_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -9 11 200 -7 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 12 200 -17 13 200 -15 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 12 200 -15 16 200 -12 minecraft:gravel
execute if score #zs room matches 2 run fill 0 210 -6 0 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -9 0 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 205 -8 0 205 -6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 209 -9 0 210 -4 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 203 -14 0 206 -12 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -15 19 210 -12 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -19 19 210 -19 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 202 -20 19 204 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 203 -1 19 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 -7 19 210 -7 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 5 209 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 7 210 -20 9 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 210 -20 15 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 11 208 -20 13 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 6 208 -20 11 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 201 -20 2 210 -20 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 1 205 -1 3 207 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 206 -1 2 208 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 201 -1 4 210 -1 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 16 201 -1 19 203 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 14 210 -1 15 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 209 -1 16 210 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 3 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -19 11 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -16 6 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -16 10 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -15 9 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -19 4 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 -19 4 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -19 10 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 10 202 -19 10 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -18 5 201 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -18 5 202 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -17 6 201 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 6 202 -17 6 202 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 9 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 -17 9 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -16 8 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 7 202 -16 8 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 9 202 -19 minecraft:dirt
execute if score #zs room matches 2 run fill 5 203 -19 9 203 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -18 9 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill 6 203 -18 9 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 -17 8 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill 7 203 -17 8 203 -17 minecraft:podzol
execute if score #zs room matches 2 positioned 8 201 -2 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 1 201 -8 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 14 201 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 2 201 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 13 201 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 16 201 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 1 201 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 8 201 -14 run function rlk:room/prop/i_petal
return 3
