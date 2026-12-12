# 구역 건설 (normal3_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 40 200 40 59 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill 40 201 40 40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 59 201 40 59 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 40 58 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill 41 201 59 58 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 2 run fill 41 201 41 58 208 58 minecraft:air
execute if score #zs room matches 2 run fill 41 209 41 58 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 51 200 45 52 200 48 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 202 49 40 202 54 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 207 54 40 210 54 minecraft:sandstone
execute if score #zs room matches 2 run fill 40 201 55 40 202 57 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 40 201 44 40 202 45 minecraft:terracotta
execute if score #zs room matches 2 run fill 59 209 42 59 210 43 minecraft:sandstone
execute if score #zs room matches 2 run fill 59 206 46 59 208 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 2 run fill 59 202 45 59 203 46 minecraft:sandstone
execute if score #zs room matches 2 run fill 48 201 40 52 201 40 minecraft:chiseled_sandstone
execute if score #zs room matches 2 run fill 48 206 40 53 208 40 minecraft:orange_terracotta
execute if score #zs room matches 2 run fill 40 210 40 42 210 40 minecraft:red_sandstone
execute if score #zs room matches 2 run fill 42 207 40 42 207 40 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 55 205 59 55 208 59 minecraft:cut_sandstone
execute if score #zs room matches 2 run fill 54 205 59 54 208 59 minecraft:terracotta
execute if score #zs room matches 2 run fill 55 210 59 57 210 59 minecraft:sandstone
execute if score #zs room matches 2 run fill 56 207 59 58 210 59 minecraft:terracotta
execute if score #zs room matches 2 run fill 40 210 40 40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 59 210 40 59 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 40 58 210 40 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 59 58 210 59 minecraft:polished_deepslate
execute if score #zs room matches 2 run fill 41 210 41 58 210 58 minecraft:air
execute if score #zs room matches 2 run fill 43 201 41 43 201 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 44 201 46 45 201 46 minecraft:red_sand
execute if score #zs room matches 2 run fill 45 201 47 45 201 51 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 51 44 201 51 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 41 42 201 42 minecraft:sandstone
execute if score #zs room matches 2 run fill 41 202 41 42 202 42 minecraft:red_sand
execute if score #zs room matches 2 run fill 42 201 43 42 201 45 minecraft:sandstone
execute if score #zs room matches 2 run fill 42 202 43 42 202 45 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 46 43 201 46 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 202 46 43 202 46 minecraft:red_sand
execute if score #zs room matches 2 run fill 44 201 47 44 201 50 minecraft:sandstone
execute if score #zs room matches 2 run fill 44 202 47 44 202 50 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 48 41 201 50 minecraft:sandstone
execute if score #zs room matches 2 run fill 41 202 48 41 202 50 minecraft:red_sand
execute if score #zs room matches 2 run fill 42 201 49 43 201 50 minecraft:sandstone
execute if score #zs room matches 2 run fill 42 202 49 43 202 50 minecraft:red_sand
execute if score #zs room matches 2 run fill 41 201 43 41 202 47 minecraft:sandstone
execute if score #zs room matches 2 run fill 41 203 43 41 203 47 minecraft:red_sand
execute if score #zs room matches 2 run fill 42 201 46 42 202 48 minecraft:sandstone
execute if score #zs room matches 2 run fill 42 203 46 42 203 48 minecraft:red_sand
execute if score #zs room matches 2 run fill 43 201 47 43 202 48 minecraft:sandstone
execute if score #zs room matches 2 run fill 43 203 47 43 203 48 minecraft:red_sand
execute if score #zs room matches 2 run fill 51 201 57 53 207 58 minecraft:terracotta
execute if score #zs room matches 2 run fill 51 208 57 53 208 58 minecraft:red_sand
execute if score #zs room matches 2 positioned 58 201 46 run function rlk:room/prop/sd_gate_z
execute if score #zs room matches 2 positioned 57 201 56 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 2 positioned 55 201 53 run function rlk:room/prop/sd_palm
execute if score #zs room matches 2 positioned 41 203 41 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 2 positioned 43 201 54 run function rlk:room/prop/sd_rock
execute if score #zs room matches 2 positioned 45 201 53 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 58 201 57 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 58 201 56 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 46 201 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 51 201 48 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 48 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 positioned 49 201 58 run function rlk:room/prop/sd_bush
execute if score #zs room matches 2 positioned 53 201 44 run function rlk:room/prop/sd_dry
execute if score #zs room matches 2 run setblock 51 209 58 minecraft:dead_bush keep
execute if score #zs room matches 2 run setblock 53 209 58 minecraft:dead_bush keep
return 3
