# 구역 건설 (levelup5_4, 테마 5 사막): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 40 -21 200 59 minecraft:red_sand
execute if score #zs room matches 1 run fill -40 201 40 -40 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -21 201 40 -21 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 40 -22 209 40 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 59 -22 209 59 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -39 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 1 run fill -39 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 1 run fill -27 200 46 -26 200 47 minecraft:smooth_sandstone
execute if score #zs room matches 1 run fill -28 200 53 -26 200 54 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -36 200 56 -35 200 57 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 209 47 -40 210 50 minecraft:chiseled_sandstone
execute if score #zs room matches 1 run fill -40 210 51 -40 210 53 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 203 52 -40 206 52 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 203 42 -40 205 47 minecraft:red_sandstone
execute if score #zs room matches 1 run fill -40 204 50 -40 205 53 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 207 46 -21 210 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -21 206 46 -21 209 49 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -21 208 53 -21 210 54 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 202 46 -21 203 48 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 210 49 -21 210 53 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -21 208 48 -21 208 53 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -29 208 40 -27 209 40 minecraft:orange_terracotta
execute if score #zs room matches 1 run fill -35 203 40 -34 204 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -24 209 40 -21 210 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -34 202 40 -32 203 40 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -37 203 40 -33 204 40 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -39 207 59 -34 210 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -23 205 59 -21 208 59 minecraft:cut_sandstone
execute if score #zs room matches 1 run fill -31 201 59 -28 204 59 minecraft:terracotta
execute if score #zs room matches 1 run fill -24 202 59 -22 204 59 minecraft:terracotta
execute if score #zs room matches 1 run fill -36 210 59 -34 210 59 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 204 59 -30 206 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -40 210 40 -40 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 1 run fill -39 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 1 run fill -39 201 41 -37 201 41 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 42 -37 201 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 46 -35 201 46 minecraft:red_sand
execute if score #zs room matches 1 run fill -35 201 47 -35 201 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 48 -36 201 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 49 -37 201 49 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 42 -38 201 42 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 202 42 -38 202 42 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 43 -38 201 45 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 202 43 -38 202 45 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 46 -37 201 46 minecraft:sandstone
execute if score #zs room matches 1 run fill -37 202 46 -37 202 46 minecraft:red_sand
execute if score #zs room matches 1 run fill -36 201 47 -36 201 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -36 202 47 -36 202 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 48 -37 201 48 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 202 48 -37 202 48 minecraft:red_sand
execute if score #zs room matches 1 run fill -39 201 43 -39 202 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -39 203 43 -39 203 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -38 201 46 -38 202 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -38 203 46 -38 203 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -37 201 47 -37 202 47 minecraft:sandstone
execute if score #zs room matches 1 run fill -37 203 47 -37 203 47 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 57 -34 206 57 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -34 207 57 -34 207 57 minecraft:red_sand
execute if score #zs room matches 1 run fill -30 201 57 -30 206 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -30 207 57 -30 207 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 58 -31 206 58 minecraft:smooth_red_sandstone
execute if score #zs room matches 1 run fill -33 207 58 -31 207 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -33 201 57 -31 206 57 minecraft:terracotta
execute if score #zs room matches 1 run fill -33 207 57 -31 207 57 minecraft:red_sand
execute if score #zs room matches 1 run fill -34 201 58 -34 206 58 minecraft:terracotta
execute if score #zs room matches 1 run fill -34 207 58 -34 207 58 minecraft:red_sand
execute if score #zs room matches 1 run fill -25 186 47 -21 199 59 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 186 48 -22 186 58 minecraft:sandstone
execute if score #zs room matches 1 run fill -24 187 48 -22 188 58 minecraft:sand
execute if score #zs room matches 2 run fill -24 189 48 -22 201 58 minecraft:air
execute if score #zs room matches 3 positioned -39 201 51 run function rlk:room/prop/sd_rock_s
execute if score #zs room matches 3 positioned -37 201 55 run function rlk:room/prop/sd_rock
execute if score #zs room matches 3 positioned -25 201 46 run function rlk:room/prop/sd_obelisk
execute if score #zs room matches 3 positioned -22 201 58 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -27 201 50 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -35 202 48 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -22 201 45 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -36 201 58 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -23 201 57 run function rlk:room/prop/sd_bush
execute if score #zs room matches 3 positioned -35 201 56 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 positioned -27 201 51 run function rlk:room/prop/sd_dry
execute if score #zs room matches 3 run setblock -34 208 57 minecraft:dead_bush keep
execute if score #zs room matches 4 positioned -39 204 47 run function rlk:room/prop/sd_obelisk
return 4
