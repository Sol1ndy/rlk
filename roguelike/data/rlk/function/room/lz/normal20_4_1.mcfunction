# 구역 건설 (normal20_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 40 -41 200 59 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 40 -60 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 40 -41 209 40 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 59 -41 209 59 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 41 -41 208 58 minecraft:air
execute if score #zs room matches 1 run fill -59 209 41 -41 209 58 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -40 200 20 -21 200 39 minecraft:tuff
execute if score #zs room matches 2 run fill -40 201 20 -40 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -21 201 20 -21 209 39 minecraft:stone
execute if score #zs room matches 2 run fill -39 201 20 -22 209 20 minecraft:stone
execute if score #zs room matches 3 run fill -39 201 21 -22 208 39 minecraft:air
execute if score #zs room matches 3 run fill -39 209 21 -22 209 39 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 40 -21 200 59 minecraft:tuff
execute if score #zs room matches 3 run fill -40 201 59 -21 209 59 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 40 -21 208 58 minecraft:air
execute if score #zs room matches 3 run fill -40 209 40 -21 209 58 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -20 200 40 -1 200 59 minecraft:tuff
execute if score #zs room matches 4 run fill -1 201 40 -1 209 59 minecraft:stone
execute if score #zs room matches 4 run fill -20 201 40 -2 209 40 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 59 -2 209 59 minecraft:stone
execute if score #zs room matches 5 run fill -20 201 41 -2 208 58 minecraft:air
execute if score #zs room matches 5 run fill -20 209 41 -2 209 58 minecraft:light[level=15]
execute if score #zs room matches 5 run fill -13 200 57 -9 200 58 minecraft:deepslate
execute if score #zs room matches 5 run fill -32 200 46 -28 200 47 minecraft:deepslate
execute if score #zs room matches 5 run fill -45 200 43 -41 200 45 minecraft:gravel
execute if score #zs room matches 5 run fill -54 200 52 -53 200 53 minecraft:coarse_dirt
execute if score #zs room matches 5 run fill -36 200 23 -32 200 26 minecraft:deepslate
execute if score #zs room matches 5 run fill -19 200 43 -16 200 45 minecraft:cobblestone
execute if score #zs room matches 5 run fill -60 210 48 -60 210 52 minecraft:coal_ore
execute if score #zs room matches 5 run fill -60 206 48 -60 209 48 minecraft:copper_ore
execute if score #zs room matches 5 run fill -60 210 44 -60 210 47 minecraft:iron_ore
execute if score #zs room matches 5 run fill -60 210 42 -60 210 43 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 40 -42 203 40 minecraft:coal_ore
execute if score #zs room matches 5 run fill -54 203 40 -54 206 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -45 203 40 -41 205 40 minecraft:deepslate
execute if score #zs room matches 5 run fill -53 206 40 -49 209 40 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -50 205 40 -45 206 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -58 201 40 -57 202 40 minecraft:deepslate
execute if score #zs room matches 5 run fill -55 203 59 -51 203 59 minecraft:andesite
execute if score #zs room matches 5 run fill -56 207 59 -55 209 59 minecraft:deepslate
execute if score #zs room matches 5 run fill -57 206 59 -57 208 59 minecraft:deepslate
execute if score #zs room matches 5 run fill -52 203 59 -49 205 59 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -45 201 59 -44 201 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -40 201 21 -40 202 25 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 205 35 -40 206 39 minecraft:cobblestone
execute if score #zs room matches 5 run fill -40 203 26 -40 203 30 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -40 206 28 -40 207 31 minecraft:iron_ore
execute if score #zs room matches 5 run fill -40 201 28 -40 201 30 minecraft:deepslate
execute if score #zs room matches 5 run fill -21 205 33 -21 205 36 minecraft:andesite
execute if score #zs room matches 5 run fill -21 206 33 -21 208 36 minecraft:cobblestone
execute if score #zs room matches 5 run fill -21 206 27 -21 206 32 minecraft:spruce_planks
execute if score #zs room matches 5 run fill -30 201 20 -27 203 20 minecraft:cobblestone
execute if score #zs room matches 5 run fill -29 201 20 -26 203 20 minecraft:andesite
execute if score #zs room matches 5 run fill -25 201 20 -22 201 20 minecraft:andesite
execute if score #zs room matches 5 run fill -32 203 59 -28 206 59 minecraft:andesite
execute if score #zs room matches 5 run fill -28 202 59 -24 204 59 minecraft:deepslate
execute if score #zs room matches 5 run fill -33 210 59 -28 210 59 minecraft:coal_ore
execute if score #zs room matches 5 run fill -27 209 59 -23 210 59 minecraft:andesite
execute if score #zs room matches 5 run fill -30 210 59 -27 210 59 minecraft:tuff
execute if score #zs room matches 5 run fill -22 205 59 -21 208 59 minecraft:iron_ore
execute if score #zs room matches 5 run fill -1 206 41 -1 209 44 minecraft:tuff
execute if score #zs room matches 5 run fill -1 203 49 -1 203 51 minecraft:tuff
execute if score #zs room matches 5 run fill -1 203 51 -1 204 56 minecraft:andesite
execute if score #zs room matches 5 run fill -5 201 40 -3 203 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -13 210 40 -13 210 40 minecraft:copper_ore
execute if score #zs room matches 5 run fill -10 208 40 -7 210 40 minecraft:cobblestone
execute if score #zs room matches 5 run fill -14 203 59 -12 205 59 minecraft:tuff
execute if score #zs room matches 5 run fill -14 205 59 -13 207 59 minecraft:deepslate
execute if score #zs room matches 5 run fill -9 209 59 -7 209 59 minecraft:tuff
execute if score #zs room matches 5 run fill -60 210 40 -60 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 40 -41 210 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 59 -41 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -59 210 41 -41 210 58 minecraft:air
execute if score #zs room matches 6 run fill -40 210 20 -40 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -21 210 20 -21 210 39 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 20 -22 210 20 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -39 210 21 -22 210 39 minecraft:air
execute if score #zs room matches 6 run fill -40 210 59 -21 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -40 210 40 -21 210 58 minecraft:air
execute if score #zs room matches 6 run fill -1 210 40 -1 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 40 -2 210 40 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 59 -2 210 59 minecraft:polished_deepslate
execute if score #zs room matches 6 run fill -20 210 41 -2 210 58 minecraft:air
execute if score #zs room matches 6 run fill -24 201 24 -24 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill -23 201 25 -23 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 26 -25 201 29 minecraft:tuff
execute if score #zs room matches 6 run fill -30 201 30 -25 201 30 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 31 -25 201 32 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 33 -23 201 35 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 36 -25 201 36 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 37 -26 201 37 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 38 -27 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill -31 201 40 -29 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 41 -20 201 53 minecraft:tuff
execute if score #zs room matches 6 run fill -11 201 41 -11 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill -7 201 41 -6 201 41 minecraft:tuff
execute if score #zs room matches 6 run fill -29 201 42 -29 201 42 minecraft:tuff
execute if score #zs room matches 6 run fill -8 201 42 -8 201 43 minecraft:tuff
execute if score #zs room matches 6 run fill -27 201 43 -26 201 45 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 44 -25 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill -9 201 44 -9 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill -28 201 45 -28 201 45 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 45 -21 201 53 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 46 -10 201 47 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 48 -16 201 49 minecraft:tuff
execute if score #zs room matches 6 run fill -57 201 50 -48 201 50 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 50 -17 201 51 minecraft:tuff
execute if score #zs room matches 6 run fill -52 201 51 -52 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -48 201 51 -48 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -19 201 52 -18 201 52 minecraft:tuff
execute if score #zs room matches 6 run fill -50 201 58 -49 201 58 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 36 -23 201 37 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -24 202 36 -23 202 37 minecraft:tuff
execute if score #zs room matches 6 run fill -25 201 37 -25 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -25 202 37 -25 202 43 minecraft:tuff
execute if score #zs room matches 6 run fill -26 201 38 -26 201 42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -26 202 38 -26 202 42 minecraft:tuff
execute if score #zs room matches 6 run fill -21 201 41 -21 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -21 202 41 -21 202 44 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 41 -8 201 41 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 41 -8 202 41 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 42 -9 201 43 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 42 -9 202 43 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 43 -22 201 44 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -24 202 43 -22 202 44 minecraft:tuff
execute if score #zs room matches 6 run fill -10 201 44 -10 201 45 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -10 202 44 -10 202 45 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 51 -49 201 57 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -51 202 51 -49 202 57 minecraft:tuff
execute if score #zs room matches 6 run fill -51 201 58 -51 201 58 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -51 202 58 -51 202 58 minecraft:tuff
execute if score #zs room matches 6 run fill -24 201 38 -23 202 42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -24 203 38 -23 203 42 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 40 -21 202 40 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 203 40 -21 203 40 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 41 -22 202 42 minecraft:cobbled_deepslate
execute if score #zs room matches 6 run fill -22 203 41 -22 203 42 minecraft:tuff
execute if score #zs room matches 6 run fill -35 201 29 -34 207 29 minecraft:deepslate
execute if score #zs room matches 6 run fill -35 208 29 -34 208 29 minecraft:tuff
execute if score #zs room matches 6 run fill -22 201 34 -22 207 39 minecraft:deepslate
execute if score #zs room matches 6 run fill -22 208 34 -22 208 39 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 57 -19 207 57 minecraft:deepslate
execute if score #zs room matches 6 run fill -20 208 57 -19 208 57 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 30 -34 207 30 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 30 -34 208 30 minecraft:tuff
execute if score #zs room matches 6 run fill -36 201 31 -35 207 31 minecraft:stone
execute if score #zs room matches 6 run fill -36 208 31 -35 208 31 minecraft:tuff
execute if score #zs room matches 6 run fill -18 201 57 -17 207 58 minecraft:stone
execute if score #zs room matches 6 run fill -18 208 57 -17 208 58 minecraft:tuff
execute if score #zs room matches 6 run fill -20 201 58 -19 207 58 minecraft:stone
execute if score #zs room matches 6 run fill -20 208 58 -19 208 58 minecraft:tuff
execute if score #zs room matches 6 run fill -46 186 40 -42 199 51 minecraft:deepslate
execute if score #zs room matches 7 run fill -60 186 42 -52 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill -50 186 42 -45 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill -43 186 42 -40 199 48 minecraft:deepslate
execute if score #zs room matches 8 run fill -46 186 53 -42 199 59 minecraft:deepslate
execute if score #zs room matches 9 run fill -45 186 41 -43 186 50 minecraft:deepslate
execute if score #zs room matches 9 run fill -45 187 41 -43 188 50 minecraft:lava
execute if score #zs room matches 9 run fill -45 189 41 -43 201 50 minecraft:air
execute if score #zs room matches 9 run fill -59 186 43 -53 186 47 minecraft:deepslate
execute if score #zs room matches 9 run fill -59 187 43 -53 188 47 minecraft:lava
execute if score #zs room matches 9 run fill -59 189 43 -53 201 47 minecraft:air
execute if score #zs room matches 9 run fill -49 186 43 -46 186 47 minecraft:deepslate
execute if score #zs room matches 9 run fill -49 187 43 -46 188 47 minecraft:lava
execute if score #zs room matches 9 run fill -49 189 43 -46 201 47 minecraft:air
execute if score #zs room matches 9 run fill -42 186 43 -41 186 47 minecraft:deepslate
execute if score #zs room matches 9 run fill -42 187 43 -41 188 47 minecraft:lava
execute if score #zs room matches 10 run fill -42 189 43 -41 201 47 minecraft:air
execute if score #zs room matches 10 run fill -45 186 54 -43 186 58 minecraft:deepslate
execute if score #zs room matches 10 run fill -45 187 54 -43 188 58 minecraft:lava
execute if score #zs room matches 10 run fill -45 189 54 -43 201 58 minecraft:air
execute if score #zs room matches 10 positioned -27 202 31 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -25 202 28 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 10 positioned -23 202 50 run function rlk:room/prop/m_work
execute if score #zs room matches 10 positioned -21 203 42 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned -26 203 38 run function rlk:room/prop/m_arch_z4
execute if score #zs room matches 10 positioned -8 201 54 run function rlk:room/prop/m_post
execute if score #zs room matches 10 positioned -14 201 53 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 10 positioned -38 201 47 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -7 201 48 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 10 positioned -34 201 55 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 10 positioned -16 201 54 run function rlk:room/prop/m_arch_x6
execute if score #zs room matches 10 positioned -28 202 36 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 10 positioned -39 201 39 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned -3 201 55 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -45 201 54 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -54 201 57 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -16 201 53 run function rlk:room/prop/m_torch
execute if score #zs room matches 10 positioned -35 201 35 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -28 201 22 run function rlk:room/prop/m_pebble
execute if score #zs room matches 10 positioned -14 201 49 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 10 positioned -43 201 42 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 positioned -56 201 41 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 10 run setblock -59 203 50 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock -59 203 55 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock -23 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock -6 203 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock -39 203 24 minecraft:wall_torch[facing=east]
execute if score #zs room matches 10 run setblock -51 203 41 minecraft:wall_torch[facing=south]
execute if score #zs room matches 10 run setblock -2 204 58 minecraft:wall_torch[facing=north]
execute if score #zs room matches 10 run setblock -26 203 58 minecraft:wall_torch[facing=north]
return 11
