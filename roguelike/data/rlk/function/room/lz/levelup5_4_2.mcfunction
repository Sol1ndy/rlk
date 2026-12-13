# 구역 건설 (levelup5_4, 테마 2): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -21 201 40 -21 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 40 -22 209 40 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 59 -22 209 59 minecraft:mossy_cobblestone
execute if score #zs room matches 1 run fill -39 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 2 run fill -39 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -23 200 45 -22 200 47 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -30 200 43 -27 200 44 minecraft:moss_block
execute if score #zs room matches 2 run fill -40 201 40 -40 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 209 44 -40 210 48 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 2 run fill -40 201 50 -40 210 50 minecraft:oak_log
execute if score #zs room matches 2 run fill -40 205 44 -40 208 47 minecraft:stone
execute if score #zs room matches 2 run fill -21 202 54 -21 202 58 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 201 46 -21 210 46 minecraft:oak_log
execute if score #zs room matches 2 run fill -21 205 56 -21 205 58 minecraft:moss_block
execute if score #zs room matches 2 run fill -21 210 44 -21 210 49 minecraft:stone
execute if score #zs room matches 2 run fill -32 202 40 -28 205 40 minecraft:stone
execute if score #zs room matches 2 run fill -33 205 40 -33 205 40 minecraft:cobblestone
execute if score #zs room matches 2 run fill -28 201 40 -28 210 40 minecraft:oak_log
execute if score #zs room matches 2 run fill -24 204 40 -23 207 40 minecraft:moss_block
execute if score #zs room matches 2 run fill -33 208 40 -29 210 40 minecraft:stone
execute if score #zs room matches 2 run fill -28 201 59 -28 210 59 minecraft:oak_log
execute if score #zs room matches 2 run fill -33 208 59 -28 210 59 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill -24 209 59 -21 210 59 minecraft:cobblestone
execute if score #zs room matches 2 run fill -26 202 59 -24 202 59 minecraft:stone
execute if score #zs room matches 2 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -39 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 2 run fill -39 201 41 -37 201 41 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 42 -37 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 46 -35 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill -35 201 47 -35 201 48 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 48 -36 201 48 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 49 -37 201 49 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 42 -38 201 42 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 42 -38 202 42 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 43 -38 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill -38 202 43 -38 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 46 -37 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill -37 202 46 -37 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill -36 201 47 -36 201 47 minecraft:dirt
execute if score #zs room matches 2 run fill -36 202 47 -36 202 47 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 48 -37 201 48 minecraft:dirt
execute if score #zs room matches 2 run fill -39 202 48 -37 202 48 minecraft:podzol
execute if score #zs room matches 2 run fill -39 201 43 -39 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill -39 203 43 -39 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill -38 201 46 -38 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill -38 203 46 -38 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill -37 201 47 -37 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill -37 203 47 -37 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 57 -31 206 57 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -33 207 57 -31 207 57 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 58 -34 206 58 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -34 207 58 -34 207 58 minecraft:podzol
execute if score #zs room matches 2 run fill -34 201 57 -34 206 57 minecraft:stone
execute if score #zs room matches 2 run fill -34 207 57 -34 207 57 minecraft:podzol
execute if score #zs room matches 2 run fill -30 201 57 -30 206 58 minecraft:stone
execute if score #zs room matches 2 run fill -30 207 57 -30 207 58 minecraft:podzol
execute if score #zs room matches 2 run fill -33 201 58 -31 206 58 minecraft:stone
execute if score #zs room matches 2 run fill -33 207 58 -31 207 58 minecraft:podzol
execute if score #zs room matches 2 run fill -25 186 47 -21 199 59 minecraft:stone
execute if score #zs room matches 3 run fill -24 186 48 -22 186 58 minecraft:moss_block
execute if score #zs room matches 3 run fill -24 187 48 -22 188 58 minecraft:oak_leaves[persistent=true]
execute if score #zs room matches 3 run fill -24 189 48 -22 201 58 minecraft:air
execute if score #zs room matches 3 positioned -25 201 49 run function rlk:room/prop/f_stump
execute if score #zs room matches 3 positioned -22 201 46 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -37 201 56 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -27 201 43 run function rlk:room/prop/f_petal
execute if score #zs room matches 3 positioned -32 201 47 run function rlk:room/prop/f_grass
execute if score #zs room matches 3 positioned -23 201 49 run function rlk:room/prop/f_moss
execute if score #zs room matches 3 positioned -23 201 55 run function rlk:room/prop/f_grass
return 4
