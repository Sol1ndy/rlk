# 구역 건설 (normal17_4, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -60 200 -20 -41 200 -1 minecraft:tuff
execute if score #zs room matches 1 run fill -60 201 -20 -60 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -41 201 -20 -41 209 -1 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -20 -42 209 -20 minecraft:stone
execute if score #zs room matches 1 run fill -59 201 -19 -42 208 -1 minecraft:air
execute if score #zs room matches 1 run fill -59 209 -19 -42 209 -1 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -60 200 0 -41 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -60 201 0 -60 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 19 -41 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -59 201 0 -41 208 18 minecraft:air
execute if score #zs room matches 2 run fill -59 209 0 -41 209 18 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 3 run fill -21 201 0 -21 209 19 minecraft:stone
execute if score #zs room matches 3 run fill -40 201 0 -22 209 0 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 19 -22 209 19 minecraft:stone
execute if score #zs room matches 4 run fill -40 201 1 -22 208 18 minecraft:air
execute if score #zs room matches 4 run fill -40 209 1 -22 209 18 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -58 200 0 -55 200 1 minecraft:deepslate
execute if score #zs room matches 4 run fill -29 200 16 -26 200 18 minecraft:cobblestone
execute if score #zs room matches 4 run fill -36 200 1 -32 200 2 minecraft:cobblestone
execute if score #zs room matches 4 run fill -59 200 -12 -55 200 -11 minecraft:cobblestone
execute if score #zs room matches 4 run fill -38 200 9 -37 200 10 minecraft:cobblestone
execute if score #zs room matches 4 run fill -48 200 3 -44 200 6 minecraft:coarse_dirt
execute if score #zs room matches 4 run fill -59 200 10 -56 200 13 minecraft:cobblestone
execute if score #zs room matches 4 run fill -50 200 13 -46 200 14 minecraft:gravel
execute if score #zs room matches 4 run fill -53 200 14 -52 200 16 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 203 -13 -60 203 -12 minecraft:tuff
execute if score #zs room matches 4 run fill -41 205 -16 -41 208 -12 minecraft:copper_ore
execute if score #zs room matches 4 run fill -41 204 -7 -41 206 -7 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 207 -3 -41 210 -3 minecraft:deepslate
execute if score #zs room matches 4 run fill -41 205 -15 -41 207 -14 minecraft:coal_ore
execute if score #zs room matches 4 run fill -41 208 -18 -41 208 -18 minecraft:spruce_planks
execute if score #zs room matches 4 run fill -44 210 -20 -43 210 -20 minecraft:cobblestone
execute if score #zs room matches 4 run fill -60 210 5 -60 210 5 minecraft:tuff
execute if score #zs room matches 4 run fill -60 204 16 -60 206 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -60 208 6 -60 209 7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -44 206 19 -42 207 19 minecraft:tuff
execute if score #zs room matches 4 run fill -21 203 7 -21 203 7 minecraft:andesite
execute if score #zs room matches 4 run fill -21 210 15 -21 210 15 minecraft:deepslate
execute if score #zs room matches 4 run fill -21 210 12 -21 210 16 minecraft:iron_ore
execute if score #zs room matches 4 run fill -21 209 17 -21 209 18 minecraft:deepslate
execute if score #zs room matches 4 run fill -24 201 0 -22 201 0 minecraft:copper_ore
execute if score #zs room matches 4 run fill -40 202 0 -40 204 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -27 201 0 -23 203 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -39 208 19 -34 210 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -30 206 19 -30 208 19 minecraft:iron_ore
execute if score #zs room matches 4 run fill -25 208 19 -23 210 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -25 201 19 -21 203 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -60 210 -20 -60 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -41 210 -20 -41 210 -1 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -20 -42 210 -20 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 -19 -42 210 -1 minecraft:air
execute if score #zs room matches 4 run fill -60 210 0 -60 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 19 -41 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -59 210 0 -41 210 18 minecraft:air
execute if score #zs room matches 4 run fill -21 210 0 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 0 -22 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -40 210 19 -22 210 19 minecraft:polished_deepslate
execute if score #zs room matches 5 run fill -40 210 1 -22 210 18 minecraft:air
execute if score #zs room matches 5 run fill -44 201 -17 -44 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 -16 -42 201 -15 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -14 -45 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -14 -42 201 -14 minecraft:tuff
execute if score #zs room matches 5 run fill -50 201 -13 -49 201 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 -10 -48 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -9 -42 201 -9 minecraft:tuff
execute if score #zs room matches 5 run fill -34 201 10 -24 201 10 minecraft:tuff
execute if score #zs room matches 5 run fill -33 201 11 -33 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -25 201 11 -25 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 12 -32 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -26 201 12 -26 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 13 -45 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 13 -27 201 13 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 14 -42 201 14 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 15 -46 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 15 -41 201 15 minecraft:tuff
execute if score #zs room matches 5 run fill -49 201 16 -49 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 16 -41 201 17 minecraft:tuff
execute if score #zs room matches 5 run fill -40 201 18 -40 201 18 minecraft:tuff
execute if score #zs room matches 5 run fill -44 201 -14 -43 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -44 202 -14 -43 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -13 -45 201 -12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 -13 -45 202 -12 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 -13 -42 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -42 202 -13 -42 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 -11 -47 201 -11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 -11 -47 202 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 -10 -47 201 -10 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 202 -10 -47 202 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -32 201 11 -26 201 11 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -32 202 11 -26 202 11 minecraft:tuff
execute if score #zs room matches 5 run fill -31 201 12 -27 201 12 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -31 202 12 -27 202 12 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 15 -43 201 15 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -45 202 15 -43 202 15 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 16 -46 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 16 -46 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 16 -42 201 16 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 202 16 -42 202 16 minecraft:tuff
execute if score #zs room matches 5 run fill -48 201 17 -48 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -48 202 17 -48 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill -42 201 17 -42 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -42 202 17 -42 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill -41 201 18 -41 201 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -41 202 18 -41 202 18 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 16 -44 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -45 203 16 -44 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill -47 201 17 -46 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -47 203 17 -46 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill -43 201 17 -43 202 18 minecraft:cobbled_deepslate
execute if score #zs room matches 5 run fill -43 203 17 -43 203 18 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -11 -45 207 -11 minecraft:deepslate
execute if score #zs room matches 5 run fill -46 208 -11 -45 208 -11 minecraft:tuff
execute if score #zs room matches 5 run fill -45 201 -10 -45 207 -10 minecraft:deepslate
execute if score #zs room matches 5 run fill -45 208 -10 -45 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -46 201 -10 -46 207 -10 minecraft:stone
execute if score #zs room matches 5 run fill -46 208 -10 -46 208 -10 minecraft:tuff
execute if score #zs room matches 5 run fill -51 201 18 -49 207 18 minecraft:stone
execute if score #zs room matches 5 run fill -51 208 18 -49 208 18 minecraft:tuff
execute if score #zs room matches 5 run fill -50 186 -7 -41 199 0 minecraft:deepslate
execute if score #zs room matches 6 run fill -41 186 2 -35 199 8 minecraft:deepslate
execute if score #zs room matches 7 run fill -33 186 2 -27 199 8 minecraft:deepslate
execute if score #zs room matches 7 run fill -25 186 2 -21 199 8 minecraft:deepslate
execute if score #zs room matches 8 run fill -28 186 4 -24 199 8 minecraft:deepslate
execute if score #zs room matches 8 run fill -49 186 -6 -42 186 -1 minecraft:deepslate
execute if score #zs room matches 8 run fill -49 187 -6 -42 188 -1 minecraft:lava
execute if score #zs room matches 8 run fill -49 189 -6 -42 201 -1 minecraft:air
execute if score #zs room matches 8 run fill -40 186 3 -36 186 7 minecraft:deepslate
execute if score #zs room matches 8 run fill -40 187 3 -36 188 7 minecraft:lava
execute if score #zs room matches 8 run fill -40 189 3 -36 201 7 minecraft:air
execute if score #zs room matches 9 run fill -32 186 3 -28 186 7 minecraft:deepslate
execute if score #zs room matches 9 run fill -32 187 3 -28 188 7 minecraft:lava
execute if score #zs room matches 9 run fill -32 189 3 -28 201 7 minecraft:air
execute if score #zs room matches 9 run fill -24 186 3 -22 186 7 minecraft:deepslate
execute if score #zs room matches 9 run fill -24 187 3 -22 188 7 minecraft:lava
execute if score #zs room matches 9 run fill -24 189 3 -22 201 7 minecraft:air
execute if score #zs room matches 9 run fill -27 186 5 -25 186 7 minecraft:deepslate
execute if score #zs room matches 9 run fill -27 187 5 -25 188 7 minecraft:lava
execute if score #zs room matches 9 run fill -27 189 5 -25 201 7 minecraft:air
execute if score #zs room matches 9 positioned -57 201 -12 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 9 positioned -40 201 15 run function rlk:room/prop/m_ore_a
execute if score #zs room matches 9 positioned -42 201 2 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -52 201 -9 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned -22 201 11 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 9 positioned -37 201 14 run function rlk:room/prop/m_arch_z5
execute if score #zs room matches 9 positioned -39 201 10 run function rlk:room/prop/m_rubble_a
execute if score #zs room matches 9 positioned -51 201 0 run function rlk:room/prop/m_fence_x
execute if score #zs room matches 9 positioned -59 201 -2 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 9 positioned -43 201 0 run function rlk:room/prop/m_arch_z6
execute if score #zs room matches 9 positioned -27 201 9 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -45 202 14 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -46 201 13 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -48 201 -19 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -31 203 12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -29 201 4 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -55 201 -12 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 positioned -48 201 -2 run function rlk:room/prop/m_pebble
execute if score #zs room matches 9 positioned -25 201 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 9 positioned -51 201 -10 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 9 run setblock -43 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -53 203 18 minecraft:wall_torch[facing=north]
execute if score #zs room matches 9 run setblock -59 203 -8 minecraft:wall_torch[facing=east]
execute if score #zs room matches 9 run setblock -30 203 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -45 203 -19 minecraft:wall_torch[facing=south]
execute if score #zs room matches 9 run setblock -22 203 18 minecraft:wall_torch[facing=west]
return 10
