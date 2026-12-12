# 구역 건설 (first5_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 9 16 200 11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 11 200 11 14 200 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 200 11 4 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 0 204 11 0 204 16 minecraft:tuff
execute if score #zs room matches 2 run fill 0 208 10 0 210 12 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 202 12 0 205 16 minecraft:tuff
execute if score #zs room matches 2 run fill 0 204 14 0 206 17 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 205 12 0 205 17 minecraft:andesite
execute if score #zs room matches 2 run fill 0 202 1 0 203 1 minecraft:andesite
execute if score #zs room matches 2 run fill 19 208 6 19 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill 19 201 11 19 203 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 203 4 19 205 5 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 11 19 210 14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 210 4 19 210 8 minecraft:andesite
execute if score #zs room matches 2 run fill 2 209 0 5 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill 8 210 0 9 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 208 0 15 210 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 203 0 16 206 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 5 210 19 6 210 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 10 205 19 11 208 19 minecraft:granite
execute if score #zs room matches 2 run fill 19 210 19 19 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 7 201 15 13 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 16 8 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 16 18 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill 7 201 17 7 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 18 8 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 16 13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 9 202 16 13 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 17 8 201 17 minecraft:dirt
execute if score #zs room matches 2 run fill 8 202 17 8 202 17 minecraft:podzol
execute if score #zs room matches 2 run fill 14 201 17 18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill 14 202 17 18 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned 3 201 9 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 9 203 18 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned 12 203 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 6 201 9 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 15 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 15 203 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 5 201 6 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 203 18 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 10 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 6 201 8 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 7 201 1 run function rlk:room/prop/p_wildflower
return 3
