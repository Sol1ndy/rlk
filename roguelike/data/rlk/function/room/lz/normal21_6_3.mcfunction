# 구역 건설 (normal21_6, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -9 200 -56 -8 200 -53 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -13 200 -44 -11 200 -42 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 206 -56 -20 207 -55 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 208 -44 -20 210 -42 minecraft:andesite
execute if score #zs room matches 2 run fill -20 206 -47 -20 208 -44 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 203 -50 -1 206 -48 minecraft:andesite
execute if score #zs room matches 2 run fill -1 201 -51 -1 201 -47 minecraft:andesite
execute if score #zs room matches 2 run fill -1 204 -49 -1 204 -45 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 209 -50 -1 209 -46 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 201 -52 -1 202 -48 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -7 209 -60 -4 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -6 210 -60 -6 210 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -15 209 -60 -15 210 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -19 209 -60 -15 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 -60 -7 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -14 210 -41 -11 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -17 204 -41 -14 206 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -44 -17 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -43 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -43 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -12 201 -59 -8 205 -59 minecraft:andesite
execute if score #zs room matches 2 run fill -12 206 -59 -8 206 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -59 -13 205 -59 minecraft:stone
execute if score #zs room matches 2 run fill -13 206 -59 -13 206 -59 minecraft:podzol
execute if score #zs room matches 2 positioned -3 201 -43 run function rlk:room/prop/p_boulder
execute if score #zs room matches 2 positioned -11 201 -55 run function rlk:room/prop/p_boulder_s
execute if score #zs room matches 2 positioned -7 201 -52 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -5 201 -45 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -3 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -2 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -17 201 -56 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -11 201 -52 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -11 201 -50 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -14 201 -47 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 run setblock -13 207 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -12 207 -59 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -10 207 -59 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 207 -59 minecraft:short_grass keep
execute if score #zs room matches 3 positioned -5 201 -52 run function rlk:room/prop/p_oak_big
return 3
