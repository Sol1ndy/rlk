# 구역 건설 (levelup7_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 20 59 200 39 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 20 59 210 39 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 21 58 210 38 minecraft:air
execute if score #zs room matches 3 run fill 41 209 21 58 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 41 200 31 45 200 32 minecraft:gravel
execute if score #zs room matches 5 run fill 46 200 23 48 200 26 minecraft:packed_mud
execute if score #zs room matches 6 run fill 51 200 22 53 200 24 minecraft:gravel
execute if score #zs room matches 7 run fill 40 209 24 40 210 27 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 40 209 21 40 210 23 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 40 210 21 40 210 21 minecraft:calcite
execute if score #zs room matches 7 run fill 40 208 34 40 208 38 minecraft:calcite
execute if score #zs room matches 7 run fill 40 209 35 40 209 36 minecraft:andesite
execute if score #zs room matches 7 run fill 59 208 24 59 210 24 minecraft:moss_block
execute if score #zs room matches 7 run fill 59 208 23 59 208 24 minecraft:calcite
execute if score #zs room matches 7 run fill 59 207 22 59 209 22 minecraft:andesite
execute if score #zs room matches 7 run fill 42 210 20 47 210 20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 54 202 20 58 203 20 minecraft:calcite
execute if score #zs room matches 7 run fill 44 206 20 45 209 20 minecraft:tuff
execute if score #zs room matches 7 run fill 51 208 39 53 210 39 minecraft:calcite
execute if score #zs room matches 7 run fill 55 208 39 57 208 39 minecraft:tuff
execute if score #zs room matches 7 run fill 44 209 39 47 209 39 minecraft:andesite
execute if score #zs room matches 7 run fill 46 205 39 51 207 39 minecraft:calcite
execute if score #zs room matches 7 run fill 43 210 39 44 210 39 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 7 run fill 48 208 39 48 208 39 minecraft:andesite
execute if score #zs room matches 7 run fill 56 201 30 58 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 55 201 31 55 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 41 201 33 43 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 44 201 34 44 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 53 201 35 54 201 37 minecraft:podzol
execute if score #zs room matches 7 run fill 54 201 38 54 201 38 minecraft:podzol
execute if score #zs room matches 7 run fill 46 201 37 50 205 38 minecraft:stone_bricks
execute if score #zs room matches 7 run fill 46 206 37 50 206 38 minecraft:podzol
execute if score #zs room matches 7 positioned 43 201 25 run function rlk:room/prop/i_bamboo
execute if score #zs room matches 7 positioned 55 202 33 run function rlk:room/prop/i_rock
execute if score #zs room matches 7 positioned 54 201 33 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 43 201 24 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 51 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 57 202 36 run function rlk:room/prop/i_petal
execute if score #zs room matches 7 positioned 49 201 22 run function rlk:room/prop/i_flower
execute if score #zs room matches 7 positioned 55 201 25 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 positioned 52 201 34 run function rlk:room/prop/i_grass
execute if score #zs room matches 7 run setblock 49 207 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 50 207 38 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 7 run setblock 46 207 38 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 49 207 37 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 48 207 38 minecraft:short_grass keep
execute if score #zs room matches 7 run setblock 47 207 37 minecraft:short_grass keep
return 8
