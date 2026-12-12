# 구역 건설 (normal22_6, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill 0 200 -60 19 200 -41 minecraft:tuff
execute if score #zs room matches 1 run fill 0 201 -60 0 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 19 201 -60 19 209 -41 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -60 18 209 -60 minecraft:stone
execute if score #zs room matches 1 run fill 1 201 -59 18 208 -41 minecraft:air
execute if score #zs room matches 1 run fill 1 209 -59 18 209 -41 minecraft:light[level=15]
execute if score #zs room matches 2 run fill 0 200 -40 19 200 -21 minecraft:tuff
execute if score #zs room matches 2 run fill 0 201 -40 0 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 19 201 -40 19 209 -21 minecraft:stone
execute if score #zs room matches 2 run fill 1 201 -40 18 208 -21 minecraft:air
execute if score #zs room matches 2 run fill 1 209 -40 18 209 -21 minecraft:light[level=15]
execute if score #zs room matches 3 run fill 0 200 -20 19 200 -1 minecraft:tuff
execute if score #zs room matches 3 run fill 0 201 -20 0 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 19 201 -20 19 209 -1 minecraft:stone
execute if score #zs room matches 3 run fill 1 201 -1 18 209 -1 minecraft:stone
execute if score #zs room matches 4 run fill 1 201 -20 18 208 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 209 -20 18 209 -2 minecraft:light[level=15]
execute if score #zs room matches 4 run fill 2 200 -31 3 200 -29 minecraft:gravel
execute if score #zs room matches 4 run fill 9 200 -26 10 200 -25 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 4 200 -38 6 200 -37 minecraft:gravel
execute if score #zs room matches 4 run fill 4 200 -46 6 200 -43 minecraft:gravel
execute if score #zs room matches 4 run fill 4 200 -47 6 200 -46 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill 8 200 -26 9 200 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 204 -49 0 207 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 0 204 -51 0 204 -46 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 201 -48 0 201 -43 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 207 -48 0 209 -47 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 205 -56 19 206 -54 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 203 -52 19 203 -49 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 204 -52 19 207 -49 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 -47 19 208 -43 minecraft:iron_ore
execute if score #zs room matches 4 run fill 3 205 -60 4 205 -60 minecraft:deepslate
execute if score #zs room matches 4 run fill 13 206 -60 13 208 -60 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 12 204 -60 15 205 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 -29 0 201 -26 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 0 201 -38 0 202 -34 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 202 -38 0 202 -33 minecraft:tuff
execute if score #zs room matches 4 run fill 19 205 -23 19 207 -23 minecraft:andesite
execute if score #zs room matches 4 run fill 19 204 -25 19 204 -24 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 202 -30 19 204 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -33 19 204 -30 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 201 -5 0 202 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 210 -6 0 210 -1 minecraft:iron_ore
execute if score #zs room matches 4 run fill 0 208 -10 0 210 -8 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 202 -14 19 204 -12 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 -20 19 206 -18 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 202 -3 19 202 -3 minecraft:andesite
execute if score #zs room matches 4 run fill 19 208 -14 19 208 -13 minecraft:andesite
execute if score #zs room matches 4 run fill 19 203 -9 19 203 -4 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 201 -2 19 204 -1 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 201 -1 1 201 -1 minecraft:deepslate
execute if score #zs room matches 4 run fill 7 205 -1 9 207 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 8 203 -1 12 204 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 1 209 -1 4 209 -1 minecraft:tuff
execute if score #zs room matches 4 run fill 0 210 -60 0 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -60 19 210 -41 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -60 18 210 -60 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -59 18 210 -41 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -40 0 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -40 19 210 -21 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -40 18 210 -21 minecraft:air
execute if score #zs room matches 4 run fill 0 210 -20 0 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 19 210 -20 19 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -1 18 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill 1 210 -20 18 210 -2 minecraft:air
execute if score #zs room matches 4 run fill 1 201 -51 18 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -50 1 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -50 9 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -49 6 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -49 18 201 -49 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -26 18 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -25 14 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -24 12 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -21 6 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -20 3 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -20 8 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -20 18 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -19 1 201 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -19 5 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -18 2 201 -18 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -14 2 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -13 3 201 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -12 4 201 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -11 3 201 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -10 2 201 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -8 1 201 -6 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -50 6 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 -50 6 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -50 18 201 -50 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 10 202 -50 18 202 -50 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -25 18 201 -25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 202 -25 18 202 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -24 14 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 -24 14 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -24 18 201 -24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 202 -24 18 202 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -23 13 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 13 202 -23 13 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -21 18 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 202 -21 18 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -19 4 201 -13 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 4 202 -19 4 202 -13 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -18 3 201 -14 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 -18 3 202 -14 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -17 2 201 -15 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 -17 2 202 -15 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -13 1 201 -9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -13 1 202 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -12 3 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 -12 3 202 -12 minecraft:tuff
execute if score #zs room matches 4 run fill 2 201 -11 2 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 2 202 -11 2 202 -11 minecraft:tuff
execute if score #zs room matches 4 run fill 15 201 -24 17 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 15 203 -24 17 203 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -23 14 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 14 203 -23 14 203 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -23 18 202 -22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 18 203 -23 18 203 -22 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -37 11 205 -37 minecraft:deepslate
execute if score #zs room matches 4 run fill 10 206 -37 11 206 -37 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -36 11 205 -36 minecraft:stone
execute if score #zs room matches 4 run fill 10 206 -36 11 206 -36 minecraft:tuff
execute if score #zs room matches 4 run fill 0 186 -57 4 199 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 186 -57 12 199 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 186 -57 19 199 -53 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 186 -47 6 199 -43 minecraft:deepslate
execute if score #zs room matches 5 run fill 8 186 -47 13 199 -43 minecraft:deepslate
execute if score #zs room matches 6 run fill 15 186 -47 19 199 -43 minecraft:deepslate
execute if score #zs room matches 7 run fill 7 186 -18 19 199 -13 minecraft:deepslate
execute if score #zs room matches 8 run fill 1 186 -56 3 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill 1 187 -56 3 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 1 189 -56 3 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 7 186 -56 11 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill 7 187 -56 11 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 7 189 -56 11 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 15 186 -56 18 186 -54 minecraft:deepslate
execute if score #zs room matches 8 run fill 15 187 -56 18 188 -54 minecraft:lava
execute if score #zs room matches 8 run fill 15 189 -56 18 201 -54 minecraft:air
execute if score #zs room matches 8 run fill 1 186 -46 5 186 -44 minecraft:deepslate
execute if score #zs room matches 8 run fill 1 187 -46 5 188 -44 minecraft:lava
execute if score #zs room matches 8 run fill 1 189 -46 5 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 9 186 -46 12 186 -44 minecraft:deepslate
execute if score #zs room matches 9 run fill 9 187 -46 12 188 -44 minecraft:lava
execute if score #zs room matches 9 run fill 9 189 -46 12 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 16 186 -46 18 186 -44 minecraft:deepslate
execute if score #zs room matches 9 run fill 16 187 -46 18 188 -44 minecraft:lava
execute if score #zs room matches 9 run fill 16 189 -46 18 201 -44 minecraft:air
execute if score #zs room matches 9 run fill 8 186 -17 18 186 -14 minecraft:deepslate
execute if score #zs room matches 9 run fill 8 187 -17 18 188 -14 minecraft:lava
execute if score #zs room matches 9 run fill 8 189 -17 18 201 -14 minecraft:air
execute if score #zs room matches 9 positioned 3 203 -16 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned 14 201 -43 run function rlk:room/prop/m_rubble_b
execute if score #zs room matches 9 positioned 13 202 -49 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 9 positioned 17 201 -30 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 9 positioned 4 201 -10 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned 7 201 -25 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned 11 201 -13 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned 3 201 -7 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 9 positioned 17 201 -37 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned 2 201 -32 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 2 201 -22 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 5 202 -20 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 13 203 -24 run function rlk:room/prop/m_torch
execute if score #zs room matches 9 positioned 3 201 -55 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned 16 201 -10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned 2 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned 14 201 -47 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock 1 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 1 203 -47 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 1 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock 18 203 -34 minecraft:wall_torch[facing=west]
execute if score #zs room matches 9 run setblock 12 207 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock 18 203 -40 minecraft:wall_torch[facing=west]
return 10
