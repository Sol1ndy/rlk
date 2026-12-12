# 구역 건설 (normal19_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -60 -41 200 -41 minecraft:podzol
execute if score #zs room matches 1 run fill -60 201 -60 -60 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -60 -41 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -60 -42 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -41 -42 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -59 -42 208 -42 minecraft:air
execute if score #zs room matches 2 run fill -59 209 -59 -42 209 -42 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -50 200 -54 -47 200 -51 minecraft:moss_block
execute if score #zs room matches 2 run fill -48 200 -47 -46 200 -45 minecraft:moss_block
execute if score #zs room matches 2 run fill -60 209 -58 -60 210 -55 minecraft:andesite
execute if score #zs room matches 2 run fill -60 208 -49 -60 208 -45 minecraft:andesite
execute if score #zs room matches 2 run fill -60 204 -46 -60 205 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -41 209 -44 -41 210 -43 minecraft:cobblestone
execute if score #zs room matches 2 run fill -41 202 -48 -41 205 -43 minecraft:andesite
execute if score #zs room matches 2 run fill -41 210 -46 -41 210 -42 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -41 204 -49 -41 206 -47 minecraft:andesite
execute if score #zs room matches 2 run fill -41 209 -54 -41 210 -50 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -49 208 -60 -44 210 -60 minecraft:cobblestone
execute if score #zs room matches 2 run fill -53 208 -60 -51 210 -60 minecraft:tuff
execute if score #zs room matches 2 run fill -44 210 -60 -42 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 201 -60 -58 210 -60 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -51 210 -60 -51 210 -60 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -56 204 -41 -52 206 -41 minecraft:andesite
execute if score #zs room matches 2 run fill -44 210 -41 -44 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -53 209 -41 -51 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -58 201 -41 -55 203 -41 minecraft:tuff
execute if score #zs room matches 2 run fill -45 210 -41 -41 210 -41 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -49 210 -41 -47 210 -41 minecraft:cherry_leaves[persistent=true]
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
execute if score #zs room matches 2 run fill -42 201 -49 -42 206 -49 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -42 207 -49 -42 207 -49 minecraft:podzol
execute if score #zs room matches 2 run fill -42 201 -48 -42 206 -45 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -42 207 -48 -42 207 -45 minecraft:podzol
execute if score #zs room matches 2 run fill -57 201 -50 -56 207 -49 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -57 208 -50 -56 208 -49 minecraft:podzol
execute if score #zs room matches 2 run fill -51 186 -60 -41 199 -56 minecraft:stone
execute if score #zs room matches 3 run fill -50 186 -59 -42 186 -57 minecraft:dirt
execute if score #zs room matches 3 run fill -50 187 -59 -42 188 -57 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 3 run fill -50 189 -59 -42 201 -57 minecraft:air
execute if score #zs room matches 3 positioned -57 201 -46 run function rlk:room/prop/i_lantern
execute if score #zs room matches 3 positioned -55 201 -47 run function rlk:room/prop/i_pillar
execute if score #zs room matches 3 positioned -55 202 -59 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -56 201 -42 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -46 201 -57 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -47 201 -47 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -52 201 -50 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -50 201 -56 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -47 201 -46 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -58 203 -52 run function rlk:room/prop/i_grass
execute if score #zs room matches 3 positioned -42 201 -42 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 positioned -51 201 -53 run function rlk:room/prop/i_petal
execute if score #zs room matches 3 run setblock -57 209 -49 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -56 209 -49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -42 208 -49 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 3 run setblock -42 208 -46 minecraft:short_grass keep
execute if score #zs room matches 3 run setblock -42 208 -45 minecraft:cherry_leaves[persistent=true] keep
return 4
