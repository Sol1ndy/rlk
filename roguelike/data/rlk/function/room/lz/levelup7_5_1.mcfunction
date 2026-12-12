# 구역 건설 (levelup7_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 20 -41 200 39 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 20 -60 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 20 -41 209 39 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 20 -42 209 20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 21 -42 208 39 minecraft:air
execute if score #zs room matches 1 run fill -59 209 21 -42 209 39 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 40 -41 200 59 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 40 -41 208 58 minecraft:air
execute if score #zs room matches 2 run fill -59 209 40 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 40 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -22 209 40 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 59 -22 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 41 -22 208 58 minecraft:air
execute if score #zs room matches 4 run fill -40 209 41 -22 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -49 200 30 -47 200 31 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -44 200 51 -40 200 54 minecraft:cobblestone
execute if score #zs room matches 4 run fill -43 200 50 -41 200 51 minecraft:gravel
execute if score #zs room matches 4 run fill -59 200 36 -56 200 39 minecraft:gravel
execute if score #zs room matches 4 run fill -54 200 46 -51 200 49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -25 200 46 -22 200 48 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -60 203 34 -60 205 39 minecraft:andesite
execute if score #zs room matches 4 run fill -60 201 28 -60 202 31 minecraft:andesite
execute if score #zs room matches 4 run fill -60 205 25 -60 207 28 minecraft:tuff
execute if score #zs room matches 4 run fill -41 201 22 -41 201 27 minecraft:copper_ore
execute if score #zs room matches 4 run fill -41 204 21 -41 207 26 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 210 29 -41 210 33 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 208 20 -41 210 25 minecraft:coal_ore
execute if score #zs room matches 4 run fill -41 201 34 -41 202 38 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -41 204 29 -41 206 32 minecraft:tuff
execute if score #zs room matches 4 run fill -43 209 20 -41 210 20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -44 203 20 -42 204 20 minecraft:tuff
execute if score #zs room matches 4 run fill -45 203 20 -44 206 20 minecraft:copper_ore
execute if score #zs room matches 4 run fill -60 207 20 -57 209 20 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 201 48 -60 201 51 minecraft:andesite
execute if score #zs room matches 4 run fill -60 209 41 -60 210 46 minecraft:cobblestone
execute if score #zs room matches 4 run fill -46 202 59 -41 205 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -60 201 59 -59 201 59 minecraft:tuff
execute if score #zs room matches 4 run fill -59 201 59 -56 202 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill -58 202 59 -57 203 59 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 202 40 -21 203 43 minecraft:tuff
execute if score #zs room matches 4 run fill -21 204 41 -21 205 45 minecraft:andesite
execute if score #zs room matches 4 run fill -21 204 56 -21 206 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -21 204 50 -21 206 55 minecraft:deepslate
execute if score #zs room matches 4 run fill -38 201 40 -36 202 40 minecraft:tuff
execute if score #zs room matches 4 run fill -27 201 40 -26 203 40 minecraft:deepslate
execute if score #zs room matches 4 run fill -37 210 59 -32 210 59 minecraft:coal_ore
execute if score #zs room matches 4 run fill -28 209 59 -28 210 59 minecraft:iron_ore
execute if score #zs room matches 4 run fill -40 208 59 -37 209 59 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -39 207 59 -35 209 59 minecraft:deepslate
execute if score #zs room matches 4 run fill -36 201 59 -34 204 59 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 20 -60 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 20 -41 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 20 -42 210 20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 21 -42 210 39 minecraft:air
execute if score #zs room matches 4 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 40 -41 210 58 minecraft:air
execute if score #zs room matches 4 run fill -21 210 40 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 40 -22 210 40 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 59 -22 210 59 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 41 -22 210 58 minecraft:air
execute if score #zs room matches 5 run fill -59 201 23 -56 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 24 -54 201 24 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 25 -56 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 25 -53 201 25 minecraft:tuff
execute if score #zs room matches 5 run fill -53 201 26 -53 201 33 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 27 -54 201 27 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 27 -52 201 31 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 31 -54 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 33 -55 201 34 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 34 -57 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 35 -56 201 35 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 37 -46 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 38 -51 201 44 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 38 -45 201 40 minecraft:tuff
execute if score #zs room matches 5 run fill -52 201 39 -52 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 39 -42 201 39 minecraft:tuff
execute if score #zs room matches 5 run fill -38 201 41 -38 201 41 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 41 -33 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 41 -26 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 42 -47 201 42 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 42 -37 201 43 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 43 -50 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 43 -47 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 44 -33 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -27 201 44 -27 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 45 -48 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 45 -46 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 45 -28 201 45 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 46 -45 201 48 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 46 -29 201 46 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 49 -40 201 49 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 50 -37 201 50 minecraft:tuff
execute if score #zs room matches 5 run fill -59 201 25 -57 201 33 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -59 202 25 -57 202 33 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 27 -56 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -56 202 27 -56 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 28 -54 201 30 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 28 -54 202 30 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 31 -55 201 32 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -55 202 31 -55 202 32 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 40 -41 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 40 -41 202 41 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 41 -45 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -45 202 41 -45 202 45 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 41 -39 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -40 202 41 -39 202 41 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 41 -28 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 41 -28 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 42 -46 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -46 202 42 -46 202 44 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 42 -38 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 42 -38 202 43 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 46 -44 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 46 -44 202 48 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 47 -40 201 48 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 47 -40 202 48 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 49 -38 201 49 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -39 202 49 -38 202 49 minecraft:tuff
execute if score #zs room matches 5 run fill -37 201 49 -37 201 49 minecraft:deepslate
execute if score #zs room matches 5 run fill -37 202 49 -37 202 49 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 42 -40 202 45 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 203 42 -40 203 45 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 46 -40 202 46 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 203 46 -40 203 46 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 44 -35 202 45 minecraft:deepslate
execute if score #zs room matches 5 run fill -36 203 44 -35 203 45 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 48 -37 202 48 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 203 48 -37 203 48 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 44 -37 202 47 minecraft:stone
execute if score #zs room matches 5 run fill -39 203 44 -37 203 47 minecraft:tuff
execute if score #zs room matches 5 run fill -36 201 46 -35 202 48 minecraft:stone
execute if score #zs room matches 5 run fill -36 203 46 -35 203 48 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 43 -53 206 43 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 207 43 -53 207 43 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 57 -38 206 57 minecraft:deepslate
execute if score #zs room matches 5 run fill -39 207 57 -38 207 57 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 44 -53 206 44 minecraft:stone
execute if score #zs room matches 5 run fill -54 207 44 -53 207 44 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 57 -40 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -41 207 57 -40 207 58 minecraft:tuff
execute if score #zs room matches 5 run fill -39 201 58 -38 206 58 minecraft:stone
execute if score #zs room matches 5 run fill -39 207 58 -38 207 58 minecraft:tuff
execute if score #zs room matches 5 run fill -54 201 26 -54 207 26 minecraft:deepslate
execute if score #zs room matches 5 run fill -54 208 26 -54 208 26 minecraft:tuff
execute if score #zs room matches 5 run fill -55 201 25 -55 207 27 minecraft:stone
execute if score #zs room matches 5 run fill -55 208 25 -55 208 27 minecraft:tuff
execute if score #zs room matches 5 run fill -56 201 26 -56 207 26 minecraft:stone
execute if score #zs room matches 5 run fill -56 208 26 -56 208 26 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 30 -42 207 33 minecraft:stone
execute if score #zs room matches 5 run fill -44 208 30 -42 208 33 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 43 -48 207 44 minecraft:stone
execute if score #zs room matches 5 run fill -49 208 43 -48 208 44 minecraft:tuff
execute if score #zs room matches 5 positioned -56 201 56 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 5 positioned -42 201 53 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 5 positioned -53 201 34 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -39 201 54 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 5 positioned -33 201 51 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 5 positioned -23 201 58 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -50 201 26 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 5 positioned -59 201 21 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 5 positioned -47 202 40 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -45 201 27 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -31 201 55 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -54 203 28 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -56 202 33 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -52 202 30 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 5 positioned -44 201 26 run function rlk:room/prop/m_torch
execute if score #zs room matches 5 positioned -55 202 33 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 positioned -56 202 25 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 5 positioned -59 201 49 run function rlk:room/prop/m_pebble
execute if score #zs room matches 5 run setblock -59 203 55 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -39 205 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -31 205 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 5 run setblock -42 203 25 minecraft:wall_torch[facing=west]
execute if score #zs room matches 5 run setblock -59 203 22 minecraft:wall_torch[facing=east]
execute if score #zs room matches 5 run setblock -59 203 48 minecraft:wall_torch[facing=east]
return 6
