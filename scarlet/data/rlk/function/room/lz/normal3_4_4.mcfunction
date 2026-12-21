# 구역 건설 (normal3_4, 테마 4): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:podzol
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:stone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:stone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 46 200 55 47 200 56 minecraft:packed_mud
execute if score #zs room matches 2 run fill 45 200 56 49 200 57 minecraft:coarse_dirt
execute if score #zs room matches 2 run fill 40 209 51 40 210 53 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 40 202 48 40 203 49 minecraft:cobblestone
execute if score #zs room matches 2 run fill 40 209 44 40 210 46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 55 59 209 59 minecraft:tuff
execute if score #zs room matches 2 run fill 59 207 42 59 209 45 minecraft:calcite
execute if score #zs room matches 2 run fill 59 209 49 59 210 49 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 210 45 59 210 46 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 59 209 51 59 210 51 minecraft:andesite
execute if score #zs room matches 2 run fill 51 209 40 52 209 40 minecraft:andesite
execute if score #zs room matches 2 run fill 50 209 40 54 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 57 210 40 58 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 43 209 40 45 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 56 209 40 57 210 40 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 48 209 40 49 209 40 minecraft:andesite
execute if score #zs room matches 2 run fill 45 202 59 50 204 59 minecraft:calcite
execute if score #zs room matches 2 run fill 51 203 59 53 206 59 minecraft:tuff
execute if score #zs room matches 2 run fill 45 210 59 46 210 59 minecraft:cherry_leaves[persistent=true]
execute if score #zs room matches 2 run fill 42 201 59 42 210 59 minecraft:stripped_dark_oak_log
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 43 201 41 43 201 45 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 46 45 201 46 minecraft:podzol
execute if score #zs room matches 2 run fill 45 201 47 45 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 51 44 201 51 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 41 42 201 42 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 41 42 202 42 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 43 42 201 45 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 43 42 202 45 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 46 43 201 46 minecraft:dirt
execute if score #zs room matches 2 run fill 43 202 46 43 202 46 minecraft:podzol
execute if score #zs room matches 2 run fill 44 201 47 44 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 44 202 47 44 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 48 41 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 41 202 48 41 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 49 43 201 50 minecraft:dirt
execute if score #zs room matches 2 run fill 42 202 49 43 202 50 minecraft:podzol
execute if score #zs room matches 2 run fill 41 201 43 41 202 47 minecraft:dirt
execute if score #zs room matches 2 run fill 41 203 43 41 203 47 minecraft:podzol
execute if score #zs room matches 2 run fill 42 201 46 42 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 42 203 46 42 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 43 201 47 43 202 48 minecraft:dirt
execute if score #zs room matches 2 run fill 43 203 47 43 203 48 minecraft:podzol
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:mossy_stone_bricks
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:podzol
execute if score #zs room matches 2 positioned 55 201 53 run function rlk:room/prop/i_shop_r3
execute if score #zs room matches 2 positioned 56 201 46 run function rlk:room/prop/i_lantern2
execute if score #zs room matches 2 positioned 44 202 51 run function rlk:room/prop/i_lantern
execute if score #zs room matches 2 positioned 45 202 49 run function rlk:room/prop/i_pillar
execute if score #zs room matches 2 positioned 42 201 58 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 53 201 51 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 57 201 44 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 45 202 50 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 46 201 47 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 positioned 58 201 46 run function rlk:room/prop/i_grass
execute if score #zs room matches 2 positioned 57 201 48 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 46 201 53 run function rlk:room/prop/i_petal
execute if score #zs room matches 2 positioned 43 202 45 run function rlk:room/prop/i_flower
execute if score #zs room matches 2 run setblock 51 209 57 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 52 209 58 minecraft:cherry_leaves[persistent=true] keep
execute if score #zs room matches 2 run setblock 53 209 57 minecraft:short_grass keep
execute if score #zs room matches 2 run setblock 53 209 58 minecraft:short_grass keep
return 3
