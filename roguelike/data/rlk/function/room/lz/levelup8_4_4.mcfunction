# 구역 건설 (levelup8_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 -20 -21 200 -1 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 -20 -40 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -21 201 -20 -21 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -20 -22 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -1 -22 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 -19 -22 208 -2 minecraft:air
execute if score #zs room matches 2 run fill -39 209 -19 -22 209 -2 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -33 200 -11 -29 200 -9 minecraft:gravel
execute if score #zs room matches 2 run fill -40 210 -12 -40 210 -7 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 207 -13 -40 210 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -40 209 -13 -40 209 -11 minecraft:tuff
execute if score #zs room matches 2 run fill -40 210 -10 -40 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 210 -4 -40 210 -3 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 -2 -40 210 -2 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 207 -5 -21 210 -4 minecraft:andesite
execute if score #zs room matches 2 run fill -21 201 -4 -21 210 -4 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill -21 203 -14 -21 206 -10 minecraft:andesite
execute if score #zs room matches 2 run fill -21 209 -13 -21 210 -9 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 207 -5 -21 209 -4 minecraft:tuff
execute if score #zs room matches 2 run fill -21 209 -10 -21 210 -10 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 202 -20 -26 203 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -30 208 -20 -30 208 -20 minecraft:calcite
execute if score #zs room matches 2 run fill -23 206 -20 -22 209 -20 minecraft:moss_block
execute if score #zs room matches 2 run fill -34 210 -20 -33 210 -20 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -38 201 -20 -38 203 -20 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 203 -20 -25 204 -20 minecraft:andesite
execute if score #zs room matches 2 run fill -21 205 -1 -21 208 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -30 210 -1 -27 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -21 208 -1 -21 210 -1 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 209 -1 -21 210 -1 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill -30 202 -1 -27 204 -1 minecraft:andesite
execute if score #zs room matches 2 run fill -40 210 -20 -40 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 -20 -21 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -20 -22 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -1 -22 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 -19 -22 210 -2 minecraft:air
execute if score #zs room matches 2 run fill -38 201 -19 -38 201 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -28 201 -19 -28 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 -18 -39 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -27 201 -18 -27 201 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 -15 -29 201 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -14 -37 201 -13 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -14 -35 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -13 -36 201 -12 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -19 -36 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -19 -36 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -19 -29 201 -19 minecraft:dirt
execute if score #zs room matches 2 run fill -30 202 -19 -29 202 -19 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 -18 -37 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 -18 -37 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -29 201 -18 -29 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -29 202 -18 -29 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -16 -30 201 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -33 202 -16 -30 202 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -15 -35 201 -15 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -15 -35 202 -15 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -14 -36 201 -14 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 -14 -36 202 -14 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -19 -31 202 -18 minecraft:dirt
execute if score #zs room matches 2 run fill -35 203 -19 -31 203 -18 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 -18 -36 202 -16 minecraft:dirt
execute if score #zs room matches 2 run fill -36 203 -18 -36 203 -16 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 -18 -30 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -30 203 -18 -30 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 -17 -31 202 -17 minecraft:dirt
execute if score #zs room matches 2 run fill -33 203 -17 -31 203 -17 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 -17 -34 207 -16 minecraft:stone_bricks
execute if score #zs room matches 2 run fill -35 208 -17 -34 208 -16 minecraft:podzol
execute if score #zs room matches 2 positioned -25 201 -7 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned -22 201 -14 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned -37 201 -10 run function rlk:room/prop/i_rock
execute if score #zs room matches 2 positioned -28 201 -14 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -35 202 -13 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned -22 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -31 203 -16 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -29 203 -19 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -27 202 -17 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned -37 201 -8 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -26 201 -10 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned -33 203 -16 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock -35 209 -16 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -34 209 -16 minecraft:short_grass keep
return 3
