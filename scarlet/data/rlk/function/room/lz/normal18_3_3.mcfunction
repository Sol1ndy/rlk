# 구역 건설 (normal18_3, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 4 -3 200 6 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 4 -18 200 5 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 203 2 -20 204 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 205 7 -20 205 7 minecraft:granite
execute if score #zs room matches 2 run fill -20 210 14 -20 210 17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 6 -20 210 9 minecraft:tuff
execute if score #zs room matches 2 run fill -1 206 9 -1 207 10 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 0 -1 210 1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 207 13 -1 207 18 minecraft:andesite
execute if score #zs room matches 2 run fill -1 203 12 -1 206 16 minecraft:tuff
execute if score #zs room matches 2 run fill -18 209 0 -16 210 0 minecraft:tuff
execute if score #zs room matches 2 run fill -1 209 0 -1 209 0 minecraft:moss_block
execute if score #zs room matches 2 run fill -17 202 0 -16 204 0 minecraft:andesite
execute if score #zs room matches 2 run fill -10 209 0 -8 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 201 0 -14 204 0 minecraft:cobblestone
execute if score #zs room matches 2 run fill -18 202 0 -15 203 0 minecraft:tuff
execute if score #zs room matches 2 run fill -2 206 19 -1 207 19 minecraft:tuff
execute if score #zs room matches 2 run fill -7 202 19 -5 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 202 19 -5 204 19 minecraft:tuff
execute if score #zs room matches 2 run fill -20 204 19 -15 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 208 19 -20 209 19 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -16 201 13 -16 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 14 -17 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 14 -15 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 15 -18 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 15 -12 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 16 -19 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 16 -12 201 16 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 17 -12 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -11 201 18 -11 201 18 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 15 -15 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -17 202 15 -15 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 16 -18 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -18 202 16 -18 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 16 -14 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 16 -14 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 17 -19 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 17 -19 202 18 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 17 -13 201 18 minecraft:dirt
execute if score #zs room matches 2 run fill -13 202 17 -13 202 18 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 18 run function rlk:room/prop/p_fence_x
execute if score #zs room matches 2 positioned -4 201 16 run function rlk:room/prop/p_ruin_x
execute if score #zs room matches 2 positioned -19 201 9 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -5 201 16 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -7 201 2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -4 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -10 201 9 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -15 201 8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -3 201 4 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -7 201 10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -11 201 8 run function rlk:room/prop/p_grass
return 3
