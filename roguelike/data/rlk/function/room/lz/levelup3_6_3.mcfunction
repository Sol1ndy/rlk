# 구역 건설 (levelup3_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -1 -42 209 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -19 -42 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -55 200 -16 -54 200 -14 minecraft:gravel
execute if score #zs room matches 2 run fill -52 200 -12 -51 200 -11 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -55 200 -6 -54 200 -3 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 210 -4 -60 210 -2 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 210 -19 -60 210 -14 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -60 202 -7 -60 204 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -60 203 -19 -60 206 -18 minecraft:tuff
execute if score #zs room matches 2 run fill -60 205 -14 -60 208 -10 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 204 -17 -60 207 -13 minecraft:tuff
execute if score #zs room matches 2 run fill -41 202 -13 -41 204 -11 minecraft:andesite
execute if score #zs room matches 2 run fill -41 207 -11 -41 210 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -41 201 -9 -41 202 -7 minecraft:andesite
execute if score #zs room matches 2 run fill -48 210 -20 -46 210 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -52 201 -20 -50 202 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -43 203 -20 -41 204 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -49 205 -20 -46 206 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -57 207 -20 -56 209 -20 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -46 209 -1 -45 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -52 207 -1 -49 207 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -50 205 -1 -48 205 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -44 210 -1 -42 210 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -57 209 -1 -57 210 -1 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -1 -42 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -44 201 -19 -42 201 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -17 -44 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -45 201 -14 -45 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -10 -42 201 -9 minecraft:podzol
execute if score #zs room matches 2 run fill -43 201 -17 -42 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -43 202 -17 -42 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -44 201 -14 -44 201 -11 minecraft:dirt
execute if score #zs room matches 2 run fill -44 202 -14 -44 202 -11 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -10 -56 206 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -57 207 -10 -56 207 -10 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -11 -56 206 -11 minecraft:stone
execute if score #zs room matches 2 run fill -57 207 -11 -56 207 -11 minecraft:podzol
execute if score #zs room matches 2 positioned -48 201 -4 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -43 203 -11 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -55 201 -2 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -59 201 -19 run function rlk:room/prop/p_ruin_z
execute if score #zs room matches 2 positioned -57 201 -14 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -42 201 -6 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -43 202 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -54 201 -14 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -50 201 -10 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -59 201 -4 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 run setblock -57 208 -11 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -56 208 -11 minecraft:azalea_leaves[persistent=true] keep
return 3
