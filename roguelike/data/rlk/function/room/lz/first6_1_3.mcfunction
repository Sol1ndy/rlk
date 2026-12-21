# 구역 건설 (first6_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 14 200 -17 15 200 -14 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 11 200 -18 14 200 -16 minecraft:gravel
execute if score #zs room matches 2 run fill 0 205 -4 0 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 208 -14 0 209 -12 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 206 -5 0 206 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -11 0 204 -11 minecraft:granite
execute if score #zs room matches 2 run fill 19 207 -19 19 207 -18 minecraft:andesite
execute if score #zs room matches 2 run fill 19 207 -16 19 207 -11 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -3 19 210 -3 minecraft:andesite
execute if score #zs room matches 2 run fill 12 206 -20 12 207 -20 minecraft:granite
execute if score #zs room matches 2 run fill 10 209 -20 12 210 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 7 202 -20 9 203 -20 minecraft:tuff
execute if score #zs room matches 2 run fill 1 207 -20 1 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill 1 210 -20 6 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 208 -1 19 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill 0 207 -1 0 210 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 4 210 -1 4 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 12 208 -1 16 208 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 15 209 -1 16 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 3 201 -19 4 201 -19 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -18 4 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -15 4 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -14 3 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -13 1 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -19 2 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill 1 202 -19 2 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -18 3 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill 3 202 -18 3 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 8 201 -2 12 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 8 206 -2 12 206 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 9 201 -17 10 207 -16 minecraft:andesite
execute if score #zs room matches 2 run fill 9 208 -17 10 208 -16 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -17 5 207 -16 minecraft:stone
execute if score #zs room matches 2 run fill 4 208 -17 5 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned 17 201 -17 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 17 201 -4 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned 6 201 -5 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 2 201 -8 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 4 201 -14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned 13 201 -19 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 5 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 14 201 -15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 18 201 -14 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock 5 209 -17 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 5 209 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 8 207 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 9 207 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 10 209 -16 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 11 207 -2 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 12 207 -2 minecraft:azalea_leaves[persistent=true] keep
return 3
