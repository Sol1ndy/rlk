# 구역 건설 (levelup6_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -60 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 210 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 210 -20 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -1 -42 210 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 209 -2 minecraft:air
execute if score #zs room matches 2 run fill -59 210 -19 -42 210 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -59 201 -12 -56 201 -11 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 204 -15 -60 207 -14 minecraft:andesite
execute if score #zs room matches 2 run fill -60 204 -16 -60 207 -12 minecraft:tuff
execute if score #zs room matches 2 run fill -60 211 -14 -60 211 -13 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -9 -41 211 -5 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 210 -19 -41 211 -18 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -41 210 -3 -41 210 -1 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 201 -18 -41 203 -15 minecraft:cobblestone
execute if score #zs room matches 3 run fill -41 202 -19 -41 202 -19 minecraft:andesite
execute if score #zs room matches 3 run fill -51 208 -20 -47 208 -20 minecraft:tuff
execute if score #zs room matches 3 run fill -52 206 -20 -48 206 -20 minecraft:andesite
execute if score #zs room matches 3 run fill -47 210 -20 -42 211 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -54 211 -1 -49 211 -1 minecraft:moss_block
execute if score #zs room matches 3 run fill -47 209 -1 -45 211 -1 minecraft:tuff
execute if score #zs room matches 3 run fill -54 210 -1 -52 211 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -60 211 -20 -60 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -41 211 -20 -41 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 211 -20 -42 211 -20 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 211 -1 -42 211 -1 minecraft:polished_deepslate
execute if score #zs room matches 3 run fill -59 211 -19 -42 211 -2 minecraft:air
execute if score #zs room matches 3 run fill -59 201 -19 -45 201 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -14 -46 201 -3 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -13 -43 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -8 -42 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -59 201 -2 -50 201 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -19 -42 201 -18 minecraft:dirt
execute if score #zs room matches 3 run fill -44 202 -19 -42 202 -18 minecraft:podzol
execute if score #zs room matches 3 run fill -44 201 -17 -44 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -44 202 -17 -44 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -45 201 -14 -45 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -45 202 -14 -45 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 -14 -43 201 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -43 202 -14 -43 202 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -13 -42 201 -9 minecraft:dirt
execute if score #zs room matches 3 run fill -42 202 -13 -42 202 -9 minecraft:podzol
execute if score #zs room matches 3 run fill -43 201 -17 -42 202 -15 minecraft:dirt
execute if score #zs room matches 3 run fill -43 203 -17 -42 203 -15 minecraft:podzol
execute if score #zs room matches 3 run fill -42 201 -14 -42 202 -14 minecraft:dirt
execute if score #zs room matches 3 run fill -42 203 -14 -42 203 -14 minecraft:podzol
execute if score #zs room matches 3 run fill -48 201 -2 -46 207 -2 minecraft:mossy_stone_bricks
execute if score #zs room matches 3 run fill -48 208 -2 -46 208 -2 minecraft:podzol
execute if score #zs room matches 3 run fill -49 201 -2 -49 207 -2 minecraft:stone_bricks
execute if score #zs room matches 3 run fill -49 208 -2 -49 208 -2 minecraft:podzol
execute if score #zs room matches 3 positioned -56 202 -6 run function rlk:room/prop/i_shop_r1
execute if score #zs room matches 3 positioned -53 202 -5 run function rlk:room/prop/i_fence_z
execute if score #zs room matches 3 positioned -42 202 -8 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned -44 202 -9 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -47 202 -7 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -51 202 -17 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -43 203 -19 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -49 202 -12 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -59 202 -12 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -44 203 -17 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -47 202 -18 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -57 202 -6 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 run setblock -48 209 -2 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -47 209 -2 minecraft:cherry_leaves[persistent=true] keep
return 4
