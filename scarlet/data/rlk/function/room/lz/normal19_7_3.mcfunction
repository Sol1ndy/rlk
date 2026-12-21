# 구역 건설 (normal19_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -18 200 -53 -17 200 -50 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -19 200 -53 -16 200 -51 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 209 -54 -20 209 -49 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 209 -45 -20 210 -44 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 -60 -20 202 -58 minecraft:andesite
execute if score #zs room matches 2 run fill -1 204 -56 -1 205 -52 minecraft:cobblestone
execute if score #zs room matches 2 run fill -1 209 -58 -1 210 -53 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 202 -46 -1 202 -42 minecraft:andesite
execute if score #zs room matches 2 run fill -1 209 -50 -1 210 -50 minecraft:granite
execute if score #zs room matches 2 run fill -16 201 -60 -12 202 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -10 201 -60 -8 201 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -11 209 -60 -10 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -16 201 -41 -11 201 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -19 209 -41 -17 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 210 -41 -11 210 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -14 209 -41 -13 210 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -14 201 -45 -6 201 -45 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -44 -15 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -44 -6 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -43 -17 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -43 -5 201 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -44 -7 201 -44 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -44 -7 202 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -43 -10 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -43 -10 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -43 -7 207 -43 minecraft:andesite
execute if score #zs room matches 2 run fill -9 208 -43 -7 208 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -42 -7 207 -42 minecraft:stone
execute if score #zs room matches 2 run fill -9 208 -42 -7 208 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -12 201 -57 run function rlk:room/prop/p_lantern
execute if score #zs room matches 2 positioned -10 201 -56 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -10 201 -57 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -10 201 -49 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -5 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned -12 201 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -14 201 -51 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 run setblock -9 209 -43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -9 209 -42 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -8 209 -43 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 -42 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -7 209 -43 minecraft:azalea_leaves[persistent=true] keep
return 3
