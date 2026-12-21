# 구역 건설 (normal11_5, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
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
execute if score #zs room matches 4 run fill 12 200 -11 14 200 -10 minecraft:cobblestone
execute if score #zs room matches 4 run fill 3 200 -9 6 200 -8 minecraft:gravel
execute if score #zs room matches 4 run fill 1 200 -48 5 200 -47 minecraft:gravel
execute if score #zs room matches 4 run fill 2 200 -11 6 200 -9 minecraft:deepslate
execute if score #zs room matches 4 run fill 14 200 -33 15 200 -31 minecraft:cobblestone
execute if score #zs room matches 4 run fill 11 200 -52 15 200 -51 minecraft:deepslate
execute if score #zs room matches 4 run fill 6 200 -58 10 200 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill 9 200 -18 11 200 -17 minecraft:gravel
execute if score #zs room matches 4 run fill 0 205 -55 0 205 -53 minecraft:coal_ore
execute if score #zs room matches 4 run fill 0 205 -56 0 206 -56 minecraft:copper_ore
execute if score #zs room matches 4 run fill 19 204 -55 19 204 -53 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 207 -47 19 209 -47 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 201 -50 19 201 -47 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 210 -54 19 210 -49 minecraft:deepslate
execute if score #zs room matches 4 run fill 16 204 -60 16 207 -60 minecraft:copper_ore
execute if score #zs room matches 4 run fill 10 207 -60 10 208 -60 minecraft:iron_ore
execute if score #zs room matches 4 run fill 14 207 -60 19 209 -60 minecraft:coal_ore
execute if score #zs room matches 4 run fill 6 201 -60 9 202 -60 minecraft:andesite
execute if score #zs room matches 4 run fill 0 210 -34 0 210 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 209 -40 0 209 -40 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 209 -22 0 210 -21 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 210 -29 0 210 -24 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 201 -26 0 201 -21 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 204 -27 0 204 -22 minecraft:andesite
execute if score #zs room matches 4 run fill 19 209 -35 19 210 -32 minecraft:deepslate
execute if score #zs room matches 4 run fill 19 206 -28 19 208 -25 minecraft:cobblestone
execute if score #zs room matches 4 run fill 19 205 -23 19 205 -22 minecraft:spruce_planks
execute if score #zs room matches 4 run fill 19 210 -33 19 210 -30 minecraft:copper_ore
execute if score #zs room matches 4 run fill 0 201 -9 0 202 -7 minecraft:cobblestone
execute if score #zs room matches 4 run fill 0 206 -3 0 208 -3 minecraft:deepslate
execute if score #zs room matches 4 run fill 0 201 -9 0 202 -8 minecraft:andesite
execute if score #zs room matches 4 run fill 19 206 -8 19 206 -6 minecraft:coal_ore
execute if score #zs room matches 4 run fill 19 207 -6 19 210 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 19 201 -20 19 203 -18 minecraft:iron_ore
execute if score #zs room matches 4 run fill 19 207 -2 19 210 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 19 205 -8 19 205 -5 minecraft:cobblestone
execute if score #zs room matches 4 run fill 2 202 -1 4 205 -1 minecraft:copper_ore
execute if score #zs room matches 4 run fill 9 206 -1 14 206 -1 minecraft:andesite
execute if score #zs room matches 4 run fill 5 201 -1 6 201 -1 minecraft:andesite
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
execute if score #zs room matches 4 run fill 17 201 -59 18 201 -51 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -31 3 201 -30 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -30 5 201 -29 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -28 5 201 -26 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -25 8 201 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -24 9 201 -24 minecraft:tuff
execute if score #zs room matches 4 run fill 9 201 -23 9 201 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -20 4 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -20 8 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -19 7 201 -19 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -9 9 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 12 201 -9 12 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 7 201 -8 7 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 13 201 -8 13 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -7 6 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -7 11 201 -2 minecraft:tuff
execute if score #zs room matches 4 run fill 14 201 -7 14 201 -3 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -29 3 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -29 3 202 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 4 201 -28 4 201 -27 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 4 202 -28 4 202 -27 minecraft:tuff
execute if score #zs room matches 4 run fill 1 201 -26 2 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 1 202 -26 2 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 5 201 -25 5 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 5 202 -25 5 202 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -24 4 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 3 202 -24 4 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 6 201 -24 7 201 -20 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 6 202 -24 7 202 -20 minecraft:tuff
execute if score #zs room matches 4 run fill 8 201 -23 8 201 -21 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill 8 202 -23 8 202 -21 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -10 17 205 -9 minecraft:deepslate
execute if score #zs room matches 4 run fill 16 206 -10 17 206 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 18 201 -10 18 205 -5 minecraft:stone
execute if score #zs room matches 4 run fill 18 206 -10 18 206 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 16 201 -8 17 205 -5 minecraft:stone
execute if score #zs room matches 4 run fill 16 206 -8 17 206 -5 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -9 11 206 -9 minecraft:deepslate
execute if score #zs room matches 4 run fill 10 207 -9 11 207 -9 minecraft:tuff
execute if score #zs room matches 4 run fill 10 201 -8 11 206 -8 minecraft:stone
execute if score #zs room matches 4 run fill 10 207 -8 11 207 -8 minecraft:tuff
execute if score #zs room matches 4 run fill 3 201 -26 4 207 -25 minecraft:deepslate
execute if score #zs room matches 4 run fill 3 208 -26 4 208 -25 minecraft:tuff
execute if score #zs room matches 4 run fill 2 186 -60 6 199 -52 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 186 -60 15 199 -55 minecraft:deepslate
execute if score #zs room matches 4 run fill 11 186 -53 15 199 -49 minecraft:deepslate
execute if score #zs room matches 4 run fill 2 186 -50 6 199 -40 minecraft:deepslate
execute if score #zs room matches 5 run fill 11 186 -47 15 199 -40 minecraft:deepslate
execute if score #zs room matches 6 run fill 3 186 -59 5 186 -53 minecraft:deepslate
execute if score #zs room matches 7 run fill 3 187 -59 5 188 -53 minecraft:lava
execute if score #zs room matches 7 run fill 3 189 -59 5 201 -53 minecraft:air
execute if score #zs room matches 7 run fill 12 186 -59 14 186 -56 minecraft:deepslate
execute if score #zs room matches 7 run fill 12 187 -59 14 188 -56 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 -59 14 201 -56 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -52 14 186 -50 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 -52 14 188 -50 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 -52 14 201 -50 minecraft:air
execute if score #zs room matches 8 run fill 3 186 -49 5 186 -41 minecraft:deepslate
execute if score #zs room matches 8 run fill 3 187 -49 5 188 -41 minecraft:lava
execute if score #zs room matches 8 run fill 3 189 -49 5 201 -41 minecraft:air
execute if score #zs room matches 8 run fill 12 186 -46 14 186 -41 minecraft:deepslate
execute if score #zs room matches 8 run fill 12 187 -46 14 188 -41 minecraft:lava
execute if score #zs room matches 8 run fill 12 189 -46 14 201 -41 minecraft:air
execute if score #zs room matches 8 positioned 15 201 -20 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 10 201 -48 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned 13 201 -35 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 1 201 -50 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned 3 201 -2 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 16 201 -31 run function rlk:room/prop/m_post
execute if score #zs room matches 8 positioned 6 201 -49 run function rlk:room/prop/m_pillar_b
execute if score #zs room matches 8 positioned 6 201 -53 run function rlk:room/prop/m_arch_x4
execute if score #zs room matches 8 positioned 11 201 -17 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned 8 201 -41 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned 4 202 -20 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned 6 201 -35 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 13 201 -21 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 6 201 -43 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 5 201 -59 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned 12 201 -17 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 18 201 -37 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned 3 201 -7 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 8 201 -11 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned 12 201 -11 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 run setblock 1 203 -47 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 18 203 -11 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock 14 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 1 203 -5 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock 5 203 -2 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock 1 203 -4 minecraft:wall_torch[facing=east]
return 9
