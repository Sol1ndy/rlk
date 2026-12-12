# 구역 건설 (levelup3_7, 테마 3): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 -40 -1 200 -21 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 -40 -20 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -1 201 -40 -1 209 -21 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -40 -2 209 -40 minecraft:stone
execute if score #zs room matches 1 run fill -19 201 -21 -2 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill -19 201 -39 -2 208 -22 minecraft:air
execute if score #zs room matches 2 run fill -19 209 -39 -2 209 -22 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -6 200 -39 -2 200 -37 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 202 -33 -20 204 -28 minecraft:andesite
execute if score #zs room matches 2 run fill -20 210 -30 -20 210 -29 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 202 -39 -20 205 -34 minecraft:andesite
execute if score #zs room matches 2 run fill -20 209 -39 -20 210 -36 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -29 -20 210 -28 minecraft:tuff
execute if score #zs room matches 2 run fill -1 208 -27 -1 210 -27 minecraft:moss_block
execute if score #zs room matches 2 run fill -1 201 -29 -1 204 -26 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 209 -37 -1 210 -37 minecraft:moss_block
execute if score #zs room matches 2 run fill -18 205 -40 -18 206 -40 minecraft:tuff
execute if score #zs room matches 2 run fill -7 201 -40 -3 202 -40 minecraft:andesite
execute if score #zs room matches 2 run fill -15 201 -40 -12 203 -40 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -6 209 -21 -4 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -15 209 -21 -13 210 -21 minecraft:andesite
execute if score #zs room matches 2 run fill -14 203 -21 -14 204 -21 minecraft:tuff
execute if score #zs room matches 2 run fill -15 210 -21 -11 210 -21 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 210 -40 -20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 -40 -1 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -40 -2 210 -40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -21 -2 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 -39 -2 210 -22 minecraft:air
execute if score #zs room matches 2 run fill -5 201 -26 -4 201 -26 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -25 -6 201 -25 minecraft:podzol
execute if score #zs room matches 2 run fill -4 201 -25 -4 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -24 -15 201 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -16 201 -23 -16 201 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -5 201 -25 -5 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -5 202 -25 -5 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -14 201 -24 -6 201 -24 minecraft:dirt
execute if score #zs room matches 2 run fill -14 202 -24 -6 202 -24 minecraft:podzol
execute if score #zs room matches 2 run fill -15 201 -23 -14 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -15 202 -23 -14 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -6 201 -23 -6 201 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -6 202 -23 -6 202 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -23 -7 202 -23 minecraft:dirt
execute if score #zs room matches 2 run fill -13 203 -23 -7 203 -23 minecraft:podzol
execute if score #zs room matches 2 run fill -7 201 -22 -7 202 -22 minecraft:dirt
execute if score #zs room matches 2 run fill -7 203 -22 -7 203 -22 minecraft:podzol
execute if score #zs room matches 2 run fill -13 201 -22 -8 207 -22 minecraft:andesite
execute if score #zs room matches 2 run fill -13 208 -22 -8 208 -22 minecraft:podzol
execute if score #zs room matches 2 positioned -8 201 -37 run function rlk:room/prop/p_wildflower
execute if score #zs room matches 2 positioned -15 201 -26 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -11 201 -30 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -2 201 -23 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -4 202 -25 run function rlk:room/prop/p_dandelion
execute if score #zs room matches 2 positioned -10 201 -36 run function rlk:room/prop/p_grass
execute if score #zs room matches 2 run setblock -11 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -10 209 -22 minecraft:azalea_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -8 209 -22 minecraft:azalea_leaves[persistent=true] keep
return 3
