# 구역 건설 (boss2_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 6 200 12 9 200 13 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 8 200 11 11 200 14 minecraft:gravel
execute if score #zs room matches 2 run fill 0 206 4 0 209 4 minecraft:tuff
execute if score #zs room matches 2 run fill 0 206 4 0 208 8 minecraft:andesite
execute if score #zs room matches 2 run fill 0 206 4 0 207 4 minecraft:granite
execute if score #zs room matches 2 run fill 19 209 13 19 210 13 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 1 19 210 5 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 3 19 201 4 minecraft:andesite
execute if score #zs room matches 2 run fill 19 209 4 19 210 6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 0 19 203 5 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 210 8 19 210 12 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 210 0 10 210 0 minecraft:andesite
execute if score #zs room matches 2 run fill 11 210 0 12 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 3 204 0 4 204 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 16 201 19 17 201 19 minecraft:andesite
execute if score #zs room matches 2 run fill 3 209 19 4 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 202 19 18 202 19 minecraft:andesite
execute if score #zs room matches 2 run fill 6 209 19 10 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 1 206 19 1 206 19 minecraft:andesite
execute if score #zs room matches 2 run fill 7 205 19 9 208 19 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 210 0 0 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 0 19 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 0 18 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 19 18 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 1 18 210 18 minecraft:air
execute if score #zs room matches 2 run fill 1 201 5 2 201 15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 6 4 201 14 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 7 5 201 13 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 4 4 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 3 208 4 4 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 4 202 14 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 3 202 10 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned 11 201 11 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 17 201 17 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 12 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 8 201 1 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 18 201 7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 15 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 3 201 17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 7 201 14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 3 209 4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 3 209 5 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 4 209 5 minecraft:short_grass keep
return 3
