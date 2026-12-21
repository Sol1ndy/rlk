# 구역 건설 (normal23_1, 테마 5 우림): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -20 200 0 -1 200 19 minecraft:podzol
execute if score #zs room matches 1 run fill -20 201 0 -20 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -1 201 0 -1 209 19 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 0 -2 209 0 minecraft:moss_block
execute if score #zs room matches 1 run fill -19 201 19 -2 209 19 minecraft:moss_block
execute if score #zs room matches 2 run fill -19 201 1 -2 208 18 minecraft:air
execute if score #zs room matches 2 run fill -19 209 1 -2 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -11 200 6 -7 200 9 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -9 200 14 -7 200 17 minecraft:rooted_dirt
execute if score #zs room matches 2 run fill -20 210 2 -20 210 6 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -20 201 13 -20 210 13 minecraft:jungle_log
execute if score #zs room matches 2 run fill -20 202 14 -20 203 17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 204 3 -20 205 5 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 205 13 -20 205 16 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 201 3 -1 210 3 minecraft:jungle_log
execute if score #zs room matches 2 run fill -1 206 12 -1 208 12 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 202 14 -1 202 17 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -1 202 1 -1 204 6 minecraft:mud_bricks
execute if score #zs room matches 2 run fill -1 210 7 -1 210 9 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -7 209 0 -2 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 209 0 -1 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -8 210 0 -4 210 0 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -4 210 0 -4 210 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -14 206 0 -10 208 0 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 203 19 -18 205 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -7 210 19 -2 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -19 209 19 -18 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -3 210 19 -1 210 19 minecraft:jungle_leaves[persistent=true]
execute if score #zs room matches 2 run fill -5 203 19 -1 204 19 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -20 210 0 -20 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 19 -2 210 19 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill -19 210 1 -2 210 18 minecraft:air
execute if score #zs room matches 2 run fill -4 201 1 -2 201 3 minecraft:podzol
execute if score #zs room matches 2 run fill -19 201 8 -19 205 10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -19 206 8 -19 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 10 -17 205 10 minecraft:mossy_cobblestone
execute if score #zs room matches 2 run fill -18 206 10 -17 206 10 minecraft:podzol
execute if score #zs room matches 2 run fill -18 201 8 -17 205 9 minecraft:stone
execute if score #zs room matches 2 run fill -18 206 8 -17 206 9 minecraft:podzol
execute if score #zs room matches 2 positioned -11 201 16 run function rlk:room/prop/sf_ruin_z
execute if score #zs room matches 2 positioned -13 201 15 run function rlk:room/prop/sf_mush_red
execute if score #zs room matches 2 positioned -15 201 14 run function rlk:room/prop/sf_lamp
execute if score #zs room matches 2 positioned -12 201 13 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -19 201 15 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -8 201 16 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -17 201 1 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -16 201 6 run function rlk:room/prop/sf_moss
execute if score #zs room matches 2 positioned -13 201 14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -17 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -3 201 9 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 positioned -7 201 15 run function rlk:room/prop/p_litter
execute if score #zs room matches 2 positioned -11 201 2 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -8 201 11 run function rlk:room/prop/sf_fern
execute if score #zs room matches 2 positioned -10 201 14 run function rlk:room/prop/sf_flower
execute if score #zs room matches 2 run setblock -18 207 8 minecraft:jungle_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock -18 207 9 minecraft:fern keep
execute if score #zs room matches 2 run setblock -17 207 9 minecraft:jungle_leaves[persistent=true] keep
return 3
