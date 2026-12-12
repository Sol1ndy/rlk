# 구역 건설 (normal8_3, 테마 1): 칸(바닥 · 벽) → 바닥 · 벽 무늬 → 지형 → 낙사 구간 → 프롭. build/layouts3.py 가 만듦
# 조각 지음(tools/flatten_zones.py): #zs room = 조각 번호(1..n)인 줄만 실행되고 n 을 돌려준다(return). room/zb_slice 가 한 틱에 한 조각씩 부르고, 마지막 조각(벽 위로 보이는 높은 나무)은 문이 열리는 틱에 짓는다
execute if score #zs room matches 1 run fill -40 200 0 -21 200 19 minecraft:tuff
execute if score #zs room matches 1 run fill -40 201 0 -40 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 0 -21 209 0 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 19 -21 209 19 minecraft:stone
execute if score #zs room matches 1 run fill -39 201 1 -21 208 18 minecraft:air
execute if score #zs room matches 1 run fill -39 209 1 -21 209 18 minecraft:light[level=15]
execute if score #zs room matches 2 run fill -20 200 0 -1 200 19 minecraft:tuff
execute if score #zs room matches 2 run fill -1 201 0 -1 209 19 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 0 -2 209 0 minecraft:stone
execute if score #zs room matches 2 run fill -20 201 1 -2 208 19 minecraft:air
execute if score #zs room matches 2 run fill -20 209 1 -2 209 19 minecraft:light[level=15]
execute if score #zs room matches 3 run fill -20 200 20 -1 200 39 minecraft:tuff
execute if score #zs room matches 3 run fill -20 201 20 -20 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -1 201 20 -1 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 39 -2 209 39 minecraft:stone
execute if score #zs room matches 3 run fill -19 201 20 -2 208 38 minecraft:air
execute if score #zs room matches 4 run fill -19 209 20 -2 209 38 minecraft:light[level=15]
execute if score #zs room matches 4 run fill -26 200 5 -24 200 7 minecraft:cobblestone
execute if score #zs room matches 4 run fill -27 200 14 -23 200 15 minecraft:deepslate
execute if score #zs room matches 4 run fill -8 200 14 -4 200 17 minecraft:deepslate
execute if score #zs room matches 4 run fill -12 200 11 -11 200 12 minecraft:deepslate
execute if score #zs room matches 4 run fill -33 200 15 -31 200 16 minecraft:gravel
execute if score #zs room matches 4 run fill -40 208 11 -40 208 12 minecraft:tuff
execute if score #zs room matches 4 run fill -40 210 1 -40 210 6 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 205 8 -40 205 13 minecraft:copper_ore
execute if score #zs room matches 4 run fill -40 203 4 -40 203 4 minecraft:andesite
execute if score #zs room matches 4 run fill -31 206 0 -27 206 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -32 209 0 -27 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -40 201 0 -36 204 0 minecraft:deepslate
execute if score #zs room matches 4 run fill -29 208 0 -27 210 0 minecraft:cobblestone
execute if score #zs room matches 4 run fill -23 201 19 -23 202 19 minecraft:andesite
execute if score #zs room matches 4 run fill -38 201 19 -37 201 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -24 201 19 -23 201 19 minecraft:coal_ore
execute if score #zs room matches 4 run fill -32 204 19 -32 206 19 minecraft:cobblestone
execute if score #zs room matches 4 run fill -31 206 19 -28 207 19 minecraft:copper_ore
execute if score #zs room matches 4 run fill -1 210 2 -1 210 5 minecraft:deepslate
execute if score #zs room matches 4 run fill -1 201 1 -1 201 3 minecraft:andesite
execute if score #zs room matches 4 run fill -1 204 15 -1 206 15 minecraft:andesite
execute if score #zs room matches 4 run fill -1 209 16 -1 209 18 minecraft:deepslate
execute if score #zs room matches 4 run fill -8 210 0 -3 210 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -11 201 0 -9 201 0 minecraft:tuff
execute if score #zs room matches 4 run fill -17 205 0 -12 207 0 minecraft:coal_ore
execute if score #zs room matches 4 run fill -12 208 0 -12 208 0 minecraft:andesite
execute if score #zs room matches 4 run fill -20 210 32 -20 210 35 minecraft:deepslate
execute if score #zs room matches 4 run fill -20 201 36 -20 201 36 minecraft:cobblestone
execute if score #zs room matches 4 run fill -20 205 34 -20 208 37 minecraft:cobblestone
execute if score #zs room matches 4 run fill -1 205 20 -1 206 24 minecraft:iron_ore
execute if score #zs room matches 4 run fill -1 208 34 -1 208 38 minecraft:copper_ore
execute if score #zs room matches 4 run fill -19 206 39 -18 206 39 minecraft:coal_ore
execute if score #zs room matches 4 run fill -17 205 39 -16 206 39 minecraft:tuff
execute if score #zs room matches 4 run fill -40 210 0 -40 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 0 -21 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 19 -21 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -39 210 1 -21 210 18 minecraft:air
execute if score #zs room matches 4 run fill -1 210 0 -1 210 19 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 0 -2 210 0 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -20 210 1 -2 210 19 minecraft:air
execute if score #zs room matches 4 run fill -20 210 20 -20 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -1 210 20 -1 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 39 -2 210 39 minecraft:polished_deepslate
execute if score #zs room matches 4 run fill -19 210 20 -2 210 38 minecraft:air
execute if score #zs room matches 4 run fill -39 201 1 -33 201 2 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 1 -13 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 1 -6 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 2 -31 201 3 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 3 -33 201 4 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 4 -31 201 7 minecraft:tuff
execute if score #zs room matches 4 run fill -7 201 4 -7 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 5 -35 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 5 -8 201 5 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 6 -36 201 6 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 8 -26 201 8 minecraft:tuff
execute if score #zs room matches 4 run fill -38 201 9 -36 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -28 201 9 -26 201 9 minecraft:tuff
execute if score #zs room matches 4 run fill -37 201 10 -27 201 10 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 16 -12 201 17 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 17 -10 201 18 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 18 -13 201 21 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 18 -9 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 19 -10 201 19 minecraft:tuff
execute if score #zs room matches 4 run fill -8 201 20 -8 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill -18 201 22 -14 201 22 minecraft:tuff
execute if score #zs room matches 4 run fill -17 201 23 -15 201 23 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 23 -13 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 24 -14 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 26 -11 201 34 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 30 -9 201 31 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 1 -8 201 4 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 1 -8 202 4 minecraft:tuff
execute if score #zs room matches 4 run fill -32 201 4 -32 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -32 202 4 -32 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill -34 201 5 -33 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -34 202 5 -33 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 6 -35 201 6 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -35 202 6 -35 202 6 minecraft:tuff
execute if score #zs room matches 4 run fill -31 201 8 -31 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -31 202 8 -31 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill -35 201 9 -35 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -35 202 9 -35 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill -30 201 9 -29 201 9 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -30 202 9 -29 202 9 minecraft:tuff
execute if score #zs room matches 4 run fill -12 201 18 -12 201 25 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -12 202 18 -12 202 25 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 19 -11 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 202 19 -11 202 22 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 20 -10 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -10 202 20 -10 202 22 minecraft:tuff
execute if score #zs room matches 4 run fill -13 201 22 -13 201 22 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -13 202 22 -13 202 22 minecraft:tuff
execute if score #zs room matches 4 run fill -14 201 23 -14 201 23 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -14 202 23 -14 202 23 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 23 -11 202 24 minecraft:cobbled_deepslate
execute if score #zs room matches 4 run fill -11 203 23 -11 203 24 minecraft:tuff
execute if score #zs room matches 4 run fill -11 201 25 -11 202 25 minecraft:deepslate
execute if score #zs room matches 4 run fill -11 203 25 -11 203 25 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 23 -10 203 25 minecraft:deepslate
execute if score #zs room matches 4 run fill -10 204 23 -10 204 25 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 23 -5 203 25 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 204 23 -5 204 25 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 28 -5 203 29 minecraft:deepslate
execute if score #zs room matches 4 run fill -6 204 28 -5 204 29 minecraft:tuff
execute if score #zs room matches 4 run fill -9 201 23 -7 203 29 minecraft:stone
execute if score #zs room matches 4 run fill -9 204 23 -7 204 29 minecraft:tuff
execute if score #zs room matches 4 run fill -10 201 26 -10 203 29 minecraft:stone
execute if score #zs room matches 4 run fill -10 204 26 -10 204 29 minecraft:tuff
execute if score #zs room matches 4 run fill -6 201 26 -5 203 27 minecraft:stone
execute if score #zs room matches 4 run fill -6 204 26 -5 204 27 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 7 -35 207 7 minecraft:deepslate
execute if score #zs room matches 4 run fill -36 208 7 -35 208 7 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 28 -2 207 28 minecraft:deepslate
execute if score #zs room matches 4 run fill -2 208 28 -2 208 28 minecraft:tuff
execute if score #zs room matches 4 run fill -39 201 3 -37 207 8 minecraft:stone
execute if score #zs room matches 4 run fill -39 208 3 -37 208 8 minecraft:tuff
execute if score #zs room matches 4 run fill -36 201 8 -35 207 8 minecraft:stone
execute if score #zs room matches 4 run fill -36 208 8 -35 208 8 minecraft:tuff
execute if score #zs room matches 4 run fill -2 201 26 -2 207 27 minecraft:stone
execute if score #zs room matches 4 run fill -2 208 26 -2 208 27 minecraft:tuff
execute if score #zs room matches 4 run fill -19 186 0 -15 199 12 minecraft:deepslate
execute if score #zs room matches 4 run fill -40 186 12 -35 199 16 minecraft:deepslate
execute if score #zs room matches 4 run fill -33 186 12 -27 199 16 minecraft:deepslate
execute if score #zs room matches 5 run fill -25 186 12 -20 199 16 minecraft:deepslate
execute if score #zs room matches 6 run fill -19 186 14 -15 199 20 minecraft:deepslate
execute if score #zs room matches 7 run fill -18 186 1 -16 186 11 minecraft:deepslate
execute if score #zs room matches 7 run fill -18 187 1 -16 188 11 minecraft:lava
execute if score #zs room matches 7 run fill -18 189 1 -16 201 11 minecraft:air
execute if score #zs room matches 8 run fill -39 186 13 -36 186 15 minecraft:deepslate
execute if score #zs room matches 8 run fill -39 187 13 -36 188 15 minecraft:lava
execute if score #zs room matches 8 run fill -39 189 13 -36 201 15 minecraft:air
execute if score #zs room matches 8 run fill -32 186 13 -28 186 15 minecraft:deepslate
execute if score #zs room matches 8 run fill -32 187 13 -28 188 15 minecraft:lava
execute if score #zs room matches 8 run fill -32 189 13 -28 201 15 minecraft:air
execute if score #zs room matches 8 run fill -24 186 13 -21 186 15 minecraft:deepslate
execute if score #zs room matches 8 run fill -24 187 13 -21 188 15 minecraft:lava
execute if score #zs room matches 8 run fill -24 189 13 -21 201 15 minecraft:air
execute if score #zs room matches 8 run fill -18 186 15 -16 186 19 minecraft:deepslate
execute if score #zs room matches 8 run fill -18 187 15 -16 188 19 minecraft:lava
execute if score #zs room matches 8 run fill -18 189 15 -16 201 19 minecraft:air
execute if score #zs room matches 8 positioned -3 201 31 run function rlk:room/prop/m_ore_b
execute if score #zs room matches 8 positioned -13 202 5 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -6 201 33 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -4 201 35 run function rlk:room/prop/m_pillar_a
execute if score #zs room matches 8 positioned -24 201 7 run function rlk:room/prop/m_crate_b
execute if score #zs room matches 8 positioned -36 201 18 run function rlk:room/prop/m_crate_a
execute if score #zs room matches 8 positioned -33 203 6 run function rlk:room/prop/m_work
execute if score #zs room matches 8 positioned -16 201 12 run function rlk:room/prop/m_fence_z
execute if score #zs room matches 8 positioned -36 202 9 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -4 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -32 201 12 run function rlk:room/prop/m_torch
execute if score #zs room matches 8 positioned -18 202 22 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 positioned -2 201 10 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -5 201 21 run function rlk:room/prop/m_pebble
execute if score #zs room matches 8 positioned -38 201 15 run function rlk:room/prop/m_rail_z
execute if score #zs room matches 8 positioned -34 201 15 run function rlk:room/prop/m_rail_x
execute if score #zs room matches 8 run setblock -20 203 19 minecraft:wall_torch[facing=east]
execute if score #zs room matches 8 run setblock -34 204 1 minecraft:wall_torch[facing=south]
execute if score #zs room matches 8 run setblock -18 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -9 203 38 minecraft:wall_torch[facing=north]
execute if score #zs room matches 8 run setblock -2 203 29 minecraft:wall_torch[facing=west]
execute if score #zs room matches 8 run setblock -2 203 37 minecraft:wall_torch[facing=west]
return 9
