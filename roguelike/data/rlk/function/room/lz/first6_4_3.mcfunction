# 구역 건설 (first6_4, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -20 -41 215 -1 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -19 -42 215 -2 minecraft:air
execute if score #zs room matches 3 run fill -59 214 -19 -42 214 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -59 205 -6 -55 205 -5 minecraft:moss_block
execute if score #zs room matches 5 run fill -55 205 -13 -53 205 -10 minecraft:coarse_dirt
execute if score #zs room matches 6 run fill -45 205 -11 -42 205 -10 minecraft:rooted_dirt
execute if score #zs room matches 7 run fill -60 213 -20 -60 214 -16 minecraft:mossy_cobblestone
execute if score #zs room matches 8 run fill -60 203 -5 -60 206 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 9 run fill -60 215 -20 -60 215 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 10 run fill -60 215 -20 -60 215 -17 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill -41 206 -12 -41 208 -11 minecraft:moss_block
execute if score #zs room matches 11 run fill -41 206 -5 -41 209 -4 minecraft:mossy_cobblestone
execute if score #zs room matches 11 run fill -41 205 -9 -41 207 -5 minecraft:mossy_cobblestone
execute if score #zs room matches 11 run fill -41 213 -19 -41 215 -17 minecraft:mossy_cobblestone
execute if score #zs room matches 11 run fill -41 212 -20 -41 214 -15 minecraft:moss_block
execute if score #zs room matches 11 run fill -41 215 -12 -41 215 -12 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill -51 206 -20 -50 209 -20 minecraft:andesite
execute if score #zs room matches 11 run fill -45 204 -20 -42 205 -20 minecraft:tuff
execute if score #zs room matches 11 run fill -47 215 -20 -43 215 -20 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill -49 204 -1 -49 205 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 11 run fill -44 211 -1 -42 214 -1 minecraft:moss_block
execute if score #zs room matches 11 run fill -54 215 -1 -51 215 -1 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 11 run fill -42 202 -1 -42 204 -1 minecraft:mossy_cobblestone
execute if score #zs room matches 11 run fill -59 201 -19 -59 204 -18 minecraft:dirt
execute if score #zs room matches 11 run fill -59 205 -19 -59 205 -18 minecraft:podzol
execute if score #zs room matches 11 run fill -47 201 -19 -42 204 -18 minecraft:dirt
execute if score #zs room matches 11 run fill -47 205 -19 -42 205 -18 minecraft:podzol
execute if score #zs room matches 11 run fill -46 201 -17 -42 204 -5 minecraft:dirt
execute if score #zs room matches 11 run fill -46 205 -17 -42 205 -5 minecraft:podzol
execute if score #zs room matches 11 run fill -59 201 -14 -59 204 -2 minecraft:dirt
execute if score #zs room matches 11 run fill -59 205 -14 -59 205 -2 minecraft:podzol
execute if score #zs room matches 11 run fill -54 201 -14 -47 204 -6 minecraft:dirt
execute if score #zs room matches 11 run fill -54 205 -14 -47 205 -6 minecraft:podzol
execute if score #zs room matches 12 run fill -57 201 -13 -55 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -57 205 -13 -55 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -58 201 -12 -58 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -58 205 -12 -58 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -54 201 -5 -49 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -54 205 -5 -49 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -48 201 -2 -48 204 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -48 205 -2 -48 205 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -58 201 -19 -57 205 -19 minecraft:dirt
execute if score #zs room matches 12 run fill -58 206 -19 -57 206 -19 minecraft:podzol
execute if score #zs room matches 12 run fill -49 201 -19 -48 205 -19 minecraft:dirt
execute if score #zs room matches 12 run fill -49 206 -19 -48 206 -19 minecraft:podzol
execute if score #zs room matches 12 run fill -58 201 -18 -58 205 -13 minecraft:dirt
execute if score #zs room matches 12 run fill -58 206 -18 -58 206 -13 minecraft:podzol
execute if score #zs room matches 12 run fill -48 201 -18 -48 205 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -48 206 -18 -48 206 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -59 201 -17 -59 205 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -59 206 -17 -59 206 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -47 201 -17 -47 205 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -47 206 -17 -47 206 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -54 201 -15 -49 205 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -54 206 -15 -49 206 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -57 201 -14 -55 205 -14 minecraft:dirt
execute if score #zs room matches 12 run fill -57 206 -14 -55 206 -14 minecraft:podzol
execute if score #zs room matches 12 run fill -48 201 -5 -47 205 -3 minecraft:dirt
execute if score #zs room matches 12 run fill -48 206 -5 -47 206 -3 minecraft:podzol
execute if score #zs room matches 12 run fill -46 201 -4 -42 205 -4 minecraft:dirt
execute if score #zs room matches 12 run fill -46 206 -4 -42 206 -4 minecraft:podzol
execute if score #zs room matches 12 run fill -46 201 -3 -46 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -46 206 -3 -46 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -47 201 -2 -47 205 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -47 206 -2 -47 206 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -56 201 -19 -55 206 -19 minecraft:dirt
execute if score #zs room matches 12 run fill -56 207 -19 -55 207 -19 minecraft:podzol
execute if score #zs room matches 12 run fill -51 201 -19 -50 206 -19 minecraft:dirt
execute if score #zs room matches 12 run fill -51 207 -19 -50 207 -19 minecraft:podzol
execute if score #zs room matches 12 run fill -57 201 -18 -56 206 -18 minecraft:dirt
execute if score #zs room matches 12 run fill -57 207 -18 -56 207 -18 minecraft:podzol
execute if score #zs room matches 12 run fill -50 201 -18 -49 206 -18 minecraft:dirt
execute if score #zs room matches 12 run fill -50 207 -18 -49 207 -18 minecraft:podzol
execute if score #zs room matches 12 run fill -57 201 -17 -57 206 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -57 207 -17 -57 207 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -49 201 -17 -49 206 -16 minecraft:dirt
execute if score #zs room matches 12 run fill -49 207 -17 -49 207 -16 minecraft:podzol
execute if score #zs room matches 12 run fill -54 201 -16 -50 206 -16 minecraft:dirt
execute if score #zs room matches 12 run fill -54 207 -16 -50 207 -16 minecraft:podzol
execute if score #zs room matches 12 run fill -56 201 -15 -55 206 -15 minecraft:dirt
execute if score #zs room matches 12 run fill -56 207 -15 -55 207 -15 minecraft:podzol
execute if score #zs room matches 12 run fill -45 201 -3 -42 206 -2 minecraft:dirt
execute if score #zs room matches 12 run fill -45 207 -3 -42 207 -2 minecraft:podzol
execute if score #zs room matches 12 run fill -54 201 -19 -52 207 -17 minecraft:dirt
execute if score #zs room matches 12 run fill -54 208 -19 -52 208 -17 minecraft:podzol
execute if score #zs room matches 12 run fill -55 201 -18 -55 207 -16 minecraft:dirt
execute if score #zs room matches 12 run fill -55 208 -18 -55 208 -16 minecraft:podzol
execute if score #zs room matches 12 run fill -51 201 -18 -51 207 -17 minecraft:dirt
execute if score #zs room matches 12 run fill -51 208 -18 -51 208 -17 minecraft:podzol
execute if score #zs room matches 12 run fill -56 201 -17 -56 207 -16 minecraft:dirt
execute if score #zs room matches 12 run fill -56 208 -17 -56 208 -16 minecraft:podzol
execute if score #zs room matches 12 run fill -50 201 -17 -50 207 -17 minecraft:dirt
execute if score #zs room matches 12 run fill -50 208 -17 -50 208 -17 minecraft:podzol
execute if score #zs room matches 12 positioned -45 206 -19 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 12 positioned -51 206 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned -52 206 -10 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned -59 206 -8 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 12 positioned -53 207 -15 run function rlk:room/prop/p_litter
execute if score #zs room matches 12 positioned -54 206 -11 run function rlk:room/prop/p_grass
execute if score #zs room matches 12 positioned -43 206 -8 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 12 positioned -59 207 -17 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 13 positioned -56 206 -5 run function rlk:room/prop/p_birch
execute if score #zs room matches 13 positioned -52 209 -17 run function rlk:room/prop/p_ruin_x
return 13
