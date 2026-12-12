# 구역 건설 (normal21_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -41 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -41 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -59 -41 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -41 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 2 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -41 -22 209 -41 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 3 run fill -40 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -47 200 -52 -44 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -56 200 -59 -55 200 -56 minecraft:rooted_dirt
execute if score #zs room matches 3 run fill -55 200 -53 -52 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 3 run fill -32 200 -57 -28 200 -54 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -57 200 -56 -54 200 -53 minecraft:rooted_dirt
execute if score #zs room matches 4 run fill -52 200 -55 -51 200 -52 minecraft:gravel
execute if score #zs room matches 4 run fill -50 200 -44 -46 200 -43 minecraft:gravel
execute if score #zs room matches 4 run fill -38 200 -51 -37 200 -48 minecraft:gravel
execute if score #zs room matches 4 run fill -60 207 -51 -60 209 -50 minecraft:moss_block
execute if score #zs room matches 4 run fill -60 207 -55 -60 209 -55 minecraft:granite
execute if score #zs room matches 4 run fill -60 201 -53 -60 201 -51 minecraft:cobblestone
execute if score #zs room matches 4 run fill -48 206 -60 -44 206 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -42 209 -60 -41 210 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -58 204 -60 -57 204 -60 minecraft:tuff
execute if score #zs room matches 4 run fill -58 201 -41 -57 201 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -56 209 -41 -53 210 -41 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -46 204 -41 -45 205 -41 minecraft:tuff
execute if score #zs room matches 4 run fill -57 210 -41 -52 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -21 208 -51 -21 210 -51 minecraft:moss_block
execute if score #zs room matches 4 run fill -21 204 -51 -21 207 -48 minecraft:tuff
execute if score #zs room matches 4 run fill -21 201 -47 -21 203 -42 minecraft:granite
execute if score #zs room matches 4 run fill -21 209 -43 -21 210 -41 minecraft:andesite
execute if score #zs room matches 4 run fill -21 207 -48 -21 207 -44 minecraft:cobblestone
execute if score #zs room matches 4 run fill -30 201 -60 -27 201 -60 minecraft:moss_block
execute if score #zs room matches 4 run fill -32 201 -60 -30 202 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 206 -60 -25 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -33 210 -60 -28 210 -60 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -25 205 -60 -23 207 -60 minecraft:mossy_cobblestone
execute if score #zs room matches 4 run fill -28 203 -41 -27 206 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -27 210 -41 -23 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -38 209 -41 -36 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -34 203 -41 -32 206 -41 minecraft:moss_block
execute if score #zs room matches 4 run fill -30 210 -41 -27 210 -41 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 210 -60 -60 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -60 -41 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -41 -41 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -59 -41 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 4 run fill -46 201 -58 -44 201 -58 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -57 -47 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -43 201 -57 -42 201 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -56 -48 201 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -42 201 -56 -42 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 -55 -49 201 -53 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -55 -43 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -55 -41 201 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -54 -45 201 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -53 -48 201 -51 minecraft:podzol
execute if score #zs room matches 4 run fill -32 201 -48 -31 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -30 201 -47 -30 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 -46 -59 201 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -35 201 -46 -33 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -41 201 -45 -36 201 -43 minecraft:podzol
execute if score #zs room matches 4 run fill -29 201 -44 -29 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -40 201 -42 -36 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -28 201 -42 -28 201 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -46 -58 201 -46 minecraft:andesite
execute if score #zs room matches 4 run fill -58 202 -46 -58 202 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -57 -44 201 -57 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -57 -44 202 -57 minecraft:podzol
execute if score #zs room matches 4 run fill -47 201 -56 -47 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -47 202 -56 -47 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -44 201 -56 -43 201 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -44 202 -56 -43 202 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 -55 -48 201 -54 minecraft:dirt
execute if score #zs room matches 4 run fill -48 202 -55 -48 202 -54 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -55 -45 201 -55 minecraft:dirt
execute if score #zs room matches 4 run fill -46 202 -55 -45 202 -55 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -45 -58 201 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -58 202 -45 -58 202 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 -44 -58 201 -44 minecraft:stone
execute if score #zs room matches 4 run fill -58 202 -44 -58 202 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -46 -57 202 -46 minecraft:andesite
execute if score #zs room matches 4 run fill -57 203 -46 -57 203 -46 minecraft:podzol
execute if score #zs room matches 4 run fill -46 201 -56 -45 202 -56 minecraft:dirt
execute if score #zs room matches 4 run fill -46 203 -56 -45 203 -56 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -45 -57 202 -45 minecraft:dirt
execute if score #zs room matches 4 run fill -57 203 -45 -57 203 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -57 201 -44 -57 202 -44 minecraft:stone
execute if score #zs room matches 4 run fill -57 203 -44 -57 203 -44 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -48 -55 203 -45 minecraft:andesite
execute if score #zs room matches 4 run fill -56 204 -48 -55 204 -45 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 -48 -52 203 -42 minecraft:stone
execute if score #zs room matches 4 run fill -54 204 -48 -52 204 -42 minecraft:podzol
execute if score #zs room matches 4 run fill -56 201 -44 -55 203 -42 minecraft:stone
execute if score #zs room matches 4 run fill -56 204 -44 -55 204 -42 minecraft:podzol
execute if score #zs room matches 4 positioned -53 201 -53 run function rlk:room/prop/p_lantern
execute if score #zs room matches 4 positioned -36 202 -43 run function rlk:room/prop/p_hay
execute if score #zs room matches 4 positioned -27 201 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -32 201 -49 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -45 203 -55 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -47 201 -53 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -51 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -34 201 -52 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -38 201 -48 run function rlk:room/prop/p_litter
execute if score #zs room matches 4 positioned -23 201 -51 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -22 201 -43 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -38 201 -59 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -55 205 -48 run function rlk:room/prop/p_grass
execute if score #zs room matches 4 positioned -41 201 -48 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -39 201 -58 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 4 positioned -28 201 -44 run function rlk:room/prop/p_grass
execute if score #zs room matches 5 positioned -31 201 -56 run function rlk:room/prop/p_oak_big
execute if score #zs room matches 5 positioned -37 201 -55 run function rlk:room/prop/p_oak_big
return 5
