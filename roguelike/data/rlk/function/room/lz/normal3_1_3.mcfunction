# 구역 건설 (normal3_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 0 19 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 0 0 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 0 19 209 19 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 0 18 209 0 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 19 18 209 19 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 1 18 208 18 minecraft:air
execute if score #zs room matches 2 run fill 1 209 1 18 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 15 200 6 17 200 9 minecraft:moss_block
execute if score #zs room matches 2 run fill 14 200 7 16 200 8 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 6 200 13 7 200 16 minecraft:gravel
execute if score #zs room matches 2 run fill 0 209 3 0 210 6 minecraft:andesite
execute if score #zs room matches 2 run fill 0 205 5 0 208 7 minecraft:andesite
execute if score #zs room matches 2 run fill 0 203 3 0 206 7 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 207 6 0 207 6 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 201 14 19 203 18 minecraft:moss_block
execute if score #zs room matches 2 run fill 19 207 18 19 210 19 minecraft:tuff
execute if score #zs room matches 2 run fill 19 210 5 19 210 9 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 2 19 208 7 minecraft:moss_block
execute if score #zs room matches 2 run fill 2 201 0 7 201 0 minecraft:moss_block
execute if score #zs room matches 2 run fill 3 208 0 7 208 0 minecraft:andesite
execute if score #zs room matches 2 run fill 4 209 0 9 210 0 minecraft:granite
execute if score #zs room matches 2 run fill 15 210 0 16 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 6 210 0 11 210 0 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 203 0 8 205 0 minecraft:tuff
execute if score #zs room matches 2 run fill 8 204 19 12 204 19 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 209 19 4 210 19 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 9 202 19 11 202 19 minecraft:moss_block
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
execute if score #zs room matches 2 run fill 3 201 8 4 205 9 minecraft:stone
execute if score #zs room matches 2 run fill 3 206 8 4 206 9 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 3 1 207 3 minecraft:andesite
execute if score #zs room matches 2 run fill 1 208 3 1 208 3 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 4 1 207 5 minecraft:stone
execute if score #zs room matches 2 run fill 1 208 4 1 208 5 minecraft:podzol
execute if score #zs room matches 2 positioned 7 201 5 run function rlk:room/prop/p_pillar_ruin
execute if score #zs room matches 2 positioned 5 201 6 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned 7 201 1 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 13 201 5 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 4 203 12 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 16 201 13 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 10 201 4 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 9 201 16 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 18 201 8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock 1 209 3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 209 4 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 207 8 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 4 207 9 minecraft:azalea_leaves[persistent=true] keep
return 3
