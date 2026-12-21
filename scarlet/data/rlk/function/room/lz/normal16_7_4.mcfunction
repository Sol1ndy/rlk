# 구역 건설 (normal16_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -60 59 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -60 59 210 -41 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -59 58 210 -42 minecraft:air
execute if score #zs room matches 3 run fill 41 209 -59 58 209 -42 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 54 200 -45 57 200 -43 minecraft:moss_block
execute if score #zs room matches 5 run fill 44 200 -54 47 200 -51 minecraft:packed_mud
execute if score #zs room matches 6 run fill 50 200 -52 54 200 -51 minecraft:packed_mud
execute if score #zs room matches 7 run fill 40 201 -57 40 210 -57 minecraft:stripped_dark_oak_log
execute if score #zs room matches 8 run fill 40 205 -57 40 205 -56 minecraft:cobblestone
execute if score #zs room matches 8 run fill 40 210 -43 40 210 -43 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 210 -58 59 210 -53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 210 -59 59 210 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 59 203 -52 59 206 -51 minecraft:tuff
execute if score #zs room matches 8 run fill 47 206 -60 50 206 -60 minecraft:andesite
execute if score #zs room matches 8 run fill 41 201 -60 41 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 8 run fill 40 207 -60 45 210 -60 minecraft:andesite
execute if score #zs room matches 8 run fill 51 203 -60 53 203 -60 minecraft:moss_block
execute if score #zs room matches 8 run fill 41 201 -60 41 201 -60 minecraft:calcite
execute if score #zs room matches 8 run fill 55 210 -60 55 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 41 206 -41 41 209 -41 minecraft:calcite
execute if score #zs room matches 8 run fill 48 210 -41 48 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 47 210 -41 47 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 8 run fill 51 201 -59 51 201 -58 minecraft:podzol
execute if score #zs room matches 8 run fill 52 201 -58 52 201 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 53 201 -56 54 201 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 -55 55 201 -54 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 -54 56 201 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 58 201 -54 58 201 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 -53 57 201 -53 minecraft:podzol
execute if score #zs room matches 8 run fill 52 201 -59 53 201 -59 minecraft:dirt
execute if score #zs room matches 8 run fill 52 202 -59 53 202 -59 minecraft:podzol
execute if score #zs room matches 8 run fill 53 201 -58 53 201 -57 minecraft:dirt
execute if score #zs room matches 8 run fill 53 202 -58 53 202 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 54 201 -57 54 201 -57 minecraft:dirt
execute if score #zs room matches 8 run fill 54 202 -57 54 202 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 -56 55 201 -56 minecraft:dirt
execute if score #zs room matches 8 run fill 55 202 -56 55 202 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 -55 58 201 -55 minecraft:dirt
execute if score #zs room matches 8 run fill 56 202 -55 58 202 -55 minecraft:podzol
execute if score #zs room matches 8 run fill 57 201 -54 57 201 -54 minecraft:dirt
execute if score #zs room matches 8 run fill 57 202 -54 57 202 -54 minecraft:podzol
execute if score #zs room matches 8 run fill 54 201 -59 58 202 -58 minecraft:dirt
execute if score #zs room matches 8 run fill 54 203 -59 58 203 -58 minecraft:podzol
execute if score #zs room matches 8 run fill 55 201 -57 58 202 -57 minecraft:dirt
execute if score #zs room matches 8 run fill 55 203 -57 58 203 -57 minecraft:podzol
execute if score #zs room matches 8 run fill 56 201 -56 58 202 -56 minecraft:dirt
execute if score #zs room matches 8 run fill 56 203 -56 58 203 -56 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 -52 41 207 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 8 run fill 41 208 -52 41 208 -49 minecraft:podzol
execute if score #zs room matches 8 run fill 41 201 -54 41 207 -53 minecraft:stone_bricks
execute if score #zs room matches 8 run fill 41 208 -54 41 208 -53 minecraft:podzol
execute if score #zs room matches 8 positioned 56 202 -53 run function rlk:room/prop/i_lantern
execute if score #zs room matches 8 positioned 45 201 -59 run function rlk:room/prop/i_rock
execute if score #zs room matches 8 positioned 54 201 -51 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 50 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 46 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 53 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 52 201 -45 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 56 201 -43 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 51 201 -51 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 positioned 43 201 -47 run function rlk:room/prop/i_grass
execute if score #zs room matches 8 positioned 56 204 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 8 positioned 52 201 -42 run function rlk:room/prop/i_flower
execute if score #zs room matches 8 run setblock 41 209 -50 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 209 -52 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 209 -51 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 209 -49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 8 run setblock 41 209 -54 minecraft:short_grass keep
execute if score #zs room matches 8 run setblock 41 209 -53 minecraft:short_grass keep
return 9
