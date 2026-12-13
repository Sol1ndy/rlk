# 구역 건설 (normal6_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 -40 59 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 -40 40 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 -40 59 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -40 58 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 -21 58 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 -39 58 208 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 209 -39 58 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 50 200 -39 54 200 -37 minecraft:gravel
execute if score #zs room matches 2 run fill 40 201 -37 40 204 -33 minecraft:andesite
execute if score #zs room matches 2 run fill 40 202 -30 40 202 -29 minecraft:tuff
execute if score #zs room matches 2 run fill 59 201 -37 59 201 -35 minecraft:andesite
execute if score #zs room matches 2 run fill 59 207 -40 59 207 -35 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 206 -31 59 207 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill 59 206 -29 59 209 -27 minecraft:tuff
execute if score #zs room matches 2 run fill 41 206 -40 41 208 -40 minecraft:tuff
execute if score #zs room matches 2 run fill 40 206 -40 43 209 -40 minecraft:cobblestone
execute if score #zs room matches 2 run fill 56 207 -40 58 207 -40 minecraft:granite
execute if score #zs room matches 2 run fill 49 201 -21 50 204 -21 minecraft:cobblestone
execute if score #zs room matches 2 run fill 42 202 -21 45 202 -21 minecraft:andesite
execute if score #zs room matches 2 run fill 40 210 -40 40 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 -40 59 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -40 58 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -21 58 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 -39 58 210 -22 minecraft:air
execute if score #zs room matches 2 run fill 41 201 -39 41 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -39 48 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill 48 201 -38 48 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -35 41 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 46 201 -35 47 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -34 45 201 -34 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -33 42 201 -33 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -26 44 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -25 41 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 -25 43 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -39 46 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -39 46 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -38 41 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -38 41 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 47 201 -38 47 201 -36 minecraft:dirt
execute if score #zs room matches 2 run fill 47 202 -38 47 202 -36 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -35 45 201 -35 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -35 45 202 -35 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 -25 42 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 -25 42 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 -24 41 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 -24 41 202 -22 minecraft:podzol
execute if score #zs room matches 2 positioned 49 201 -37 run function rlk:room/prop/p_hay
execute if score #zs room matches 2 positioned 49 201 -27 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 48 201 -34 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 55 201 -24 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 46 201 -25 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 57 201 -33 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 56 201 -23 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 58 201 -25 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned 49 201 -22 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 positioned 51 201 -25 run function rlk:room/prop/p_grass
return 3
