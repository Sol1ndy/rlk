# 구역 건설 (normal19_4, 테마 7): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -42 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -42 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -49 200 -49 -46 200 -46 minecraft:moss_block
execute if score #zs room matches 2 run fill -45 200 -52 -44 200 -51 minecraft:gravel
execute if score #zs room matches 2 run fill -50 200 -46 -48 200 -43 minecraft:gravel
execute if score #zs room matches 2 run fill -60 208 -52 -60 210 -49 minecraft:calcite
execute if score #zs room matches 2 run fill -60 204 -56 -60 205 -52 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 203 -58 -60 205 -56 minecraft:calcite
execute if score #zs room matches 2 run fill -41 205 -49 -41 205 -46 minecraft:diorite
execute if score #zs room matches 2 run fill -41 209 -47 -41 210 -42 minecraft:moss_block
execute if score #zs room matches 2 run fill -41 202 -58 -41 204 -57 minecraft:calcite
execute if score #zs room matches 2 run fill -41 210 -51 -41 210 -46 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 201 -60 -52 201 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -57 208 -60 -53 210 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -58 209 -60 -55 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 207 -60 -41 207 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -54 204 -60 -50 205 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -45 204 -41 -41 205 -41 minecraft:prismarine
execute if score #zs room matches 2 run fill -44 201 -41 -41 203 -41 minecraft:moss_block
execute if score #zs room matches 2 run fill -48 210 -41 -45 210 -41 minecraft:birch_leaves[persistent=true]
execute if score #zs room matches 2 run fill -48 209 -41 -44 210 -41 minecraft:diorite
execute if score #zs room matches 2 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -60 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -60 -42 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -41 -42 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -59 -42 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -57 201 -59 -53 201 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -58 -56 201 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -53 201 -58 -53 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -57 -57 201 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -55 -54 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -54 -55 201 -48 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -48 -56 201 -47 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -58 -54 201 -56 minecraft:dirt
execute if score #zs room matches 2 run fill -55 202 -58 -54 202 -56 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -57 -56 201 -51 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -57 -56 202 -51 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -55 -57 201 -51 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -55 -57 202 -51 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -55 -55 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -55 202 -55 -55 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -59 201 -50 -58 201 -49 minecraft:dirt
execute if score #zs room matches 2 run fill -59 202 -50 -58 202 -49 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -48 -42 206 -45 minecraft:calcite
execute if score #zs room matches 2 run fill -42 207 -48 -42 207 -45 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -49 -42 206 -49 minecraft:diorite
execute if score #zs room matches 2 run fill -42 207 -49 -42 207 -49 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -50 -56 207 -49 minecraft:calcite
execute if score #zs room matches 2 run fill -57 208 -50 -56 208 -49 minecraft:podzol
execute if score #zs room matches 2 run fill -51 186 -60 -41 199 -56 minecraft:stone
execute if score #zs room matches 3 run fill -50 186 -59 -42 186 -57 minecraft:clay
execute if score #zs room matches 3 run fill -50 187 -59 -42 188 -57 minecraft:water
execute if score #zs room matches 3 run fill -50 189 -59 -42 201 -57 minecraft:air
execute if score #zs room matches 3 run fill -59 199 -46 -57 199 -42 minecraft:clay
execute if score #zs room matches 3 run fill -59 200 -46 -57 200 -42 minecraft:water
execute if score #zs room matches 3 run setblock -59 200 -43 minecraft:seagrass
execute if score #zs room matches 3 run setblock -57 200 -46 minecraft:seagrass
execute if score #zs room matches 3 positioned -52 201 -59 run function rlk:room/prop/fo_rock
execute if score #zs room matches 3 positioned -46 201 -56 run function rlk:room/prop/fo_lamp
execute if score #zs room matches 3 positioned -56 203 -55 run function rlk:room/prop/fo_rock_s
execute if score #zs room matches 3 positioned -44 201 -49 run function rlk:room/prop/fo_flower
execute if score #zs room matches 3 positioned -43 201 -43 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -53 201 -42 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -53 201 -49 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -58 202 -56 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 positioned -56 203 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -48 201 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -59 203 -54 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -56 202 -58 run function rlk:room/prop/p_grass
execute if score #zs room matches 3 positioned -50 201 -53 run function rlk:room/prop/fo_white
execute if score #zs room matches 3 run setblock -57 209 -50 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -57 209 -49 minecraft:birch_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -56 209 -49 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -42 208 -47 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -42 208 -45 minecraft:short_grass keep
return 4
