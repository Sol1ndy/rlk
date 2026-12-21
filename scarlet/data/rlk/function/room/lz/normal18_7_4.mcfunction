# 구역 건설 (normal18_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 40 -41 214 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 41 -42 214 58 minecraft:air
execute if score #zs room matches 3 run fill -59 213 41 -42 213 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -54 204 47 -53 204 48 minecraft:gravel
execute if score #zs room matches 4 run fill -58 204 48 -57 204 49 minecraft:packed_mud
execute if score #zs room matches 4 run fill -60 214 58 -60 214 58 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 213 48 -60 214 50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -60 205 44 -60 206 49 minecraft:andesite
execute if score #zs room matches 4 run fill -41 206 53 -41 208 57 minecraft:calcite
execute if score #zs room matches 4 run fill -41 214 50 -41 214 50 minecraft:cobblestone
execute if score #zs room matches 4 run fill -41 203 42 -41 206 42 minecraft:calcite
execute if score #zs room matches 4 run fill -41 211 54 -41 213 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -55 203 40 -51 205 40 minecraft:calcite
execute if score #zs room matches 4 run fill -47 213 40 -42 214 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -49 209 40 -44 211 40 minecraft:moss_block
execute if score #zs room matches 4 run fill -54 213 40 -50 214 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 4 run fill -52 207 40 -49 208 40 minecraft:moss_block
execute if score #zs room matches 4 run fill -57 201 59 -57 214 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 4 run fill -55 210 59 -52 212 59 minecraft:andesite
execute if score #zs room matches 4 run fill -45 211 59 -43 211 59 minecraft:andesite
execute if score #zs room matches 4 run fill -59 201 41 -58 203 42 minecraft:dirt
execute if score #zs room matches 4 run fill -59 204 41 -58 204 42 minecraft:podzol
execute if score #zs room matches 4 run fill -50 201 41 -42 203 42 minecraft:dirt
execute if score #zs room matches 4 run fill -50 204 41 -42 204 42 minecraft:podzol
execute if score #zs room matches 4 run fill -59 201 43 -59 203 58 minecraft:dirt
execute if score #zs room matches 4 run fill -59 204 43 -59 204 58 minecraft:podzol
execute if score #zs room matches 4 run fill -48 201 43 -42 203 54 minecraft:dirt
execute if score #zs room matches 4 run fill -48 204 43 -42 204 54 minecraft:podzol
execute if score #zs room matches 4 run fill -49 201 45 -49 203 54 minecraft:dirt
execute if score #zs room matches 4 run fill -49 204 45 -49 204 54 minecraft:podzol
execute if score #zs room matches 4 run fill -58 201 46 -58 203 58 minecraft:dirt
execute if score #zs room matches 4 run fill -58 204 46 -58 204 58 minecraft:podzol
execute if score #zs room matches 4 run fill -54 201 46 -50 203 54 minecraft:dirt
execute if score #zs room matches 5 run fill -54 204 46 -50 204 54 minecraft:podzol
execute if score #zs room matches 6 run fill -57 201 47 -55 203 58 minecraft:dirt
execute if score #zs room matches 7 run fill -57 204 47 -55 204 58 minecraft:podzol
execute if score #zs room matches 8 run fill -46 201 55 -42 203 55 minecraft:dirt
execute if score #zs room matches 9 run fill -46 204 55 -42 204 55 minecraft:podzol
execute if score #zs room matches 10 run fill -57 201 41 -51 204 42 minecraft:dirt
execute if score #zs room matches 11 run fill -57 205 41 -51 205 42 minecraft:podzol
execute if score #zs room matches 11 run fill -58 201 43 -57 204 45 minecraft:dirt
execute if score #zs room matches 11 run fill -58 205 43 -57 205 45 minecraft:podzol
execute if score #zs room matches 11 run fill -54 201 43 -51 204 45 minecraft:dirt
execute if score #zs room matches 11 run fill -54 205 43 -51 205 45 minecraft:podzol
execute if score #zs room matches 11 run fill -56 201 45 -55 204 46 minecraft:dirt
execute if score #zs room matches 11 run fill -56 205 45 -55 205 46 minecraft:podzol
execute if score #zs room matches 11 run fill -50 201 45 -50 204 45 minecraft:dirt
execute if score #zs room matches 11 run fill -50 205 45 -50 205 45 minecraft:podzol
execute if score #zs room matches 11 run fill -57 201 46 -57 204 46 minecraft:dirt
execute if score #zs room matches 11 run fill -57 205 46 -57 205 46 minecraft:podzol
execute if score #zs room matches 11 run fill -54 201 55 -47 204 55 minecraft:dirt
execute if score #zs room matches 11 run fill -54 205 55 -47 205 55 minecraft:podzol
execute if score #zs room matches 11 run fill -54 201 56 -54 204 58 minecraft:dirt
execute if score #zs room matches 11 run fill -54 205 56 -54 205 58 minecraft:podzol
execute if score #zs room matches 11 run fill -46 201 56 -42 204 56 minecraft:dirt
execute if score #zs room matches 11 run fill -46 205 56 -42 205 56 minecraft:podzol
execute if score #zs room matches 11 run fill -42 201 57 -42 204 58 minecraft:dirt
execute if score #zs room matches 11 run fill -42 205 57 -42 205 58 minecraft:podzol
execute if score #zs room matches 11 run fill -53 201 56 -47 205 56 minecraft:dirt
execute if score #zs room matches 11 run fill -53 206 56 -47 206 56 minecraft:podzol
execute if score #zs room matches 11 run fill -53 201 57 -52 205 58 minecraft:dirt
execute if score #zs room matches 11 run fill -53 206 57 -52 206 58 minecraft:podzol
execute if score #zs room matches 11 run fill -46 201 57 -43 205 57 minecraft:dirt
execute if score #zs room matches 11 run fill -46 206 57 -43 206 57 minecraft:podzol
execute if score #zs room matches 11 run fill -44 201 58 -43 205 58 minecraft:dirt
execute if score #zs room matches 11 run fill -44 206 58 -43 206 58 minecraft:podzol
execute if score #zs room matches 11 run fill -51 201 57 -47 206 58 minecraft:dirt
execute if score #zs room matches 11 run fill -51 207 57 -47 207 58 minecraft:podzol
execute if score #zs room matches 11 run fill -46 201 58 -45 206 58 minecraft:dirt
execute if score #zs room matches 11 run fill -46 207 58 -45 207 58 minecraft:podzol
execute if score #zs room matches 11 run fill -50 201 43 -49 210 44 minecraft:stone_bricks
execute if score #zs room matches 11 run fill -50 211 43 -49 211 44 minecraft:podzol
execute if score #zs room matches 11 run fill -56 201 44 -55 211 44 minecraft:mossy_stone_bricks
execute if score #zs room matches 11 run fill -56 212 44 -55 212 44 minecraft:podzol
execute if score #zs room matches 11 run fill -56 201 43 -55 211 43 minecraft:stone_bricks
execute if score #zs room matches 11 run fill -56 212 43 -55 212 43 minecraft:podzol
execute if score #zs room matches 11 positioned -42 205 41 run function rlk:room/prop/i_lantern
execute if score #zs room matches 11 positioned -44 206 56 run function rlk:room/prop/i_pillar
execute if score #zs room matches 11 positioned -58 205 42 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -49 208 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -46 205 49 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -52 206 45 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 positioned -48 205 52 run function rlk:room/prop/i_flower
execute if score #zs room matches 11 positioned -57 206 41 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -51 205 46 run function rlk:room/prop/i_grass
execute if score #zs room matches 11 positioned -45 205 51 run function rlk:room/prop/i_petal
execute if score #zs room matches 11 run setblock -49 212 44 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -49 212 43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -50 212 44 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -55 213 44 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -50 212 43 minecraft:short_grass keep
execute if score #zs room matches 11 run setblock -55 213 43 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 11 run setblock -56 213 44 minecraft:short_grass keep
execute if score #zs room matches 12 positioned -55 205 54 run function rlk:room/prop/i_house_a_r1
execute if score #zs room matches 12 positioned -59 205 54 run function rlk:room/prop/i_grass
return 12
