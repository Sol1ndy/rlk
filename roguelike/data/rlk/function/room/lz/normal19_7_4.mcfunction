# 구역 건설 (normal19_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -7 200 -58 -5 200 -56 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -19 200 -51 -17 200 -49 minecraft:moss_block
execute if score #zs room matches 2 run fill -6 200 -48 -3 200 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 200 -57 -16 200 -54 minecraft:gravel
execute if score #zs room matches 2 run fill -20 201 -51 -20 202 -47 minecraft:tuff
execute if score #zs room matches 2 run fill -20 201 -49 -20 201 -44 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -46 -20 210 -44 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 209 -54 -20 210 -49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 209 -56 -1 210 -51 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -1 206 -47 -1 206 -43 minecraft:andesite
execute if score #zs room matches 2 run fill -1 206 -55 -1 207 -53 minecraft:andesite
execute if score #zs room matches 2 run fill -3 201 -60 -3 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -10 205 -60 -9 208 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -13 201 -60 -13 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -10 205 -41 -7 208 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -3 210 -41 -3 210 -41 minecraft:cherry_leaves[persistent=true]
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
execute if score #zs room matches 2 run fill -9 201 -43 -7 207 -43 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -9 208 -43 -7 208 -43 minecraft:podzol
execute if score #zs room matches 2 run fill -9 201 -42 -7 207 -42 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -9 208 -42 -7 208 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -5 201 -56 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -17 201 -59 run function rlk:room/prop/i_torii_x
execute if score #zs room matches 2 positioned -15 201 -57 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -2 201 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -11 201 -49 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -17 201 -51 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -11 203 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -6 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -12 201 -46 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -8 201 -58 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -2 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -13 201 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 run setblock -9 209 -42 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -8 209 -43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 -42 minecraft:cherry_leaves[persistent=true] keep
return 3
