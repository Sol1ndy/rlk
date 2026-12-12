# 구역 건설 (normal10_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -60 -1 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -60 -20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -60 -1 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -60 -2 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -41 -2 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -59 -2 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -59 -2 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -5 200 -55 -2 200 -52 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -7 200 -52 -4 200 -51 minecraft:gravel
execute if score #zs room matches 2 run fill -13 200 -45 -12 200 -42 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -20 209 -53 -20 210 -51 minecraft:cobblestone
execute if score #zs room matches 2 run fill -20 207 -49 -20 207 -47 minecraft:tuff
execute if score #zs room matches 2 run fill -20 209 -52 -20 210 -47 minecraft:calcite
execute if score #zs room matches 2 run fill -20 209 -47 -20 210 -46 minecraft:calcite
execute if score #zs room matches 2 run fill -1 208 -55 -1 210 -51 minecraft:calcite
execute if score #zs room matches 2 run fill -1 201 -55 -1 202 -52 minecraft:tuff
execute if score #zs room matches 2 run fill -1 203 -55 -1 206 -53 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 205 -54 -1 208 -53 minecraft:tuff
execute if score #zs room matches 2 run fill -6 204 -60 -6 206 -60 minecraft:andesite
execute if score #zs room matches 2 run fill -8 201 -60 -8 201 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -10 210 -60 -10 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -9 209 -41 -6 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -12 201 -41 -8 202 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -12 201 -41 -8 203 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -60 -20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -60 -1 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -60 -2 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -41 -2 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -59 -2 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -19 201 -59 -14 201 -59 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -58 -14 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -57 -13 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -54 -15 201 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -53 -18 201 -53 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 -52 -18 201 -52 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -47 -18 201 -46 minecraft:podzol
execute if score #zs room matches 2 run fill -17 201 -46 -17 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -58 -15 201 -55 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -58 -15 202 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -54 -18 201 -54 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -54 -18 202 -54 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 -45 -18 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -19 202 -45 -18 202 -42 minecraft:podzol
execute if score #zs room matches 2 positioned -2 201 -52 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -8 201 -43 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -12 201 -44 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -5 201 -57 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -19 203 -45 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -4 201 -54 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -12 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -6 201 -49 run function rlk:room/prop/i_grass
return 3
