# 구역 건설 (normal26_1, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 8 200 -12 10 200 -10 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 3 200 -13 5 200 -10 minecraft:gravel
execute if score #zs room matches 2 run fill 0 202 -13 0 202 -13 minecraft:andesite
execute if score #zs room matches 2 run fill 0 207 -4 0 209 -3 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -8 0 203 -6 minecraft:calcite
execute if score #zs room matches 2 run fill 0 201 -11 0 210 -11 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 0 209 -10 0 210 -6 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 206 -9 19 207 -8 minecraft:andesite
execute if score #zs room matches 2 run fill 19 203 -9 19 205 -6 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 209 -13 19 210 -9 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 -16 19 210 -16 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 209 -20 7 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 14 203 -20 18 206 -20 minecraft:calcite
execute if score #zs room matches 2 run fill 5 210 -20 7 210 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 4 207 -1 4 208 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 2 205 -1 7 207 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 203 -1 16 203 -1 minecraft:calcite
execute if score #zs room matches 2 run fill 2 203 -1 5 206 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill 11 205 -1 11 207 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 5 209 -1 10 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 11 201 -19 12 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -19 17 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 11 201 -18 11 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -18 17 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -17 10 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -17 18 201 -17 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -15 14 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -15 16 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -14 15 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -14 18 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -8 18 201 -8 minecraft:podzol
execute if score #zs room matches 2 run fill 13 201 -19 15 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 13 202 -19 15 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 12 201 -18 12 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 12 202 -18 12 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -18 16 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -18 16 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 15 201 -15 15 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 15 202 -15 15 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 18 201 -12 18 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 18 202 -12 18 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 16 201 -11 17 201 -9 minecraft:dirt
execute if score #zs room matches 2 run fill 16 202 -11 17 202 -9 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -19 5 206 -19 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 5 207 -19 5 207 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -19 10 206 -19 minecraft:stone_bricks
execute if score #zs room matches 2 run fill 6 207 -19 10 207 -19 minecraft:podzol
execute if score #zs room matches 2 positioned 13 203 -16 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 10 201 -12 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 13 201 -3 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 16 203 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 6 201 -16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 5 201 -5 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 15 202 -9 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 9 201 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 17 202 -13 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock 5 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 6 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 7 208 -19 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 8 208 -19 minecraft:cherry_leaves[persistent=true] keep
return 3
