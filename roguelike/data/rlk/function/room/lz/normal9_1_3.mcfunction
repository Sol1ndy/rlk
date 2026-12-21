# 구역 건설 (normal9_1, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -20 19 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -20 18 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -19 18 208 -2 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -19 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 4 200 -14 7 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill 5 200 -9 8 200 -7 minecraft:gravel
execute if score #zs room matches 2 run fill 0 209 -4 0 210 -4 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 208 -3 0 209 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 0 202 -4 0 202 -2 minecraft:cobblestone
execute if score #zs room matches 2 run fill 0 208 -13 0 209 -12 minecraft:tuff
execute if score #zs room matches 2 run fill 0 209 -10 0 210 -8 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 0 209 -7 0 210 -4 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 201 -13 19 203 -8 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 209 -18 19 210 -14 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 19 209 -11 19 210 -6 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 19 209 -18 19 209 -15 minecraft:cobblestone
execute if score #zs room matches 2 run fill 19 207 -18 19 208 -15 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 8 210 -20 9 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 4 205 -20 8 205 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 12 209 -20 13 210 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 13 203 -20 18 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill 4 202 -20 9 205 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 7 208 -20 9 209 -20 minecraft:andesite
execute if score #zs room matches 2 run fill 4 209 -1 7 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 5 210 -1 5 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill 13 202 -1 14 205 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 10 206 -1 15 206 -1 minecraft:andesite
execute if score #zs room matches 2 run fill 8 209 -1 11 210 -1 minecraft:granite
execute if score #zs room matches 2 run fill 8 202 -1 13 203 -1 minecraft:moss_block
execute if score #zs room matches 2 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -20 18 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 1 210 -19 18 210 -2 minecraft:air
execute if score #zs room matches 2 run fill 5 201 -6 5 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 4 201 -5 4 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 6 201 -5 13 201 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 3 201 -4 3 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 10 201 -4 16 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 17 201 -3 17 201 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 5 201 -4 9 201 -2 minecraft:dirt
execute if score #zs room matches 2 run fill 5 202 -4 9 202 -2 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -6 2 205 -5 minecraft:andesite
execute if score #zs room matches 2 run fill 1 206 -6 2 206 -5 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -7 2 205 -7 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -7 2 206 -7 minecraft:podzol
execute if score #zs room matches 2 run fill 1 201 -4 2 205 -2 minecraft:stone
execute if score #zs room matches 2 run fill 1 206 -4 2 206 -2 minecraft:podzol
execute if score #zs room matches 2 positioned 4 201 -8 run function rlk:room/prop/p_crates
execute if score #zs room matches 2 positioned 5 201 -11 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned 8 202 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 11 202 -5 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 6 201 -12 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 13 201 -10 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 202 -2 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned 3 201 -14 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 17 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 11 201 -7 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock 1 207 -7 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 207 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 207 -5 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 1 207 -2 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 2 207 -6 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 2 207 -4 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 2 207 -3 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 2 207 -2 minecraft:azalea_leaves[persistent=true] keep
return 3
