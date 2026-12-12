# 구역 건설 (first11_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 207 1 0 208 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 201 9 0 202 11 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 202 17 0 205 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 204 11 0 206 12 minecraft:tuff
execute if score #zs room matches 2 run fill 0 210 0 0 210 3 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 201 11 0 202 14 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 10 19 210 11 minecraft:tuff
execute if score #zs room matches 2 run fill 19 209 10 19 210 13 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 209 4 19 209 8 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 209 16 19 210 17 minecraft:tuff
execute if score #zs room matches 2 run fill 17 205 0 18 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 3 210 0 5 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 210 0 10 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 201 19 11 203 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 8 206 19 10 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill 14 203 19 16 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 9 209 19 11 209 19 minecraft:tuff
execute if score #zs room matches 2 run fill 11 209 19 12 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 209 19 7 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 4 201 3 6 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill 2 201 4 2 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 4 8 201 4 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 5 8 201 5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 6 1 201 8 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 6 5 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 9 3 201 10 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 10 4 201 11 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 5 5 201 5 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 5 5 202 5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 4 201 8 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 6 4 202 8 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 9 4 201 9 minecraft:dirt
execute if score #zs room matches 2 run fill 4 202 9 4 202 9 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 7 202 4 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned 3 201 12 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned 11 201 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 8 202 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 18 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 8 201 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 5 201 14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 14 201 11 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 14 201 15 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 3 209 5 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 209 4 minecraft:azalea_leaves[persistent=true] keep
return 3
