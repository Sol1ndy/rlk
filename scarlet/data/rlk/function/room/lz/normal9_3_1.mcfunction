# 구역 건설 (normal9_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 20 200 -60 39 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 20 201 -60 20 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 39 201 -60 39 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -60 38 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 21 201 -59 38 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 21 209 -59 38 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 20 200 -40 39 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 20 201 -40 20 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 39 201 -40 39 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 21 201 -40 38 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 21 209 -40 38 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 20 200 -20 39 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 20 201 -20 20 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 39 201 -20 39 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 21 201 -1 38 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 21 201 -20 38 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 21 209 -20 38 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 30 200 -51 31 200 -49 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 29 200 -9 33 200 -8 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 36 200 -40 38 200 -37 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 200 -48 35 200 -46 minecraft:cobblestone
execute if score #zs room matches 4 run fill 23 200 -40 24 200 -37 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 34 200 -46 38 200 -43 minecraft:cobblestone
execute if score #zs room matches 4 run fill 33 200 -56 36 200 -54 minecraft:cobblestone
execute if score #zs room matches 4 run fill 31 200 -31 34 200 -28 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 203 -59 20 205 -58 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 209 -53 20 210 -50 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 206 -52 20 207 -47 minecraft:coal_ore
execute if score #zs room matches 4 run fill 39 206 -56 39 206 -51 minecraft:andesite
execute if score #zs room matches 4 run fill 39 204 -50 39 204 -46 minecraft:tuff
execute if score #zs room matches 4 run fill 39 208 -57 39 209 -57 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 203 -48 39 203 -47 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 202 -47 39 204 -43 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 203 -56 39 204 -51 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 29 209 -60 30 209 -60 minecraft:tuff
execute if score #zs room matches 4 run fill 20 208 -60 23 208 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 20 203 -60 20 204 -60 minecraft:cobblestone
execute if score #zs room matches 4 run fill 20 205 -29 20 206 -24 minecraft:coal_ore
execute if score #zs room matches 4 run fill 20 201 -28 20 202 -25 minecraft:iron_ore
execute if score #zs room matches 4 run fill 20 208 -39 20 208 -36 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 206 -31 20 207 -30 minecraft:deepslate
execute if score #zs room matches 4 run fill 39 209 -26 39 210 -22 minecraft:iron_ore
execute if score #zs room matches 4 run fill 39 205 -23 39 206 -23 minecraft:copper_ore
execute if score #zs room matches 4 run fill 39 201 -22 39 201 -22 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 210 -6 20 210 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 203 -11 20 203 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 20 201 -9 20 202 -4 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 210 -18 20 210 -13 minecraft:copper_ore
execute if score #zs room matches 4 run fill 20 205 -17 20 208 -14 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 20 209 -9 20 210 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 202 -16 39 202 -13 minecraft:andesite
execute if score #zs room matches 4 run fill 39 210 -14 39 210 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 39 202 -10 39 203 -8 minecraft:andesite
execute if score #zs room matches 4 run fill 39 204 -15 39 207 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 39 202 -13 39 204 -8 minecraft:cobblestone
execute if score #zs room matches 4 run fill 39 207 -10 39 208 -10 minecraft:iron_ore
execute if score #zs room matches 4 run fill 37 210 -1 39 210 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 27 205 -1 31 208 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 36 205 -1 36 206 -1 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 35 202 -1 35 202 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 33 204 -1 33 204 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 23 210 -1 23 210 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 20 210 -60 20 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -60 39 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -60 38 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -59 38 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -40 20 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -40 39 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -40 38 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 20 210 -20 20 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 39 210 -20 39 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 21 210 -1 38 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill 21 210 -20 38 210 -2 minecraft:air
execute if score #zs room matches 5 run fill 28 201 -46 29 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -45 27 201 -41 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -44 26 201 -42 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -28 25 201 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 35 201 -28 35 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -26 24 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 36 201 -26 36 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -25 34 201 -25 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -22 26 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -22 34 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 37 201 -22 38 201 -22 minecraft:tuff
execute if score #zs room matches 5 run fill 38 201 -21 38 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -20 28 201 -19 minecraft:tuff
execute if score #zs room matches 5 run fill 32 201 -20 32 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -19 31 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 28 201 -18 28 201 -18 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -16 37 201 -16 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -24 34 201 -23 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 26 202 -24 34 202 -23 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -22 33 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 27 202 -22 33 202 -21 minecraft:tuff
execute if score #zs room matches 5 run fill 34 201 -21 37 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 34 202 -21 37 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 29 201 -20 31 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 29 202 -20 31 202 -20 minecraft:tuff
execute if score #zs room matches 5 run fill 33 201 -20 33 201 -17 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill 33 202 -20 33 202 -17 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -48 22 205 -47 minecraft:deepslate
execute if score #zs room matches 5 run fill 21 206 -48 22 206 -47 minecraft:tuff
execute if score #zs room matches 5 run fill 25 201 -54 25 205 -52 minecraft:stone
execute if score #zs room matches 5 run fill 25 206 -54 25 206 -52 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -53 24 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 24 206 -53 24 206 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 26 201 -53 26 205 -53 minecraft:stone
execute if score #zs room matches 5 run fill 26 206 -53 26 206 -53 minecraft:tuff
execute if score #zs room matches 5 run fill 21 201 -52 22 205 -49 minecraft:stone
execute if score #zs room matches 5 run fill 21 206 -52 22 206 -49 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -29 23 206 -29 minecraft:deepslate
execute if score #zs room matches 5 run fill 23 207 -29 23 207 -29 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -10 28 206 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill 27 207 -10 28 207 -10 minecraft:tuff
execute if score #zs room matches 5 run fill 24 201 -29 24 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 24 207 -29 24 207 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 23 201 -28 23 206 -28 minecraft:stone
execute if score #zs room matches 5 run fill 23 207 -28 23 207 -28 minecraft:tuff
execute if score #zs room matches 5 run fill 27 201 -11 28 206 -11 minecraft:stone
execute if score #zs room matches 5 run fill 27 207 -11 28 207 -11 minecraft:tuff
execute if score #zs room matches 5 run fill 31 186 -60 37 199 -54 minecraft:deepslate
execute if score #zs room matches 6 run fill 31 186 -53 37 199 -46 minecraft:deepslate
execute if score #zs room matches 6 run fill 31 186 -44 37 199 -40 minecraft:deepslate
execute if score #zs room matches 7 run fill 20 186 -39 26 199 -35 minecraft:deepslate
execute if score #zs room matches 7 run fill 28 186 -39 39 199 -35 minecraft:deepslate
execute if score #zs room matches 8 run fill 32 186 -59 36 186 -55 minecraft:deepslate
execute if score #zs room matches 8 run fill 32 187 -59 36 188 -55 minecraft:lava
execute if score #zs room matches 8 run fill 32 189 -59 36 201 -55 minecraft:air
execute if score #zs room matches 8 run fill 32 186 -52 36 186 -47 minecraft:deepslate
execute if score #zs room matches 8 run fill 32 187 -52 36 188 -47 minecraft:lava
execute if score #zs room matches 8 run fill 32 189 -52 36 201 -47 minecraft:air
execute if score #zs room matches 9 run fill 32 186 -43 36 186 -41 minecraft:deepslate
execute if score #zs room matches 9 run fill 32 187 -43 36 188 -41 minecraft:lava
execute if score #zs room matches 9 run fill 32 189 -43 36 201 -41 minecraft:air
execute if score #zs room matches 9 run fill 21 186 -38 25 186 -36 minecraft:deepslate
execute if score #zs room matches 9 run fill 21 187 -38 25 188 -36 minecraft:lava
execute if score #zs room matches 9 run fill 21 189 -38 25 201 -36 minecraft:air
execute if score #zs room matches 9 run fill 29 186 -38 38 186 -36 minecraft:deepslate
execute if score #zs room matches 9 run fill 29 187 -38 38 188 -36 minecraft:lava
execute if score #zs room matches 9 run fill 29 189 -38 38 201 -36 minecraft:air
execute if score #zs room matches 9 positioned 28 203 -23 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 24 201 -39 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned 26 201 -47 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 36 201 -46 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned 26 201 -50 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 9 positioned 23 201 -4 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 27 201 -7 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned 31 201 -12 run function rlk:room/prop/m_post
execute if score #zs room matches 9 positioned 32 201 -10 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned 31 201 -36 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 25 201 -7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 25 201 -15 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 35 203 -19 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 23 201 -4 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 36 201 -14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 26 201 -28 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock 38 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 38 203 -24 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 38 203 -9 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 21 203 -13 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 21 203 -43 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 38 203 -46 minecraft:wall_torch[facing=west]
return 10
