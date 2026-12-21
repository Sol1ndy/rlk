# 구역 건설 (normal24_7, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -40 -41 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -40 -60 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -40 -41 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -40 -42 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -21 -42 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 -39 -42 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -39 -42 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -58 200 -25 -56 200 -23 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -60 208 -27 -60 210 -22 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 -31 -60 210 -30 minecraft:calcite
execute if score #zs room matches 2 run fill -60 209 -33 -60 210 -31 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 209 -35 -41 210 -33 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 205 -37 -41 207 -32 minecraft:andesite
execute if score #zs room matches 2 run fill -60 208 -40 -56 210 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -60 208 -40 -58 209 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -58 205 -21 -54 206 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -57 210 -21 -53 210 -21 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -52 205 -21 -48 207 -21 minecraft:calcite
execute if score #zs room matches 2 run fill -50 201 -21 -49 204 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -60 210 -40 -60 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -41 210 -40 -41 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -40 -42 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -21 -42 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -59 210 -39 -42 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -58 201 -39 -57 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -39 -50 201 -39 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -38 -57 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -38 -51 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -37 -56 201 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -52 201 -37 -52 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -36 -53 201 -36 minecraft:podzol
execute if score #zs room matches 2 run fill -54 201 -35 -54 201 -35 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -25 -47 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -46 201 -24 -42 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -48 201 -23 -47 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -56 201 -39 -52 201 -38 minecraft:dirt
execute if score #zs room matches 2 run fill -56 202 -39 -52 202 -38 minecraft:podzol
execute if score #zs room matches 2 run fill -55 201 -37 -53 201 -37 minecraft:dirt
execute if score #zs room matches 2 run fill -55 202 -37 -53 202 -37 minecraft:podzol
execute if score #zs room matches 2 run fill -51 201 -23 -49 206 -22 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -51 207 -23 -49 207 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -36 -56 207 -35 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -57 208 -36 -56 208 -35 minecraft:podzol
execute if score #zs room matches 2 positioned -53 201 -25 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned -55 201 -26 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -57 201 -24 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -52 201 -23 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -49 201 -27 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -56 201 -26 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -53 201 -24 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -50 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -44 201 -30 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -50 201 -27 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -49 201 -34 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 run setblock -57 209 -35 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -56 209 -36 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -56 209 -35 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -51 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -51 208 -22 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock -50 208 -23 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -50 208 -22 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -49 208 -23 minecraft:cherry_leaves[persistent=true] keep
return 3
