# 구역 건설 (normal29_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -60 -21 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -60 -40 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -60 -21 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -60 -22 209 -60 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -41 -22 209 -41 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 -59 -22 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -59 -22 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -39 200 -59 -37 200 -57 minecraft:packed_mud
execute if score #zs room matches 2 run fill -34 200 -57 -32 200 -56 minecraft:gravel
execute if score #zs room matches 2 run fill -31 200 -51 -28 200 -50 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill -40 209 -47 -40 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 205 -59 -40 205 -57 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 208 -47 -40 208 -44 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 -55 -40 210 -55 minecraft:calcite
execute if score #zs room matches 2 run fill -21 207 -56 -21 208 -55 minecraft:andesite
execute if score #zs room matches 2 run fill -21 204 -52 -21 207 -48 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 203 -51 -21 206 -47 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 206 -60 -21 209 -58 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 202 -44 -21 202 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -39 208 -60 -37 208 -60 minecraft:andesite
execute if score #zs room matches 2 run fill -32 202 -60 -27 203 -60 minecraft:moss_block
execute if score #zs room matches 2 run fill -26 205 -60 -26 207 -60 minecraft:calcite
execute if score #zs room matches 2 run fill -35 209 -60 -31 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -32 209 -60 -30 210 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -36 201 -60 -36 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -27 205 -41 -23 208 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -37 205 -41 -33 206 -41 minecraft:cobblestone
execute if score #zs room matches 2 run fill -31 201 -41 -31 210 -41 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -40 210 -60 -40 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -60 -21 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -60 -22 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -41 -22 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -59 -22 210 -42 minecraft:air
execute if score #zs room matches 2 run fill -27 201 -59 -27 201 -55 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -57 -22 201 -57 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -44 -22 201 -44 minecraft:podzol
execute if score #zs room matches 2 run fill -24 201 -43 -24 201 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -26 201 -59 -22 201 -58 minecraft:dirt
execute if score #zs room matches 2 run fill -26 202 -59 -22 202 -58 minecraft:podzol
execute if score #zs room matches 2 run fill -23 201 -43 -22 201 -42 minecraft:dirt
execute if score #zs room matches 2 run fill -23 202 -43 -22 202 -42 minecraft:podzol
execute if score #zs room matches 2 run fill -34 186 -60 -29 199 -55 minecraft:stone
execute if score #zs room matches 3 run fill -33 186 -59 -30 186 -56 minecraft:dirt
execute if score #zs room matches 3 run fill -33 187 -59 -30 188 -56 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -33 189 -59 -30 201 -56 minecraft:air
execute if score #zs room matches 3 positioned -37 201 -44 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned -30 201 -55 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 3 positioned -35 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -38 201 -57 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -27 202 -59 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -22 201 -55 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -37 201 -45 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -30 201 -48 run function rlk:room/prop/i_flower
execute if score #zs room matches 3 positioned -31 201 -46 run function rlk:room/prop/i_petal
return 4
